// Pocket Bench web UI (v0.2). Talks to python/main.py over the WebUI socket:
//   send "rpc" {rid, op, args}  ->  receive "rpc_response" {rid, ok, result | error}
//   live pushes: "can_rx", "can_ids", "can_status", "uart_rx", "event"
'use strict';

const $ = (s) => document.querySelector(s);
const $$ = (s) => [...document.querySelectorAll(s)];
const el = (tag, props = {}, ...kids) => { const e = Object.assign(document.createElement(tag), props); e.append(...kids); return e; };
const ui = new WebUI();

// ------------------------------------------------------------------ RPC
let rid = 0;
const waiting = new Map();
function rpc(op, args = {}, timeoutMs = 20000) {
  return new Promise((resolve, reject) => {
    const id = ++rid;
    const timer = setTimeout(() => { waiting.delete(id); reject(new Error('No answer from the board')); }, timeoutMs);
    waiting.set(id, { resolve, reject, timer });
    ui.send_message('rpc', { rid: id, op, args });
  });
}
ui.on_message('rpc_response', (m) => {
  const w = waiting.get(m.rid);
  if (!w) return;
  clearTimeout(w.timer); waiting.delete(m.rid);
  m.ok ? w.resolve(m.result) : w.reject(new Error(m.error));
});
ui.on_message('error', (msg) => toast(String(msg), true));

let toastTimer;
function toast(text, isErr = false) {
  const t = $('#toast');
  t.textContent = text; t.className = 'toast' + (isErr ? ' err' : ''); t.hidden = false;
  clearTimeout(toastTimer); toastTimer = setTimeout(() => { t.hidden = true; }, isErr ? 6000 : 2500);
}
// Run an async action with its button disabled; errors become a toast.
async function busy(btn, fn) {
  if (btn) btn.disabled = true;
  try { return await fn(); } catch (e) { toast(e.message, true); } finally { if (btn) btn.disabled = false; }
}
const hex2 = (n) => n.toString(16).toUpperCase().padStart(2, '0');
const spaced = (h) => (h || '').replace(/(..)(?!$)/g, '$1 ');
const nowStr = () => new Date().toLocaleTimeString([], { hour12: false });
const parseNum = (s) => { s = String(s).trim(); return /^0x/i.test(s) ? parseInt(s, 16) : parseInt(s, 10); };
const parseHexByte = (s) => parseInt(String(s).trim().replace(/^0x/i, ''), 16);
function store(k, v) { try { localStorage.setItem('pb.' + k, v); } catch (e) { /* storage unavailable */ } }
function recall(k) { try { return localStorage.getItem('pb.' + k); } catch (e) { return null; } }

// ------------------------------------------------------------------ LEDs (mirror the shield)
const leds = { i2c: { base: null, blink: false }, uart: { base: null, blink: false }, can: { base: null, blink: false } };
function ledShow(bus, c, blink) {
  const e = $('#led-' + bus);
  if (c) e.dataset.c = c; else delete e.dataset.c;
  e.classList.toggle('blink', !!blink);
}
function ledBase(bus, c, blink = false) {
  const l = leds[bus];
  if (l.base === c && l.blink === blink) return;
  l.base = c; l.blink = blink;
  if (!l.pulsing) ledShow(bus, c, blink);
}
function ledPulse(bus, c, ms = 90) {
  const l = leds[bus];
  l.pulsing = true; ledShow(bus, c, false);
  clearTimeout(l.t); l.t = setTimeout(() => { l.pulsing = false; ledShow(bus, l.base, l.blink); }, ms);
}

// ------------------------------------------------------------------ tabs
let currentTab = 'i2c';
function showTab(name) {
  currentTab = name;
  $$('.led-tab').forEach((b) => b.setAttribute('aria-selected', String(b.dataset.tab === name)));
  $$('.panel').forEach((p) => { p.hidden = p.id !== 'tab-' + name; });
  store('tab', name);
  if (name === 'can') schedRefresh();
}
$$('.led-tab').forEach((b) => b.addEventListener('click', () => showTab(b.dataset.tab)));
{ const t = recall('tab'); if (t && $('#tab-' + t)) showTab(t); }

// ------------------------------------------------------------------ connection
ui.on_connect(async () => {
  $('#conn').textContent = 'Connected'; $('#conn').dataset.state = 'on';
  try {
    const h = await rpc('hello');
    $('#conn').textContent = `Firmware ${h.fw}`;
    $('#fw-info').textContent = `MCU firmware ${h.fw}. CAN FD ${h.fd ? 'available' : 'not available'}.`;
    ['i2c', 'uart', 'can'].forEach((b) => ledBase(b, 'blue'));
    showDbc(h.dbc);
    schedRefresh();
  } catch (e) {
    $('#conn').textContent = 'Board not answering';
    toast('The MCU sketch is not answering. Is the Pocket Bench app running?', true);
  }
});
ui.on_disconnect(() => {
  $('#conn').textContent = 'Disconnected'; $('#conn').dataset.state = 'off';
  ['i2c', 'uart', 'can'].forEach((b) => ledBase(b, null));
});

// ================================================================== I2C
const map = $('#i2c-map');
let found = new Set();
function buildMap() {
  const cols = window.matchMedia('(max-width: 640px)').matches ? 8 : 16;
  if (map.dataset.cols === String(cols)) return;
  map.dataset.cols = cols;
  map.replaceChildren();
  map.append(el('div', { className: 'hd' }));
  for (let c = 0; c < cols; c++) map.append(el('div', { className: 'hd', textContent: c.toString(16).toUpperCase() }));
  for (let row = 0; row < 128; row += cols) {
    map.append(el('div', { className: 'hd', textContent: hex2(row) }));
    for (let a = row; a < row + cols; a++) {
      const cell = el('button', { className: 'cell' + (a < 0x08 || a > 0x77 ? ' rsvd' : '') + (found.has(a) ? ' found' : ''),
        textContent: hex2(a), tabIndex: found.has(a) ? 0 : -1, title: found.has(a) ? `Use 0x${hex2(a)} below` : '' });
      cell.dataset.addr = a;
      map.append(cell);
    }
  }
}
buildMap();
window.addEventListener('resize', buildMap);
map.addEventListener('click', (e) => {
  const c = e.target.closest('.cell.found');
  if (!c) return;
  const a = '0x' + hex2(+c.dataset.addr);
  $('#i2c-addr').value = a; $('#re-addr').value = a;
  $('#re-read').focus();
});

$('#i2c-hz').addEventListener('change', (e) => busy(null, async () => {
  const r = await rpc('i2c_cfg', { hz: +e.target.value });
  toast(`I²C clock set to ${r.hz / 1000} kHz`);
}));

$('#i2c-scan').addEventListener('click', (e) => busy(e.currentTarget, async () => {
  map.classList.add('scanning');
  try {
    const r = await rpc('i2c_scan');
    found = new Set(r.addrs);
    map.dataset.cols = ''; buildMap();
    ledPulse('i2c', r.addrs.length ? 'green' : 'red', 300);
    $('#i2c-scan-note').textContent = r.addrs.length
      ? `${r.addrs.length} device${r.addrs.length > 1 ? 's' : ''} answered: ${r.addrs.map((a) => '0x' + hex2(a)).join(', ')}. Click one to use it.`
      : 'No device answered. Press Check bus, and check VTARGET (S1), wiring and pull-ups.';
  } finally { map.classList.remove('scanning'); }
}));

function healthBanner(ok, text) {
  const b = $('#i2c-health-res');
  b.hidden = false; b.className = 'banner' + (ok ? '' : ' bad'); b.textContent = text;
}
$('#i2c-health').addEventListener('click', (e) => busy(e.currentTarget, async () => {
  const r = await rpc('i2c_health');
  healthBanner(r.ok, `${r.summary} (SDA high ${r.sda}% of the time, SCL ${r.scl}%)`);
  ledPulse('i2c', r.ok ? 'green' : 'red', 400);
}));
$('#i2c-recover').addEventListener('click', (e) => busy(e.currentTarget, async () => {
  const r = await rpc('i2c_recover');
  const h = await rpc('i2c_health');
  healthBanner(r.ok && h.ok, `${r.summary} ${h.ok ? 'Bus is idle now.' : h.summary}`);
  ledPulse('i2c', r.ok && h.ok ? 'green' : 'red', 400);
}));

// ---- transaction
function histAdd(text, isErr) {
  const li = el('li', { className: isErr ? 'err' : '' }, el('span', { className: 't', textContent: nowStr() }), el('span', { textContent: text }));
  const h = $('#i2c-hist');
  h.prepend(li);
  while (h.children.length > 100) h.lastChild.remove();
}
async function i2cRun() {
  const args = { addr: $('#i2c-addr').value.trim(), write: $('#i2c-wr').value, read: +$('#i2c-rd').value || 0, wait: +$('#i2c-wait').value || 0 };
  const label = `0x${hex2(parseNum(args.addr) || 0)} W[${spaced(args.write.replace(/[^0-9a-f]/gi, '').toUpperCase()) || '–'}]${args.wait ? ` wait ${args.wait} ms` : ''} R${args.read}`;
  try {
    const r = await rpc('i2c_xfer', args);
    if (r.ok) { histAdd(`${label}  →  ${spaced(r.data) || 'ACK'}`); ledPulse('i2c', 'green'); }
    else { histAdd(`${label}  →  ${r.error}`, true); ledPulse('i2c', 'red'); }
  } catch (e) { histAdd(`${label}  →  ${e.message}`, true); ledPulse('i2c', 'red'); }
}
let i2cTimer = null;
$('#i2c-run').addEventListener('click', (e) => busy(e.currentTarget, i2cRun));
$('#i2c-repeat').addEventListener('change', (e) => {
  clearInterval(i2cTimer); i2cTimer = null;
  if (e.target.checked) i2cTimer = setInterval(i2cRun, Math.max(50, +$('#i2c-period').value || 500));
});

// ---- register explorer
const reg = { vals: new Array(256).fill(null), changed: new Set(), base: null, sel: null, reading: false };
function reBuild() {
  const g = $('#re-grid');
  g.replaceChildren();
  const head = el('tr', {}, el('th'));
  for (let c = 0; c < 16; c++) head.append(el('th', { textContent: c.toString(16).toUpperCase() }));
  g.append(el('thead', {}, head));
  const body = el('tbody');
  for (let r = 0; r < 256; r += 16) {
    const tr = el('tr', {}, el('th', { className: 'row', textContent: hex2(r) }));
    for (let c = 0; c < 16; c++) {
      const b = el('button', { textContent: '··' });
      b.dataset.reg = r + c;
      tr.append(el('td', { className: 'na' }, b));
    }
    body.append(tr);
  }
  g.append(body);
}
function reRender(changed) {
  if (changed) reg.changed = changed;
  changed = reg.changed;
  const cells = $$('#re-grid td');
  cells.forEach((td, i) => {
    const v = reg.vals[i];
    const b = td.firstChild;
    b.textContent = v === null ? '··' : hex2(v);
    td.className = v === null ? 'na' : '';
    if (changed && changed.has(i)) td.classList.add('chg');
    if (reg.base && v !== null && reg.base[i] !== null && reg.base[i] !== v) td.classList.add('diff');
    if (reg.sel === i) td.classList.add('sel');
    b.title = v === null ? '' : `0x${hex2(i)} = 0x${hex2(v)} = ${v} = 0b${v.toString(2).padStart(8, '0')}`;
  });
  reDetail();
}
function reDetail() {
  const d = $('#re-detail');
  if (reg.sel === null || reg.vals[reg.sel] === null) { d.hidden = true; return; }
  const i = reg.sel, v = reg.vals[i];
  const bits = v.toString(2).padStart(8, '0');
  let t = `Register 0x${hex2(i)} = 0x${hex2(v)}  ·  ${v}  ·  0b${bits.slice(0, 4)} ${bits.slice(4)}`;
  if (reg.base && reg.base[i] !== null) t += `  ·  baseline 0x${hex2(reg.base[i])}`;
  $('#re-detail-text').textContent = t;
  d.hidden = false;
}
async function reRead() {
  if (reg.reading) return;
  reg.reading = true;
  const from = parseHexByte($('#re-from').value), to = parseHexByte($('#re-to').value);
  try {
    if (!(from >= 0 && to <= 255 && from <= to)) throw new Error('Register range must be 00..FF, From ≤ To');
    const t0 = performance.now();
    const r = await rpc('i2c_dump', { addr: $('#re-addr').value.trim(), start: from, end: to, one_by_one: $('#re-mode').value === 'single' }, 30000);
    const got = (r.data.match(/../g) || []).map((h) => parseInt(h, 16));
    const changed = new Set();
    got.forEach((v, k) => {
      const i = from + k;
      if (reg.vals[i] !== null && reg.vals[i] !== v) changed.add(i);
      reg.vals[i] = v;
    });
    reRender(changed);
    const ms = Math.round(performance.now() - t0);
    const diffs = reg.base ? reg.vals.filter((v, i) => v !== null && reg.base[i] !== null && reg.base[i] !== v).length : 0;
    $('#re-note').firstChild.textContent = r.ok
      ? `Read ${got.length} registers in ${ms} ms. ${changed.size} changed since the last read${reg.base ? `, ${diffs} differ from the baseline` : ''}. `
      : `Stopped at register 0x${hex2(r.at)}: ${r.error}. ${got.length ? `Read ${got.length} before that. ` : ''}`;
    ledPulse('i2c', r.ok ? 'green' : 'red');
  } finally { reg.reading = false; }
}
reBuild();
$('#re-read').addEventListener('click', (e) => busy(e.currentTarget, reRead));
let reTimer = null;
$('#re-auto').addEventListener('change', (e) => {
  clearInterval(reTimer); reTimer = null;
  if (e.target.checked) reTimer = setInterval(() => reRead().catch((err) => {
    toast(err.message, true); $('#re-auto').checked = false; clearInterval(reTimer);
  }), Math.max(100, +$('#re-period').value || 500));
});
$('#re-base').addEventListener('click', () => {
  reg.base = reg.vals.slice(); reRender(null);
  toast('Baseline set. Registers that differ from it get a blue outline.');
});
$('#re-clear').addEventListener('click', () => { reg.base = null; reRender(new Set()); });
$('#re-grid').addEventListener('click', (e) => {
  const b = e.target.closest('button');
  if (!b) return;
  const i = +b.dataset.reg;
  if (reg.vals[i] === null) return;
  reg.sel = reg.sel === i ? null : i;
  $('#re-new').value = reg.sel === null ? '' : hex2(reg.vals[i]);
  reRender(null);
  if (reg.sel !== null) $('#re-new').focus();
});
$('#re-write').addEventListener('click', (e) => busy(e.currentTarget, async () => {
  const v = parseHexByte($('#re-new').value);
  if (!(v >= 0 && v <= 255)) throw new Error('Value must be one byte in hex, 00..FF');
  const r = await rpc('i2c_xfer', { addr: $('#re-addr').value.trim(), write: hex2(reg.sel) + hex2(v), read: 0 });
  if (!r.ok) throw new Error(`Write failed: ${r.error}`);
  histAdd(`0x${hex2(parseNum($('#re-addr').value))} W[${hex2(reg.sel)} ${hex2(v)}]  →  ACK`);
  await reRead();
}));
$('#re-new').addEventListener('keydown', (e) => { if (e.key === 'Enter') $('#re-write').click(); });

// ================================================================== UART
// Line model: received bytes are split into lines on LF; sent data is its own line.
const term = $('#uart-term');
const lines = [];                          // {dir, host, bytes: number[], done, node}
const MAX_LINES = 5000;
let rxLine = null, tStart = null, hitCount = 0, restartCount = 0;
const trig = { hl: [], only: [], restart: [] };
const patterns = (s) => s.split(',').map((x) => x.trim().toLowerCase()).filter(Boolean);
function lineText(L) {
  let s = '';
  for (const b of L.bytes) {
    if (b === 13) continue;
    s += (b === 9 || (b >= 32 && b < 127)) ? String.fromCharCode(b) : (b === 10 ? '' : `\\x${hex2(b)}`);
  }
  return s;
}
function paint(L) {
  const text = lineText(L);
  const low = text.toLowerCase();
  const n = L.node || (L.node = el('div', { className: 'ln' }));
  n.className = 'ln' + (L.dir === 'tx' ? ' tx' : '') + (L.hit ? ' hit' : '') + (L.mark ? ' mark' : '');
  n.hidden = trig.only.length > 0 && !trig.only.some((p) => low.includes(p));
  const body = $('#uart-hexview').checked ? L.bytes.map(hex2).join(' ') : text;
  n.replaceChildren();
  if ($('#uart-ts').checked) {
    const rel = tStart === null ? 0 : L.host - tStart;
    n.append(el('span', { className: 'ts', textContent: (rel >= 0 ? '+' : '') + rel.toFixed(3) }));
  }
  n.append(document.createTextNode(body));
  return n;
}
function finishLine(L) {
  L.done = true;
  const low = lineText(L).toLowerCase();
  if (L.dir === 'rx' && trig.restart.length && trig.restart.some((p) => low.includes(p))) {
    // Restart marker: drop what came before it and start timing from this line
    for (const old of lines.splice(0, lines.indexOf(L))) old.node && old.node.remove();
    tStart = L.host; L.mark = true; restartCount++;
    lines.forEach(paint);
  }
  if (L.dir === 'rx' && trig.hl.length && trig.hl.some((p) => low.includes(p))) { L.hit = true; hitCount++; }
  paint(L);
  updateTrig();
}
function addLine(L) {
  if (tStart === null) tStart = L.host;
  lines.push(L);
  const stick = term.scrollTop + term.clientHeight >= term.scrollHeight - 30;
  term.append(paint(L));
  if (lines.length > MAX_LINES) for (const old of lines.splice(0, 500)) old.node && old.node.remove();
  if (stick) term.scrollTop = term.scrollHeight;
}
function rxBytes(host, bytes) {
  for (const b of bytes) {
    if (!rxLine) { rxLine = { dir: 'rx', host, bytes: [], done: false }; addLine(rxLine); }
    rxLine.bytes.push(b);
    if (b === 10 || rxLine.bytes.length >= 400) { finishLine(rxLine); rxLine = null; }
  }
  if (rxLine) paint(rxLine);
  const stick = term.scrollTop + term.clientHeight >= term.scrollHeight - 60;
  if (stick) term.scrollTop = term.scrollHeight;
}
function updateTrig() {
  const parts = [];
  if (trig.hl.length) parts.push(`${hitCount} highlighted`);
  if (trig.only.length) parts.push(`${lines.filter((L) => L.node && !L.node.hidden).length} of ${lines.length} lines shown`);
  if (trig.restart.length) parts.push(restartCount ? `restarted ${restartCount}×` : 'waiting for restart text');
  $('#uart-trig').textContent = parts.join(' · ');
}
function retrigger() {
  trig.hl = patterns($('#uart-hl').value); trig.only = patterns($('#uart-only').value); trig.restart = patterns($('#uart-restart').value);
  hitCount = 0;
  for (const L of lines) {
    L.hit = L.dir === 'rx' && trig.hl.length > 0 && trig.hl.some((p) => lineText(L).toLowerCase().includes(p));
    if (L.hit) hitCount++;
    paint(L);
  }
  updateTrig();
  store('uart.trig', JSON.stringify([$('#uart-hl').value, $('#uart-only').value, $('#uart-restart').value]));
}
['#uart-hl', '#uart-only', '#uart-restart'].forEach((s) => $(s).addEventListener('input', retrigger));
try { const t = JSON.parse(recall('uart.trig') || '[]'); ['#uart-hl', '#uart-only', '#uart-restart'].forEach((s, i) => { if (t[i]) $(s).value = t[i]; }); } catch (e) { /* ignore */ }
retrigger();
['#uart-hexview', '#uart-ts'].forEach((s) => $(s).addEventListener('change', () => lines.forEach(paint)));
function hexToBytes(h) { const b = []; for (let i = 0; i + 1 < h.length; i += 2) b.push(parseInt(h.substr(i, 2), 16)); return b; }
ui.on_message('uart_rx', (m) => { rxBytes(m.host, hexToBytes(m.hex)); ledPulse('uart', 'green'); });

$('#uart-apply').addEventListener('click', (e) => busy(e.currentTarget, async () => {
  const r = await rpc('uart_cfg', { baud: parseNum($('#uart-baud').value), fmt: $('#uart-fmt').value });
  toast(`UART set to ${r.baud} ${$('#uart-fmt').value}`);
}));
$('#uart-auto').addEventListener('click', (e) => busy(e.currentTarget, async () => {
  const n = $('#uart-auto-res');
  n.hidden = false; n.textContent = 'Listening on RX for up to 1.5 s. Make the target talk now (reset it or send a command).';
  const r = await rpc('uart_autobaud', { apply: true, fmt: $('#uart-fmt').value }, 15000);
  n.textContent = r.summary + (r.applied ? ' Applied.' : '');
  if (r.applied) { $('#uart-baud').value = r.baud; ledPulse('uart', 'green', 400); } else ledPulse('uart', 'red', 400);
}));
$('#uart-clear').addEventListener('click', () => {
  for (const L of lines) L.node && L.node.remove();
  lines.length = 0; rxLine = null; tStart = null; hitCount = 0; restartCount = 0; updateTrig();
});
async function uartSend() {
  const v = $('#uart-input').value;
  const asHex = $('#uart-sendhex').checked;
  const args = asHex ? { hex: v } : { text: v, eol: $('#uart-eol').value };
  await rpc('uart_tx', args);
  const eol = { lf: '\n', crlf: '\r\n', cr: '\r', none: '' }[$('#uart-eol').value];
  const bytes = asHex ? hexToBytes(v.replace(/[^0-9a-f]/gi, '')) : [...new TextEncoder().encode(v + eol)];
  const L = { dir: 'tx', host: Date.now() / 1000, bytes, done: true };
  addLine(L);
  ledPulse('uart', 'cyan');
  $('#uart-input').value = '';
}
$('#uart-send').addEventListener('click', (e) => busy(e.currentTarget, uartSend));
$('#uart-input').addEventListener('keydown', (e) => { if (e.key === 'Enter') busy($('#uart-send'), uartSend); });
setInterval(async () => {
  if (currentTab !== 'uart') return;
  try {
    const s = await rpc('uart_stats', {}, 3000);
    $('#uart-stats').textContent = `${s.baud} ${s.fmt}. Received ${s.rx} bytes, sent ${s.tx}` + (s.dropped ? `, ${s.dropped} dropped (target sends faster than the link to the browser)` : '') + '.';
  } catch (e) { /* board busy */ }
}, 2000);

// ================================================================== CAN
const STATE_NAMES = { active: 'Error active', warning: 'Warning', passive: 'Error passive', busoff: 'Bus-off', stopped: 'Stopped' };
function meter(sel, pct, mid, high) {
  const m = $(sel); m.style.width = Math.max(0, Math.min(100, pct)) + '%';
  m.className = pct >= high ? 'high' : pct >= mid ? 'mid' : '';
}
ui.on_message('can_status', (s) => {
  const st = $('#can-state'); st.textContent = STATE_NAMES[s.state] || s.state; st.dataset.s = s.state;
  $('#can-tec').textContent = s.tec; $('#can-rec').textContent = s.rec;
  meter('#can-tec-m', s.tec / 2.56, 37.5, 50); meter('#can-rec-m', s.rec / 2.56, 37.5, 50);
  if (s.load !== null && s.load !== undefined) { $('#can-load').textContent = s.load.toFixed(1) + ' %'; meter('#can-load-m', s.load, 50, 80); }
  if (s.err_rate !== null && s.err_rate !== undefined) $('#can-errs').textContent = s.err_rate;
  $('#can-rxtx').textContent = `${s.rx} / ${s.tx}`;
  $('#can-drop').textContent = s.drop;
  const hint = $('#can-hint'); hint.hidden = !s.hint_text; hint.textContent = s.hint_text;
  const ledFor = { busoff: ['red', false], noise: ['amber', true], noack: ['magenta', true], errors: ['amber', false] };
  const [c, b] = ledFor[s.hint] || [s.state === 'stopped' ? null : 'blue', false];
  ledBase('can', c, b);
});

$('#can-fd').addEventListener('change', (e) => { $('#can-dbr').disabled = !e.target.checked; });
function canCfgArgs() {
  return {
    bitrate: +$('#can-br').value, fd: $('#can-fd').checked, data_bitrate: +$('#can-dbr').value,
    listen: $('#can-listen').checked, loopback: $('#can-loop').checked, filter_id: $('#can-fid').value.trim() || 0,
    filter_mask: $('#can-fmask').value.trim() || 0, filter_ext: $('#can-fext').checked,
  };
}
$('#can-apply').addEventListener('click', (e) => busy(e.currentTarget, async () => {
  await rpc('can_cfg', canCfgArgs());
  const a = canCfgArgs();
  toast(`CAN ${a.fd ? 'FD ' : ''}${a.bitrate / 1000} kbit/s${a.fd ? ' / ' + a.data_bitrate / 1e6 + ' Mbit/s' : ''}${a.listen ? ', listen only' : ''}${a.loopback ? ', internal loopback' : ''}`);
}));
$('#can-auto').addEventListener('click', (e) => busy(e.currentTarget, async () => {
  $('#can-auto-res').textContent = 'Listening at each bitrate (about 3 s, nothing is transmitted)…';
  const r = await rpc('can_autobaud', {}, 30000);
  const rows = r.scan.filter((s) => s.frames !== null).map((s) => `${s.bitrate / 1000}k: ${s.frames} frames${s.rec ? `, ${s.rec} errors` : ''}`).join('; ');
  if (r.best) {
    $('#can-br').value = String(r.best);
    $('#can-auto-res').textContent = `Bus runs at ${r.best / 1000} kbit/s. Press Apply to use it. (${rows})`;
  } else {
    $('#can-auto-res').textContent = `No traffic found at any bitrate. Is a node transmitting, and are CAN_H/CAN_L the right way round? (${rows})`;
  }
}));

// ---- view switch
let canView = recall('can.view') || 'trace';
function showView(v) {
  canView = v;
  $$('.seg button').forEach((b) => b.setAttribute('aria-selected', String(b.dataset.view === v)));
  $$('.view').forEach((d) => { d.hidden = d.dataset.view !== v; });
  store('can.view', v);
  if (v === 'signals') drawCharts();
}
$$('.seg button').forEach((b) => b.addEventListener('click', () => showView(b.dataset.view)));

// ---- trace
const rowsEl = $('#can-rows');
const traceRows = [];
const MAX_ROWS = 500;
const traceWrap = $('#trace-wrap');
let follow = true;                          // auto-scroll unless the user scrolled up to read
traceWrap.addEventListener('scroll', () => { follow = traceWrap.scrollTop + traceWrap.clientHeight >= traceWrap.scrollHeight - 30; });
let t0 = null, tPrev = null, tAcc = 0, frameCount = 0;
function idText(f) { return f.ext ? f.id.toString(16).toUpperCase().padStart(8, '0') : f.id.toString(16).toUpperCase().padStart(3, '0'); }
function kindText(f) { return f.rtr ? 'Remote' : f.fd ? (f.brs ? 'FD BRS' : 'FD') : (f.ext ? 'Ext' : 'Std'); }
function matchesSearch(f) {
  const q = $('#can-search').value.trim();
  if (!q) return true;
  return q.split(/[\s,]+/).some((tok) => tok && idText(f).endsWith(tok.toUpperCase().replace(/^0X/, '')));
}
function frameTime(f) {                     // MCU microseconds wrap every ~71 min: accumulate deltas
  if (tPrev === null) { tPrev = f.t; return 0; }
  tAcc += ((f.t - tPrev) >>> 0); tPrev = f.t;
  return tAcc / 1e6;
}
function addFrames(frames) {
  if (!frames.length) return;
  frameCount += frames.length;
  $('#can-empty').hidden = true;
  ledPulse('can', 'green');
  const frag = document.createDocumentFragment();
  for (const f of frames) {
    const t = frameTime(f);
    if ($('#can-pause').checked || !matchesSearch(f)) continue;
    const tr = el('tr', {}, el('td', { textContent: t.toFixed(4) }), el('td', { textContent: idText(f) }),
      el('td', { className: 'kind', textContent: kindText(f) }), el('td', { textContent: f.len }),
      el('td', { className: 'data', textContent: f.rtr ? '' : spaced(f.data) }));
    frag.append(tr); traceRows.push(tr);
  }
  rowsEl.append(frag);
  while (traceRows.length > MAX_ROWS) traceRows.shift().remove();
  if (follow && canView === 'trace') traceWrap.scrollTop = traceWrap.scrollHeight;
  $('#can-count').textContent = `${frameCount} frames`;
}
ui.on_message('can_rx', (m) => {
  addFrames(m.frames);
  if (m.skipped) $('#can-count').textContent += ` (view skipped ${m.skipped}, all are in the CSV)`;
});
$('#can-search').addEventListener('input', () => { renderIds(lastIds); });
$('#can-clear').addEventListener('click', (e) => busy(e.currentTarget, async () => {
  await rpc('can_clear');
  rowsEl.replaceChildren(); traceRows.length = 0; t0 = null; tPrev = null; tAcc = 0; frameCount = 0;
  lastIds = []; renderIds([]); sigLatest = []; renderSignals(); series.clear(); drawCharts();
  $('#can-count').textContent = ''; $('#can-empty').hidden = false;
}));

// ---- per-ID analysis (pushed by Python every 0.5 s)
let lastIds = [];
function dataCell(row) {
  const td = el('td', { className: 'data' });
  if (row.rtr) return td;
  const bytes = row.data.match(/../g) || [];
  bytes.forEach((b, i) => {
    const age = row.chg[i];
    const cls = age === null || age === undefined ? 'b' : age < 1000 ? 'b hot' : 'b warm';
    td.append(el('span', { className: cls, textContent: b }), ' ');
  });
  return td;
}
function renderIds(ids) {
  const body = $('#ids-rows');
  const shown = ids.filter((r) => matchesSearch(r)).sort((a, b) => (a.ext - b.ext) || (a.id - b.id));
  body.replaceChildren(...shown.map((r) => el('tr', {},
    el('td', { textContent: idText(r) }), el('td', { className: 'kind', textContent: kindText(r) }), el('td', { textContent: r.len }),
    dataCell(r), el('td', { className: 'num', textContent: r.count }),
    el('td', { className: 'num', textContent: r.period !== undefined ? r.period.toFixed(2) : '–' }),
    el('td', { className: 'num jit', textContent: r.pmin !== undefined ? `${r.pmin.toFixed(2)} – ${r.pmax.toFixed(2)}` : '–' }),
    el('td', { className: 'num', textContent: r.period ? (1000 / r.period).toFixed(1) : '–' }))));
  $('#ids-empty').hidden = ids.length > 0;
}
ui.on_message('can_ids', (m) => {
  lastIds = m.ids;
  if (!$('#can-pause').checked) renderIds(m.ids);
  sigLatest = m.signals || [];
  if (canView === 'signals') renderSignals();
});

// ---- DBC signals + plots
let sigLatest = [];
let plotKeys = JSON.parse(recall('plot') || '[]');
const series = new Map();                   // key -> [[t, v], ...]
let seriesSince = 0;
const WINDOW_S = 30;
function showDbc(info) {
  $('#dbc-name').textContent = info ? `${info.name}: ${info.messages} messages, ${info.signals} signals.` : 'No DBC loaded.';
  $('#dbc-clear').hidden = !info;
}
$('#dbc-file').addEventListener('change', (e) => busy(null, async () => {
  const f = e.target.files[0];
  if (!f) return;
  const text = await f.text();
  const r = await rpc('dbc_load', { text, name: f.name }, 30000);
  showDbc(r);
  toast(`Loaded ${r.name}: ${r.messages} messages, ${r.signals} signals` + (r.warnings.length ? ` (${r.warnings.length} lines skipped)` : ''));
  e.target.value = '';
}));
$('#dbc-clear').addEventListener('click', (e) => busy(e.currentTarget, async () => {
  await rpc('dbc_clear'); showDbc(null); sigLatest = []; plotKeys = []; store('plot', '[]'); series.clear(); renderSignals(); drawCharts();
}));
function fmtVal(v) { return Math.abs(v) >= 1000 || Number.isInteger(v) ? String(Math.round(v * 1000) / 1000) : v.toPrecision(5).replace(/\.?0+$/, ''); }
function renderSignals() {
  const body = $('#sig-rows');
  const rows = sigLatest.slice().sort((a, b) => a.key.localeCompare(b.key));
  body.replaceChildren(...rows.map((s) => {
    const cb = el('input', { type: 'checkbox', checked: plotKeys.includes(s.key), title: 'Plot this signal' });
    cb.setAttribute('aria-label', `Plot ${s.key}`);
    cb.addEventListener('change', () => {
      if (cb.checked) { if (plotKeys.length >= 4) { cb.checked = false; toast('Up to four signals can be plotted at once.', true); return; } plotKeys.push(s.key); }
      else plotKeys = plotKeys.filter((k) => k !== s.key);
      store('plot', JSON.stringify(plotKeys)); seriesSince = 0; drawCharts();
    });
    return el('tr', {}, el('td', {}, cb), el('td', { textContent: s.sig }), el('td', { className: 'kind', textContent: s.msg }),
      el('td', { className: 'num' }, fmtVal(s.value), s.label ? el('span', { className: 'lbl', textContent: s.label }) : ''),
      el('td', { textContent: s.unit }));
  }));
  $('#sig-empty').hidden = rows.length > 0;
}
async function pollSeries() {
  if (currentTab !== 'can' || canView !== 'signals' || !plotKeys.length) return;
  try {
    const r = await rpc('dbc_series', { keys: plotKeys, since: seriesSince }, 5000);
    for (const [k, pts] of Object.entries(r.series)) {
      const arr = series.get(k) || [];
      arr.push(...pts);
      const cut = r.now - WINDOW_S;
      while (arr.length && arr[0][0] < cut) arr.shift();
      series.set(k, arr);
    }
    seriesSince = r.now;
    drawCharts();
  } catch (e) { /* board busy */ }
}
setInterval(pollSeries, 500);

// One small chart per signal (no shared y-axis), 2 px line, recessive grid, hover crosshair + value.
function css(v) { return getComputedStyle(document.documentElement).getPropertyValue(v).trim(); }
function drawCharts() {
  const box = $('#sig-charts');
  for (const c of [...box.children]) if (!plotKeys.includes(c.dataset.key)) c.remove();
  for (const key of plotKeys) {
    let card = [...box.children].find((c) => c.dataset.key === key);
    if (!card) {
      const s = sigLatest.find((x) => x.key === key);
      card = el('div', { className: 'chart' },
        el('header', {}, el('span', { textContent: key + (s && s.unit ? ` (${s.unit})` : '') }), el('b')),
        el('canvas', { role: 'img' }), el('span', { className: 'tip', hidden: true }));
      card.dataset.key = key;
      card.querySelector('canvas').setAttribute('aria-label', `Last ${WINDOW_S} seconds of ${key}`);
      hookHover(card);
      box.append(card);
    }
    paintChart(card, series.get(key) || []);
  }
}
function chartGeom(cv, pts) {
  const W = cv.clientWidth, H = cv.clientHeight, padL = 44, padR = 6, padT = 6, padB = 16;
  const tMax = pts.length ? pts[pts.length - 1][0] : Date.now() / 1000, tMin = tMax - WINDOW_S;
  let lo = Infinity, hi = -Infinity;
  for (const [, v] of pts) { if (v < lo) lo = v; if (v > hi) hi = v; }
  if (!isFinite(lo)) { lo = 0; hi = 1; }
  if (hi - lo < 1e-9) { lo -= 1; hi += 1; }
  const m = (hi - lo) * 0.08; lo -= m; hi += m;
  return { W, H, padL, padR, padT, padB, tMin, tMax, lo, hi,
    x: (t) => padL + (t - tMin) / WINDOW_S * (W - padL - padR), y: (v) => padT + (hi - v) / (hi - lo) * (H - padT - padB) };
}
function paintChart(card, pts) {
  const cv = card.querySelector('canvas');
  const dpr = window.devicePixelRatio || 1;
  const g0 = chartGeom(cv, pts);
  cv.width = g0.W * dpr; cv.height = g0.H * dpr;
  const c = cv.getContext('2d');
  c.setTransform(dpr, 0, 0, dpr, 0, 0);
  const g = g0;
  c.clearRect(0, 0, g.W, g.H);
  c.font = '11px ' + css('--mono'); c.fillStyle = css('--muted'); c.strokeStyle = css('--line'); c.lineWidth = 1;
  for (let i = 0; i <= 2; i++) {                    // recessive grid: 3 horizontal lines with values
    const v = g.lo + (g.hi - g.lo) * i / 2, yy = Math.round(g.y(v)) + 0.5;
    c.beginPath(); c.moveTo(g.padL, yy); c.lineTo(g.W - g.padR, yy); c.stroke();
    c.textAlign = 'right'; c.textBaseline = 'middle'; c.fillText(fmtVal(+v.toPrecision(4)), g.padL - 6, yy);
  }
  c.textAlign = 'left'; c.textBaseline = 'alphabetic'; c.fillText(`−${WINDOW_S} s`, g.padL, g.H - 2);
  c.textAlign = 'right'; c.fillText('now', g.W - g.padR, g.H - 2);
  if (pts.length) {
    c.strokeStyle = css('--plot'); c.lineWidth = 2; c.lineJoin = 'round'; c.beginPath();
    pts.forEach(([t, v], i) => { const X = g.x(t), Y = g.y(v); i ? c.lineTo(X, Y) : c.moveTo(X, Y); });
    c.stroke();
    const last = pts[pts.length - 1][1];
    const s = sigLatest.find((x) => x.key === card.dataset.key);
    card.querySelector('header b').textContent = fmtVal(last) + (s && s.label ? ` ${s.label}` : '');
  }
  card._geom = g; card._pts = pts;
}
function hookHover(card) {
  const cv = card.querySelector('canvas'), tip = card.querySelector('.tip');
  cv.addEventListener('mousemove', (e) => {
    const g = card._geom, pts = card._pts;
    if (!g || !pts || !pts.length) return;
    const r = cv.getBoundingClientRect(), mx = e.clientX - r.left;
    const t = g.tMin + (mx - g.padL) / (g.W - g.padL - g.padR) * WINDOW_S;
    let best = pts[0];
    for (const p of pts) if (Math.abs(p[0] - t) < Math.abs(best[0] - t)) best = p;
    paintChart(card, pts);
    const c = cv.getContext('2d'), X = g.x(best[0]), Y = g.y(best[1]);
    c.strokeStyle = css('--muted'); c.lineWidth = 1; c.beginPath(); c.moveTo(X, g.padT); c.lineTo(X, g.H - g.padB); c.stroke();
    c.fillStyle = css('--plot'); c.strokeStyle = css('--surface'); c.lineWidth = 2;
    c.beginPath(); c.arc(X, Y, 4, 0, 2 * Math.PI); c.fill(); c.stroke();
    tip.hidden = false; tip.style.left = (X + cv.offsetLeft) + 'px'; tip.style.top = (Y + cv.offsetTop) + 'px';
    tip.textContent = `${fmtVal(best[1])} at −${(g.tMax - best[0]).toFixed(2)} s`;
  });
  cv.addEventListener('mouseleave', () => { tip.hidden = true; paintChart(card, card._pts || []); });
}
window.addEventListener('resize', () => { if (canView === 'signals') drawCharts(); });

// ---- send one frame
$('#tx-fd').addEventListener('change', (e) => { $('#tx-rtr').disabled = e.target.checked; if (e.target.checked) $('#tx-rtr').checked = false; });
async function canSend() {
  const args = { id: $('#tx-id').value.trim(), ext: $('#tx-ext').checked, fd: $('#tx-fd').checked,
                 brs: $('#tx-brs').checked, rtr: $('#tx-rtr').checked, data: $('#tx-data').value };
  await rpc('can_tx', args);
  ledPulse('can', 'cyan');
  $('#tx-note').textContent = `Sent 0x${args.id.replace(/^0x/i, '').toUpperCase()} at ${nowStr()}`;
}
$('#tx-send').addEventListener('click', (e) => busy(e.currentTarget, canSend));
ui.on_message('event', (m) => {
  if (m.name === 'can_noack') { $('#tx-note').textContent = 'No node acknowledged the frame(s). Pending frames were cancelled after 250 ms.'; ledPulse('can', 'magenta', 400); }
});

// ---- periodic frames (scheduler)
let schedRows = [], editSlot = null;
const CNT_TEXT = { off: '–', low: 'low nibble', high: 'high nibble', byte: 'whole byte' };
const CRC_TEXT = { none: '–', j1850: 'CRC-8 J1850', xor: 'XOR', sum: 'Sum' };
async function schedRefresh() {
  try { const r = await rpc('sched_list', {}, 4000); schedRows = r.slots; renderSched(); } catch (e) { /* board busy */ }
}
function renderSched() {
  const body = $('#sc-rows');
  body.replaceChildren(...schedRows.map((s) => {
    const act = (label, fn, cls = '') => { const b = el('button', { textContent: label, className: cls }); b.addEventListener('click', () => busy(b, fn)); return b; };
    const ctl = (cmd) => async () => { await rpc('sched_ctl', { slot: s.slot, cmd }); await schedRefresh(); };
    const state = s.running ? (s.freeze ? el('span', { className: 'frozen', textContent: 'Running, counter frozen' }) : el('span', { className: 'on', textContent: 'Running' })) : 'Stopped';
    return el('tr', {},
      el('td', { textContent: s.name || `Slot ${s.slot}` }),
      el('td', { textContent: (s.ext ? s.id.toString(16).toUpperCase().padStart(8, '0') : s.id.toString(16).toUpperCase().padStart(3, '0')) + (s.fd ? ' FD' : '') }),
      el('td', { className: 'num', textContent: `${s.period} ms` }),
      el('td', { textContent: s.cnt_mode && s.cnt_mode !== 'off' ? `${CNT_TEXT[s.cnt_mode]}, byte ${s.cnt_byte}` : '–' }),
      el('td', { textContent: s.crc_type && s.crc_type !== 'none' ? `${CRC_TEXT[s.crc_type]}, byte ${s.crc_byte}` : '–' }),
      el('td', { className: 'num', textContent: s.sent }), el('td', { className: 'num', textContent: s.skipped }),
      el('td', {}, state),
      el('td', {}, el('div', { className: 'acts' },
        s.running ? act('Stop', ctl('stop')) : act('Start', ctl('start')),
        s.cnt_mode && s.cnt_mode !== 'off' ? (s.freeze ? act('Unfreeze counter', ctl('unfreeze')) : act('Freeze counter', ctl('freeze'))) : '',
        act('Edit', async () => schedEdit(s)), act('Delete', ctl('delete')))));
  }));
  $('#sc-empty').hidden = schedRows.length > 0;
}
function schedEdit(s) {
  editSlot = s.slot;
  $('#sc-name').value = s.name || ''; $('#sc-id').value = '0x' + s.id.toString(16).toUpperCase();
  $('#sc-ext').checked = !!s.ext; $('#sc-fd').checked = !!s.fd; $('#sc-data').value = spaced(s.data || '');
  $('#sc-period').value = s.period; $('#sc-cnt').value = s.cnt_mode || 'off'; $('#sc-cntb').value = s.cnt_byte >= 0 ? s.cnt_byte : 0;
  $('#sc-crc').value = s.crc_type || 'none'; $('#sc-crcb').value = s.crc_byte >= 0 ? s.crc_byte : 7;
  $('#sc-add').textContent = 'Update'; $('#sc-cancel').hidden = false; $('#sc-name').focus();
}
function schedEditDone() { editSlot = null; $('#sc-add').textContent = 'Add'; $('#sc-cancel').hidden = true; }
$('#sc-cancel').addEventListener('click', schedEditDone);
$('#sc-add').addEventListener('click', (e) => busy(e.currentTarget, async () => {
  let slot = editSlot;
  if (slot === null) {
    const used = new Set(schedRows.map((s) => s.slot));
    slot = [0, 1, 2, 3, 4, 5, 6, 7].find((i) => !used.has(i));
    if (slot === undefined) throw new Error('All eight slots are in use. Delete one first.');
  }
  await rpc('sched_set', {
    slot, name: $('#sc-name').value.trim(), id: $('#sc-id').value.trim(), ext: $('#sc-ext').checked, fd: $('#sc-fd').checked,
    brs: $('#sc-fd').checked, data: $('#sc-data').value, period: +$('#sc-period').value,
    cnt_mode: $('#sc-cnt').value, cnt_byte: +$('#sc-cntb').value, crc_type: $('#sc-crc').value, crc_byte: +$('#sc-crcb').value,
  });
  toast(editSlot === null ? 'Periodic frame added. Press Start to send it.' : 'Periodic frame updated.');
  schedEditDone();
  await schedRefresh();
}));
$('#sc-stopall').addEventListener('click', (e) => busy(e.currentTarget, async () => { await rpc('sched_ctl', { slot: -1, cmd: 'stop' }); await schedRefresh(); }));
setInterval(() => { if (currentTab === 'can' && !document.hidden) schedRefresh(); }, 1000);

// ================================================================== self-test
async function runTests(which, btn) {
  const rows = which === 'all' ? $$('.tests li') : $$(`.tests li[data-bus="${which}"]`);
  rows.forEach((li) => { const o = li.querySelector('output'); o.className = 'run'; o.textContent = 'Running…'; });
  ledShow('test', 'white');
  await busy(btn, async () => {
    const r = await rpc('selftest', { which }, 30000);
    let allPass = true;
    rows.forEach((li) => {
      const res = r[li.dataset.bus]; const o = li.querySelector('output');
      if (!res) { o.textContent = ''; o.className = ''; return; }
      allPass = allPass && res.pass;
      o.className = res.pass ? 'pass' : 'fail';
      o.textContent = res.pass ? ('Pass' + (res.detail ? ` (found ${res.detail.split(',').map((a) => '0x' + a).join(', ')})` : '')) : res.detail;
    });
    ledShow('test', allPass ? 'green' : 'red');
  });
}
$('#test-all').addEventListener('click', (e) => runTests('all', e.currentTarget));
$$('[data-test]').forEach((b) => b.addEventListener('click', () => runTests(b.dataset.test, b)));

// Restore the last CAN view once everything above is defined
showView(canView);
