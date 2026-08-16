<?xml version="1.0" encoding="utf-8"?>
<!DOCTYPE eagle SYSTEM "eagle.dtd">
<eagle version="9.7.0">
<drawing>
<settings>
<setting alwaysvectorfont="no"/>
<setting verticaltext="up"/>
</settings>
<grid distance="0.1" unitdist="inch" unit="inch" style="lines" multiple="1" display="no" altdistance="0.01" altunitdist="inch" altunit="inch"/>
<layers>
<layer number="1" name="Top" color="4" fill="1" visible="yes" active="no"/>
<layer number="2" name="Route2" color="16" fill="1" visible="yes" active="no"/>
<layer number="3" name="Route3" color="17" fill="1" visible="yes" active="no"/>
<layer number="4" name="Route4" color="18" fill="1" visible="yes" active="no"/>
<layer number="5" name="Route5" color="19" fill="1" visible="yes" active="no"/>
<layer number="6" name="Route6" color="25" fill="1" visible="yes" active="no"/>
<layer number="7" name="Route7" color="26" fill="1" visible="yes" active="no"/>
<layer number="8" name="Route8" color="27" fill="1" visible="yes" active="no"/>
<layer number="9" name="Route9" color="28" fill="1" visible="yes" active="no"/>
<layer number="10" name="Route10" color="29" fill="1" visible="yes" active="no"/>
<layer number="11" name="Route11" color="30" fill="1" visible="yes" active="no"/>
<layer number="12" name="Route12" color="20" fill="1" visible="yes" active="no"/>
<layer number="13" name="Route13" color="21" fill="1" visible="yes" active="no"/>
<layer number="14" name="Route14" color="22" fill="1" visible="yes" active="no"/>
<layer number="15" name="Route15" color="23" fill="1" visible="yes" active="no"/>
<layer number="16" name="Bottom" color="1" fill="1" visible="yes" active="no"/>
<layer number="17" name="Pads" color="2" fill="1" visible="yes" active="no"/>
<layer number="18" name="Vias" color="2" fill="1" visible="yes" active="no"/>
<layer number="19" name="Unrouted" color="6" fill="1" visible="yes" active="no"/>
<layer number="20" name="Dimension" color="24" fill="1" visible="yes" active="no"/>
<layer number="21" name="tPlace" color="7" fill="1" visible="yes" active="no"/>
<layer number="22" name="bPlace" color="7" fill="1" visible="yes" active="no"/>
<layer number="23" name="tOrigins" color="15" fill="1" visible="yes" active="no"/>
<layer number="24" name="bOrigins" color="15" fill="1" visible="yes" active="no"/>
<layer number="25" name="tNames" color="7" fill="1" visible="yes" active="no"/>
<layer number="26" name="bNames" color="7" fill="1" visible="yes" active="no"/>
<layer number="27" name="tValues" color="7" fill="1" visible="yes" active="no"/>
<layer number="28" name="bValues" color="7" fill="1" visible="yes" active="no"/>
<layer number="29" name="tStop" color="7" fill="3" visible="no" active="no"/>
<layer number="30" name="bStop" color="7" fill="6" visible="no" active="no"/>
<layer number="31" name="tCream" color="7" fill="4" visible="no" active="no"/>
<layer number="32" name="bCream" color="7" fill="5" visible="no" active="no"/>
<layer number="33" name="tFinish" color="6" fill="3" visible="no" active="no"/>
<layer number="34" name="bFinish" color="6" fill="6" visible="no" active="no"/>
<layer number="35" name="tGlue" color="7" fill="4" visible="no" active="no"/>
<layer number="36" name="bGlue" color="7" fill="5" visible="no" active="no"/>
<layer number="37" name="tTest" color="7" fill="1" visible="yes" active="no"/>
<layer number="38" name="bTest" color="7" fill="1" visible="yes" active="no"/>
<layer number="39" name="tKeepout" color="4" fill="11" visible="no" active="no"/>
<layer number="40" name="bKeepout" color="1" fill="11" visible="no" active="no"/>
<layer number="41" name="tRestrict" color="4" fill="10" visible="no" active="no"/>
<layer number="42" name="bRestrict" color="1" fill="10" visible="no" active="no"/>
<layer number="43" name="vRestrict" color="2" fill="10" visible="no" active="no"/>
<layer number="44" name="Drills" color="7" fill="1" visible="no" active="no"/>
<layer number="45" name="Holes" color="7" fill="1" visible="no" active="no"/>
<layer number="46" name="Milling" color="3" fill="1" visible="yes" active="no"/>
<layer number="47" name="Measures" color="7" fill="1" visible="yes" active="no"/>
<layer number="48" name="Document" color="7" fill="1" visible="yes" active="no"/>
<layer number="49" name="Reference" color="7" fill="1" visible="yes" active="no"/>
<layer number="51" name="tDocu" color="7" fill="1" visible="yes" active="no"/>
<layer number="52" name="bDocu" color="7" fill="1" visible="yes" active="no"/>
<layer number="88" name="SimResults" color="9" fill="1" visible="yes" active="yes"/>
<layer number="89" name="SimProbes" color="9" fill="1" visible="yes" active="yes"/>
<layer number="90" name="Modules" color="5" fill="1" visible="yes" active="yes"/>
<layer number="91" name="Nets" color="2" fill="1" visible="yes" active="yes"/>
<layer number="92" name="Busses" color="1" fill="1" visible="yes" active="yes"/>
<layer number="93" name="Pins" color="2" fill="1" visible="no" active="yes"/>
<layer number="94" name="Symbols" color="4" fill="1" visible="yes" active="yes"/>
<layer number="95" name="Names" color="7" fill="1" visible="yes" active="yes"/>
<layer number="96" name="Values" color="7" fill="1" visible="yes" active="yes"/>
<layer number="97" name="Info" color="7" fill="1" visible="yes" active="yes"/>
<layer number="98" name="Guide" color="6" fill="1" visible="yes" active="yes"/>
<layer number="255" name="Undefined" color="7" fill="1" visible="yes" active="yes"/>
</layers>
<schematic xreflabel="%F%N/%S.%C%R" xrefpart="/%S.%C%R">
<libraries>
<library name="MyElectronic_Lib" urn="urn:adsk.wipprod:fs.file:vf.ByWHATrXQmeulsNMfxdqBA">
<packages>
<package name="DCU8" library_version="4">
<smd name="1" x="-1.3716" y="0.75" dx="1.1684" dy="0.254" layer="1"/>
<smd name="2" x="-1.3716" y="0.25" dx="1.1684" dy="0.254" layer="1"/>
<smd name="3" x="-1.3716" y="-0.25" dx="1.1684" dy="0.254" layer="1"/>
<smd name="4" x="-1.3716" y="-0.75" dx="1.1684" dy="0.254" layer="1"/>
<smd name="5" x="1.3716" y="-0.75" dx="1.1684" dy="0.254" layer="1"/>
<smd name="6" x="1.3716" y="-0.25" dx="1.1684" dy="0.254" layer="1"/>
<smd name="7" x="1.3716" y="0.25" dx="1.1684" dy="0.254" layer="1"/>
<smd name="8" x="1.3716" y="0.75" dx="1.1684" dy="0.254" layer="1"/>
<wire x1="-1.1938" y1="0.623" x2="-1.1938" y2="0.877" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="0.877" x2="-1.6002" y2="0.877" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="0.877" x2="-1.6002" y2="0.623" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="0.623" x2="-1.1938" y2="0.623" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="0.123" x2="-1.1938" y2="0.377" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="0.377" x2="-1.6002" y2="0.377" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="0.377" x2="-1.6002" y2="0.123" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="0.123" x2="-1.1938" y2="0.123" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="-0.377" x2="-1.1938" y2="-0.123" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="-0.123" x2="-1.6002" y2="-0.123" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="-0.123" x2="-1.6002" y2="-0.377" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="-0.377" x2="-1.1938" y2="-0.377" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="-0.877" x2="-1.1938" y2="-0.623" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="-0.623" x2="-1.6002" y2="-0.623" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="-0.623" x2="-1.6002" y2="-0.877" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="-0.877" x2="-1.1938" y2="-0.877" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="-0.623" x2="1.1938" y2="-0.877" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="-0.877" x2="1.6002" y2="-0.877" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="-0.877" x2="1.6002" y2="-0.623" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="-0.623" x2="1.1938" y2="-0.623" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="-0.123" x2="1.1938" y2="-0.377" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="-0.377" x2="1.6002" y2="-0.377" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="-0.377" x2="1.6002" y2="-0.123" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="-0.123" x2="1.1938" y2="-0.123" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="0.377" x2="1.1938" y2="0.123" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="0.123" x2="1.6002" y2="0.123" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="0.123" x2="1.6002" y2="0.377" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="0.377" x2="1.1938" y2="0.377" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="0.877" x2="1.1938" y2="0.623" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="0.623" x2="1.6002" y2="0.623" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="0.623" x2="1.6002" y2="0.877" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="0.877" x2="1.1938" y2="0.877" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="-1.0541" x2="1.1938" y2="-1.0541" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="-1.0541" x2="1.1938" y2="1.0541" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="1.0541" x2="-1.1938" y2="1.0541" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="1.0541" x2="-1.1938" y2="-1.0541" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="1.0541" x2="-0.3048" y2="1.0541" width="0.1524" layer="51" curve="-180"/>
<text x="-2.2019" y="0.877" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-1.1938" y1="0" x2="-1.1938" y2="3.3401" width="0.1524" layer="48"/>
<wire x1="1.1938" y1="0" x2="1.1938" y2="3.3401" width="0.1524" layer="48"/>
<wire x1="-1.1938" y1="2.9591" x2="-2.4638" y2="2.9591" width="0.1524" layer="48"/>
<wire x1="1.1938" y1="2.9591" x2="2.4638" y2="2.9591" width="0.1524" layer="48"/>
<wire x1="-1.1938" y1="2.9591" x2="-1.4478" y2="3.0861" width="0.1524" layer="48"/>
<wire x1="-1.1938" y1="2.9591" x2="-1.4478" y2="2.8321" width="0.1524" layer="48"/>
<wire x1="-1.4478" y1="3.0861" x2="-1.4478" y2="2.8321" width="0.1524" layer="48"/>
<wire x1="1.1938" y1="2.9591" x2="1.4478" y2="3.0861" width="0.1524" layer="48"/>
<wire x1="1.1938" y1="2.9591" x2="1.4478" y2="2.8321" width="0.1524" layer="48"/>
<wire x1="1.4478" y1="3.0861" x2="1.4478" y2="2.8321" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="0" x2="-1.6002" y2="5.2451" width="0.1524" layer="48"/>
<wire x1="1.6002" y1="0" x2="1.6002" y2="5.2451" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="4.8641" x2="-2.8702" y2="4.8641" width="0.1524" layer="48"/>
<wire x1="1.6002" y1="4.8641" x2="2.8702" y2="4.8641" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="4.8641" x2="-1.8542" y2="4.9911" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="4.8641" x2="-1.8542" y2="4.7371" width="0.1524" layer="48"/>
<wire x1="-1.8542" y1="4.9911" x2="-1.8542" y2="4.7371" width="0.1524" layer="48"/>
<wire x1="1.6002" y1="4.8641" x2="1.8542" y2="4.9911" width="0.1524" layer="48"/>
<wire x1="1.6002" y1="4.8641" x2="1.8542" y2="4.7371" width="0.1524" layer="48"/>
<wire x1="1.8542" y1="4.9911" x2="1.8542" y2="4.7371" width="0.1524" layer="48"/>
<wire x1="0" y1="1.0541" x2="4.1148" y2="1.0541" width="0.1524" layer="48"/>
<wire x1="0" y1="-1.0541" x2="4.1148" y2="-1.0541" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="1.0541" x2="3.7338" y2="2.3241" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="-1.0541" x2="3.7338" y2="-2.3241" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="1.0541" x2="3.6068" y2="1.3081" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="1.0541" x2="3.8608" y2="1.3081" width="0.1524" layer="48"/>
<wire x1="3.6068" y1="1.3081" x2="3.8608" y2="1.3081" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="-1.0541" x2="3.6068" y2="-1.3081" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="-1.0541" x2="3.8608" y2="-1.3081" width="0.1524" layer="48"/>
<wire x1="3.6068" y1="-1.3081" x2="3.8608" y2="-1.3081" width="0.1524" layer="48"/>
<wire x1="-1.3716" y1="0.75" x2="-4.2926" y2="0.75" width="0.1524" layer="48"/>
<wire x1="-1.3716" y1="0.25" x2="-4.2926" y2="0.25" width="0.1524" layer="48"/>
<wire x1="-3.9116" y1="0.75" x2="-3.9116" y2="2.02" width="0.1524" layer="48"/>
<wire x1="-3.9116" y1="0.25" x2="-3.9116" y2="-1.02" width="0.1524" layer="48"/>
<wire x1="-3.9116" y1="0.75" x2="-4.0386" y2="1.004" width="0.1524" layer="48"/>
<wire x1="-3.9116" y1="0.75" x2="-3.7846" y2="1.004" width="0.1524" layer="48"/>
<wire x1="-4.0386" y1="1.004" x2="-3.7846" y2="1.004" width="0.1524" layer="48"/>
<wire x1="-3.9116" y1="0.25" x2="-4.0386" y2="-0.004" width="0.1524" layer="48"/>
<wire x1="-3.9116" y1="0.25" x2="-3.7846" y2="-0.004" width="0.1524" layer="48"/>
<wire x1="-4.0386" y1="-0.004" x2="-3.7846" y2="-0.004" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="0" x2="-1.6002" y2="-3.3401" width="0.1524" layer="48"/>
<wire x1="-1.143" y1="0" x2="-1.143" y2="-3.3401" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="-2.9591" x2="-2.8702" y2="-2.9591" width="0.1524" layer="48"/>
<wire x1="-1.143" y1="-2.9591" x2="0.127" y2="-2.9591" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="-2.9591" x2="-1.8542" y2="-2.8321" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="-2.9591" x2="-1.8542" y2="-3.0861" width="0.1524" layer="48"/>
<wire x1="-1.8542" y1="-2.8321" x2="-1.8542" y2="-3.0861" width="0.1524" layer="48"/>
<wire x1="-1.143" y1="-2.9591" x2="-0.889" y2="-2.8321" width="0.1524" layer="48"/>
<wire x1="-1.143" y1="-2.9591" x2="-0.889" y2="-3.0861" width="0.1524" layer="48"/>
<wire x1="-0.889" y1="-2.8321" x2="-0.889" y2="-3.0861" width="0.1524" layer="48"/>
<text x="-15.2035" y="-6.1341" size="1.27" layer="48" ratio="6">Default Padstyle: RX46Y10D0T</text>
<text x="-15.5762" y="-8.0391" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX46Y10D0T</text>
<text x="-14.8136" y="-9.9441" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX60Y90D30P</text>
<text x="-14.8136" y="-11.8491" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX90Y60D30P</text>
<text x="-3.7543" y="3.4671" size="0.635" layer="48" ratio="4">.094in/2.388mm</text>
<text x="-3.178" y="5.3721" size="0.635" layer="48" ratio="4">.126in/3.2mm</text>
<text x="4.2418" y="-0.3175" size="0.635" layer="48" ratio="4">.083in/2.108mm</text>
<text x="-14.8095" y="0.1825" size="0.635" layer="48" ratio="4">1.968504E-02in/.5mm</text>
<text x="-4.8377" y="-4.1021" size="0.635" layer="48" ratio="4">.014in/.356mm</text>
<wire x1="-0.5057" y1="-1.0541" x2="0.5057" y2="-1.0541" width="0.1524" layer="21"/>
<wire x1="0.5057" y1="1.0541" x2="-0.5057" y2="1.0541" width="0.1524" layer="21"/>
<wire x1="0.3048" y1="1.0541" x2="-0.3048" y2="1.0541" width="0.1524" layer="21" curve="-180"/>
<text x="-2.2019" y="0.877" size="1.27" layer="21" ratio="6">*</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
</package>
<package name="DCU8-M" library_version="4">
<smd name="1" x="-1.6764" y="0.75" dx="0.9652" dy="0.254" layer="1"/>
<smd name="2" x="-1.6764" y="0.25" dx="0.9652" dy="0.254" layer="1"/>
<smd name="3" x="-1.6764" y="-0.25" dx="0.9652" dy="0.254" layer="1"/>
<smd name="4" x="-1.6764" y="-0.75" dx="0.9652" dy="0.254" layer="1"/>
<smd name="5" x="1.6764" y="-0.75" dx="0.9652" dy="0.254" layer="1"/>
<smd name="6" x="1.6764" y="-0.25" dx="0.9652" dy="0.254" layer="1"/>
<smd name="7" x="1.6764" y="0.25" dx="0.9652" dy="0.254" layer="1"/>
<smd name="8" x="1.6764" y="0.75" dx="0.9652" dy="0.254" layer="1"/>
<wire x1="-1.1938" y1="0.623" x2="-1.1938" y2="0.877" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="0.877" x2="-1.6002" y2="0.877" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="0.877" x2="-1.6002" y2="0.623" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="0.623" x2="-1.1938" y2="0.623" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="0.123" x2="-1.1938" y2="0.377" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="0.377" x2="-1.6002" y2="0.377" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="0.377" x2="-1.6002" y2="0.123" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="0.123" x2="-1.1938" y2="0.123" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="-0.377" x2="-1.1938" y2="-0.123" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="-0.123" x2="-1.6002" y2="-0.123" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="-0.123" x2="-1.6002" y2="-0.377" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="-0.377" x2="-1.1938" y2="-0.377" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="-0.877" x2="-1.1938" y2="-0.623" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="-0.623" x2="-1.6002" y2="-0.623" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="-0.623" x2="-1.6002" y2="-0.877" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="-0.877" x2="-1.1938" y2="-0.877" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="-0.623" x2="1.1938" y2="-0.877" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="-0.877" x2="1.6002" y2="-0.877" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="-0.877" x2="1.6002" y2="-0.623" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="-0.623" x2="1.1938" y2="-0.623" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="-0.123" x2="1.1938" y2="-0.377" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="-0.377" x2="1.6002" y2="-0.377" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="-0.377" x2="1.6002" y2="-0.123" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="-0.123" x2="1.1938" y2="-0.123" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="0.377" x2="1.1938" y2="0.123" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="0.123" x2="1.6002" y2="0.123" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="0.123" x2="1.6002" y2="0.377" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="0.377" x2="1.1938" y2="0.377" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="0.877" x2="1.1938" y2="0.623" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="0.623" x2="1.6002" y2="0.623" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="0.623" x2="1.6002" y2="0.877" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="0.877" x2="1.1938" y2="0.877" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="-1.0541" x2="1.1938" y2="-1.0541" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="-1.0541" x2="1.1938" y2="1.0541" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="1.0541" x2="-1.1938" y2="1.0541" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="1.0541" x2="-1.1938" y2="-1.0541" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="1.0541" x2="-0.3048" y2="1.0541" width="0.1524" layer="51" curve="-180"/>
<text x="-1.3891" y="-0.2921" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-1.1938" y1="0" x2="-1.1938" y2="3.3401" width="0.1524" layer="48"/>
<wire x1="1.1938" y1="0" x2="1.1938" y2="3.3401" width="0.1524" layer="48"/>
<wire x1="-1.1938" y1="2.9591" x2="-2.4638" y2="2.9591" width="0.1524" layer="48"/>
<wire x1="1.1938" y1="2.9591" x2="2.4638" y2="2.9591" width="0.1524" layer="48"/>
<wire x1="-1.1938" y1="2.9591" x2="-1.4478" y2="3.0861" width="0.1524" layer="48"/>
<wire x1="-1.1938" y1="2.9591" x2="-1.4478" y2="2.8321" width="0.1524" layer="48"/>
<wire x1="-1.4478" y1="3.0861" x2="-1.4478" y2="2.8321" width="0.1524" layer="48"/>
<wire x1="1.1938" y1="2.9591" x2="1.4478" y2="3.0861" width="0.1524" layer="48"/>
<wire x1="1.1938" y1="2.9591" x2="1.4478" y2="2.8321" width="0.1524" layer="48"/>
<wire x1="1.4478" y1="3.0861" x2="1.4478" y2="2.8321" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="0" x2="-1.6002" y2="5.2451" width="0.1524" layer="48"/>
<wire x1="1.6002" y1="0" x2="1.6002" y2="5.2451" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="4.8641" x2="-2.8702" y2="4.8641" width="0.1524" layer="48"/>
<wire x1="1.6002" y1="4.8641" x2="2.8702" y2="4.8641" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="4.8641" x2="-1.8542" y2="4.9911" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="4.8641" x2="-1.8542" y2="4.7371" width="0.1524" layer="48"/>
<wire x1="-1.8542" y1="4.9911" x2="-1.8542" y2="4.7371" width="0.1524" layer="48"/>
<wire x1="1.6002" y1="4.8641" x2="1.8542" y2="4.9911" width="0.1524" layer="48"/>
<wire x1="1.6002" y1="4.8641" x2="1.8542" y2="4.7371" width="0.1524" layer="48"/>
<wire x1="1.8542" y1="4.9911" x2="1.8542" y2="4.7371" width="0.1524" layer="48"/>
<wire x1="0" y1="1.0541" x2="4.1148" y2="1.0541" width="0.1524" layer="48"/>
<wire x1="0" y1="-1.0541" x2="4.1148" y2="-1.0541" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="1.0541" x2="3.7338" y2="2.3241" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="-1.0541" x2="3.7338" y2="-2.3241" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="1.0541" x2="3.6068" y2="1.3081" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="1.0541" x2="3.8608" y2="1.3081" width="0.1524" layer="48"/>
<wire x1="3.6068" y1="1.3081" x2="3.8608" y2="1.3081" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="-1.0541" x2="3.6068" y2="-1.3081" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="-1.0541" x2="3.8608" y2="-1.3081" width="0.1524" layer="48"/>
<wire x1="3.6068" y1="-1.3081" x2="3.8608" y2="-1.3081" width="0.1524" layer="48"/>
<wire x1="-1.6764" y1="0.75" x2="-4.5974" y2="0.75" width="0.1524" layer="48"/>
<wire x1="-1.6764" y1="0.25" x2="-4.5974" y2="0.25" width="0.1524" layer="48"/>
<wire x1="-4.2164" y1="0.75" x2="-4.2164" y2="2.02" width="0.1524" layer="48"/>
<wire x1="-4.2164" y1="0.25" x2="-4.2164" y2="-1.02" width="0.1524" layer="48"/>
<wire x1="-4.2164" y1="0.75" x2="-4.3434" y2="1.004" width="0.1524" layer="48"/>
<wire x1="-4.2164" y1="0.75" x2="-4.0894" y2="1.004" width="0.1524" layer="48"/>
<wire x1="-4.3434" y1="1.004" x2="-4.0894" y2="1.004" width="0.1524" layer="48"/>
<wire x1="-4.2164" y1="0.25" x2="-4.3434" y2="-0.004" width="0.1524" layer="48"/>
<wire x1="-4.2164" y1="0.25" x2="-4.0894" y2="-0.004" width="0.1524" layer="48"/>
<wire x1="-4.3434" y1="-0.004" x2="-4.0894" y2="-0.004" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="0" x2="-1.6002" y2="-3.3401" width="0.1524" layer="48"/>
<wire x1="-1.2446" y1="0" x2="-1.2446" y2="-3.3401" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="-2.9591" x2="-2.8702" y2="-2.9591" width="0.1524" layer="48"/>
<wire x1="-1.2446" y1="-2.9591" x2="0.0254" y2="-2.9591" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="-2.9591" x2="-1.8542" y2="-2.8321" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="-2.9591" x2="-1.8542" y2="-3.0861" width="0.1524" layer="48"/>
<wire x1="-1.8542" y1="-2.8321" x2="-1.8542" y2="-3.0861" width="0.1524" layer="48"/>
<wire x1="-1.2446" y1="-2.9591" x2="-0.9906" y2="-2.8321" width="0.1524" layer="48"/>
<wire x1="-1.2446" y1="-2.9591" x2="-0.9906" y2="-3.0861" width="0.1524" layer="48"/>
<wire x1="-0.9906" y1="-2.8321" x2="-0.9906" y2="-3.0861" width="0.1524" layer="48"/>
<text x="-15.2035" y="-6.1341" size="1.27" layer="48" ratio="6">Default Padstyle: RX38Y10D0T</text>
<text x="-15.5762" y="-7.6581" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX38Y10D0T</text>
<text x="-14.8136" y="-12.2301" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX60Y90D30P</text>
<text x="-14.8136" y="-13.7541" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX90Y60D30P</text>
<text x="-4.0424" y="3.4671" size="0.635" layer="48" ratio="4">0.094in/2.388mm</text>
<text x="-3.4661" y="5.3721" size="0.635" layer="48" ratio="4">0.126in/3.2mm</text>
<text x="4.2418" y="-0.3175" size="0.635" layer="48" ratio="4">0.083in/2.108mm</text>
<text x="-11.0804" y="0.1825" size="0.635" layer="48" ratio="4">0.02in/0.5mm</text>
<text x="-5.4648" y="-4.1021" size="0.635" layer="48" ratio="4">0.014in/0.356mm</text>
<wire x1="-1.0587" y1="-1.1811" x2="1.0587" y2="-1.1811" width="0.1524" layer="21"/>
<wire x1="1.0587" y1="1.1811" x2="-1.0587" y2="1.1811" width="0.1524" layer="21"/>
<text x="-2.5067" y="0.877" size="1.27" layer="21" ratio="6">*</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
</package>
<package name="DCU8-L" library_version="4">
<smd name="1" x="-1.4732" y="0.75" dx="0.5588" dy="0.2032" layer="1"/>
<smd name="2" x="-1.4732" y="0.25" dx="0.5588" dy="0.2032" layer="1"/>
<smd name="3" x="-1.4732" y="-0.25" dx="0.5588" dy="0.2032" layer="1"/>
<smd name="4" x="-1.4732" y="-0.75" dx="0.5588" dy="0.2032" layer="1"/>
<smd name="5" x="1.4732" y="-0.75" dx="0.5588" dy="0.2032" layer="1"/>
<smd name="6" x="1.4732" y="-0.25" dx="0.5588" dy="0.2032" layer="1"/>
<smd name="7" x="1.4732" y="0.25" dx="0.5588" dy="0.2032" layer="1"/>
<smd name="8" x="1.4732" y="0.75" dx="0.5588" dy="0.2032" layer="1"/>
<wire x1="-1.1938" y1="0.623" x2="-1.1938" y2="0.877" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="0.877" x2="-1.6002" y2="0.877" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="0.877" x2="-1.6002" y2="0.623" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="0.623" x2="-1.1938" y2="0.623" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="0.123" x2="-1.1938" y2="0.377" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="0.377" x2="-1.6002" y2="0.377" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="0.377" x2="-1.6002" y2="0.123" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="0.123" x2="-1.1938" y2="0.123" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="-0.377" x2="-1.1938" y2="-0.123" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="-0.123" x2="-1.6002" y2="-0.123" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="-0.123" x2="-1.6002" y2="-0.377" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="-0.377" x2="-1.1938" y2="-0.377" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="-0.877" x2="-1.1938" y2="-0.623" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="-0.623" x2="-1.6002" y2="-0.623" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="-0.623" x2="-1.6002" y2="-0.877" width="0.1524" layer="51"/>
<wire x1="-1.6002" y1="-0.877" x2="-1.1938" y2="-0.877" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="-0.623" x2="1.1938" y2="-0.877" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="-0.877" x2="1.6002" y2="-0.877" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="-0.877" x2="1.6002" y2="-0.623" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="-0.623" x2="1.1938" y2="-0.623" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="-0.123" x2="1.1938" y2="-0.377" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="-0.377" x2="1.6002" y2="-0.377" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="-0.377" x2="1.6002" y2="-0.123" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="-0.123" x2="1.1938" y2="-0.123" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="0.377" x2="1.1938" y2="0.123" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="0.123" x2="1.6002" y2="0.123" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="0.123" x2="1.6002" y2="0.377" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="0.377" x2="1.1938" y2="0.377" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="0.877" x2="1.1938" y2="0.623" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="0.623" x2="1.6002" y2="0.623" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="0.623" x2="1.6002" y2="0.877" width="0.1524" layer="51"/>
<wire x1="1.6002" y1="0.877" x2="1.1938" y2="0.877" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="-1.0541" x2="1.1938" y2="-1.0541" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="-1.0541" x2="1.1938" y2="1.0541" width="0.1524" layer="51"/>
<wire x1="1.1938" y1="1.0541" x2="-1.1938" y2="1.0541" width="0.1524" layer="51"/>
<wire x1="-1.1938" y1="1.0541" x2="-1.1938" y2="-1.0541" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="1.0541" x2="-0.3048" y2="1.0541" width="0.1524" layer="51" curve="-180"/>
<text x="-1.3891" y="-0.2921" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-1.1938" y1="0" x2="-1.1938" y2="3.3401" width="0.1524" layer="48"/>
<wire x1="1.1938" y1="0" x2="1.1938" y2="3.3401" width="0.1524" layer="48"/>
<wire x1="-1.1938" y1="2.9591" x2="-2.4638" y2="2.9591" width="0.1524" layer="48"/>
<wire x1="1.1938" y1="2.9591" x2="2.4638" y2="2.9591" width="0.1524" layer="48"/>
<wire x1="-1.1938" y1="2.9591" x2="-1.4478" y2="3.0861" width="0.1524" layer="48"/>
<wire x1="-1.1938" y1="2.9591" x2="-1.4478" y2="2.8321" width="0.1524" layer="48"/>
<wire x1="-1.4478" y1="3.0861" x2="-1.4478" y2="2.8321" width="0.1524" layer="48"/>
<wire x1="1.1938" y1="2.9591" x2="1.4478" y2="3.0861" width="0.1524" layer="48"/>
<wire x1="1.1938" y1="2.9591" x2="1.4478" y2="2.8321" width="0.1524" layer="48"/>
<wire x1="1.4478" y1="3.0861" x2="1.4478" y2="2.8321" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="0" x2="-1.6002" y2="5.2451" width="0.1524" layer="48"/>
<wire x1="1.6002" y1="0" x2="1.6002" y2="5.2451" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="4.8641" x2="-2.8702" y2="4.8641" width="0.1524" layer="48"/>
<wire x1="1.6002" y1="4.8641" x2="2.8702" y2="4.8641" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="4.8641" x2="-1.8542" y2="4.9911" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="4.8641" x2="-1.8542" y2="4.7371" width="0.1524" layer="48"/>
<wire x1="-1.8542" y1="4.9911" x2="-1.8542" y2="4.7371" width="0.1524" layer="48"/>
<wire x1="1.6002" y1="4.8641" x2="1.8542" y2="4.9911" width="0.1524" layer="48"/>
<wire x1="1.6002" y1="4.8641" x2="1.8542" y2="4.7371" width="0.1524" layer="48"/>
<wire x1="1.8542" y1="4.9911" x2="1.8542" y2="4.7371" width="0.1524" layer="48"/>
<wire x1="0" y1="1.0541" x2="4.1148" y2="1.0541" width="0.1524" layer="48"/>
<wire x1="0" y1="-1.0541" x2="4.1148" y2="-1.0541" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="1.0541" x2="3.7338" y2="2.3241" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="-1.0541" x2="3.7338" y2="-2.3241" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="1.0541" x2="3.6068" y2="1.3081" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="1.0541" x2="3.8608" y2="1.3081" width="0.1524" layer="48"/>
<wire x1="3.6068" y1="1.3081" x2="3.8608" y2="1.3081" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="-1.0541" x2="3.6068" y2="-1.3081" width="0.1524" layer="48"/>
<wire x1="3.7338" y1="-1.0541" x2="3.8608" y2="-1.3081" width="0.1524" layer="48"/>
<wire x1="3.6068" y1="-1.3081" x2="3.8608" y2="-1.3081" width="0.1524" layer="48"/>
<wire x1="-1.4732" y1="0.75" x2="-4.3942" y2="0.75" width="0.1524" layer="48"/>
<wire x1="-1.4732" y1="0.25" x2="-4.3942" y2="0.25" width="0.1524" layer="48"/>
<wire x1="-4.0132" y1="0.75" x2="-4.0132" y2="2.02" width="0.1524" layer="48"/>
<wire x1="-4.0132" y1="0.25" x2="-4.0132" y2="-1.02" width="0.1524" layer="48"/>
<wire x1="-4.0132" y1="0.75" x2="-4.1402" y2="1.004" width="0.1524" layer="48"/>
<wire x1="-4.0132" y1="0.75" x2="-3.8862" y2="1.004" width="0.1524" layer="48"/>
<wire x1="-4.1402" y1="1.004" x2="-3.8862" y2="1.004" width="0.1524" layer="48"/>
<wire x1="-4.0132" y1="0.25" x2="-4.1402" y2="-0.004" width="0.1524" layer="48"/>
<wire x1="-4.0132" y1="0.25" x2="-3.8862" y2="-0.004" width="0.1524" layer="48"/>
<wire x1="-4.1402" y1="-0.004" x2="-3.8862" y2="-0.004" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="0" x2="-1.6002" y2="-3.3401" width="0.1524" layer="48"/>
<wire x1="-1.2446" y1="0" x2="-1.2446" y2="-3.3401" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="-2.9591" x2="-2.8702" y2="-2.9591" width="0.1524" layer="48"/>
<wire x1="-1.2446" y1="-2.9591" x2="0.0254" y2="-2.9591" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="-2.9591" x2="-1.8542" y2="-2.8321" width="0.1524" layer="48"/>
<wire x1="-1.6002" y1="-2.9591" x2="-1.8542" y2="-3.0861" width="0.1524" layer="48"/>
<wire x1="-1.8542" y1="-2.8321" x2="-1.8542" y2="-3.0861" width="0.1524" layer="48"/>
<wire x1="-1.2446" y1="-2.9591" x2="-0.9906" y2="-2.8321" width="0.1524" layer="48"/>
<wire x1="-1.2446" y1="-2.9591" x2="-0.9906" y2="-3.0861" width="0.1524" layer="48"/>
<wire x1="-0.9906" y1="-2.8321" x2="-0.9906" y2="-3.0861" width="0.1524" layer="48"/>
<text x="-14.6272" y="-6.1341" size="1.27" layer="48" ratio="6">Default Padstyle: RX22Y8D0T</text>
<text x="-15" y="-7.6581" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX22Y8D0T</text>
<text x="-14.8136" y="-12.2301" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX60Y90D30P</text>
<text x="-14.8136" y="-13.7541" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX90Y60D30P</text>
<text x="-4.0424" y="3.4671" size="0.635" layer="48" ratio="4">0.094in/2.388mm</text>
<text x="-3.4661" y="5.3721" size="0.635" layer="48" ratio="4">0.126in/3.2mm</text>
<text x="4.2418" y="-0.3175" size="0.635" layer="48" ratio="4">0.083in/2.108mm</text>
<text x="-10.8772" y="0.1825" size="0.635" layer="48" ratio="4">0.02in/0.5mm</text>
<text x="-5.4648" y="-4.1021" size="0.635" layer="48" ratio="4">0.014in/0.356mm</text>
<wire x1="-1.1475" y1="-1.1811" x2="1.1475" y2="-1.1811" width="0.1524" layer="21"/>
<wire x1="1.1475" y1="1.1811" x2="-1.1475" y2="1.1811" width="0.1524" layer="21"/>
<text x="-2.3035" y="0.8262" size="1.27" layer="21" ratio="6">*</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
</package>
<package name="D0008A-IPC_A" library_version="5">
<smd name="1" x="-2.4136" y="1.905" dx="2.4692" dy="0.6221" layer="1"/>
<smd name="2" x="-2.4136" y="0.635" dx="2.4692" dy="0.6221" layer="1"/>
<smd name="3" x="-2.4136" y="-0.635" dx="2.4692" dy="0.6221" layer="1"/>
<smd name="4" x="-2.4136" y="-1.905" dx="2.4692" dy="0.6221" layer="1"/>
<smd name="5" x="2.4136" y="-1.905" dx="2.4692" dy="0.6221" layer="1"/>
<smd name="6" x="2.4136" y="-0.635" dx="2.4692" dy="0.6221" layer="1"/>
<smd name="7" x="2.4136" y="0.635" dx="2.4692" dy="0.6221" layer="1"/>
<smd name="8" x="2.4136" y="1.905" dx="2.4692" dy="0.6221" layer="1"/>
<wire x1="-0.679" y1="-2.4525" x2="-0.679" y2="2.4525" width="0.1524" layer="21"/>
<wire x1="-0.679" y1="-2.4525" x2="0.679" y2="-2.4525" width="0.1524" layer="21"/>
<wire x1="0.679" y1="-2.4525" x2="0.679" y2="2.4525" width="0.1524" layer="21"/>
<wire x1="-0.679" y1="2.4525" x2="0.679" y2="2.4525" width="0.1524" layer="21"/>
<wire x1="-4.0732" y1="1.905" x2="-4.3232" y2="1.905" width="0.25" layer="21" curve="-180"/>
<wire x1="-4.3232" y1="1.905" x2="-4.0732" y2="1.905" width="0.25" layer="21" curve="-180"/>
<text x="-4.191" y="3.5814" size="1.27" layer="21" ratio="6">Designator180</text>
<wire x1="-1.9475" y1="-2.4525" x2="-1.9475" y2="2.4525" width="0.1524" layer="51"/>
<wire x1="-1.9475" y1="-2.4525" x2="1.9475" y2="-2.4525" width="0.1524" layer="51"/>
<wire x1="1.9475" y1="-2.4525" x2="1.9475" y2="2.4525" width="0.1524" layer="51"/>
<wire x1="-1.9475" y1="2.4525" x2="1.9475" y2="2.4525" width="0.1524" layer="51"/>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
</package>
<package name="D0008A-IPC_B" library_version="5">
<smd name="1" x="-2.3636" y="1.905" dx="2.1692" dy="0.5821" layer="1"/>
<smd name="2" x="-2.3636" y="0.635" dx="2.1692" dy="0.5821" layer="1"/>
<smd name="3" x="-2.3636" y="-0.635" dx="2.1692" dy="0.5821" layer="1"/>
<smd name="4" x="-2.3636" y="-1.905" dx="2.1692" dy="0.5821" layer="1"/>
<smd name="5" x="2.3636" y="-1.905" dx="2.1692" dy="0.5821" layer="1"/>
<smd name="6" x="2.3636" y="-0.635" dx="2.1692" dy="0.5821" layer="1"/>
<smd name="7" x="2.3636" y="0.635" dx="2.1692" dy="0.5821" layer="1"/>
<smd name="8" x="2.3636" y="1.905" dx="2.1692" dy="0.5821" layer="1"/>
<wire x1="-0.779" y1="-2.4525" x2="-0.779" y2="2.4525" width="0.1524" layer="21"/>
<wire x1="-0.779" y1="-2.4525" x2="0.779" y2="-2.4525" width="0.1524" layer="21"/>
<wire x1="0.779" y1="-2.4525" x2="0.779" y2="2.4525" width="0.1524" layer="21"/>
<wire x1="-0.779" y1="2.4525" x2="0.779" y2="2.4525" width="0.1524" layer="21"/>
<wire x1="-3.8732" y1="1.905" x2="-4.1232" y2="1.905" width="0.25" layer="21" curve="-180"/>
<wire x1="-4.1232" y1="1.905" x2="-3.8732" y2="1.905" width="0.25" layer="21" curve="-180"/>
<text x="-3.9878" y="3.3274" size="1.27" layer="21" ratio="6">Designator179</text>
<wire x1="-1.9475" y1="-2.4525" x2="-1.9475" y2="2.4525" width="0.1524" layer="51"/>
<wire x1="-1.9475" y1="-2.4525" x2="1.9475" y2="-2.4525" width="0.1524" layer="51"/>
<wire x1="1.9475" y1="-2.4525" x2="1.9475" y2="2.4525" width="0.1524" layer="51"/>
<wire x1="-1.9475" y1="2.4525" x2="1.9475" y2="2.4525" width="0.1524" layer="51"/>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
</package>
<package name="D0008A-IPC_C" library_version="5">
<smd name="1" x="-2.3136" y="1.905" dx="1.8692" dy="0.5421" layer="1"/>
<smd name="2" x="-2.3136" y="0.635" dx="1.8692" dy="0.5421" layer="1"/>
<smd name="3" x="-2.3136" y="-0.635" dx="1.8692" dy="0.5421" layer="1"/>
<smd name="4" x="-2.3136" y="-1.905" dx="1.8692" dy="0.5421" layer="1"/>
<smd name="5" x="2.3136" y="-1.905" dx="1.8692" dy="0.5421" layer="1"/>
<smd name="6" x="2.3136" y="-0.635" dx="1.8692" dy="0.5421" layer="1"/>
<smd name="7" x="2.3136" y="0.635" dx="1.8692" dy="0.5421" layer="1"/>
<smd name="8" x="2.3136" y="1.905" dx="1.8692" dy="0.5421" layer="1"/>
<wire x1="-0.879" y1="-2.4525" x2="-0.879" y2="2.4525" width="0.1524" layer="21"/>
<wire x1="-0.879" y1="-2.4525" x2="0.879" y2="-2.4525" width="0.1524" layer="21"/>
<wire x1="0.879" y1="-2.4525" x2="0.879" y2="2.4525" width="0.1524" layer="21"/>
<wire x1="-0.879" y1="2.4525" x2="0.879" y2="2.4525" width="0.1524" layer="21"/>
<wire x1="-3.6732" y1="1.905" x2="-3.9232" y2="1.905" width="0.25" layer="21" curve="-180"/>
<wire x1="-3.9232" y1="1.905" x2="-3.6732" y2="1.905" width="0.25" layer="21" curve="-180"/>
<text x="-3.7846" y="3.175" size="1.27" layer="21" ratio="6">Designator178</text>
<wire x1="-1.9475" y1="-2.4525" x2="-1.9475" y2="2.4525" width="0.1524" layer="51"/>
<wire x1="-1.9475" y1="-2.4525" x2="1.9475" y2="-2.4525" width="0.1524" layer="51"/>
<wire x1="1.9475" y1="-2.4525" x2="1.9475" y2="2.4525" width="0.1524" layer="51"/>
<wire x1="-1.9475" y1="2.4525" x2="1.9475" y2="2.4525" width="0.1524" layer="51"/>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
</package>
<package name="D0008A-MFG" library_version="5">
<smd name="1" x="-2.7" y="1.905" dx="1.55" dy="0.6" layer="1"/>
<smd name="2" x="-2.7" y="0.635" dx="1.55" dy="0.6" layer="1"/>
<smd name="3" x="-2.7" y="-0.635" dx="1.55" dy="0.6" layer="1"/>
<smd name="4" x="-2.7" y="-1.905" dx="1.55" dy="0.6" layer="1"/>
<smd name="5" x="2.7" y="-1.905" dx="1.55" dy="0.6" layer="1"/>
<smd name="6" x="2.7" y="-0.635" dx="1.55" dy="0.6" layer="1"/>
<smd name="7" x="2.7" y="0.635" dx="1.55" dy="0.6" layer="1"/>
<smd name="8" x="2.7" y="1.905" dx="1.55" dy="0.6" layer="1"/>
<wire x1="-1.5" y1="2.5" x2="1.5" y2="2.5" width="0.1524" layer="21"/>
<wire x1="1.5" y1="-2.5" x2="1.5" y2="2.5" width="0.1524" layer="21"/>
<wire x1="-1.5" y1="-2.5" x2="1.5" y2="-2.5" width="0.1524" layer="21"/>
<wire x1="-1.5" y1="-2.5" x2="-1.5" y2="2.5" width="0.1524" layer="21"/>
<wire x1="-3.9" y1="1.905" x2="-4.15" y2="1.905" width="0.25" layer="21" curve="-180"/>
<wire x1="-4.15" y1="1.905" x2="-3.9" y2="1.905" width="0.25" layer="21" curve="-180"/>
<wire x1="-0.475" y1="1.725" x2="-0.975" y2="1.725" width="0.5" layer="21" curve="-180"/>
<wire x1="-0.975" y1="1.725" x2="-0.475" y2="1.725" width="0.5" layer="21" curve="-180"/>
<text x="-4.0132" y="3.3782" size="1.27" layer="21" ratio="6">Designator177</text>
<wire x1="-1.99" y1="2.5" x2="1.99" y2="2.5" width="0.1524" layer="51"/>
<wire x1="1.99" y1="-2.5" x2="1.99" y2="2.5" width="0.1524" layer="51"/>
<wire x1="-1.99" y1="-2.5" x2="1.99" y2="-2.5" width="0.1524" layer="51"/>
<wire x1="-1.99" y1="-2.5" x2="-1.99" y2="2.5" width="0.1524" layer="51"/>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
</package>
<package name="SSOP_T45DCTR_TEX" library_version="7">
<smd name="1" x="-1.9621" y="0.975" dx="1.0287" dy="0.3556" layer="1"/>
<smd name="2" x="-1.9621" y="0.325" dx="1.0287" dy="0.3556" layer="1"/>
<smd name="3" x="-1.9621" y="-0.325" dx="1.0287" dy="0.3556" layer="1"/>
<smd name="4" x="-1.9621" y="-0.975" dx="1.0287" dy="0.3556" layer="1"/>
<smd name="5" x="1.9621" y="-0.975" dx="1.0287" dy="0.3556" layer="1"/>
<smd name="6" x="1.9621" y="-0.325" dx="1.0287" dy="0.3556" layer="1"/>
<smd name="7" x="1.9621" y="0.325" dx="1.0287" dy="0.3556" layer="1"/>
<smd name="8" x="1.9621" y="0.975" dx="1.0287" dy="0.3556" layer="1"/>
<wire x1="-1.4478" y1="0.8226" x2="-1.4478" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="1.1274" x2="-2.1209" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="1.1274" x2="-2.1209" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="0.8226" x2="-1.4478" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="0.1726" x2="-1.4478" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="0.4774" x2="-2.1209" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="0.4774" x2="-2.1209" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="0.1726" x2="-1.4478" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="-0.4774" x2="-1.4478" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="-0.1726" x2="-2.1209" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="-0.1726" x2="-2.1209" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="-0.4774" x2="-1.4478" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="-1.1274" x2="-1.4478" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="-0.8226" x2="-2.1209" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="-0.8226" x2="-2.1209" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="-1.1274" x2="-1.4478" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="-0.8226" x2="1.4478" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="-1.1274" x2="2.1209" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="-1.1274" x2="2.1209" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="-0.8226" x2="1.4478" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="-0.1726" x2="1.4478" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="-0.4774" x2="2.1209" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="-0.4774" x2="2.1209" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="-0.1726" x2="1.4478" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="0.4774" x2="1.4478" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="0.1726" x2="2.1209" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="0.1726" x2="2.1209" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="0.4774" x2="1.4478" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="1.1274" x2="1.4478" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="0.8226" x2="2.1209" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="0.8226" x2="2.1209" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="1.1274" x2="1.4478" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="-1.5748" x2="1.4478" y2="-1.5748" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="-1.5748" x2="1.4478" y2="1.5748" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="1.5748" x2="-1.4478" y2="1.5748" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="1.5748" x2="-1.4478" y2="-1.5748" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="1.5748" x2="-0.3048" y2="1.5748" width="0.1524" layer="51" curve="-180"/>
<text x="-1.6431" y="0.2286" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-1.4478" y1="0" x2="-1.4478" y2="3.8608" width="0.1524" layer="48"/>
<wire x1="1.4478" y1="0" x2="1.4478" y2="3.8608" width="0.1524" layer="48"/>
<wire x1="-1.4478" y1="3.4798" x2="-2.7178" y2="3.4798" width="0.1524" layer="48"/>
<wire x1="1.4478" y1="3.4798" x2="2.7178" y2="3.4798" width="0.1524" layer="48"/>
<wire x1="-1.4478" y1="3.4798" x2="-1.7018" y2="3.6068" width="0.1524" layer="48"/>
<wire x1="-1.4478" y1="3.4798" x2="-1.7018" y2="3.3528" width="0.1524" layer="48"/>
<wire x1="-1.7018" y1="3.6068" x2="-1.7018" y2="3.3528" width="0.1524" layer="48"/>
<wire x1="1.4478" y1="3.4798" x2="1.7018" y2="3.6068" width="0.1524" layer="48"/>
<wire x1="1.4478" y1="3.4798" x2="1.7018" y2="3.3528" width="0.1524" layer="48"/>
<wire x1="1.7018" y1="3.6068" x2="1.7018" y2="3.3528" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="0" x2="-2.1209" y2="5.7658" width="0.1524" layer="48"/>
<wire x1="2.1209" y1="0" x2="2.1209" y2="5.7658" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="5.3848" x2="2.1209" y2="5.3848" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="5.3848" x2="-1.8669" y2="5.5118" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="5.3848" x2="-1.8669" y2="5.2578" width="0.1524" layer="48"/>
<wire x1="-1.8669" y1="5.5118" x2="-1.8669" y2="5.2578" width="0.1524" layer="48"/>
<wire x1="2.1209" y1="5.3848" x2="1.8669" y2="5.5118" width="0.1524" layer="48"/>
<wire x1="2.1209" y1="5.3848" x2="1.8669" y2="5.2578" width="0.1524" layer="48"/>
<wire x1="1.8669" y1="5.5118" x2="1.8669" y2="5.2578" width="0.1524" layer="48"/>
<wire x1="0" y1="1.5748" x2="4.3688" y2="1.5748" width="0.1524" layer="48"/>
<wire x1="0" y1="-1.5748" x2="4.3688" y2="-1.5748" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="1.5748" x2="3.9878" y2="2.8448" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="-1.5748" x2="3.9878" y2="-2.8448" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="1.5748" x2="3.8608" y2="1.8288" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="1.5748" x2="4.1148" y2="1.8288" width="0.1524" layer="48"/>
<wire x1="3.8608" y1="1.8288" x2="4.1148" y2="1.8288" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="-1.5748" x2="3.8608" y2="-1.8288" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="-1.5748" x2="4.1148" y2="-1.8288" width="0.1524" layer="48"/>
<wire x1="3.8608" y1="-1.8288" x2="4.1148" y2="-1.8288" width="0.1524" layer="48"/>
<wire x1="-1.9621" y1="0.975" x2="-4.8831" y2="0.975" width="0.1524" layer="48"/>
<wire x1="-1.9621" y1="0.325" x2="-4.8831" y2="0.325" width="0.1524" layer="48"/>
<wire x1="-4.5021" y1="0.975" x2="-4.5021" y2="2.245" width="0.1524" layer="48"/>
<wire x1="-4.5021" y1="0.325" x2="-4.5021" y2="-0.945" width="0.1524" layer="48"/>
<wire x1="-4.5021" y1="0.975" x2="-4.6291" y2="1.229" width="0.1524" layer="48"/>
<wire x1="-4.5021" y1="0.975" x2="-4.3751" y2="1.229" width="0.1524" layer="48"/>
<wire x1="-4.6291" y1="1.229" x2="-4.3751" y2="1.229" width="0.1524" layer="48"/>
<wire x1="-4.5021" y1="0.325" x2="-4.6291" y2="0.071" width="0.1524" layer="48"/>
<wire x1="-4.5021" y1="0.325" x2="-4.3751" y2="0.071" width="0.1524" layer="48"/>
<wire x1="-4.6291" y1="0.071" x2="-4.3751" y2="0.071" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="0" x2="-2.1209" y2="-3.8608" width="0.1524" layer="48"/>
<wire x1="-1.5113" y1="0" x2="-1.5113" y2="-3.8608" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="-3.4798" x2="-3.3909" y2="-3.4798" width="0.1524" layer="48"/>
<wire x1="-1.5113" y1="-3.4798" x2="-0.2413" y2="-3.4798" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="-3.4798" x2="-2.3749" y2="-3.3528" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="-3.4798" x2="-2.3749" y2="-3.6068" width="0.1524" layer="48"/>
<wire x1="-2.3749" y1="-3.3528" x2="-2.3749" y2="-3.6068" width="0.1524" layer="48"/>
<wire x1="-1.5113" y1="-3.4798" x2="-1.2573" y2="-3.3528" width="0.1524" layer="48"/>
<wire x1="-1.5113" y1="-3.4798" x2="-1.2573" y2="-3.6068" width="0.1524" layer="48"/>
<wire x1="-1.2573" y1="-3.3528" x2="-1.2573" y2="-3.6068" width="0.1524" layer="48"/>
<text x="-16.356" y="-6.6548" size="1.27" layer="48" ratio="6">Default Padstyle: RX40p5Y14D0T</text>
<text x="-16.7288" y="-8.1788" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX40p5Y14D0T</text>
<text x="-14.8136" y="-12.7508" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX60Y90D30P</text>
<text x="-14.8136" y="-14.2748" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX90Y60D30P</text>
<text x="-4.0424" y="3.9878" size="0.635" layer="48" ratio="4">0.114in/2.896mm</text>
<text x="-4.0424" y="5.8928" size="0.635" layer="48" ratio="4">0.167in/4.242mm</text>
<text x="4.4958" y="-0.3175" size="0.635" layer="48" ratio="4">0.124in/3.15mm</text>
<text x="-12.5187" y="0.3325" size="0.635" layer="48" ratio="4">0.026in/0.65mm</text>
<text x="-5.5704" y="-4.6228" size="0.635" layer="48" ratio="4">0.024in/0.61mm</text>
<wire x1="-1.5748" y1="-1.7018" x2="1.5748" y2="-1.7018" width="0.1524" layer="21"/>
<wire x1="1.5748" y1="-1.7018" x2="1.5748" y2="-1.4855" width="0.1524" layer="21"/>
<wire x1="1.5748" y1="1.7018" x2="-1.5748" y2="1.7018" width="0.1524" layer="21"/>
<wire x1="-1.5748" y1="1.7018" x2="-1.5748" y2="1.4855" width="0.1524" layer="21"/>
<wire x1="-1.5748" y1="-1.4855" x2="-1.5748" y2="-1.7018" width="0.1524" layer="21"/>
<wire x1="1.5748" y1="1.4855" x2="1.5748" y2="1.7018" width="0.1524" layer="21"/>
<text x="-2.7924" y="1.2036" size="1.27" layer="21" ratio="6">*</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
</package>
<package name="SSOP_T45DCTR_TEX-M" library_version="7">
<smd name="1" x="-2.0637" y="0.975" dx="1.2319" dy="0.3556" layer="1"/>
<smd name="2" x="-2.0637" y="0.325" dx="1.2319" dy="0.3556" layer="1"/>
<smd name="3" x="-2.0637" y="-0.325" dx="1.2319" dy="0.3556" layer="1"/>
<smd name="4" x="-2.0637" y="-0.975" dx="1.2319" dy="0.3556" layer="1"/>
<smd name="5" x="2.0637" y="-0.975" dx="1.2319" dy="0.3556" layer="1"/>
<smd name="6" x="2.0637" y="-0.325" dx="1.2319" dy="0.3556" layer="1"/>
<smd name="7" x="2.0637" y="0.325" dx="1.2319" dy="0.3556" layer="1"/>
<smd name="8" x="2.0637" y="0.975" dx="1.2319" dy="0.3556" layer="1"/>
<wire x1="-1.4478" y1="0.8226" x2="-1.4478" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="1.1274" x2="-2.1209" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="1.1274" x2="-2.1209" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="0.8226" x2="-1.4478" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="0.1726" x2="-1.4478" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="0.4774" x2="-2.1209" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="0.4774" x2="-2.1209" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="0.1726" x2="-1.4478" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="-0.4774" x2="-1.4478" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="-0.1726" x2="-2.1209" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="-0.1726" x2="-2.1209" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="-0.4774" x2="-1.4478" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="-1.1274" x2="-1.4478" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="-0.8226" x2="-2.1209" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="-0.8226" x2="-2.1209" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="-1.1274" x2="-1.4478" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="-0.8226" x2="1.4478" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="-1.1274" x2="2.1209" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="-1.1274" x2="2.1209" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="-0.8226" x2="1.4478" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="-0.1726" x2="1.4478" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="-0.4774" x2="2.1209" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="-0.4774" x2="2.1209" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="-0.1726" x2="1.4478" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="0.4774" x2="1.4478" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="0.1726" x2="2.1209" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="0.1726" x2="2.1209" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="0.4774" x2="1.4478" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="1.1274" x2="1.4478" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="0.8226" x2="2.1209" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="0.8226" x2="2.1209" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="1.1274" x2="1.4478" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="-1.5748" x2="1.4478" y2="-1.5748" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="-1.5748" x2="1.4478" y2="1.5748" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="1.5748" x2="-1.4478" y2="1.5748" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="1.5748" x2="-1.4478" y2="-1.5748" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="1.5748" x2="-0.3048" y2="1.5748" width="0.1524" layer="51" curve="-180"/>
<text x="-1.6431" y="0.2286" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-1.4478" y1="0" x2="-1.4478" y2="3.8608" width="0.1524" layer="48"/>
<wire x1="1.4478" y1="0" x2="1.4478" y2="3.8608" width="0.1524" layer="48"/>
<wire x1="-1.4478" y1="3.4798" x2="-2.7178" y2="3.4798" width="0.1524" layer="48"/>
<wire x1="1.4478" y1="3.4798" x2="2.7178" y2="3.4798" width="0.1524" layer="48"/>
<wire x1="-1.4478" y1="3.4798" x2="-1.7018" y2="3.6068" width="0.1524" layer="48"/>
<wire x1="-1.4478" y1="3.4798" x2="-1.7018" y2="3.3528" width="0.1524" layer="48"/>
<wire x1="-1.7018" y1="3.6068" x2="-1.7018" y2="3.3528" width="0.1524" layer="48"/>
<wire x1="1.4478" y1="3.4798" x2="1.7018" y2="3.6068" width="0.1524" layer="48"/>
<wire x1="1.4478" y1="3.4798" x2="1.7018" y2="3.3528" width="0.1524" layer="48"/>
<wire x1="1.7018" y1="3.6068" x2="1.7018" y2="3.3528" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="0" x2="-2.1209" y2="5.7658" width="0.1524" layer="48"/>
<wire x1="2.1209" y1="0" x2="2.1209" y2="5.7658" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="5.3848" x2="2.1209" y2="5.3848" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="5.3848" x2="-1.8669" y2="5.5118" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="5.3848" x2="-1.8669" y2="5.2578" width="0.1524" layer="48"/>
<wire x1="-1.8669" y1="5.5118" x2="-1.8669" y2="5.2578" width="0.1524" layer="48"/>
<wire x1="2.1209" y1="5.3848" x2="1.8669" y2="5.5118" width="0.1524" layer="48"/>
<wire x1="2.1209" y1="5.3848" x2="1.8669" y2="5.2578" width="0.1524" layer="48"/>
<wire x1="1.8669" y1="5.5118" x2="1.8669" y2="5.2578" width="0.1524" layer="48"/>
<wire x1="0" y1="1.5748" x2="4.3688" y2="1.5748" width="0.1524" layer="48"/>
<wire x1="0" y1="-1.5748" x2="4.3688" y2="-1.5748" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="1.5748" x2="3.9878" y2="2.8448" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="-1.5748" x2="3.9878" y2="-2.8448" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="1.5748" x2="3.8608" y2="1.8288" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="1.5748" x2="4.1148" y2="1.8288" width="0.1524" layer="48"/>
<wire x1="3.8608" y1="1.8288" x2="4.1148" y2="1.8288" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="-1.5748" x2="3.8608" y2="-1.8288" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="-1.5748" x2="4.1148" y2="-1.8288" width="0.1524" layer="48"/>
<wire x1="3.8608" y1="-1.8288" x2="4.1148" y2="-1.8288" width="0.1524" layer="48"/>
<wire x1="-2.0637" y1="0.975" x2="-4.9847" y2="0.975" width="0.1524" layer="48"/>
<wire x1="-2.0637" y1="0.325" x2="-4.9847" y2="0.325" width="0.1524" layer="48"/>
<wire x1="-4.6037" y1="0.975" x2="-4.6037" y2="2.245" width="0.1524" layer="48"/>
<wire x1="-4.6037" y1="0.325" x2="-4.6037" y2="-0.945" width="0.1524" layer="48"/>
<wire x1="-4.6037" y1="0.975" x2="-4.7307" y2="1.229" width="0.1524" layer="48"/>
<wire x1="-4.6037" y1="0.975" x2="-4.4767" y2="1.229" width="0.1524" layer="48"/>
<wire x1="-4.7307" y1="1.229" x2="-4.4767" y2="1.229" width="0.1524" layer="48"/>
<wire x1="-4.6037" y1="0.325" x2="-4.7307" y2="0.071" width="0.1524" layer="48"/>
<wire x1="-4.6037" y1="0.325" x2="-4.4767" y2="0.071" width="0.1524" layer="48"/>
<wire x1="-4.7307" y1="0.071" x2="-4.4767" y2="0.071" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="0" x2="-2.1209" y2="-3.8608" width="0.1524" layer="48"/>
<wire x1="-1.5113" y1="0" x2="-1.5113" y2="-3.8608" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="-3.4798" x2="-3.3909" y2="-3.4798" width="0.1524" layer="48"/>
<wire x1="-1.5113" y1="-3.4798" x2="-0.2413" y2="-3.4798" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="-3.4798" x2="-2.3749" y2="-3.3528" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="-3.4798" x2="-2.3749" y2="-3.6068" width="0.1524" layer="48"/>
<wire x1="-2.3749" y1="-3.3528" x2="-2.3749" y2="-3.6068" width="0.1524" layer="48"/>
<wire x1="-1.5113" y1="-3.4798" x2="-1.2573" y2="-3.3528" width="0.1524" layer="48"/>
<wire x1="-1.5113" y1="-3.4798" x2="-1.2573" y2="-3.6068" width="0.1524" layer="48"/>
<wire x1="-1.2573" y1="-3.3528" x2="-1.2573" y2="-3.6068" width="0.1524" layer="48"/>
<text x="-16.356" y="-6.6548" size="1.27" layer="48" ratio="6">Default Padstyle: RX48p5Y14D0T</text>
<text x="-16.7288" y="-8.1788" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX48p5Y14D0T</text>
<text x="-14.8136" y="-12.7508" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX60Y90D30P</text>
<text x="-14.8136" y="-14.2748" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX90Y60D30P</text>
<text x="-4.0424" y="3.9878" size="0.635" layer="48" ratio="4">0.114in/2.896mm</text>
<text x="-4.0424" y="5.8928" size="0.635" layer="48" ratio="4">0.167in/4.242mm</text>
<text x="4.4958" y="-0.3175" size="0.635" layer="48" ratio="4">0.124in/3.15mm</text>
<text x="-12.6203" y="0.3325" size="0.635" layer="48" ratio="4">0.026in/0.65mm</text>
<text x="-5.5704" y="-4.6228" size="0.635" layer="48" ratio="4">0.024in/0.61mm</text>
<wire x1="-1.5748" y1="-1.7018" x2="1.5748" y2="-1.7018" width="0.1524" layer="21"/>
<wire x1="1.5748" y1="1.7018" x2="-1.5748" y2="1.7018" width="0.1524" layer="21"/>
<text x="-2.894" y="1.2036" size="1.27" layer="21" ratio="6">*</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
</package>
<package name="SSOP_T45DCTR_TEX-L" library_version="7">
<smd name="1" x="-1.8605" y="0.975" dx="0.8255" dy="0.3048" layer="1"/>
<smd name="2" x="-1.8605" y="0.325" dx="0.8255" dy="0.3048" layer="1"/>
<smd name="3" x="-1.8605" y="-0.325" dx="0.8255" dy="0.3048" layer="1"/>
<smd name="4" x="-1.8605" y="-0.975" dx="0.8255" dy="0.3048" layer="1"/>
<smd name="5" x="1.8605" y="-0.975" dx="0.8255" dy="0.3048" layer="1"/>
<smd name="6" x="1.8605" y="-0.325" dx="0.8255" dy="0.3048" layer="1"/>
<smd name="7" x="1.8605" y="0.325" dx="0.8255" dy="0.3048" layer="1"/>
<smd name="8" x="1.8605" y="0.975" dx="0.8255" dy="0.3048" layer="1"/>
<wire x1="-1.4478" y1="0.8226" x2="-1.4478" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="1.1274" x2="-2.1209" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="1.1274" x2="-2.1209" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="0.8226" x2="-1.4478" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="0.1726" x2="-1.4478" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="0.4774" x2="-2.1209" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="0.4774" x2="-2.1209" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="0.1726" x2="-1.4478" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="-0.4774" x2="-1.4478" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="-0.1726" x2="-2.1209" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="-0.1726" x2="-2.1209" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="-0.4774" x2="-1.4478" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="-1.1274" x2="-1.4478" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="-0.8226" x2="-2.1209" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="-0.8226" x2="-2.1209" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="-2.1209" y1="-1.1274" x2="-1.4478" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="-0.8226" x2="1.4478" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="-1.1274" x2="2.1209" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="-1.1274" x2="2.1209" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="-0.8226" x2="1.4478" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="-0.1726" x2="1.4478" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="-0.4774" x2="2.1209" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="-0.4774" x2="2.1209" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="-0.1726" x2="1.4478" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="0.4774" x2="1.4478" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="0.1726" x2="2.1209" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="0.1726" x2="2.1209" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="0.4774" x2="1.4478" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="1.1274" x2="1.4478" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="0.8226" x2="2.1209" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="0.8226" x2="2.1209" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="2.1209" y1="1.1274" x2="1.4478" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="-1.5748" x2="1.4478" y2="-1.5748" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="-1.5748" x2="1.4478" y2="1.5748" width="0.1524" layer="51"/>
<wire x1="1.4478" y1="1.5748" x2="-1.4478" y2="1.5748" width="0.1524" layer="51"/>
<wire x1="-1.4478" y1="1.5748" x2="-1.4478" y2="-1.5748" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="1.5748" x2="-0.3048" y2="1.5748" width="0.1524" layer="51" curve="-180"/>
<text x="-1.6431" y="0.2286" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-1.4478" y1="0" x2="-1.4478" y2="3.8608" width="0.1524" layer="48"/>
<wire x1="1.4478" y1="0" x2="1.4478" y2="3.8608" width="0.1524" layer="48"/>
<wire x1="-1.4478" y1="3.4798" x2="-2.7178" y2="3.4798" width="0.1524" layer="48"/>
<wire x1="1.4478" y1="3.4798" x2="2.7178" y2="3.4798" width="0.1524" layer="48"/>
<wire x1="-1.4478" y1="3.4798" x2="-1.7018" y2="3.6068" width="0.1524" layer="48"/>
<wire x1="-1.4478" y1="3.4798" x2="-1.7018" y2="3.3528" width="0.1524" layer="48"/>
<wire x1="-1.7018" y1="3.6068" x2="-1.7018" y2="3.3528" width="0.1524" layer="48"/>
<wire x1="1.4478" y1="3.4798" x2="1.7018" y2="3.6068" width="0.1524" layer="48"/>
<wire x1="1.4478" y1="3.4798" x2="1.7018" y2="3.3528" width="0.1524" layer="48"/>
<wire x1="1.7018" y1="3.6068" x2="1.7018" y2="3.3528" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="0" x2="-2.1209" y2="5.7658" width="0.1524" layer="48"/>
<wire x1="2.1209" y1="0" x2="2.1209" y2="5.7658" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="5.3848" x2="2.1209" y2="5.3848" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="5.3848" x2="-1.8669" y2="5.5118" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="5.3848" x2="-1.8669" y2="5.2578" width="0.1524" layer="48"/>
<wire x1="-1.8669" y1="5.5118" x2="-1.8669" y2="5.2578" width="0.1524" layer="48"/>
<wire x1="2.1209" y1="5.3848" x2="1.8669" y2="5.5118" width="0.1524" layer="48"/>
<wire x1="2.1209" y1="5.3848" x2="1.8669" y2="5.2578" width="0.1524" layer="48"/>
<wire x1="1.8669" y1="5.5118" x2="1.8669" y2="5.2578" width="0.1524" layer="48"/>
<wire x1="0" y1="1.5748" x2="4.3688" y2="1.5748" width="0.1524" layer="48"/>
<wire x1="0" y1="-1.5748" x2="4.3688" y2="-1.5748" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="1.5748" x2="3.9878" y2="2.8448" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="-1.5748" x2="3.9878" y2="-2.8448" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="1.5748" x2="3.8608" y2="1.8288" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="1.5748" x2="4.1148" y2="1.8288" width="0.1524" layer="48"/>
<wire x1="3.8608" y1="1.8288" x2="4.1148" y2="1.8288" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="-1.5748" x2="3.8608" y2="-1.8288" width="0.1524" layer="48"/>
<wire x1="3.9878" y1="-1.5748" x2="4.1148" y2="-1.8288" width="0.1524" layer="48"/>
<wire x1="3.8608" y1="-1.8288" x2="4.1148" y2="-1.8288" width="0.1524" layer="48"/>
<wire x1="-1.8605" y1="0.975" x2="-4.7815" y2="0.975" width="0.1524" layer="48"/>
<wire x1="-1.8605" y1="0.325" x2="-4.7815" y2="0.325" width="0.1524" layer="48"/>
<wire x1="-4.4005" y1="0.975" x2="-4.4005" y2="2.245" width="0.1524" layer="48"/>
<wire x1="-4.4005" y1="0.325" x2="-4.4005" y2="-0.945" width="0.1524" layer="48"/>
<wire x1="-4.4005" y1="0.975" x2="-4.5275" y2="1.229" width="0.1524" layer="48"/>
<wire x1="-4.4005" y1="0.975" x2="-4.2735" y2="1.229" width="0.1524" layer="48"/>
<wire x1="-4.5275" y1="1.229" x2="-4.2735" y2="1.229" width="0.1524" layer="48"/>
<wire x1="-4.4005" y1="0.325" x2="-4.5275" y2="0.071" width="0.1524" layer="48"/>
<wire x1="-4.4005" y1="0.325" x2="-4.2735" y2="0.071" width="0.1524" layer="48"/>
<wire x1="-4.5275" y1="0.071" x2="-4.2735" y2="0.071" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="0" x2="-2.1209" y2="-3.8608" width="0.1524" layer="48"/>
<wire x1="-1.5113" y1="0" x2="-1.5113" y2="-3.8608" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="-3.4798" x2="-3.3909" y2="-3.4798" width="0.1524" layer="48"/>
<wire x1="-1.5113" y1="-3.4798" x2="-0.2413" y2="-3.4798" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="-3.4798" x2="-2.3749" y2="-3.3528" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="-3.4798" x2="-2.3749" y2="-3.6068" width="0.1524" layer="48"/>
<wire x1="-2.3749" y1="-3.3528" x2="-2.3749" y2="-3.6068" width="0.1524" layer="48"/>
<wire x1="-1.5113" y1="-3.4798" x2="-1.2573" y2="-3.3528" width="0.1524" layer="48"/>
<wire x1="-1.5113" y1="-3.4798" x2="-1.2573" y2="-3.6068" width="0.1524" layer="48"/>
<wire x1="-1.2573" y1="-3.3528" x2="-1.2573" y2="-3.6068" width="0.1524" layer="48"/>
<text x="-16.356" y="-6.6548" size="1.27" layer="48" ratio="6">Default Padstyle: RX32p5Y12D0T</text>
<text x="-16.7288" y="-8.1788" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX32p5Y12D0T</text>
<text x="-14.8136" y="-12.7508" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX60Y90D30P</text>
<text x="-14.8136" y="-14.2748" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX90Y60D30P</text>
<text x="-4.0424" y="3.9878" size="0.635" layer="48" ratio="4">0.114in/2.896mm</text>
<text x="-4.0424" y="5.8928" size="0.635" layer="48" ratio="4">0.167in/4.242mm</text>
<text x="4.4958" y="-0.3175" size="0.635" layer="48" ratio="4">0.124in/3.15mm</text>
<text x="-12.4171" y="0.3325" size="0.635" layer="48" ratio="4">0.026in/0.65mm</text>
<text x="-5.5704" y="-4.6228" size="0.635" layer="48" ratio="4">0.024in/0.61mm</text>
<wire x1="-1.5748" y1="-1.7018" x2="1.5748" y2="-1.7018" width="0.1524" layer="21"/>
<wire x1="1.5748" y1="1.7018" x2="-1.5748" y2="1.7018" width="0.1524" layer="21"/>
<text x="-2.6908" y="1.1528" size="1.27" layer="21" ratio="6">*</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
</package>
<package name="DSJ14_2P85X1P58" library_version="8">
<smd name="1" x="-1.51" y="1.5" dx="0.82" dy="0.28" layer="1" cream="no"/>
<smd name="2" x="-1.51" y="1" dx="0.82" dy="0.28" layer="1" cream="no"/>
<smd name="3" x="-1.51" y="0.5" dx="0.82" dy="0.28" layer="1" cream="no"/>
<smd name="4" x="-1.51" y="0" dx="0.82" dy="0.28" layer="1" cream="no"/>
<smd name="5" x="-1.51" y="-0.5" dx="0.82" dy="0.28" layer="1" cream="no"/>
<smd name="6" x="-1.51" y="-1" dx="0.82" dy="0.28" layer="1" cream="no"/>
<smd name="7" x="-1.51" y="-1.5" dx="0.82" dy="0.28" layer="1" cream="no"/>
<smd name="8" x="1.51" y="-1.5" dx="0.82" dy="0.28" layer="1" cream="no"/>
<smd name="9" x="1.51" y="-1" dx="0.82" dy="0.28" layer="1" cream="no"/>
<smd name="10" x="1.51" y="-0.5" dx="0.82" dy="0.28" layer="1" cream="no"/>
<smd name="11" x="1.51" y="0" dx="0.82" dy="0.28" layer="1" cream="no"/>
<smd name="12" x="1.51" y="0.5" dx="0.82" dy="0.28" layer="1" cream="no"/>
<smd name="13" x="1.51" y="1" dx="0.82" dy="0.28" layer="1" cream="no"/>
<smd name="14" x="1.51" y="1.5" dx="0.82" dy="0.28" layer="1" cream="no"/>
<smd name="15" x="0" y="0" dx="1.58" dy="2.85" layer="1" stop="no" cream="no"/>
<pad name="V" x="-0.3937" y="-0.7874" drill="0.254" diameter="0.508"/>
<pad name="V_1" x="-0.3937" y="0" drill="0.254" diameter="0.508"/>
<pad name="V_2" x="-0.3937" y="0.7874" drill="0.254" diameter="0.508"/>
<pad name="V_3" x="0.3937" y="-0.7874" drill="0.254" diameter="0.508"/>
<pad name="V_4" x="0.3937" y="0" drill="0.254" diameter="0.508"/>
<pad name="V_5" x="0.3937" y="0.7874" drill="0.254" diameter="0.508"/>
<wire x1="-1.575" y1="1.35" x2="-1.575" y2="1.65" width="0.1524" layer="51"/>
<wire x1="-1.575" y1="1.65" x2="-1.575" y2="1.35" width="0.1524" layer="51"/>
<wire x1="-1.575" y1="0.85" x2="-1.575" y2="1.15" width="0.1524" layer="51"/>
<wire x1="-1.575" y1="1.15" x2="-1.575" y2="0.85" width="0.1524" layer="51"/>
<wire x1="-1.575" y1="0.35" x2="-1.575" y2="0.65" width="0.1524" layer="51"/>
<wire x1="-1.575" y1="0.65" x2="-1.575" y2="0.35" width="0.1524" layer="51"/>
<wire x1="-1.575" y1="-0.15" x2="-1.575" y2="0.15" width="0.1524" layer="51"/>
<wire x1="-1.575" y1="0.15" x2="-1.575" y2="-0.15" width="0.1524" layer="51"/>
<wire x1="-1.575" y1="-0.65" x2="-1.575" y2="-0.35" width="0.1524" layer="51"/>
<wire x1="-1.575" y1="-0.35" x2="-1.575" y2="-0.65" width="0.1524" layer="51"/>
<wire x1="-1.575" y1="-1.15" x2="-1.575" y2="-0.85" width="0.1524" layer="51"/>
<wire x1="-1.575" y1="-0.85" x2="-1.575" y2="-1.15" width="0.1524" layer="51"/>
<wire x1="-1.575" y1="-1.65" x2="-1.575" y2="-1.35" width="0.1524" layer="51"/>
<wire x1="-1.575" y1="-1.35" x2="-1.575" y2="-1.65" width="0.1524" layer="51"/>
<wire x1="1.575" y1="-1.35" x2="1.575" y2="-1.65" width="0.1524" layer="51"/>
<wire x1="1.575" y1="-1.65" x2="1.575" y2="-1.35" width="0.1524" layer="51"/>
<wire x1="1.575" y1="-0.85" x2="1.575" y2="-1.15" width="0.1524" layer="51"/>
<wire x1="1.575" y1="-1.15" x2="1.575" y2="-0.85" width="0.1524" layer="51"/>
<wire x1="1.575" y1="-0.35" x2="1.575" y2="-0.65" width="0.1524" layer="51"/>
<wire x1="1.575" y1="-0.65" x2="1.575" y2="-0.35" width="0.1524" layer="51"/>
<wire x1="1.575" y1="0.15" x2="1.575" y2="-0.15" width="0.1524" layer="51"/>
<wire x1="1.575" y1="-0.15" x2="1.575" y2="0.15" width="0.1524" layer="51"/>
<wire x1="1.575" y1="0.65" x2="1.575" y2="0.35" width="0.1524" layer="51"/>
<wire x1="1.575" y1="0.35" x2="1.575" y2="0.65" width="0.1524" layer="51"/>
<wire x1="1.575" y1="1.15" x2="1.575" y2="0.85" width="0.1524" layer="51"/>
<wire x1="1.575" y1="0.85" x2="1.575" y2="1.15" width="0.1524" layer="51"/>
<wire x1="1.575" y1="1.65" x2="1.575" y2="1.35" width="0.1524" layer="51"/>
<wire x1="1.575" y1="1.35" x2="1.575" y2="1.65" width="0.1524" layer="51"/>
<wire x1="-1.575" y1="-2.075" x2="1.575" y2="-2.075" width="0.1524" layer="51"/>
<wire x1="1.575" y1="-2.075" x2="1.575" y2="2.075" width="0.1524" layer="51"/>
<wire x1="1.575" y1="2.075" x2="-1.575" y2="2.075" width="0.1524" layer="51"/>
<wire x1="-1.575" y1="2.075" x2="-1.575" y2="-2.075" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="2.075" x2="-0.3048" y2="2.075" width="0.1524" layer="51" curve="-180"/>
<text x="-2.5033" y="1.653" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-1.575" y1="-2.075" x2="-1.11" y2="-2.075" width="0.1524" layer="21"/>
<wire x1="1.575" y1="2.075" x2="1.11" y2="2.075" width="0.1524" layer="21"/>
<wire x1="-1.11" y1="2.075" x2="-1.575" y2="2.075" width="0.1524" layer="21"/>
<wire x1="1.11" y1="-2.075" x2="1.575" y2="-2.075" width="0.1524" layer="21"/>
<polygon width="0.0254" layer="21" pour="solid">
<vertex x="2.337" y="-0.6905"/>
<vertex x="2.591" y="-0.6905"/>
<vertex x="2.591" y="-0.3095"/>
<vertex x="2.337" y="-0.3095"/>
</polygon>
<text x="-2.5033" y="1.653" size="1.27" layer="21" ratio="6">*</text>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="-1.92" y="1.36"/>
<vertex x="-1.1" y="1.36"/>
<vertex x="-1.1" y="1.64"/>
<vertex x="-1.92" y="1.64"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="-1.92" y="0.86"/>
<vertex x="-1.1" y="0.86"/>
<vertex x="-1.1" y="1.14"/>
<vertex x="-1.92" y="1.14"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="-1.92" y="0.36"/>
<vertex x="-1.1" y="0.36"/>
<vertex x="-1.1" y="0.64"/>
<vertex x="-1.92" y="0.64"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="-1.92" y="-0.14"/>
<vertex x="-1.1" y="-0.14"/>
<vertex x="-1.1" y="0.14"/>
<vertex x="-1.92" y="0.14"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="-1.92" y="-0.64"/>
<vertex x="-1.1" y="-0.64"/>
<vertex x="-1.1" y="-0.36"/>
<vertex x="-1.92" y="-0.36"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="-1.92" y="-1.14"/>
<vertex x="-1.1" y="-1.14"/>
<vertex x="-1.1" y="-0.86"/>
<vertex x="-1.92" y="-0.86"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="-1.92" y="-1.64"/>
<vertex x="-1.1" y="-1.64"/>
<vertex x="-1.1" y="-1.36"/>
<vertex x="-1.92" y="-1.36"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="1.1" y="-1.64"/>
<vertex x="1.92" y="-1.64"/>
<vertex x="1.92" y="-1.36"/>
<vertex x="1.1" y="-1.36"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="1.1" y="-1.14"/>
<vertex x="1.92" y="-1.14"/>
<vertex x="1.92" y="-0.86"/>
<vertex x="1.1" y="-0.86"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="1.1" y="-0.64"/>
<vertex x="1.92" y="-0.64"/>
<vertex x="1.92" y="-0.36"/>
<vertex x="1.1" y="-0.36"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="1.1" y="-0.14"/>
<vertex x="1.92" y="-0.14"/>
<vertex x="1.92" y="0.14"/>
<vertex x="1.1" y="0.14"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="1.1" y="0.36"/>
<vertex x="1.92" y="0.36"/>
<vertex x="1.92" y="0.64"/>
<vertex x="1.1" y="0.64"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="1.1" y="0.86"/>
<vertex x="1.92" y="0.86"/>
<vertex x="1.92" y="1.14"/>
<vertex x="1.1" y="1.14"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="1.1" y="1.36"/>
<vertex x="1.92" y="1.36"/>
<vertex x="1.92" y="1.64"/>
<vertex x="1.1" y="1.64"/>
</polygon>
<polygon width="0.1524" layer="31" pour="solid">
<vertex x="-0.34" y="1.5266"/>
<vertex x="-0.11" y="1.5266"/>
<vertex x="-0.11" y="1.975"/>
<vertex x="-0.34" y="1.975"/>
</polygon>
<polygon width="0.1524" layer="31" pour="solid">
<vertex x="0.11" y="1.5266"/>
<vertex x="0.34" y="1.5266"/>
<vertex x="0.34" y="1.975"/>
<vertex x="0.11" y="1.975"/>
</polygon>
<polygon width="0.1524" layer="31" pour="solid">
<vertex x="-0.79" y="1.5266"/>
<vertex x="-0.56" y="1.5266"/>
<vertex x="-0.56" y="1.975"/>
<vertex x="-0.79" y="1.975"/>
</polygon>
<polygon width="0.1524" layer="31" pour="solid">
<vertex x="0.56" y="1.5266"/>
<vertex x="0.79" y="1.5266"/>
<vertex x="0.79" y="1.975"/>
<vertex x="0.56" y="1.975"/>
</polygon>
<polygon width="0.1524" layer="31" pour="solid">
<vertex x="-0.34" y="-1.975"/>
<vertex x="-0.11" y="-1.975"/>
<vertex x="-0.11" y="-1.5266"/>
<vertex x="-0.34" y="-1.5266"/>
</polygon>
<polygon width="0.1524" layer="31" pour="solid">
<vertex x="0.11" y="-1.975"/>
<vertex x="0.34" y="-1.975"/>
<vertex x="0.34" y="-1.5266"/>
<vertex x="0.11" y="-1.5266"/>
</polygon>
<polygon width="0.1524" layer="31" pour="solid">
<vertex x="-0.79" y="-1.975"/>
<vertex x="-0.56" y="-1.975"/>
<vertex x="-0.56" y="-1.5266"/>
<vertex x="-0.79" y="-1.5266"/>
</polygon>
<polygon width="0.1524" layer="31" pour="solid">
<vertex x="0.56" y="-1.975"/>
<vertex x="0.79" y="-1.975"/>
<vertex x="0.79" y="-1.5266"/>
<vertex x="0.56" y="-1.5266"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="-0.7151" y="0.8874"/>
<vertex x="-0.6351" y="0.8874"/>
<vertex x="-0.4937" y="1.0288"/>
<vertex x="-0.4937" y="1.3501"/>
<vertex x="-0.7151" y="1.3501"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="-0.7151" y="0.1"/>
<vertex x="-0.6351" y="0.1"/>
<vertex x="-0.4937" y="0.2414"/>
<vertex x="-0.4937" y="0.546"/>
<vertex x="-0.6351" y="0.6874"/>
<vertex x="-0.7151" y="0.6874"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="-0.7151" y="-0.6874"/>
<vertex x="-0.6351" y="-0.6874"/>
<vertex x="-0.4937" y="-0.546"/>
<vertex x="-0.4937" y="-0.2414"/>
<vertex x="-0.6351" y="-0.1"/>
<vertex x="-0.7151" y="-0.1"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="-0.7151" y="-1.3501"/>
<vertex x="-0.4937" y="-1.3501"/>
<vertex x="-0.4937" y="-1.0288"/>
<vertex x="-0.6351" y="-0.8874"/>
<vertex x="-0.7151" y="-0.8874"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="-0.1523" y="0.8874"/>
<vertex x="0.1523" y="0.8874"/>
<vertex x="0.2937" y="1.0288"/>
<vertex x="0.2937" y="1.3501"/>
<vertex x="-0.2937" y="1.3501"/>
<vertex x="-0.2937" y="1.0288"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="-0.1523" y="0.1"/>
<vertex x="0.1523" y="0.1"/>
<vertex x="0.2937" y="0.2414"/>
<vertex x="0.2937" y="0.546"/>
<vertex x="0.1523" y="0.6874"/>
<vertex x="-0.1523" y="0.6874"/>
<vertex x="-0.2937" y="0.546"/>
<vertex x="-0.2937" y="0.2414"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="-0.1523" y="-0.6874"/>
<vertex x="0.1523" y="-0.6874"/>
<vertex x="0.2937" y="-0.546"/>
<vertex x="0.2937" y="-0.2414"/>
<vertex x="0.1523" y="-0.1"/>
<vertex x="-0.1523" y="-0.1"/>
<vertex x="-0.2937" y="-0.2414"/>
<vertex x="-0.2937" y="-0.546"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="-0.2937" y="-1.3501"/>
<vertex x="0.2937" y="-1.3501"/>
<vertex x="0.2937" y="-1.0288"/>
<vertex x="0.1523" y="-0.8874"/>
<vertex x="-0.1523" y="-0.8874"/>
<vertex x="-0.2937" y="-1.0288"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="0.6351" y="0.8874"/>
<vertex x="0.7151" y="0.8874"/>
<vertex x="0.7151" y="1.3501"/>
<vertex x="0.4937" y="1.3501"/>
<vertex x="0.4937" y="1.0288"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="0.6351" y="0.1"/>
<vertex x="0.7151" y="0.1"/>
<vertex x="0.7151" y="0.6874"/>
<vertex x="0.6351" y="0.6874"/>
<vertex x="0.4937" y="0.546"/>
<vertex x="0.4937" y="0.2414"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="0.6351" y="-0.6874"/>
<vertex x="0.7151" y="-0.6874"/>
<vertex x="0.7151" y="-0.1"/>
<vertex x="0.6351" y="-0.1"/>
<vertex x="0.4937" y="-0.2414"/>
<vertex x="0.4937" y="-0.546"/>
</polygon>
<polygon width="0.0254" layer="31" pour="solid">
<vertex x="0.4937" y="-1.3501"/>
<vertex x="0.7151" y="-1.3501"/>
<vertex x="0.7151" y="-0.8874"/>
<vertex x="0.6351" y="-0.8874"/>
<vertex x="0.4937" y="-1.0288"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="-1.92" y="1.36"/>
<vertex x="-1.1" y="1.36"/>
<vertex x="-1.1" y="1.64"/>
<vertex x="-1.92" y="1.64"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="-1.92" y="0.86"/>
<vertex x="-1.1" y="0.86"/>
<vertex x="-1.1" y="1.14"/>
<vertex x="-1.92" y="1.14"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="-1.92" y="0.36"/>
<vertex x="-1.1" y="0.36"/>
<vertex x="-1.1" y="0.64"/>
<vertex x="-1.92" y="0.64"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="-1.92" y="-0.14"/>
<vertex x="-1.1" y="-0.14"/>
<vertex x="-1.1" y="0.14"/>
<vertex x="-1.92" y="0.14"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="-1.92" y="-0.64"/>
<vertex x="-1.1" y="-0.64"/>
<vertex x="-1.1" y="-0.36"/>
<vertex x="-1.92" y="-0.36"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="-1.92" y="-1.14"/>
<vertex x="-1.1" y="-1.14"/>
<vertex x="-1.1" y="-0.86"/>
<vertex x="-1.92" y="-0.86"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="-1.92" y="-1.64"/>
<vertex x="-1.1" y="-1.64"/>
<vertex x="-1.1" y="-1.36"/>
<vertex x="-1.92" y="-1.36"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="1.1" y="-1.64"/>
<vertex x="1.92" y="-1.64"/>
<vertex x="1.92" y="-1.36"/>
<vertex x="1.1" y="-1.36"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="1.1" y="-1.14"/>
<vertex x="1.92" y="-1.14"/>
<vertex x="1.92" y="-0.86"/>
<vertex x="1.1" y="-0.86"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="1.1" y="-0.64"/>
<vertex x="1.92" y="-0.64"/>
<vertex x="1.92" y="-0.36"/>
<vertex x="1.1" y="-0.36"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="1.1" y="-0.14"/>
<vertex x="1.92" y="-0.14"/>
<vertex x="1.92" y="0.14"/>
<vertex x="1.1" y="0.14"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="1.1" y="0.36"/>
<vertex x="1.92" y="0.36"/>
<vertex x="1.92" y="0.64"/>
<vertex x="1.1" y="0.64"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="1.1" y="0.86"/>
<vertex x="1.92" y="0.86"/>
<vertex x="1.92" y="1.14"/>
<vertex x="1.1" y="1.14"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="1.1" y="1.36"/>
<vertex x="1.92" y="1.36"/>
<vertex x="1.92" y="1.64"/>
<vertex x="1.1" y="1.64"/>
</polygon>
<polygon width="0.1524" layer="29" pour="solid">
<vertex x="-0.4416" y="1.3234"/>
<vertex x="-0.0084" y="1.3234"/>
<vertex x="-0.0084" y="2.0766"/>
<vertex x="-0.4416" y="2.0766"/>
</polygon>
<polygon width="0.1524" layer="29" pour="solid">
<vertex x="0.0084" y="1.3234"/>
<vertex x="0.4416" y="1.3234"/>
<vertex x="0.4416" y="2.0766"/>
<vertex x="0.0084" y="2.0766"/>
</polygon>
<polygon width="0.1524" layer="29" pour="solid">
<vertex x="-0.8916" y="1.3234"/>
<vertex x="-0.4584" y="1.3234"/>
<vertex x="-0.4584" y="2.0766"/>
<vertex x="-0.8916" y="2.0766"/>
</polygon>
<polygon width="0.1524" layer="29" pour="solid">
<vertex x="0.4584" y="1.3234"/>
<vertex x="0.8916" y="1.3234"/>
<vertex x="0.8916" y="2.0766"/>
<vertex x="0.4584" y="2.0766"/>
</polygon>
<polygon width="0.1524" layer="29" pour="solid">
<vertex x="-0.4416" y="-2.0766"/>
<vertex x="-0.0084" y="-2.0766"/>
<vertex x="-0.0084" y="-1.3234"/>
<vertex x="-0.4416" y="-1.3234"/>
</polygon>
<polygon width="0.1524" layer="29" pour="solid">
<vertex x="0.0084" y="-2.0766"/>
<vertex x="0.4416" y="-2.0766"/>
<vertex x="0.4416" y="-1.3234"/>
<vertex x="0.0084" y="-1.3234"/>
</polygon>
<polygon width="0.1524" layer="29" pour="solid">
<vertex x="-0.8916" y="-2.0766"/>
<vertex x="-0.4584" y="-2.0766"/>
<vertex x="-0.4584" y="-1.3234"/>
<vertex x="-0.8916" y="-1.3234"/>
</polygon>
<polygon width="0.1524" layer="29" pour="solid">
<vertex x="0.4584" y="-2.0766"/>
<vertex x="0.8916" y="-2.0766"/>
<vertex x="0.8916" y="-1.3234"/>
<vertex x="0.4584" y="-1.3234"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="-0.8535" y="0.9874"/>
<vertex x="0.8535" y="0.9874"/>
<vertex x="0.8535" y="1.4885"/>
<vertex x="-0.8535" y="1.4885"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="-0.8535" y="0.2"/>
<vertex x="0.8535" y="0.2"/>
<vertex x="0.8535" y="0.5874"/>
<vertex x="-0.8535" y="0.5874"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="-0.8535" y="-0.5874"/>
<vertex x="0.8535" y="-0.5874"/>
<vertex x="0.8535" y="-0.2"/>
<vertex x="-0.8535" y="-0.2"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="-0.8535" y="-1.4885"/>
<vertex x="0.8535" y="-1.4885"/>
<vertex x="0.8535" y="-0.9874"/>
<vertex x="-0.8535" y="-0.9874"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="-0.8535" y="-1.4885"/>
<vertex x="-0.5937" y="-1.4885"/>
<vertex x="-0.5937" y="1.4885"/>
<vertex x="-0.8535" y="1.4885"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="-0.1937" y="-1.4885"/>
<vertex x="0.1937" y="-1.4885"/>
<vertex x="0.1937" y="1.4885"/>
<vertex x="-0.1937" y="1.4885"/>
</polygon>
<polygon width="0.0254" layer="29" pour="solid">
<vertex x="0.5937" y="-1.4885"/>
<vertex x="0.8535" y="-1.4885"/>
<vertex x="0.8535" y="1.4885"/>
<vertex x="0.5937" y="1.4885"/>
</polygon>
<wire x1="-1.575" y1="0" x2="-1.575" y2="4.361" width="0.1524" layer="48"/>
<wire x1="1.575" y1="0" x2="1.575" y2="4.361" width="0.1524" layer="48"/>
<wire x1="-1.575" y1="3.98" x2="-2.845" y2="3.98" width="0.1524" layer="48"/>
<wire x1="1.575" y1="3.98" x2="2.845" y2="3.98" width="0.1524" layer="48"/>
<wire x1="-1.575" y1="3.98" x2="-1.829" y2="4.107" width="0.1524" layer="48"/>
<wire x1="-1.575" y1="3.98" x2="-1.829" y2="3.853" width="0.1524" layer="48"/>
<wire x1="-1.829" y1="4.107" x2="-1.829" y2="3.853" width="0.1524" layer="48"/>
<wire x1="1.575" y1="3.98" x2="1.829" y2="4.107" width="0.1524" layer="48"/>
<wire x1="1.575" y1="3.98" x2="1.829" y2="3.853" width="0.1524" layer="48"/>
<wire x1="1.829" y1="4.107" x2="1.829" y2="3.853" width="0.1524" layer="48"/>
<wire x1="-1.575" y1="0" x2="-1.575" y2="6.266" width="0.1524" layer="48"/>
<wire x1="1.575" y1="0" x2="1.575" y2="6.266" width="0.1524" layer="48"/>
<wire x1="-1.575" y1="5.885" x2="-2.845" y2="5.885" width="0.1524" layer="48"/>
<wire x1="1.575" y1="5.885" x2="2.845" y2="5.885" width="0.1524" layer="48"/>
<wire x1="-1.575" y1="5.885" x2="-1.829" y2="6.012" width="0.1524" layer="48"/>
<wire x1="-1.575" y1="5.885" x2="-1.829" y2="5.758" width="0.1524" layer="48"/>
<wire x1="-1.829" y1="6.012" x2="-1.829" y2="5.758" width="0.1524" layer="48"/>
<wire x1="1.575" y1="5.885" x2="1.829" y2="6.012" width="0.1524" layer="48"/>
<wire x1="1.575" y1="5.885" x2="1.829" y2="5.758" width="0.1524" layer="48"/>
<wire x1="1.829" y1="6.012" x2="1.829" y2="5.758" width="0.1524" layer="48"/>
<wire x1="0" y1="2.075" x2="4.496" y2="2.075" width="0.1524" layer="48"/>
<wire x1="0" y1="-2.075" x2="4.496" y2="-2.075" width="0.1524" layer="48"/>
<wire x1="4.115" y1="2.075" x2="4.115" y2="-2.075" width="0.1524" layer="48"/>
<wire x1="4.115" y1="2.075" x2="3.988" y2="1.821" width="0.1524" layer="48"/>
<wire x1="4.115" y1="2.075" x2="4.242" y2="1.821" width="0.1524" layer="48"/>
<wire x1="3.988" y1="1.821" x2="4.242" y2="1.821" width="0.1524" layer="48"/>
<wire x1="4.115" y1="-2.075" x2="3.988" y2="-1.821" width="0.1524" layer="48"/>
<wire x1="4.115" y1="-2.075" x2="4.242" y2="-1.821" width="0.1524" layer="48"/>
<wire x1="3.988" y1="-1.821" x2="4.242" y2="-1.821" width="0.1524" layer="48"/>
<wire x1="-1.673" y1="1.5" x2="-4.594" y2="1.5" width="0.1524" layer="48"/>
<wire x1="-1.673" y1="1" x2="-4.594" y2="1" width="0.1524" layer="48"/>
<wire x1="-4.213" y1="1.5" x2="-4.213" y2="2.77" width="0.1524" layer="48"/>
<wire x1="-4.213" y1="1" x2="-4.213" y2="-0.27" width="0.1524" layer="48"/>
<wire x1="-4.213" y1="1.5" x2="-4.34" y2="1.754" width="0.1524" layer="48"/>
<wire x1="-4.213" y1="1.5" x2="-4.086" y2="1.754" width="0.1524" layer="48"/>
<wire x1="-4.34" y1="1.754" x2="-4.086" y2="1.754" width="0.1524" layer="48"/>
<wire x1="-4.213" y1="1" x2="-4.34" y2="0.746" width="0.1524" layer="48"/>
<wire x1="-4.213" y1="1" x2="-4.086" y2="0.746" width="0.1524" layer="48"/>
<wire x1="-4.34" y1="0.746" x2="-4.086" y2="0.746" width="0.1524" layer="48"/>
<wire x1="-1.575" y1="0" x2="-1.575" y2="-4.361" width="0.1524" layer="48"/>
<wire x1="-1.075" y1="0" x2="-1.075" y2="-4.361" width="0.1524" layer="48"/>
<wire x1="-1.575" y1="-3.98" x2="-2.845" y2="-3.98" width="0.1524" layer="48"/>
<wire x1="-1.075" y1="-3.98" x2="0.195" y2="-3.98" width="0.1524" layer="48"/>
<wire x1="-1.575" y1="-3.98" x2="-1.829" y2="-3.853" width="0.1524" layer="48"/>
<wire x1="-1.575" y1="-3.98" x2="-1.829" y2="-4.107" width="0.1524" layer="48"/>
<wire x1="-1.829" y1="-3.853" x2="-1.829" y2="-4.107" width="0.1524" layer="48"/>
<wire x1="-1.075" y1="-3.98" x2="-0.821" y2="-3.853" width="0.1524" layer="48"/>
<wire x1="-1.075" y1="-3.98" x2="-0.821" y2="-4.107" width="0.1524" layer="48"/>
<wire x1="-0.821" y1="-3.853" x2="-0.821" y2="-4.107" width="0.1524" layer="48"/>
<text x="-15.2035" y="-7.155" size="1.27" layer="48" ratio="6">Default Padstyle: RX82Y28D0T</text>
<text x="-15.5762" y="-9.06" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX82Y28D0T</text>
<text x="-15.9661" y="-10.965" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX152Y229D76P</text>
<text x="-15.9661" y="-12.87" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX229Y152D76P</text>
<text x="-4.6187" y="4.488" size="0.635" layer="48" ratio="4">.1240157in/3.15mm</text>
<text x="-4.6187" y="6.393" size="0.635" layer="48" ratio="4">.1240157in/3.15mm</text>
<text x="4.623" y="-0.3175" size="0.635" layer="48" ratio="4">.1633858in/4.15mm</text>
<text x="-15.1109" y="0.9325" size="0.635" layer="48" ratio="4">1.968504E-02in/.5mm</text>
<text x="-6.5199" y="-5.123" size="0.635" layer="48" ratio="4">1.968504E-02in/.5mm</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
</package>
<package name="PW16" library_version="10">
<smd name="1" x="-2.8194" y="2.275" dx="1.6764" dy="0.3556" layer="1"/>
<smd name="2" x="-2.8194" y="1.625" dx="1.6764" dy="0.3556" layer="1"/>
<smd name="3" x="-2.8194" y="0.975" dx="1.6764" dy="0.3556" layer="1"/>
<smd name="4" x="-2.8194" y="0.325" dx="1.6764" dy="0.3556" layer="1"/>
<smd name="5" x="-2.8194" y="-0.325" dx="1.6764" dy="0.3556" layer="1"/>
<smd name="6" x="-2.8194" y="-0.975" dx="1.6764" dy="0.3556" layer="1"/>
<smd name="7" x="-2.8194" y="-1.625" dx="1.6764" dy="0.3556" layer="1"/>
<smd name="8" x="-2.8194" y="-2.275" dx="1.6764" dy="0.3556" layer="1"/>
<smd name="9" x="2.8194" y="-2.275" dx="1.6764" dy="0.3556" layer="1"/>
<smd name="10" x="2.8194" y="-1.625" dx="1.6764" dy="0.3556" layer="1"/>
<smd name="11" x="2.8194" y="-0.975" dx="1.6764" dy="0.3556" layer="1"/>
<smd name="12" x="2.8194" y="-0.325" dx="1.6764" dy="0.3556" layer="1"/>
<smd name="13" x="2.8194" y="0.325" dx="1.6764" dy="0.3556" layer="1"/>
<smd name="14" x="2.8194" y="0.975" dx="1.6764" dy="0.3556" layer="1"/>
<smd name="15" x="2.8194" y="1.625" dx="1.6764" dy="0.3556" layer="1"/>
<smd name="16" x="2.8194" y="2.275" dx="1.6764" dy="0.3556" layer="1"/>
<wire x1="-2.2479" y1="2.1226" x2="-2.2479" y2="2.4274" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="2.4274" x2="-3.302" y2="2.4274" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="2.4274" x2="-3.302" y2="2.1226" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="2.1226" x2="-2.2479" y2="2.1226" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="1.4726" x2="-2.2479" y2="1.7774" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="1.7774" x2="-3.302" y2="1.7774" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="1.7774" x2="-3.302" y2="1.4726" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="1.4726" x2="-2.2479" y2="1.4726" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="0.8226" x2="-2.2479" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="1.1274" x2="-3.302" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="1.1274" x2="-3.302" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="0.8226" x2="-2.2479" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="0.1726" x2="-2.2479" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="0.4774" x2="-3.302" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="0.4774" x2="-3.302" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="0.1726" x2="-2.2479" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-0.4774" x2="-2.2479" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-0.1726" x2="-3.302" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-0.1726" x2="-3.302" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-0.4774" x2="-2.2479" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-1.1274" x2="-2.2479" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-0.8226" x2="-3.302" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-0.8226" x2="-3.302" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-1.1274" x2="-2.2479" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-1.7774" x2="-2.2479" y2="-1.4726" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-1.4726" x2="-3.302" y2="-1.4726" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-1.4726" x2="-3.302" y2="-1.7774" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-1.7774" x2="-2.2479" y2="-1.7774" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-2.4274" x2="-2.2479" y2="-2.1226" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-2.1226" x2="-3.302" y2="-2.1226" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-2.1226" x2="-3.302" y2="-2.4274" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-2.4274" x2="-2.2479" y2="-2.4274" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-2.1226" x2="2.2479" y2="-2.4274" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-2.4274" x2="3.302" y2="-2.4274" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-2.4274" x2="3.302" y2="-2.1226" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-2.1226" x2="2.2479" y2="-2.1226" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-1.4726" x2="2.2479" y2="-1.7774" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-1.7774" x2="3.302" y2="-1.7774" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-1.7774" x2="3.302" y2="-1.4726" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-1.4726" x2="2.2479" y2="-1.4726" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-0.8226" x2="2.2479" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-1.1274" x2="3.302" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-1.1274" x2="3.302" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-0.8226" x2="2.2479" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-0.1726" x2="2.2479" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-0.4774" x2="3.302" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-0.4774" x2="3.302" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-0.1726" x2="2.2479" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="0.4774" x2="2.2479" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="0.1726" x2="3.302" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="3.302" y1="0.1726" x2="3.302" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="3.302" y1="0.4774" x2="2.2479" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="1.1274" x2="2.2479" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="0.8226" x2="3.302" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="3.302" y1="0.8226" x2="3.302" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="3.302" y1="1.1274" x2="2.2479" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="1.7774" x2="2.2479" y2="1.4726" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="1.4726" x2="3.302" y2="1.4726" width="0.1524" layer="51"/>
<wire x1="3.302" y1="1.4726" x2="3.302" y2="1.7774" width="0.1524" layer="51"/>
<wire x1="3.302" y1="1.7774" x2="2.2479" y2="1.7774" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="2.4274" x2="2.2479" y2="2.1226" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="2.1226" x2="3.302" y2="2.1226" width="0.1524" layer="51"/>
<wire x1="3.302" y1="2.1226" x2="3.302" y2="2.4274" width="0.1524" layer="51"/>
<wire x1="3.302" y1="2.4274" x2="2.2479" y2="2.4274" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-2.5527" x2="2.2479" y2="-2.5527" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-2.5527" x2="2.2479" y2="2.5527" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="2.5527" x2="-2.2479" y2="2.5527" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="2.5527" x2="-2.2479" y2="-2.5527" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="2.5527" x2="-0.3048" y2="2.5527" width="0.1524" layer="51" curve="-180"/>
<text x="-3.6497" y="2.5036" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-1.6638" y1="-2.5527" x2="1.6638" y2="-2.5527" width="0.1524" layer="21"/>
<wire x1="1.6638" y1="2.5527" x2="-1.6638" y2="2.5527" width="0.1524" layer="21"/>
<wire x1="0.3048" y1="2.5527" x2="-0.3048" y2="2.5527" width="0.1524" layer="21" curve="-180"/>
<polygon width="0.0254" layer="21" pour="solid">
<vertex x="3.9116" y="-1.8155"/>
<vertex x="4.1656" y="-1.8155"/>
<vertex x="4.1656" y="-1.4345"/>
<vertex x="3.9116" y="-1.4345"/>
</polygon>
<text x="-3.6497" y="2.5036" size="1.27" layer="21" ratio="6">*</text>
<wire x1="-2.2479" y1="0" x2="-2.2479" y2="4.8387" width="0.1524" layer="48"/>
<wire x1="2.2479" y1="0" x2="2.2479" y2="4.8387" width="0.1524" layer="48"/>
<wire x1="-2.2479" y1="4.4577" x2="2.2479" y2="4.4577" width="0.1524" layer="48"/>
<wire x1="-2.2479" y1="4.4577" x2="-1.9939" y2="4.5847" width="0.1524" layer="48"/>
<wire x1="-2.2479" y1="4.4577" x2="-1.9939" y2="4.3307" width="0.1524" layer="48"/>
<wire x1="-1.9939" y1="4.5847" x2="-1.9939" y2="4.3307" width="0.1524" layer="48"/>
<wire x1="2.2479" y1="4.4577" x2="1.9939" y2="4.5847" width="0.1524" layer="48"/>
<wire x1="2.2479" y1="4.4577" x2="1.9939" y2="4.3307" width="0.1524" layer="48"/>
<wire x1="1.9939" y1="4.5847" x2="1.9939" y2="4.3307" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="0" x2="-3.302" y2="6.7437" width="0.1524" layer="48"/>
<wire x1="3.302" y1="0" x2="3.302" y2="6.7437" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="6.3627" x2="3.302" y2="6.3627" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="6.3627" x2="-3.048" y2="6.4897" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="6.3627" x2="-3.048" y2="6.2357" width="0.1524" layer="48"/>
<wire x1="-3.048" y1="6.4897" x2="-3.048" y2="6.2357" width="0.1524" layer="48"/>
<wire x1="3.302" y1="6.3627" x2="3.048" y2="6.4897" width="0.1524" layer="48"/>
<wire x1="3.302" y1="6.3627" x2="3.048" y2="6.2357" width="0.1524" layer="48"/>
<wire x1="3.048" y1="6.4897" x2="3.048" y2="6.2357" width="0.1524" layer="48"/>
<wire x1="0" y1="2.5527" x2="5.1689" y2="2.5527" width="0.1524" layer="48"/>
<wire x1="0" y1="-2.5527" x2="5.1689" y2="-2.5527" width="0.1524" layer="48"/>
<wire x1="4.7879" y1="2.5527" x2="4.7879" y2="-2.5527" width="0.1524" layer="48"/>
<wire x1="4.7879" y1="2.5527" x2="4.6609" y2="2.2987" width="0.1524" layer="48"/>
<wire x1="4.7879" y1="2.5527" x2="4.9149" y2="2.2987" width="0.1524" layer="48"/>
<wire x1="4.6609" y1="2.2987" x2="4.9149" y2="2.2987" width="0.1524" layer="48"/>
<wire x1="4.7879" y1="-2.5527" x2="4.6609" y2="-2.2987" width="0.1524" layer="48"/>
<wire x1="4.7879" y1="-2.5527" x2="4.9149" y2="-2.2987" width="0.1524" layer="48"/>
<wire x1="4.6609" y1="-2.2987" x2="4.9149" y2="-2.2987" width="0.1524" layer="48"/>
<wire x1="-2.8194" y1="2.275" x2="-5.7404" y2="2.275" width="0.1524" layer="48"/>
<wire x1="-2.8194" y1="1.625" x2="-5.7404" y2="1.625" width="0.1524" layer="48"/>
<wire x1="-5.3594" y1="2.275" x2="-5.3594" y2="3.545" width="0.1524" layer="48"/>
<wire x1="-5.3594" y1="1.625" x2="-5.3594" y2="0.355" width="0.1524" layer="48"/>
<wire x1="-5.3594" y1="2.275" x2="-5.4864" y2="2.529" width="0.1524" layer="48"/>
<wire x1="-5.3594" y1="2.275" x2="-5.2324" y2="2.529" width="0.1524" layer="48"/>
<wire x1="-5.4864" y1="2.529" x2="-5.2324" y2="2.529" width="0.1524" layer="48"/>
<wire x1="-5.3594" y1="1.625" x2="-5.4864" y2="1.371" width="0.1524" layer="48"/>
<wire x1="-5.3594" y1="1.625" x2="-5.2324" y2="1.371" width="0.1524" layer="48"/>
<wire x1="-5.4864" y1="1.371" x2="-5.2324" y2="1.371" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="0" x2="-3.302" y2="-4.8387" width="0.1524" layer="48"/>
<wire x1="-2.3368" y1="0" x2="-2.3368" y2="-4.8387" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="-4.4577" x2="-4.572" y2="-4.4577" width="0.1524" layer="48"/>
<wire x1="-2.3368" y1="-4.4577" x2="-1.0668" y2="-4.4577" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="-4.4577" x2="-3.556" y2="-4.3307" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="-4.4577" x2="-3.556" y2="-4.5847" width="0.1524" layer="48"/>
<wire x1="-3.556" y1="-4.3307" x2="-3.556" y2="-4.5847" width="0.1524" layer="48"/>
<wire x1="-2.3368" y1="-4.4577" x2="-2.0828" y2="-4.3307" width="0.1524" layer="48"/>
<wire x1="-2.3368" y1="-4.4577" x2="-2.0828" y2="-4.5847" width="0.1524" layer="48"/>
<wire x1="-2.0828" y1="-4.3307" x2="-2.0828" y2="-4.5847" width="0.1524" layer="48"/>
<text x="-15.2035" y="-7.6327" size="1.27" layer="48" ratio="6">Default Padstyle: RX66Y14D0T</text>
<text x="-15.5762" y="-9.5377" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX66Y14D0T</text>
<text x="-14.8136" y="-11.4427" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX60Y90D30P</text>
<text x="-14.8136" y="-13.3477" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX90Y60D30P</text>
<text x="-3.7543" y="4.9657" size="0.635" layer="48" ratio="4">.177in/4.496mm</text>
<text x="-3.4661" y="6.8707" size="0.635" layer="48" ratio="4">.26in/6.604mm</text>
<text x="5.2959" y="-0.3175" size="0.635" layer="48" ratio="4">.201in/5.105mm</text>
<text x="-16.8335" y="1.6325" size="0.635" layer="48" ratio="4">2.559055E-02in/.65mm</text>
<text x="-5.9974" y="-5.6007" size="0.635" layer="48" ratio="4">.03in/.762mm</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
</package>
<package name="PW16-M" library_version="10">
<smd name="1" x="-2.9718" y="2.275" dx="1.778" dy="0.3556" layer="1"/>
<smd name="2" x="-2.9718" y="1.625" dx="1.778" dy="0.3556" layer="1"/>
<smd name="3" x="-2.9718" y="0.975" dx="1.778" dy="0.3556" layer="1"/>
<smd name="4" x="-2.9718" y="0.325" dx="1.778" dy="0.3556" layer="1"/>
<smd name="5" x="-2.9718" y="-0.325" dx="1.778" dy="0.3556" layer="1"/>
<smd name="6" x="-2.9718" y="-0.975" dx="1.778" dy="0.3556" layer="1"/>
<smd name="7" x="-2.9718" y="-1.625" dx="1.778" dy="0.3556" layer="1"/>
<smd name="8" x="-2.9718" y="-2.275" dx="1.778" dy="0.3556" layer="1"/>
<smd name="9" x="2.9718" y="-2.275" dx="1.778" dy="0.3556" layer="1"/>
<smd name="10" x="2.9718" y="-1.625" dx="1.778" dy="0.3556" layer="1"/>
<smd name="11" x="2.9718" y="-0.975" dx="1.778" dy="0.3556" layer="1"/>
<smd name="12" x="2.9718" y="-0.325" dx="1.778" dy="0.3556" layer="1"/>
<smd name="13" x="2.9718" y="0.325" dx="1.778" dy="0.3556" layer="1"/>
<smd name="14" x="2.9718" y="0.975" dx="1.778" dy="0.3556" layer="1"/>
<smd name="15" x="2.9718" y="1.625" dx="1.778" dy="0.3556" layer="1"/>
<smd name="16" x="2.9718" y="2.275" dx="1.778" dy="0.3556" layer="1"/>
<wire x1="-2.2479" y1="2.1226" x2="-2.2479" y2="2.4274" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="2.4274" x2="-3.302" y2="2.4274" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="2.4274" x2="-3.302" y2="2.1226" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="2.1226" x2="-2.2479" y2="2.1226" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="1.4726" x2="-2.2479" y2="1.7774" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="1.7774" x2="-3.302" y2="1.7774" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="1.7774" x2="-3.302" y2="1.4726" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="1.4726" x2="-2.2479" y2="1.4726" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="0.8226" x2="-2.2479" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="1.1274" x2="-3.302" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="1.1274" x2="-3.302" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="0.8226" x2="-2.2479" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="0.1726" x2="-2.2479" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="0.4774" x2="-3.302" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="0.4774" x2="-3.302" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="0.1726" x2="-2.2479" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-0.4774" x2="-2.2479" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-0.1726" x2="-3.302" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-0.1726" x2="-3.302" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-0.4774" x2="-2.2479" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-1.1274" x2="-2.2479" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-0.8226" x2="-3.302" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-0.8226" x2="-3.302" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-1.1274" x2="-2.2479" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-1.7774" x2="-2.2479" y2="-1.4726" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-1.4726" x2="-3.302" y2="-1.4726" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-1.4726" x2="-3.302" y2="-1.7774" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-1.7774" x2="-2.2479" y2="-1.7774" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-2.4274" x2="-2.2479" y2="-2.1226" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-2.1226" x2="-3.302" y2="-2.1226" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-2.1226" x2="-3.302" y2="-2.4274" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-2.4274" x2="-2.2479" y2="-2.4274" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-2.1226" x2="2.2479" y2="-2.4274" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-2.4274" x2="3.302" y2="-2.4274" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-2.4274" x2="3.302" y2="-2.1226" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-2.1226" x2="2.2479" y2="-2.1226" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-1.4726" x2="2.2479" y2="-1.7774" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-1.7774" x2="3.302" y2="-1.7774" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-1.7774" x2="3.302" y2="-1.4726" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-1.4726" x2="2.2479" y2="-1.4726" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-0.8226" x2="2.2479" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-1.1274" x2="3.302" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-1.1274" x2="3.302" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-0.8226" x2="2.2479" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-0.1726" x2="2.2479" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-0.4774" x2="3.302" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-0.4774" x2="3.302" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-0.1726" x2="2.2479" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="0.4774" x2="2.2479" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="0.1726" x2="3.302" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="3.302" y1="0.1726" x2="3.302" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="3.302" y1="0.4774" x2="2.2479" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="1.1274" x2="2.2479" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="0.8226" x2="3.302" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="3.302" y1="0.8226" x2="3.302" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="3.302" y1="1.1274" x2="2.2479" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="1.7774" x2="2.2479" y2="1.4726" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="1.4726" x2="3.302" y2="1.4726" width="0.1524" layer="51"/>
<wire x1="3.302" y1="1.4726" x2="3.302" y2="1.7774" width="0.1524" layer="51"/>
<wire x1="3.302" y1="1.7774" x2="2.2479" y2="1.7774" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="2.4274" x2="2.2479" y2="2.1226" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="2.1226" x2="3.302" y2="2.1226" width="0.1524" layer="51"/>
<wire x1="3.302" y1="2.1226" x2="3.302" y2="2.4274" width="0.1524" layer="51"/>
<wire x1="3.302" y1="2.4274" x2="2.2479" y2="2.4274" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-2.5527" x2="2.2479" y2="-2.5527" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-2.5527" x2="2.2479" y2="2.5527" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="2.5527" x2="-2.2479" y2="2.5527" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="2.5527" x2="-2.2479" y2="-2.5527" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="2.5527" x2="-0.3048" y2="2.5527" width="0.1524" layer="51" curve="-180"/>
<text x="-2.4432" y="1.2065" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-1.8394" y1="-2.6797" x2="1.8394" y2="-2.6797" width="0.1524" layer="21"/>
<wire x1="1.8394" y1="2.6797" x2="-1.8394" y2="2.6797" width="0.1524" layer="21"/>
<polygon width="0.0254" layer="21" pour="solid">
<vertex x="4.1148" y="-1.8155"/>
<vertex x="4.3688" y="-1.8155"/>
<vertex x="4.3688" y="-1.4345"/>
<vertex x="4.1148" y="-1.4345"/>
</polygon>
<text x="-3.8021" y="2.5036" size="1.27" layer="21" ratio="6">*</text>
<wire x1="-2.2479" y1="0" x2="-2.2479" y2="4.8387" width="0.1524" layer="48"/>
<wire x1="2.2479" y1="0" x2="2.2479" y2="4.8387" width="0.1524" layer="48"/>
<wire x1="-2.2479" y1="4.4577" x2="2.2479" y2="4.4577" width="0.1524" layer="48"/>
<wire x1="-2.2479" y1="4.4577" x2="-1.9939" y2="4.5847" width="0.1524" layer="48"/>
<wire x1="-2.2479" y1="4.4577" x2="-1.9939" y2="4.3307" width="0.1524" layer="48"/>
<wire x1="-1.9939" y1="4.5847" x2="-1.9939" y2="4.3307" width="0.1524" layer="48"/>
<wire x1="2.2479" y1="4.4577" x2="1.9939" y2="4.5847" width="0.1524" layer="48"/>
<wire x1="2.2479" y1="4.4577" x2="1.9939" y2="4.3307" width="0.1524" layer="48"/>
<wire x1="1.9939" y1="4.5847" x2="1.9939" y2="4.3307" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="0" x2="-3.302" y2="6.7437" width="0.1524" layer="48"/>
<wire x1="3.302" y1="0" x2="3.302" y2="6.7437" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="6.3627" x2="3.302" y2="6.3627" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="6.3627" x2="-3.048" y2="6.4897" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="6.3627" x2="-3.048" y2="6.2357" width="0.1524" layer="48"/>
<wire x1="-3.048" y1="6.4897" x2="-3.048" y2="6.2357" width="0.1524" layer="48"/>
<wire x1="3.302" y1="6.3627" x2="3.048" y2="6.4897" width="0.1524" layer="48"/>
<wire x1="3.302" y1="6.3627" x2="3.048" y2="6.2357" width="0.1524" layer="48"/>
<wire x1="3.048" y1="6.4897" x2="3.048" y2="6.2357" width="0.1524" layer="48"/>
<wire x1="0" y1="2.5527" x2="5.1689" y2="2.5527" width="0.1524" layer="48"/>
<wire x1="0" y1="-2.5527" x2="5.1689" y2="-2.5527" width="0.1524" layer="48"/>
<wire x1="4.7879" y1="2.5527" x2="4.7879" y2="-2.5527" width="0.1524" layer="48"/>
<wire x1="4.7879" y1="2.5527" x2="4.6609" y2="2.2987" width="0.1524" layer="48"/>
<wire x1="4.7879" y1="2.5527" x2="4.9149" y2="2.2987" width="0.1524" layer="48"/>
<wire x1="4.6609" y1="2.2987" x2="4.9149" y2="2.2987" width="0.1524" layer="48"/>
<wire x1="4.7879" y1="-2.5527" x2="4.6609" y2="-2.2987" width="0.1524" layer="48"/>
<wire x1="4.7879" y1="-2.5527" x2="4.9149" y2="-2.2987" width="0.1524" layer="48"/>
<wire x1="4.6609" y1="-2.2987" x2="4.9149" y2="-2.2987" width="0.1524" layer="48"/>
<wire x1="-2.9718" y1="2.275" x2="-5.8928" y2="2.275" width="0.1524" layer="48"/>
<wire x1="-2.9718" y1="1.625" x2="-5.8928" y2="1.625" width="0.1524" layer="48"/>
<wire x1="-5.5118" y1="2.275" x2="-5.5118" y2="3.545" width="0.1524" layer="48"/>
<wire x1="-5.5118" y1="1.625" x2="-5.5118" y2="0.355" width="0.1524" layer="48"/>
<wire x1="-5.5118" y1="2.275" x2="-5.6388" y2="2.529" width="0.1524" layer="48"/>
<wire x1="-5.5118" y1="2.275" x2="-5.3848" y2="2.529" width="0.1524" layer="48"/>
<wire x1="-5.6388" y1="2.529" x2="-5.3848" y2="2.529" width="0.1524" layer="48"/>
<wire x1="-5.5118" y1="1.625" x2="-5.6388" y2="1.371" width="0.1524" layer="48"/>
<wire x1="-5.5118" y1="1.625" x2="-5.3848" y2="1.371" width="0.1524" layer="48"/>
<wire x1="-5.6388" y1="1.371" x2="-5.3848" y2="1.371" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="0" x2="-3.302" y2="-4.8387" width="0.1524" layer="48"/>
<wire x1="-2.54" y1="0" x2="-2.54" y2="-4.8387" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="-4.4577" x2="-4.572" y2="-4.4577" width="0.1524" layer="48"/>
<wire x1="-2.54" y1="-4.4577" x2="-1.27" y2="-4.4577" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="-4.4577" x2="-3.556" y2="-4.3307" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="-4.4577" x2="-3.556" y2="-4.5847" width="0.1524" layer="48"/>
<wire x1="-3.556" y1="-4.3307" x2="-3.556" y2="-4.5847" width="0.1524" layer="48"/>
<wire x1="-2.54" y1="-4.4577" x2="-2.286" y2="-4.3307" width="0.1524" layer="48"/>
<wire x1="-2.54" y1="-4.4577" x2="-2.286" y2="-4.5847" width="0.1524" layer="48"/>
<wire x1="-2.286" y1="-4.3307" x2="-2.286" y2="-4.5847" width="0.1524" layer="48"/>
<text x="-15.2035" y="-7.6327" size="1.27" layer="48" ratio="6">Default Padstyle: RX70Y14D0T</text>
<text x="-15.5762" y="-9.1567" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX70Y14D0T</text>
<text x="-14.8136" y="-13.7287" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX60Y90D30P</text>
<text x="-14.8136" y="-15.2527" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX90Y60D30P</text>
<text x="-4.0424" y="4.9657" size="0.635" layer="48" ratio="4">0.177in/4.496mm</text>
<text x="-3.7543" y="6.8707" size="0.635" layer="48" ratio="4">0.26in/6.604mm</text>
<text x="5.2959" y="-0.3175" size="0.635" layer="48" ratio="4">0.201in/5.105mm</text>
<text x="-13.5284" y="1.6325" size="0.635" layer="48" ratio="4">0.026in/0.65mm</text>
<text x="-6.6753" y="-5.6007" size="0.635" layer="48" ratio="4">0.03in/0.762mm</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
</package>
<package name="PW16-L" library_version="10">
<smd name="1" x="-2.8702" y="2.275" dx="1.1684" dy="0.3048" layer="1"/>
<smd name="2" x="-2.8702" y="1.625" dx="1.1684" dy="0.3048" layer="1"/>
<smd name="3" x="-2.8702" y="0.975" dx="1.1684" dy="0.3048" layer="1"/>
<smd name="4" x="-2.8702" y="0.325" dx="1.1684" dy="0.3048" layer="1"/>
<smd name="5" x="-2.8702" y="-0.325" dx="1.1684" dy="0.3048" layer="1"/>
<smd name="6" x="-2.8702" y="-0.975" dx="1.1684" dy="0.3048" layer="1"/>
<smd name="7" x="-2.8702" y="-1.625" dx="1.1684" dy="0.3048" layer="1"/>
<smd name="8" x="-2.8702" y="-2.275" dx="1.1684" dy="0.3048" layer="1"/>
<smd name="9" x="2.8702" y="-2.275" dx="1.1684" dy="0.3048" layer="1"/>
<smd name="10" x="2.8702" y="-1.625" dx="1.1684" dy="0.3048" layer="1"/>
<smd name="11" x="2.8702" y="-0.975" dx="1.1684" dy="0.3048" layer="1"/>
<smd name="12" x="2.8702" y="-0.325" dx="1.1684" dy="0.3048" layer="1"/>
<smd name="13" x="2.8702" y="0.325" dx="1.1684" dy="0.3048" layer="1"/>
<smd name="14" x="2.8702" y="0.975" dx="1.1684" dy="0.3048" layer="1"/>
<smd name="15" x="2.8702" y="1.625" dx="1.1684" dy="0.3048" layer="1"/>
<smd name="16" x="2.8702" y="2.275" dx="1.1684" dy="0.3048" layer="1"/>
<wire x1="-2.2479" y1="2.1226" x2="-2.2479" y2="2.4274" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="2.4274" x2="-3.302" y2="2.4274" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="2.4274" x2="-3.302" y2="2.1226" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="2.1226" x2="-2.2479" y2="2.1226" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="1.4726" x2="-2.2479" y2="1.7774" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="1.7774" x2="-3.302" y2="1.7774" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="1.7774" x2="-3.302" y2="1.4726" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="1.4726" x2="-2.2479" y2="1.4726" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="0.8226" x2="-2.2479" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="1.1274" x2="-3.302" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="1.1274" x2="-3.302" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="0.8226" x2="-2.2479" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="0.1726" x2="-2.2479" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="0.4774" x2="-3.302" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="0.4774" x2="-3.302" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="0.1726" x2="-2.2479" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-0.4774" x2="-2.2479" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-0.1726" x2="-3.302" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-0.1726" x2="-3.302" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-0.4774" x2="-2.2479" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-1.1274" x2="-2.2479" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-0.8226" x2="-3.302" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-0.8226" x2="-3.302" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-1.1274" x2="-2.2479" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-1.7774" x2="-2.2479" y2="-1.4726" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-1.4726" x2="-3.302" y2="-1.4726" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-1.4726" x2="-3.302" y2="-1.7774" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-1.7774" x2="-2.2479" y2="-1.7774" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-2.4274" x2="-2.2479" y2="-2.1226" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-2.1226" x2="-3.302" y2="-2.1226" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-2.1226" x2="-3.302" y2="-2.4274" width="0.1524" layer="51"/>
<wire x1="-3.302" y1="-2.4274" x2="-2.2479" y2="-2.4274" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-2.1226" x2="2.2479" y2="-2.4274" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-2.4274" x2="3.302" y2="-2.4274" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-2.4274" x2="3.302" y2="-2.1226" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-2.1226" x2="2.2479" y2="-2.1226" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-1.4726" x2="2.2479" y2="-1.7774" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-1.7774" x2="3.302" y2="-1.7774" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-1.7774" x2="3.302" y2="-1.4726" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-1.4726" x2="2.2479" y2="-1.4726" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-0.8226" x2="2.2479" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-1.1274" x2="3.302" y2="-1.1274" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-1.1274" x2="3.302" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-0.8226" x2="2.2479" y2="-0.8226" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-0.1726" x2="2.2479" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-0.4774" x2="3.302" y2="-0.4774" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-0.4774" x2="3.302" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="3.302" y1="-0.1726" x2="2.2479" y2="-0.1726" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="0.4774" x2="2.2479" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="0.1726" x2="3.302" y2="0.1726" width="0.1524" layer="51"/>
<wire x1="3.302" y1="0.1726" x2="3.302" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="3.302" y1="0.4774" x2="2.2479" y2="0.4774" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="1.1274" x2="2.2479" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="0.8226" x2="3.302" y2="0.8226" width="0.1524" layer="51"/>
<wire x1="3.302" y1="0.8226" x2="3.302" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="3.302" y1="1.1274" x2="2.2479" y2="1.1274" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="1.7774" x2="2.2479" y2="1.4726" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="1.4726" x2="3.302" y2="1.4726" width="0.1524" layer="51"/>
<wire x1="3.302" y1="1.4726" x2="3.302" y2="1.7774" width="0.1524" layer="51"/>
<wire x1="3.302" y1="1.7774" x2="2.2479" y2="1.7774" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="2.4274" x2="2.2479" y2="2.1226" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="2.1226" x2="3.302" y2="2.1226" width="0.1524" layer="51"/>
<wire x1="3.302" y1="2.1226" x2="3.302" y2="2.4274" width="0.1524" layer="51"/>
<wire x1="3.302" y1="2.4274" x2="2.2479" y2="2.4274" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="-2.5527" x2="2.2479" y2="-2.5527" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="-2.5527" x2="2.2479" y2="2.5527" width="0.1524" layer="51"/>
<wire x1="2.2479" y1="2.5527" x2="-2.2479" y2="2.5527" width="0.1524" layer="51"/>
<wire x1="-2.2479" y1="2.5527" x2="-2.2479" y2="-2.5527" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="2.5527" x2="-0.3048" y2="2.5527" width="0.1524" layer="51" curve="-180"/>
<text x="-2.4432" y="1.2065" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-2.0691" y1="-2.6797" x2="2.0691" y2="-2.6797" width="0.1524" layer="21"/>
<wire x1="2.0691" y1="2.6797" x2="-2.0691" y2="2.6797" width="0.1524" layer="21"/>
<polygon width="0.0254" layer="21" pour="solid">
<vertex x="3.7084" y="-1.8155"/>
<vertex x="3.9624" y="-1.8155"/>
<vertex x="3.9624" y="-1.4345"/>
<vertex x="3.7084" y="-1.4345"/>
</polygon>
<text x="-3.7005" y="2.4528" size="1.27" layer="21" ratio="6">*</text>
<wire x1="-2.2479" y1="0" x2="-2.2479" y2="4.8387" width="0.1524" layer="48"/>
<wire x1="2.2479" y1="0" x2="2.2479" y2="4.8387" width="0.1524" layer="48"/>
<wire x1="-2.2479" y1="4.4577" x2="2.2479" y2="4.4577" width="0.1524" layer="48"/>
<wire x1="-2.2479" y1="4.4577" x2="-1.9939" y2="4.5847" width="0.1524" layer="48"/>
<wire x1="-2.2479" y1="4.4577" x2="-1.9939" y2="4.3307" width="0.1524" layer="48"/>
<wire x1="-1.9939" y1="4.5847" x2="-1.9939" y2="4.3307" width="0.1524" layer="48"/>
<wire x1="2.2479" y1="4.4577" x2="1.9939" y2="4.5847" width="0.1524" layer="48"/>
<wire x1="2.2479" y1="4.4577" x2="1.9939" y2="4.3307" width="0.1524" layer="48"/>
<wire x1="1.9939" y1="4.5847" x2="1.9939" y2="4.3307" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="0" x2="-3.302" y2="6.7437" width="0.1524" layer="48"/>
<wire x1="3.302" y1="0" x2="3.302" y2="6.7437" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="6.3627" x2="3.302" y2="6.3627" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="6.3627" x2="-3.048" y2="6.4897" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="6.3627" x2="-3.048" y2="6.2357" width="0.1524" layer="48"/>
<wire x1="-3.048" y1="6.4897" x2="-3.048" y2="6.2357" width="0.1524" layer="48"/>
<wire x1="3.302" y1="6.3627" x2="3.048" y2="6.4897" width="0.1524" layer="48"/>
<wire x1="3.302" y1="6.3627" x2="3.048" y2="6.2357" width="0.1524" layer="48"/>
<wire x1="3.048" y1="6.4897" x2="3.048" y2="6.2357" width="0.1524" layer="48"/>
<wire x1="0" y1="2.5527" x2="5.1689" y2="2.5527" width="0.1524" layer="48"/>
<wire x1="0" y1="-2.5527" x2="5.1689" y2="-2.5527" width="0.1524" layer="48"/>
<wire x1="4.7879" y1="2.5527" x2="4.7879" y2="-2.5527" width="0.1524" layer="48"/>
<wire x1="4.7879" y1="2.5527" x2="4.6609" y2="2.2987" width="0.1524" layer="48"/>
<wire x1="4.7879" y1="2.5527" x2="4.9149" y2="2.2987" width="0.1524" layer="48"/>
<wire x1="4.6609" y1="2.2987" x2="4.9149" y2="2.2987" width="0.1524" layer="48"/>
<wire x1="4.7879" y1="-2.5527" x2="4.6609" y2="-2.2987" width="0.1524" layer="48"/>
<wire x1="4.7879" y1="-2.5527" x2="4.9149" y2="-2.2987" width="0.1524" layer="48"/>
<wire x1="4.6609" y1="-2.2987" x2="4.9149" y2="-2.2987" width="0.1524" layer="48"/>
<wire x1="-2.8702" y1="2.275" x2="-5.7912" y2="2.275" width="0.1524" layer="48"/>
<wire x1="-2.8702" y1="1.625" x2="-5.7912" y2="1.625" width="0.1524" layer="48"/>
<wire x1="-5.4102" y1="2.275" x2="-5.4102" y2="3.545" width="0.1524" layer="48"/>
<wire x1="-5.4102" y1="1.625" x2="-5.4102" y2="0.355" width="0.1524" layer="48"/>
<wire x1="-5.4102" y1="2.275" x2="-5.5372" y2="2.529" width="0.1524" layer="48"/>
<wire x1="-5.4102" y1="2.275" x2="-5.2832" y2="2.529" width="0.1524" layer="48"/>
<wire x1="-5.5372" y1="2.529" x2="-5.2832" y2="2.529" width="0.1524" layer="48"/>
<wire x1="-5.4102" y1="1.625" x2="-5.5372" y2="1.371" width="0.1524" layer="48"/>
<wire x1="-5.4102" y1="1.625" x2="-5.2832" y2="1.371" width="0.1524" layer="48"/>
<wire x1="-5.5372" y1="1.371" x2="-5.2832" y2="1.371" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="0" x2="-3.302" y2="-4.8387" width="0.1524" layer="48"/>
<wire x1="-2.54" y1="0" x2="-2.54" y2="-4.8387" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="-4.4577" x2="-4.572" y2="-4.4577" width="0.1524" layer="48"/>
<wire x1="-2.54" y1="-4.4577" x2="-1.27" y2="-4.4577" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="-4.4577" x2="-3.556" y2="-4.3307" width="0.1524" layer="48"/>
<wire x1="-3.302" y1="-4.4577" x2="-3.556" y2="-4.5847" width="0.1524" layer="48"/>
<wire x1="-3.556" y1="-4.3307" x2="-3.556" y2="-4.5847" width="0.1524" layer="48"/>
<wire x1="-2.54" y1="-4.4577" x2="-2.286" y2="-4.3307" width="0.1524" layer="48"/>
<wire x1="-2.54" y1="-4.4577" x2="-2.286" y2="-4.5847" width="0.1524" layer="48"/>
<wire x1="-2.286" y1="-4.3307" x2="-2.286" y2="-4.5847" width="0.1524" layer="48"/>
<text x="-15.2035" y="-7.6327" size="1.27" layer="48" ratio="6">Default Padstyle: RX46Y12D0T</text>
<text x="-15.5762" y="-9.1567" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX46Y12D0T</text>
<text x="-14.8136" y="-13.7287" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX60Y90D30P</text>
<text x="-14.8136" y="-15.2527" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX90Y60D30P</text>
<text x="-4.0424" y="4.9657" size="0.635" layer="48" ratio="4">0.177in/4.496mm</text>
<text x="-3.7543" y="6.8707" size="0.635" layer="48" ratio="4">0.26in/6.604mm</text>
<text x="5.2959" y="-0.3175" size="0.635" layer="48" ratio="4">0.201in/5.105mm</text>
<text x="-13.4268" y="1.6325" size="0.635" layer="48" ratio="4">0.026in/0.65mm</text>
<text x="-6.6753" y="-5.6007" size="0.635" layer="48" ratio="4">0.03in/0.762mm</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
</package>
<package name="DGS10" library_version="12">
<smd name="1" x="-2.0955" y="1" dx="1.5748" dy="0.2794" layer="1"/>
<smd name="2" x="-2.0955" y="0.5" dx="1.5748" dy="0.2794" layer="1"/>
<smd name="3" x="-2.0955" y="0" dx="1.5748" dy="0.2794" layer="1"/>
<smd name="4" x="-2.0955" y="-0.5" dx="1.5748" dy="0.2794" layer="1"/>
<smd name="5" x="-2.0955" y="-1" dx="1.5748" dy="0.2794" layer="1"/>
<smd name="6" x="2.0955" y="-1" dx="1.5748" dy="0.2794" layer="1"/>
<smd name="7" x="2.0955" y="-0.5" dx="1.5748" dy="0.2794" layer="1"/>
<smd name="8" x="2.0955" y="0" dx="1.5748" dy="0.2794" layer="1"/>
<smd name="9" x="2.0955" y="0.5" dx="1.5748" dy="0.2794" layer="1"/>
<smd name="10" x="2.0955" y="1" dx="1.5748" dy="0.2794" layer="1"/>
<wire x1="-1.5494" y1="0.8603" x2="-1.5494" y2="1.1397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="1.1397" x2="-2.5273" y2="1.1397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="1.1397" x2="-2.5273" y2="0.8603" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="0.8603" x2="-1.5494" y2="0.8603" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="0.3603" x2="-1.5494" y2="0.6397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="0.6397" x2="-2.5273" y2="0.6397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="0.6397" x2="-2.5273" y2="0.3603" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="0.3603" x2="-1.5494" y2="0.3603" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-0.1397" x2="-1.5494" y2="0.1397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="0.1397" x2="-2.5273" y2="0.1397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="0.1397" x2="-2.5273" y2="-0.1397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="-0.1397" x2="-1.5494" y2="-0.1397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-0.6397" x2="-1.5494" y2="-0.3603" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-0.3603" x2="-2.5273" y2="-0.3603" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="-0.3603" x2="-2.5273" y2="-0.6397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="-0.6397" x2="-1.5494" y2="-0.6397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-1.1397" x2="-1.5494" y2="-0.8603" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-0.8603" x2="-2.5273" y2="-0.8603" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="-0.8603" x2="-2.5273" y2="-1.1397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="-1.1397" x2="-1.5494" y2="-1.1397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-0.8603" x2="1.5494" y2="-1.1397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-1.1397" x2="2.5273" y2="-1.1397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="-1.1397" x2="2.5273" y2="-0.8603" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="-0.8603" x2="1.5494" y2="-0.8603" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-0.3603" x2="1.5494" y2="-0.6397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-0.6397" x2="2.5273" y2="-0.6397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="-0.6397" x2="2.5273" y2="-0.3603" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="-0.3603" x2="1.5494" y2="-0.3603" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="0.1397" x2="1.5494" y2="-0.1397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-0.1397" x2="2.5273" y2="-0.1397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="-0.1397" x2="2.5273" y2="0.1397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="0.1397" x2="1.5494" y2="0.1397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="0.6397" x2="1.5494" y2="0.3603" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="0.3603" x2="2.5273" y2="0.3603" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="0.3603" x2="2.5273" y2="0.6397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="0.6397" x2="1.5494" y2="0.6397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="1.1397" x2="1.5494" y2="0.8603" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="0.8603" x2="2.5273" y2="0.8603" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="0.8603" x2="2.5273" y2="1.1397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="1.1397" x2="1.5494" y2="1.1397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-1.5494" x2="1.5494" y2="-1.5494" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-1.5494" x2="1.5494" y2="1.5494" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="1.5494" x2="-1.5494" y2="1.5494" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="1.5494" x2="-1.5494" y2="-1.5494" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="1.5494" x2="-0.3048" y2="1.5494" width="0.1524" layer="51" curve="-180"/>
<text x="-2.9258" y="1.1524" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-1.5494" y1="-1.5494" x2="1.5494" y2="-1.5494" width="0.1524" layer="21"/>
<wire x1="1.5494" y1="1.5494" x2="-1.5494" y2="1.5494" width="0.1524" layer="21"/>
<wire x1="0.3048" y1="1.5494" x2="-0.3048" y2="1.5494" width="0.1524" layer="21" curve="-180"/>
<polygon width="0.0254" layer="21" pour="solid">
<vertex x="3.1369" y="0.8095"/>
<vertex x="3.3909" y="0.8095"/>
<vertex x="3.3909" y="1.1905"/>
<vertex x="3.1369" y="1.1905"/>
</polygon>
<text x="-2.9258" y="1.1524" size="1.27" layer="21" ratio="6">*</text>
<wire x1="-1.5494" y1="0" x2="-1.5494" y2="3.8354" width="0.1524" layer="48"/>
<wire x1="1.5494" y1="0" x2="1.5494" y2="3.8354" width="0.1524" layer="48"/>
<wire x1="-1.5494" y1="3.4544" x2="-2.8194" y2="3.4544" width="0.1524" layer="48"/>
<wire x1="1.5494" y1="3.4544" x2="2.8194" y2="3.4544" width="0.1524" layer="48"/>
<wire x1="-1.5494" y1="3.4544" x2="-1.8034" y2="3.5814" width="0.1524" layer="48"/>
<wire x1="-1.5494" y1="3.4544" x2="-1.8034" y2="3.3274" width="0.1524" layer="48"/>
<wire x1="-1.8034" y1="3.5814" x2="-1.8034" y2="3.3274" width="0.1524" layer="48"/>
<wire x1="1.5494" y1="3.4544" x2="1.8034" y2="3.5814" width="0.1524" layer="48"/>
<wire x1="1.5494" y1="3.4544" x2="1.8034" y2="3.3274" width="0.1524" layer="48"/>
<wire x1="1.8034" y1="3.5814" x2="1.8034" y2="3.3274" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="0" x2="-2.5273" y2="5.7404" width="0.1524" layer="48"/>
<wire x1="2.5273" y1="0" x2="2.5273" y2="5.7404" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="5.3594" x2="2.5273" y2="5.3594" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="5.3594" x2="-2.2733" y2="5.4864" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="5.3594" x2="-2.2733" y2="5.2324" width="0.1524" layer="48"/>
<wire x1="-2.2733" y1="5.4864" x2="-2.2733" y2="5.2324" width="0.1524" layer="48"/>
<wire x1="2.5273" y1="5.3594" x2="2.2733" y2="5.4864" width="0.1524" layer="48"/>
<wire x1="2.5273" y1="5.3594" x2="2.2733" y2="5.2324" width="0.1524" layer="48"/>
<wire x1="2.2733" y1="5.4864" x2="2.2733" y2="5.2324" width="0.1524" layer="48"/>
<wire x1="0" y1="1.5494" x2="4.4704" y2="1.5494" width="0.1524" layer="48"/>
<wire x1="0" y1="-1.5494" x2="4.4704" y2="-1.5494" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="1.5494" x2="4.0894" y2="2.8194" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="-1.5494" x2="4.0894" y2="-2.8194" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="1.5494" x2="3.9624" y2="1.8034" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="1.5494" x2="4.2164" y2="1.8034" width="0.1524" layer="48"/>
<wire x1="3.9624" y1="1.8034" x2="4.2164" y2="1.8034" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="-1.5494" x2="3.9624" y2="-1.8034" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="-1.5494" x2="4.2164" y2="-1.8034" width="0.1524" layer="48"/>
<wire x1="3.9624" y1="-1.8034" x2="4.2164" y2="-1.8034" width="0.1524" layer="48"/>
<wire x1="-2.0955" y1="1" x2="-5.0165" y2="1" width="0.1524" layer="48"/>
<wire x1="-2.0955" y1="0.5" x2="-5.0165" y2="0.5" width="0.1524" layer="48"/>
<wire x1="-4.6355" y1="1" x2="-4.6355" y2="2.27" width="0.1524" layer="48"/>
<wire x1="-4.6355" y1="0.5" x2="-4.6355" y2="-0.77" width="0.1524" layer="48"/>
<wire x1="-4.6355" y1="1" x2="-4.7625" y2="1.254" width="0.1524" layer="48"/>
<wire x1="-4.6355" y1="1" x2="-4.5085" y2="1.254" width="0.1524" layer="48"/>
<wire x1="-4.7625" y1="1.254" x2="-4.5085" y2="1.254" width="0.1524" layer="48"/>
<wire x1="-4.6355" y1="0.5" x2="-4.7625" y2="0.246" width="0.1524" layer="48"/>
<wire x1="-4.6355" y1="0.5" x2="-4.5085" y2="0.246" width="0.1524" layer="48"/>
<wire x1="-4.7625" y1="0.246" x2="-4.5085" y2="0.246" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="0" x2="-2.5273" y2="-3.8354" width="0.1524" layer="48"/>
<wire x1="-1.6637" y1="0" x2="-1.6637" y2="-3.8354" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="-3.4544" x2="-3.7973" y2="-3.4544" width="0.1524" layer="48"/>
<wire x1="-1.6637" y1="-3.4544" x2="-0.3937" y2="-3.4544" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="-3.4544" x2="-2.7813" y2="-3.3274" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="-3.4544" x2="-2.7813" y2="-3.5814" width="0.1524" layer="48"/>
<wire x1="-2.7813" y1="-3.3274" x2="-2.7813" y2="-3.5814" width="0.1524" layer="48"/>
<wire x1="-1.6637" y1="-3.4544" x2="-1.4097" y2="-3.3274" width="0.1524" layer="48"/>
<wire x1="-1.6637" y1="-3.4544" x2="-1.4097" y2="-3.5814" width="0.1524" layer="48"/>
<wire x1="-1.4097" y1="-3.3274" x2="-1.4097" y2="-3.5814" width="0.1524" layer="48"/>
<text x="-15.2035" y="-6.6294" size="1.27" layer="48" ratio="6">Default Padstyle: RX62Y11D0T</text>
<text x="-15.5762" y="-8.5344" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX62Y11D0T</text>
<text x="-14.8136" y="-10.4394" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX60Y90D30P</text>
<text x="-14.8136" y="-12.3444" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX90Y60D30P</text>
<text x="-3.7543" y="3.9624" size="0.635" layer="48" ratio="4">.122in/3.099mm</text>
<text x="-3.7543" y="5.8674" size="0.635" layer="48" ratio="4">.199in/5.055mm</text>
<text x="4.5974" y="-0.3175" size="0.635" layer="48" ratio="4">.122in/3.099mm</text>
<text x="-15.5334" y="0.4325" size="0.635" layer="48" ratio="4">1.968504E-02in/.5mm</text>
<text x="-5.5616" y="-4.5974" size="0.635" layer="48" ratio="4">.028in/.711mm</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
</package>
<package name="DGS10-M" library_version="12">
<smd name="1" x="-2.3177" y="1" dx="1.5367" dy="0.2794" layer="1"/>
<smd name="2" x="-2.3177" y="0.5" dx="1.5367" dy="0.2794" layer="1"/>
<smd name="3" x="-2.3177" y="0" dx="1.5367" dy="0.2794" layer="1"/>
<smd name="4" x="-2.3177" y="-0.5" dx="1.5367" dy="0.2794" layer="1"/>
<smd name="5" x="-2.3177" y="-1" dx="1.5367" dy="0.2794" layer="1"/>
<smd name="6" x="2.3177" y="-1" dx="1.5367" dy="0.2794" layer="1"/>
<smd name="7" x="2.3177" y="-0.5" dx="1.5367" dy="0.2794" layer="1"/>
<smd name="8" x="2.3177" y="0" dx="1.5367" dy="0.2794" layer="1"/>
<smd name="9" x="2.3177" y="0.5" dx="1.5367" dy="0.2794" layer="1"/>
<smd name="10" x="2.3177" y="1" dx="1.5367" dy="0.2794" layer="1"/>
<wire x1="-1.5494" y1="0.8603" x2="-1.5494" y2="1.1397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="1.1397" x2="-2.5273" y2="1.1397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="1.1397" x2="-2.5273" y2="0.8603" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="0.8603" x2="-1.5494" y2="0.8603" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="0.3603" x2="-1.5494" y2="0.6397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="0.6397" x2="-2.5273" y2="0.6397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="0.6397" x2="-2.5273" y2="0.3603" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="0.3603" x2="-1.5494" y2="0.3603" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-0.1397" x2="-1.5494" y2="0.1397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="0.1397" x2="-2.5273" y2="0.1397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="0.1397" x2="-2.5273" y2="-0.1397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="-0.1397" x2="-1.5494" y2="-0.1397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-0.6397" x2="-1.5494" y2="-0.3603" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-0.3603" x2="-2.5273" y2="-0.3603" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="-0.3603" x2="-2.5273" y2="-0.6397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="-0.6397" x2="-1.5494" y2="-0.6397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-1.1397" x2="-1.5494" y2="-0.8603" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-0.8603" x2="-2.5273" y2="-0.8603" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="-0.8603" x2="-2.5273" y2="-1.1397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="-1.1397" x2="-1.5494" y2="-1.1397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-0.8603" x2="1.5494" y2="-1.1397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-1.1397" x2="2.5273" y2="-1.1397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="-1.1397" x2="2.5273" y2="-0.8603" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="-0.8603" x2="1.5494" y2="-0.8603" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-0.3603" x2="1.5494" y2="-0.6397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-0.6397" x2="2.5273" y2="-0.6397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="-0.6397" x2="2.5273" y2="-0.3603" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="-0.3603" x2="1.5494" y2="-0.3603" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="0.1397" x2="1.5494" y2="-0.1397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-0.1397" x2="2.5273" y2="-0.1397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="-0.1397" x2="2.5273" y2="0.1397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="0.1397" x2="1.5494" y2="0.1397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="0.6397" x2="1.5494" y2="0.3603" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="0.3603" x2="2.5273" y2="0.3603" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="0.3603" x2="2.5273" y2="0.6397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="0.6397" x2="1.5494" y2="0.6397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="1.1397" x2="1.5494" y2="0.8603" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="0.8603" x2="2.5273" y2="0.8603" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="0.8603" x2="2.5273" y2="1.1397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="1.1397" x2="1.5494" y2="1.1397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-1.5494" x2="1.5494" y2="-1.5494" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-1.5494" x2="1.5494" y2="1.5494" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="1.5494" x2="-1.5494" y2="1.5494" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="1.5494" x2="-1.5494" y2="-1.5494" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="1.5494" x2="-0.3048" y2="1.5494" width="0.1524" layer="51" curve="-180"/>
<text x="-1.7447" y="0.2032" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-1.6764" y1="-1.6764" x2="1.6764" y2="-1.6764" width="0.1524" layer="21"/>
<wire x1="1.6764" y1="1.6764" x2="-1.6764" y2="1.6764" width="0.1524" layer="21"/>
<polygon width="0.0254" layer="21" pour="solid">
<vertex x="3.3401" y="0.8095"/>
<vertex x="3.5941" y="0.8095"/>
<vertex x="3.5941" y="1.1905"/>
<vertex x="3.3401" y="1.1905"/>
</polygon>
<text x="-3.148" y="1.1524" size="1.27" layer="21" ratio="6">*</text>
<wire x1="-1.5494" y1="0" x2="-1.5494" y2="3.8354" width="0.1524" layer="48"/>
<wire x1="1.5494" y1="0" x2="1.5494" y2="3.8354" width="0.1524" layer="48"/>
<wire x1="-1.5494" y1="3.4544" x2="-2.8194" y2="3.4544" width="0.1524" layer="48"/>
<wire x1="1.5494" y1="3.4544" x2="2.8194" y2="3.4544" width="0.1524" layer="48"/>
<wire x1="-1.5494" y1="3.4544" x2="-1.8034" y2="3.5814" width="0.1524" layer="48"/>
<wire x1="-1.5494" y1="3.4544" x2="-1.8034" y2="3.3274" width="0.1524" layer="48"/>
<wire x1="-1.8034" y1="3.5814" x2="-1.8034" y2="3.3274" width="0.1524" layer="48"/>
<wire x1="1.5494" y1="3.4544" x2="1.8034" y2="3.5814" width="0.1524" layer="48"/>
<wire x1="1.5494" y1="3.4544" x2="1.8034" y2="3.3274" width="0.1524" layer="48"/>
<wire x1="1.8034" y1="3.5814" x2="1.8034" y2="3.3274" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="0" x2="-2.5273" y2="5.7404" width="0.1524" layer="48"/>
<wire x1="2.5273" y1="0" x2="2.5273" y2="5.7404" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="5.3594" x2="2.5273" y2="5.3594" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="5.3594" x2="-2.2733" y2="5.4864" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="5.3594" x2="-2.2733" y2="5.2324" width="0.1524" layer="48"/>
<wire x1="-2.2733" y1="5.4864" x2="-2.2733" y2="5.2324" width="0.1524" layer="48"/>
<wire x1="2.5273" y1="5.3594" x2="2.2733" y2="5.4864" width="0.1524" layer="48"/>
<wire x1="2.5273" y1="5.3594" x2="2.2733" y2="5.2324" width="0.1524" layer="48"/>
<wire x1="2.2733" y1="5.4864" x2="2.2733" y2="5.2324" width="0.1524" layer="48"/>
<wire x1="0" y1="1.5494" x2="4.4704" y2="1.5494" width="0.1524" layer="48"/>
<wire x1="0" y1="-1.5494" x2="4.4704" y2="-1.5494" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="1.5494" x2="4.0894" y2="2.8194" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="-1.5494" x2="4.0894" y2="-2.8194" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="1.5494" x2="3.9624" y2="1.8034" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="1.5494" x2="4.2164" y2="1.8034" width="0.1524" layer="48"/>
<wire x1="3.9624" y1="1.8034" x2="4.2164" y2="1.8034" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="-1.5494" x2="3.9624" y2="-1.8034" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="-1.5494" x2="4.2164" y2="-1.8034" width="0.1524" layer="48"/>
<wire x1="3.9624" y1="-1.8034" x2="4.2164" y2="-1.8034" width="0.1524" layer="48"/>
<wire x1="-2.3177" y1="1" x2="-5.2387" y2="1" width="0.1524" layer="48"/>
<wire x1="-2.3177" y1="0.5" x2="-5.2387" y2="0.5" width="0.1524" layer="48"/>
<wire x1="-4.8577" y1="1" x2="-4.8577" y2="2.27" width="0.1524" layer="48"/>
<wire x1="-4.8577" y1="0.5" x2="-4.8577" y2="-0.77" width="0.1524" layer="48"/>
<wire x1="-4.8577" y1="1" x2="-4.9847" y2="1.254" width="0.1524" layer="48"/>
<wire x1="-4.8577" y1="1" x2="-4.7307" y2="1.254" width="0.1524" layer="48"/>
<wire x1="-4.9847" y1="1.254" x2="-4.7307" y2="1.254" width="0.1524" layer="48"/>
<wire x1="-4.8577" y1="0.5" x2="-4.9847" y2="0.246" width="0.1524" layer="48"/>
<wire x1="-4.8577" y1="0.5" x2="-4.7307" y2="0.246" width="0.1524" layer="48"/>
<wire x1="-4.9847" y1="0.246" x2="-4.7307" y2="0.246" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="0" x2="-2.5273" y2="-3.8354" width="0.1524" layer="48"/>
<wire x1="-1.8161" y1="0" x2="-1.8161" y2="-3.8354" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="-3.4544" x2="-3.7973" y2="-3.4544" width="0.1524" layer="48"/>
<wire x1="-1.8161" y1="-3.4544" x2="-0.5461" y2="-3.4544" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="-3.4544" x2="-2.7813" y2="-3.3274" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="-3.4544" x2="-2.7813" y2="-3.5814" width="0.1524" layer="48"/>
<wire x1="-2.7813" y1="-3.3274" x2="-2.7813" y2="-3.5814" width="0.1524" layer="48"/>
<wire x1="-1.8161" y1="-3.4544" x2="-1.5621" y2="-3.3274" width="0.1524" layer="48"/>
<wire x1="-1.8161" y1="-3.4544" x2="-1.5621" y2="-3.5814" width="0.1524" layer="48"/>
<wire x1="-1.5621" y1="-3.3274" x2="-1.5621" y2="-3.5814" width="0.1524" layer="48"/>
<text x="-16.356" y="-6.6294" size="1.27" layer="48" ratio="6">Default Padstyle: RX60p5Y11D0T</text>
<text x="-16.7288" y="-8.1534" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX60p5Y11D0T</text>
<text x="-14.8136" y="-12.7254" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX60Y90D30P</text>
<text x="-14.8136" y="-14.2494" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX90Y60D30P</text>
<text x="-4.0424" y="3.9624" size="0.635" layer="48" ratio="4">0.122in/3.099mm</text>
<text x="-4.0424" y="5.8674" size="0.635" layer="48" ratio="4">0.199in/5.055mm</text>
<text x="4.5974" y="-0.3175" size="0.635" layer="48" ratio="4">0.122in/3.099mm</text>
<text x="-11.7218" y="0.4325" size="0.635" layer="48" ratio="4">0.02in/0.5mm</text>
<text x="-6.2141" y="-4.5974" size="0.635" layer="48" ratio="4">0.028in/0.711mm</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
</package>
<package name="DGS10-L" library_version="12">
<smd name="1" x="-2.1209" y="1" dx="1.1176" dy="0.2286" layer="1"/>
<smd name="2" x="-2.1209" y="0.5" dx="1.1176" dy="0.2286" layer="1"/>
<smd name="3" x="-2.1209" y="0" dx="1.1176" dy="0.2286" layer="1"/>
<smd name="4" x="-2.1209" y="-0.5" dx="1.1176" dy="0.2286" layer="1"/>
<smd name="5" x="-2.1209" y="-1" dx="1.1176" dy="0.2286" layer="1"/>
<smd name="6" x="2.1209" y="-1" dx="1.1176" dy="0.2286" layer="1"/>
<smd name="7" x="2.1209" y="-0.5" dx="1.1176" dy="0.2286" layer="1"/>
<smd name="8" x="2.1209" y="0" dx="1.1176" dy="0.2286" layer="1"/>
<smd name="9" x="2.1209" y="0.5" dx="1.1176" dy="0.2286" layer="1"/>
<smd name="10" x="2.1209" y="1" dx="1.1176" dy="0.2286" layer="1"/>
<wire x1="-1.5494" y1="0.8603" x2="-1.5494" y2="1.1397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="1.1397" x2="-2.5273" y2="1.1397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="1.1397" x2="-2.5273" y2="0.8603" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="0.8603" x2="-1.5494" y2="0.8603" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="0.3603" x2="-1.5494" y2="0.6397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="0.6397" x2="-2.5273" y2="0.6397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="0.6397" x2="-2.5273" y2="0.3603" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="0.3603" x2="-1.5494" y2="0.3603" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-0.1397" x2="-1.5494" y2="0.1397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="0.1397" x2="-2.5273" y2="0.1397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="0.1397" x2="-2.5273" y2="-0.1397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="-0.1397" x2="-1.5494" y2="-0.1397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-0.6397" x2="-1.5494" y2="-0.3603" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-0.3603" x2="-2.5273" y2="-0.3603" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="-0.3603" x2="-2.5273" y2="-0.6397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="-0.6397" x2="-1.5494" y2="-0.6397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-1.1397" x2="-1.5494" y2="-0.8603" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-0.8603" x2="-2.5273" y2="-0.8603" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="-0.8603" x2="-2.5273" y2="-1.1397" width="0.1524" layer="51"/>
<wire x1="-2.5273" y1="-1.1397" x2="-1.5494" y2="-1.1397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-0.8603" x2="1.5494" y2="-1.1397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-1.1397" x2="2.5273" y2="-1.1397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="-1.1397" x2="2.5273" y2="-0.8603" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="-0.8603" x2="1.5494" y2="-0.8603" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-0.3603" x2="1.5494" y2="-0.6397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-0.6397" x2="2.5273" y2="-0.6397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="-0.6397" x2="2.5273" y2="-0.3603" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="-0.3603" x2="1.5494" y2="-0.3603" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="0.1397" x2="1.5494" y2="-0.1397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-0.1397" x2="2.5273" y2="-0.1397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="-0.1397" x2="2.5273" y2="0.1397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="0.1397" x2="1.5494" y2="0.1397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="0.6397" x2="1.5494" y2="0.3603" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="0.3603" x2="2.5273" y2="0.3603" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="0.3603" x2="2.5273" y2="0.6397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="0.6397" x2="1.5494" y2="0.6397" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="1.1397" x2="1.5494" y2="0.8603" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="0.8603" x2="2.5273" y2="0.8603" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="0.8603" x2="2.5273" y2="1.1397" width="0.1524" layer="51"/>
<wire x1="2.5273" y1="1.1397" x2="1.5494" y2="1.1397" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="-1.5494" x2="1.5494" y2="-1.5494" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="-1.5494" x2="1.5494" y2="1.5494" width="0.1524" layer="51"/>
<wire x1="1.5494" y1="1.5494" x2="-1.5494" y2="1.5494" width="0.1524" layer="51"/>
<wire x1="-1.5494" y1="1.5494" x2="-1.5494" y2="-1.5494" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="1.5494" x2="-0.3048" y2="1.5494" width="0.1524" layer="51" curve="-180"/>
<text x="-1.7447" y="0.2032" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-1.6764" y1="-1.6764" x2="1.6764" y2="-1.6764" width="0.1524" layer="21"/>
<wire x1="1.6764" y1="1.6764" x2="-1.6764" y2="1.6764" width="0.1524" layer="21"/>
<polygon width="0.0254" layer="21" pour="solid">
<vertex x="2.9337" y="0.8095"/>
<vertex x="3.1877" y="0.8095"/>
<vertex x="3.1877" y="1.1905"/>
<vertex x="2.9337" y="1.1905"/>
</polygon>
<text x="-2.9512" y="1.1016" size="1.27" layer="21" ratio="6">*</text>
<wire x1="-1.5494" y1="0" x2="-1.5494" y2="3.8354" width="0.1524" layer="48"/>
<wire x1="1.5494" y1="0" x2="1.5494" y2="3.8354" width="0.1524" layer="48"/>
<wire x1="-1.5494" y1="3.4544" x2="-2.8194" y2="3.4544" width="0.1524" layer="48"/>
<wire x1="1.5494" y1="3.4544" x2="2.8194" y2="3.4544" width="0.1524" layer="48"/>
<wire x1="-1.5494" y1="3.4544" x2="-1.8034" y2="3.5814" width="0.1524" layer="48"/>
<wire x1="-1.5494" y1="3.4544" x2="-1.8034" y2="3.3274" width="0.1524" layer="48"/>
<wire x1="-1.8034" y1="3.5814" x2="-1.8034" y2="3.3274" width="0.1524" layer="48"/>
<wire x1="1.5494" y1="3.4544" x2="1.8034" y2="3.5814" width="0.1524" layer="48"/>
<wire x1="1.5494" y1="3.4544" x2="1.8034" y2="3.3274" width="0.1524" layer="48"/>
<wire x1="1.8034" y1="3.5814" x2="1.8034" y2="3.3274" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="0" x2="-2.5273" y2="5.7404" width="0.1524" layer="48"/>
<wire x1="2.5273" y1="0" x2="2.5273" y2="5.7404" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="5.3594" x2="2.5273" y2="5.3594" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="5.3594" x2="-2.2733" y2="5.4864" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="5.3594" x2="-2.2733" y2="5.2324" width="0.1524" layer="48"/>
<wire x1="-2.2733" y1="5.4864" x2="-2.2733" y2="5.2324" width="0.1524" layer="48"/>
<wire x1="2.5273" y1="5.3594" x2="2.2733" y2="5.4864" width="0.1524" layer="48"/>
<wire x1="2.5273" y1="5.3594" x2="2.2733" y2="5.2324" width="0.1524" layer="48"/>
<wire x1="2.2733" y1="5.4864" x2="2.2733" y2="5.2324" width="0.1524" layer="48"/>
<wire x1="0" y1="1.5494" x2="4.4704" y2="1.5494" width="0.1524" layer="48"/>
<wire x1="0" y1="-1.5494" x2="4.4704" y2="-1.5494" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="1.5494" x2="4.0894" y2="2.8194" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="-1.5494" x2="4.0894" y2="-2.8194" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="1.5494" x2="3.9624" y2="1.8034" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="1.5494" x2="4.2164" y2="1.8034" width="0.1524" layer="48"/>
<wire x1="3.9624" y1="1.8034" x2="4.2164" y2="1.8034" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="-1.5494" x2="3.9624" y2="-1.8034" width="0.1524" layer="48"/>
<wire x1="4.0894" y1="-1.5494" x2="4.2164" y2="-1.8034" width="0.1524" layer="48"/>
<wire x1="3.9624" y1="-1.8034" x2="4.2164" y2="-1.8034" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="1" x2="-5.0419" y2="1" width="0.1524" layer="48"/>
<wire x1="-2.1209" y1="0.5" x2="-5.0419" y2="0.5" width="0.1524" layer="48"/>
<wire x1="-4.6609" y1="1" x2="-4.6609" y2="2.27" width="0.1524" layer="48"/>
<wire x1="-4.6609" y1="0.5" x2="-4.6609" y2="-0.77" width="0.1524" layer="48"/>
<wire x1="-4.6609" y1="1" x2="-4.7879" y2="1.254" width="0.1524" layer="48"/>
<wire x1="-4.6609" y1="1" x2="-4.5339" y2="1.254" width="0.1524" layer="48"/>
<wire x1="-4.7879" y1="1.254" x2="-4.5339" y2="1.254" width="0.1524" layer="48"/>
<wire x1="-4.6609" y1="0.5" x2="-4.7879" y2="0.246" width="0.1524" layer="48"/>
<wire x1="-4.6609" y1="0.5" x2="-4.5339" y2="0.246" width="0.1524" layer="48"/>
<wire x1="-4.7879" y1="0.246" x2="-4.5339" y2="0.246" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="0" x2="-2.5273" y2="-3.8354" width="0.1524" layer="48"/>
<wire x1="-1.8161" y1="0" x2="-1.8161" y2="-3.8354" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="-3.4544" x2="-3.7973" y2="-3.4544" width="0.1524" layer="48"/>
<wire x1="-1.8161" y1="-3.4544" x2="-0.5461" y2="-3.4544" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="-3.4544" x2="-2.7813" y2="-3.3274" width="0.1524" layer="48"/>
<wire x1="-2.5273" y1="-3.4544" x2="-2.7813" y2="-3.5814" width="0.1524" layer="48"/>
<wire x1="-2.7813" y1="-3.3274" x2="-2.7813" y2="-3.5814" width="0.1524" layer="48"/>
<wire x1="-1.8161" y1="-3.4544" x2="-1.5621" y2="-3.3274" width="0.1524" layer="48"/>
<wire x1="-1.8161" y1="-3.4544" x2="-1.5621" y2="-3.5814" width="0.1524" layer="48"/>
<wire x1="-1.5621" y1="-3.3274" x2="-1.5621" y2="-3.5814" width="0.1524" layer="48"/>
<text x="-14.6272" y="-6.6294" size="1.27" layer="48" ratio="6">Default Padstyle: RX44Y9D0T</text>
<text x="-15" y="-8.1534" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX44Y9D0T</text>
<text x="-14.8136" y="-12.7254" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX60Y90D30P</text>
<text x="-14.8136" y="-14.2494" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX90Y60D30P</text>
<text x="-4.0424" y="3.9624" size="0.635" layer="48" ratio="4">0.122in/3.099mm</text>
<text x="-4.0424" y="5.8674" size="0.635" layer="48" ratio="4">0.199in/5.055mm</text>
<text x="4.5974" y="-0.3175" size="0.635" layer="48" ratio="4">0.122in/3.099mm</text>
<text x="-11.5249" y="0.4325" size="0.635" layer="48" ratio="4">0.02in/0.5mm</text>
<text x="-6.2141" y="-4.5974" size="0.635" layer="48" ratio="4">0.028in/0.711mm</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
</package>
<package name="SOT23-6L_STM" library_version="14">
<smd name="1" x="-1.3652" y="0.95" dx="0.9779" dy="0.5588" layer="1"/>
<smd name="2" x="-1.3652" y="0" dx="0.9779" dy="0.5588" layer="1"/>
<smd name="3" x="-1.3652" y="-0.95" dx="0.9779" dy="0.5588" layer="1"/>
<smd name="4" x="1.3652" y="-0.95" dx="0.9779" dy="0.5588" layer="1"/>
<smd name="5" x="1.3652" y="0" dx="0.9779" dy="0.5588" layer="1"/>
<smd name="6" x="1.3652" y="0.95" dx="0.9779" dy="0.5588" layer="1"/>
<wire x1="-0.8763" y1="0.696" x2="-0.8763" y2="1.204" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="1.204" x2="-1.4986" y2="1.204" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="1.204" x2="-1.4986" y2="0.696" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="0.696" x2="-0.8763" y2="0.696" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="-0.254" x2="-0.8763" y2="0.254" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="0.254" x2="-1.4986" y2="0.254" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="0.254" x2="-1.4986" y2="-0.254" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="-0.254" x2="-0.8763" y2="-0.254" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="-1.204" x2="-0.8763" y2="-0.696" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="-0.696" x2="-1.4986" y2="-0.696" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="-0.696" x2="-1.4986" y2="-1.204" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="-1.204" x2="-0.8763" y2="-1.204" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="-0.696" x2="0.8763" y2="-1.204" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="-1.204" x2="1.4986" y2="-1.204" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="-1.204" x2="1.4986" y2="-0.696" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="-0.696" x2="0.8763" y2="-0.696" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="0.254" x2="0.8763" y2="-0.254" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="-0.254" x2="1.4986" y2="-0.254" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="-0.254" x2="1.4986" y2="0.254" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="0.254" x2="0.8763" y2="0.254" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="1.204" x2="0.8763" y2="0.696" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="0.696" x2="1.4986" y2="0.696" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="0.696" x2="1.4986" y2="1.204" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="1.204" x2="0.8763" y2="1.204" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="-1.524" x2="0.8763" y2="-1.524" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="-1.524" x2="0.8763" y2="1.524" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="1.524" x2="-0.8763" y2="1.524" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="1.524" x2="-0.8763" y2="-1.524" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="1.524" x2="-0.3048" y2="1.524" width="0.1524" layer="51" curve="-180"/>
<text x="-1.0716" y="0.1778" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-0.8763" y1="0" x2="-0.8763" y2="3.81" width="0.1524" layer="48"/>
<wire x1="0.8763" y1="0" x2="0.8763" y2="3.81" width="0.1524" layer="48"/>
<wire x1="-0.8763" y1="3.429" x2="-2.1463" y2="3.429" width="0.1524" layer="48"/>
<wire x1="0.8763" y1="3.429" x2="2.1463" y2="3.429" width="0.1524" layer="48"/>
<wire x1="-0.8763" y1="3.429" x2="-1.1303" y2="3.556" width="0.1524" layer="48"/>
<wire x1="-0.8763" y1="3.429" x2="-1.1303" y2="3.302" width="0.1524" layer="48"/>
<wire x1="-1.1303" y1="3.556" x2="-1.1303" y2="3.302" width="0.1524" layer="48"/>
<wire x1="0.8763" y1="3.429" x2="1.1303" y2="3.556" width="0.1524" layer="48"/>
<wire x1="0.8763" y1="3.429" x2="1.1303" y2="3.302" width="0.1524" layer="48"/>
<wire x1="1.1303" y1="3.556" x2="1.1303" y2="3.302" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="0" x2="-1.4986" y2="5.715" width="0.1524" layer="48"/>
<wire x1="1.4986" y1="0" x2="1.4986" y2="5.715" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="5.334" x2="-2.7686" y2="5.334" width="0.1524" layer="48"/>
<wire x1="1.4986" y1="5.334" x2="2.7686" y2="5.334" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="5.334" x2="-1.7526" y2="5.461" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="5.334" x2="-1.7526" y2="5.207" width="0.1524" layer="48"/>
<wire x1="-1.7526" y1="5.461" x2="-1.7526" y2="5.207" width="0.1524" layer="48"/>
<wire x1="1.4986" y1="5.334" x2="1.7526" y2="5.461" width="0.1524" layer="48"/>
<wire x1="1.4986" y1="5.334" x2="1.7526" y2="5.207" width="0.1524" layer="48"/>
<wire x1="1.7526" y1="5.461" x2="1.7526" y2="5.207" width="0.1524" layer="48"/>
<wire x1="0" y1="1.524" x2="3.7973" y2="1.524" width="0.1524" layer="48"/>
<wire x1="0" y1="-1.524" x2="3.7973" y2="-1.524" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="1.524" x2="3.4163" y2="2.794" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="-1.524" x2="3.4163" y2="-2.794" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="1.524" x2="3.2893" y2="1.778" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="1.524" x2="3.5433" y2="1.778" width="0.1524" layer="48"/>
<wire x1="3.2893" y1="1.778" x2="3.5433" y2="1.778" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="-1.524" x2="3.2893" y2="-1.778" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="-1.524" x2="3.5433" y2="-1.778" width="0.1524" layer="48"/>
<wire x1="3.2893" y1="-1.778" x2="3.5433" y2="-1.778" width="0.1524" layer="48"/>
<wire x1="-1.3652" y1="0.95" x2="-4.2862" y2="0.95" width="0.1524" layer="48"/>
<wire x1="-1.3652" y1="0" x2="-4.2862" y2="0" width="0.1524" layer="48"/>
<wire x1="-3.9052" y1="0.95" x2="-3.9052" y2="2.22" width="0.1524" layer="48"/>
<wire x1="-3.9052" y1="0" x2="-3.9052" y2="-1.27" width="0.1524" layer="48"/>
<wire x1="-3.9052" y1="0.95" x2="-4.0322" y2="1.204" width="0.1524" layer="48"/>
<wire x1="-3.9052" y1="0.95" x2="-3.7782" y2="1.204" width="0.1524" layer="48"/>
<wire x1="-4.0322" y1="1.204" x2="-3.7782" y2="1.204" width="0.1524" layer="48"/>
<wire x1="-3.9052" y1="0" x2="-4.0322" y2="-0.254" width="0.1524" layer="48"/>
<wire x1="-3.9052" y1="0" x2="-3.7782" y2="-0.254" width="0.1524" layer="48"/>
<wire x1="-4.0322" y1="-0.254" x2="-3.7782" y2="-0.254" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="0" x2="-1.4986" y2="-3.81" width="0.1524" layer="48"/>
<wire x1="-0.889" y1="0" x2="-0.889" y2="-3.81" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="-3.429" x2="-2.7686" y2="-3.429" width="0.1524" layer="48"/>
<wire x1="-0.889" y1="-3.429" x2="0.381" y2="-3.429" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="-3.429" x2="-1.7526" y2="-3.302" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="-3.429" x2="-1.7526" y2="-3.556" width="0.1524" layer="48"/>
<wire x1="-1.7526" y1="-3.302" x2="-1.7526" y2="-3.556" width="0.1524" layer="48"/>
<wire x1="-0.889" y1="-3.429" x2="-0.635" y2="-3.302" width="0.1524" layer="48"/>
<wire x1="-0.889" y1="-3.429" x2="-0.635" y2="-3.556" width="0.1524" layer="48"/>
<wire x1="-0.635" y1="-3.302" x2="-0.635" y2="-3.556" width="0.1524" layer="48"/>
<text x="-16.356" y="-6.604" size="1.27" layer="48" ratio="6">Default Padstyle: RX38p5Y22D0T</text>
<text x="-16.7288" y="-8.128" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX38p5Y22D0T</text>
<text x="-14.8136" y="-12.7" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX60Y90D30P</text>
<text x="-14.8136" y="-14.224" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX90Y60D30P</text>
<text x="-4.0424" y="3.937" size="0.635" layer="48" ratio="4">0.069in/1.753mm</text>
<text x="-4.0424" y="5.842" size="0.635" layer="48" ratio="4">0.118in/2.997mm</text>
<text x="3.9243" y="-0.3175" size="0.635" layer="48" ratio="4">0.12in/3.048mm</text>
<text x="-11.9218" y="0.1575" size="0.635" layer="48" ratio="4">0.037in/0.95mm</text>
<text x="-4.9481" y="-4.572" size="0.635" layer="48" ratio="4">0.024in/0.61mm</text>
<wire x1="-1.0033" y1="-1.651" x2="1.0033" y2="-1.651" width="0.1524" layer="21"/>
<wire x1="1.0033" y1="1.651" x2="-1.0033" y2="1.651" width="0.1524" layer="21"/>
<text x="-2.1955" y="1.3818" size="1.27" layer="21" ratio="6">*</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
</package>
<package name="SOT23-6L_STM-M" library_version="14">
<smd name="1" x="-1.4668" y="0.95" dx="1.1811" dy="0.5588" layer="1"/>
<smd name="2" x="-1.4668" y="0" dx="1.1811" dy="0.5588" layer="1"/>
<smd name="3" x="-1.4668" y="-0.95" dx="1.1811" dy="0.5588" layer="1"/>
<smd name="4" x="1.4668" y="-0.95" dx="1.1811" dy="0.5588" layer="1"/>
<smd name="5" x="1.4668" y="0" dx="1.1811" dy="0.5588" layer="1"/>
<smd name="6" x="1.4668" y="0.95" dx="1.1811" dy="0.5588" layer="1"/>
<wire x1="-0.8763" y1="0.696" x2="-0.8763" y2="1.204" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="1.204" x2="-1.4986" y2="1.204" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="1.204" x2="-1.4986" y2="0.696" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="0.696" x2="-0.8763" y2="0.696" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="-0.254" x2="-0.8763" y2="0.254" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="0.254" x2="-1.4986" y2="0.254" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="0.254" x2="-1.4986" y2="-0.254" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="-0.254" x2="-0.8763" y2="-0.254" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="-1.204" x2="-0.8763" y2="-0.696" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="-0.696" x2="-1.4986" y2="-0.696" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="-0.696" x2="-1.4986" y2="-1.204" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="-1.204" x2="-0.8763" y2="-1.204" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="-0.696" x2="0.8763" y2="-1.204" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="-1.204" x2="1.4986" y2="-1.204" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="-1.204" x2="1.4986" y2="-0.696" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="-0.696" x2="0.8763" y2="-0.696" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="0.254" x2="0.8763" y2="-0.254" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="-0.254" x2="1.4986" y2="-0.254" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="-0.254" x2="1.4986" y2="0.254" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="0.254" x2="0.8763" y2="0.254" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="1.204" x2="0.8763" y2="0.696" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="0.696" x2="1.4986" y2="0.696" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="0.696" x2="1.4986" y2="1.204" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="1.204" x2="0.8763" y2="1.204" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="-1.524" x2="0.8763" y2="-1.524" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="-1.524" x2="0.8763" y2="1.524" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="1.524" x2="-0.8763" y2="1.524" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="1.524" x2="-0.8763" y2="-1.524" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="1.524" x2="-0.3048" y2="1.524" width="0.1524" layer="51" curve="-180"/>
<text x="-1.0716" y="0.1778" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-0.8763" y1="0" x2="-0.8763" y2="3.81" width="0.1524" layer="48"/>
<wire x1="0.8763" y1="0" x2="0.8763" y2="3.81" width="0.1524" layer="48"/>
<wire x1="-0.8763" y1="3.429" x2="-2.1463" y2="3.429" width="0.1524" layer="48"/>
<wire x1="0.8763" y1="3.429" x2="2.1463" y2="3.429" width="0.1524" layer="48"/>
<wire x1="-0.8763" y1="3.429" x2="-1.1303" y2="3.556" width="0.1524" layer="48"/>
<wire x1="-0.8763" y1="3.429" x2="-1.1303" y2="3.302" width="0.1524" layer="48"/>
<wire x1="-1.1303" y1="3.556" x2="-1.1303" y2="3.302" width="0.1524" layer="48"/>
<wire x1="0.8763" y1="3.429" x2="1.1303" y2="3.556" width="0.1524" layer="48"/>
<wire x1="0.8763" y1="3.429" x2="1.1303" y2="3.302" width="0.1524" layer="48"/>
<wire x1="1.1303" y1="3.556" x2="1.1303" y2="3.302" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="0" x2="-1.4986" y2="5.715" width="0.1524" layer="48"/>
<wire x1="1.4986" y1="0" x2="1.4986" y2="5.715" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="5.334" x2="-2.7686" y2="5.334" width="0.1524" layer="48"/>
<wire x1="1.4986" y1="5.334" x2="2.7686" y2="5.334" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="5.334" x2="-1.7526" y2="5.461" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="5.334" x2="-1.7526" y2="5.207" width="0.1524" layer="48"/>
<wire x1="-1.7526" y1="5.461" x2="-1.7526" y2="5.207" width="0.1524" layer="48"/>
<wire x1="1.4986" y1="5.334" x2="1.7526" y2="5.461" width="0.1524" layer="48"/>
<wire x1="1.4986" y1="5.334" x2="1.7526" y2="5.207" width="0.1524" layer="48"/>
<wire x1="1.7526" y1="5.461" x2="1.7526" y2="5.207" width="0.1524" layer="48"/>
<wire x1="0" y1="1.524" x2="3.7973" y2="1.524" width="0.1524" layer="48"/>
<wire x1="0" y1="-1.524" x2="3.7973" y2="-1.524" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="1.524" x2="3.4163" y2="2.794" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="-1.524" x2="3.4163" y2="-2.794" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="1.524" x2="3.2893" y2="1.778" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="1.524" x2="3.5433" y2="1.778" width="0.1524" layer="48"/>
<wire x1="3.2893" y1="1.778" x2="3.5433" y2="1.778" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="-1.524" x2="3.2893" y2="-1.778" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="-1.524" x2="3.5433" y2="-1.778" width="0.1524" layer="48"/>
<wire x1="3.2893" y1="-1.778" x2="3.5433" y2="-1.778" width="0.1524" layer="48"/>
<wire x1="-1.4668" y1="0.95" x2="-4.3878" y2="0.95" width="0.1524" layer="48"/>
<wire x1="-1.4668" y1="0" x2="-4.3878" y2="0" width="0.1524" layer="48"/>
<wire x1="-4.0068" y1="0.95" x2="-4.0068" y2="2.22" width="0.1524" layer="48"/>
<wire x1="-4.0068" y1="0" x2="-4.0068" y2="-1.27" width="0.1524" layer="48"/>
<wire x1="-4.0068" y1="0.95" x2="-4.1338" y2="1.204" width="0.1524" layer="48"/>
<wire x1="-4.0068" y1="0.95" x2="-3.8798" y2="1.204" width="0.1524" layer="48"/>
<wire x1="-4.1338" y1="1.204" x2="-3.8798" y2="1.204" width="0.1524" layer="48"/>
<wire x1="-4.0068" y1="0" x2="-4.1338" y2="-0.254" width="0.1524" layer="48"/>
<wire x1="-4.0068" y1="0" x2="-3.8798" y2="-0.254" width="0.1524" layer="48"/>
<wire x1="-4.1338" y1="-0.254" x2="-3.8798" y2="-0.254" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="0" x2="-1.4986" y2="-3.81" width="0.1524" layer="48"/>
<wire x1="-0.889" y1="0" x2="-0.889" y2="-3.81" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="-3.429" x2="-2.7686" y2="-3.429" width="0.1524" layer="48"/>
<wire x1="-0.889" y1="-3.429" x2="0.381" y2="-3.429" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="-3.429" x2="-1.7526" y2="-3.302" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="-3.429" x2="-1.7526" y2="-3.556" width="0.1524" layer="48"/>
<wire x1="-1.7526" y1="-3.302" x2="-1.7526" y2="-3.556" width="0.1524" layer="48"/>
<wire x1="-0.889" y1="-3.429" x2="-0.635" y2="-3.302" width="0.1524" layer="48"/>
<wire x1="-0.889" y1="-3.429" x2="-0.635" y2="-3.556" width="0.1524" layer="48"/>
<wire x1="-0.635" y1="-3.302" x2="-0.635" y2="-3.556" width="0.1524" layer="48"/>
<text x="-16.356" y="-6.604" size="1.27" layer="48" ratio="6">Default Padstyle: RX46p5Y22D0T</text>
<text x="-16.7288" y="-8.128" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX46p5Y22D0T</text>
<text x="-14.8136" y="-12.7" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX60Y90D30P</text>
<text x="-14.8136" y="-14.224" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX90Y60D30P</text>
<text x="-4.0424" y="3.937" size="0.635" layer="48" ratio="4">0.069in/1.753mm</text>
<text x="-4.0424" y="5.842" size="0.635" layer="48" ratio="4">0.118in/2.997mm</text>
<text x="3.9243" y="-0.3175" size="0.635" layer="48" ratio="4">0.12in/3.048mm</text>
<text x="-12.0234" y="0.1575" size="0.635" layer="48" ratio="4">0.037in/0.95mm</text>
<text x="-4.9481" y="-4.572" size="0.635" layer="48" ratio="4">0.024in/0.61mm</text>
<wire x1="-1.0033" y1="-1.651" x2="1.0033" y2="-1.651" width="0.1524" layer="21"/>
<wire x1="1.0033" y1="1.651" x2="-1.0033" y2="1.651" width="0.1524" layer="21"/>
<text x="-2.2971" y="1.3818" size="1.27" layer="21" ratio="6">*</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
</package>
<package name="SOT23-6L_STM-L" library_version="14">
<smd name="1" x="-1.2636" y="0.95" dx="0.7747" dy="0.508" layer="1"/>
<smd name="2" x="-1.2636" y="0" dx="0.7747" dy="0.508" layer="1"/>
<smd name="3" x="-1.2636" y="-0.95" dx="0.7747" dy="0.508" layer="1"/>
<smd name="4" x="1.2636" y="-0.95" dx="0.7747" dy="0.508" layer="1"/>
<smd name="5" x="1.2636" y="0" dx="0.7747" dy="0.508" layer="1"/>
<smd name="6" x="1.2636" y="0.95" dx="0.7747" dy="0.508" layer="1"/>
<wire x1="-0.8763" y1="0.696" x2="-0.8763" y2="1.204" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="1.204" x2="-1.4986" y2="1.204" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="1.204" x2="-1.4986" y2="0.696" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="0.696" x2="-0.8763" y2="0.696" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="-0.254" x2="-0.8763" y2="0.254" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="0.254" x2="-1.4986" y2="0.254" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="0.254" x2="-1.4986" y2="-0.254" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="-0.254" x2="-0.8763" y2="-0.254" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="-1.204" x2="-0.8763" y2="-0.696" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="-0.696" x2="-1.4986" y2="-0.696" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="-0.696" x2="-1.4986" y2="-1.204" width="0.1524" layer="51"/>
<wire x1="-1.4986" y1="-1.204" x2="-0.8763" y2="-1.204" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="-0.696" x2="0.8763" y2="-1.204" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="-1.204" x2="1.4986" y2="-1.204" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="-1.204" x2="1.4986" y2="-0.696" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="-0.696" x2="0.8763" y2="-0.696" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="0.254" x2="0.8763" y2="-0.254" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="-0.254" x2="1.4986" y2="-0.254" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="-0.254" x2="1.4986" y2="0.254" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="0.254" x2="0.8763" y2="0.254" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="1.204" x2="0.8763" y2="0.696" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="0.696" x2="1.4986" y2="0.696" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="0.696" x2="1.4986" y2="1.204" width="0.1524" layer="51"/>
<wire x1="1.4986" y1="1.204" x2="0.8763" y2="1.204" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="-1.524" x2="0.8763" y2="-1.524" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="-1.524" x2="0.8763" y2="1.524" width="0.1524" layer="51"/>
<wire x1="0.8763" y1="1.524" x2="-0.8763" y2="1.524" width="0.1524" layer="51"/>
<wire x1="-0.8763" y1="1.524" x2="-0.8763" y2="-1.524" width="0.1524" layer="51"/>
<wire x1="0.3048" y1="1.524" x2="-0.3048" y2="1.524" width="0.1524" layer="51" curve="-180"/>
<text x="-1.0716" y="0.1778" size="1.27" layer="51" ratio="6">*</text>
<wire x1="-0.8763" y1="0" x2="-0.8763" y2="3.81" width="0.1524" layer="48"/>
<wire x1="0.8763" y1="0" x2="0.8763" y2="3.81" width="0.1524" layer="48"/>
<wire x1="-0.8763" y1="3.429" x2="-2.1463" y2="3.429" width="0.1524" layer="48"/>
<wire x1="0.8763" y1="3.429" x2="2.1463" y2="3.429" width="0.1524" layer="48"/>
<wire x1="-0.8763" y1="3.429" x2="-1.1303" y2="3.556" width="0.1524" layer="48"/>
<wire x1="-0.8763" y1="3.429" x2="-1.1303" y2="3.302" width="0.1524" layer="48"/>
<wire x1="-1.1303" y1="3.556" x2="-1.1303" y2="3.302" width="0.1524" layer="48"/>
<wire x1="0.8763" y1="3.429" x2="1.1303" y2="3.556" width="0.1524" layer="48"/>
<wire x1="0.8763" y1="3.429" x2="1.1303" y2="3.302" width="0.1524" layer="48"/>
<wire x1="1.1303" y1="3.556" x2="1.1303" y2="3.302" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="0" x2="-1.4986" y2="5.715" width="0.1524" layer="48"/>
<wire x1="1.4986" y1="0" x2="1.4986" y2="5.715" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="5.334" x2="-2.7686" y2="5.334" width="0.1524" layer="48"/>
<wire x1="1.4986" y1="5.334" x2="2.7686" y2="5.334" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="5.334" x2="-1.7526" y2="5.461" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="5.334" x2="-1.7526" y2="5.207" width="0.1524" layer="48"/>
<wire x1="-1.7526" y1="5.461" x2="-1.7526" y2="5.207" width="0.1524" layer="48"/>
<wire x1="1.4986" y1="5.334" x2="1.7526" y2="5.461" width="0.1524" layer="48"/>
<wire x1="1.4986" y1="5.334" x2="1.7526" y2="5.207" width="0.1524" layer="48"/>
<wire x1="1.7526" y1="5.461" x2="1.7526" y2="5.207" width="0.1524" layer="48"/>
<wire x1="0" y1="1.524" x2="3.7973" y2="1.524" width="0.1524" layer="48"/>
<wire x1="0" y1="-1.524" x2="3.7973" y2="-1.524" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="1.524" x2="3.4163" y2="2.794" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="-1.524" x2="3.4163" y2="-2.794" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="1.524" x2="3.2893" y2="1.778" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="1.524" x2="3.5433" y2="1.778" width="0.1524" layer="48"/>
<wire x1="3.2893" y1="1.778" x2="3.5433" y2="1.778" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="-1.524" x2="3.2893" y2="-1.778" width="0.1524" layer="48"/>
<wire x1="3.4163" y1="-1.524" x2="3.5433" y2="-1.778" width="0.1524" layer="48"/>
<wire x1="3.2893" y1="-1.778" x2="3.5433" y2="-1.778" width="0.1524" layer="48"/>
<wire x1="-1.2636" y1="0.95" x2="-4.1846" y2="0.95" width="0.1524" layer="48"/>
<wire x1="-1.2636" y1="0" x2="-4.1846" y2="0" width="0.1524" layer="48"/>
<wire x1="-3.8036" y1="0.95" x2="-3.8036" y2="2.22" width="0.1524" layer="48"/>
<wire x1="-3.8036" y1="0" x2="-3.8036" y2="-1.27" width="0.1524" layer="48"/>
<wire x1="-3.8036" y1="0.95" x2="-3.9306" y2="1.204" width="0.1524" layer="48"/>
<wire x1="-3.8036" y1="0.95" x2="-3.6766" y2="1.204" width="0.1524" layer="48"/>
<wire x1="-3.9306" y1="1.204" x2="-3.6766" y2="1.204" width="0.1524" layer="48"/>
<wire x1="-3.8036" y1="0" x2="-3.9306" y2="-0.254" width="0.1524" layer="48"/>
<wire x1="-3.8036" y1="0" x2="-3.6766" y2="-0.254" width="0.1524" layer="48"/>
<wire x1="-3.9306" y1="-0.254" x2="-3.6766" y2="-0.254" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="0" x2="-1.4986" y2="-3.81" width="0.1524" layer="48"/>
<wire x1="-0.889" y1="0" x2="-0.889" y2="-3.81" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="-3.429" x2="-2.7686" y2="-3.429" width="0.1524" layer="48"/>
<wire x1="-0.889" y1="-3.429" x2="0.381" y2="-3.429" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="-3.429" x2="-1.7526" y2="-3.302" width="0.1524" layer="48"/>
<wire x1="-1.4986" y1="-3.429" x2="-1.7526" y2="-3.556" width="0.1524" layer="48"/>
<wire x1="-1.7526" y1="-3.302" x2="-1.7526" y2="-3.556" width="0.1524" layer="48"/>
<wire x1="-0.889" y1="-3.429" x2="-0.635" y2="-3.302" width="0.1524" layer="48"/>
<wire x1="-0.889" y1="-3.429" x2="-0.635" y2="-3.556" width="0.1524" layer="48"/>
<wire x1="-0.635" y1="-3.302" x2="-0.635" y2="-3.556" width="0.1524" layer="48"/>
<text x="-16.356" y="-6.604" size="1.27" layer="48" ratio="6">Default Padstyle: RX30p5Y20D0T</text>
<text x="-16.7288" y="-8.128" size="1.27" layer="48" ratio="6">Pin One Padstyle: RX30p5Y20D0T</text>
<text x="-14.8136" y="-12.7" size="1.27" layer="48" ratio="6">Alt 1 Padstyle: OX60Y90D30P</text>
<text x="-14.8136" y="-14.224" size="1.27" layer="48" ratio="6">Alt 2 Padstyle: OX90Y60D30P</text>
<text x="-4.0424" y="3.937" size="0.635" layer="48" ratio="4">0.069in/1.753mm</text>
<text x="-4.0424" y="5.842" size="0.635" layer="48" ratio="4">0.118in/2.997mm</text>
<text x="3.9243" y="-0.3175" size="0.635" layer="48" ratio="4">0.12in/3.048mm</text>
<text x="-11.8202" y="0.1575" size="0.635" layer="48" ratio="4">0.037in/0.95mm</text>
<text x="-4.9481" y="-4.572" size="0.635" layer="48" ratio="4">0.024in/0.61mm</text>
<wire x1="-1.0033" y1="-1.651" x2="1.0033" y2="-1.651" width="0.1524" layer="21"/>
<wire x1="1.0033" y1="1.651" x2="-1.0033" y2="1.651" width="0.1524" layer="21"/>
<text x="-2.0939" y="1.331" size="1.27" layer="21" ratio="6">*</text>
<text x="-3.2712" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
<text x="-1.7288" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
</package>
<package name="CONN_A-4094-04A_MOL" library_version="17">
<pad name="1" x="0" y="0" drill="1.0668" diameter="1.5748"/>
<pad name="2" x="-2.54" y="0" drill="1.0668" diameter="1.5748"/>
<pad name="3" x="-5.08" y="0" drill="1.0668" diameter="1.5748"/>
<pad name="4" x="-7.62" y="0" drill="1.0668" diameter="1.5748"/>
<wire x1="-2.54" y1="0" x2="-2.54" y2="6.26" width="0.1524" layer="48"/>
<wire x1="0" y1="0" x2="0" y2="6.26" width="0.1524" layer="48"/>
<wire x1="-2.54" y1="5.879" x2="-3.81" y2="5.879" width="0.1524" layer="48"/>
<wire x1="0" y1="5.879" x2="1.27" y2="5.879" width="0.1524" layer="48"/>
<wire x1="-2.54" y1="5.879" x2="-2.794" y2="6.006" width="0.1524" layer="48"/>
<wire x1="-2.54" y1="5.879" x2="-2.794" y2="5.752" width="0.1524" layer="48"/>
<wire x1="-2.794" y1="6.006" x2="-2.794" y2="5.752" width="0.1524" layer="48"/>
<wire x1="0" y1="5.879" x2="0.254" y2="6.006" width="0.1524" layer="48"/>
<wire x1="0" y1="5.879" x2="0.254" y2="5.752" width="0.1524" layer="48"/>
<wire x1="0.254" y1="6.006" x2="0.254" y2="5.752" width="0.1524" layer="48"/>
<wire x1="-8.763" y1="1.18" x2="-8.763" y2="11.975" width="0.1524" layer="48"/>
<wire x1="1.143" y1="1.18" x2="1.143" y2="11.975" width="0.1524" layer="48"/>
<wire x1="-8.763" y1="11.594" x2="1.143" y2="11.594" width="0.1524" layer="48"/>
<wire x1="-8.763" y1="11.594" x2="-8.509" y2="11.721" width="0.1524" layer="48"/>
<wire x1="-8.763" y1="11.594" x2="-8.509" y2="11.467" width="0.1524" layer="48"/>
<wire x1="-8.509" y1="11.721" x2="-8.509" y2="11.467" width="0.1524" layer="48"/>
<wire x1="1.143" y1="11.594" x2="0.889" y2="11.721" width="0.1524" layer="48"/>
<wire x1="1.143" y1="11.594" x2="0.889" y2="11.467" width="0.1524" layer="48"/>
<wire x1="0.889" y1="11.721" x2="0.889" y2="11.467" width="0.1524" layer="48"/>
<wire x1="0" y1="0" x2="4.064" y2="0" width="0.1524" layer="48"/>
<wire x1="0" y1="0" x2="4.064" y2="0" width="0.1524" layer="48"/>
<wire x1="3.683" y1="0" x2="3.683" y2="1.27" width="0.1524" layer="48"/>
<wire x1="3.683" y1="0" x2="3.683" y2="-1.27" width="0.1524" layer="48"/>
<wire x1="3.683" y1="0" x2="3.556" y2="0.254" width="0.1524" layer="48"/>
<wire x1="3.683" y1="0" x2="3.81" y2="0.254" width="0.1524" layer="48"/>
<wire x1="3.556" y1="0.254" x2="3.81" y2="0.254" width="0.1524" layer="48"/>
<wire x1="3.683" y1="0" x2="3.556" y2="-0.254" width="0.1524" layer="48"/>
<wire x1="3.683" y1="0" x2="3.81" y2="-0.254" width="0.1524" layer="48"/>
<wire x1="3.556" y1="-0.254" x2="3.81" y2="-0.254" width="0.1524" layer="48"/>
<wire x1="-8.763" y1="1.18" x2="-19.558" y2="1.18" width="0.1524" layer="48"/>
<wire x1="-3.81" y1="0" x2="-19.558" y2="0" width="0.1524" layer="48"/>
<wire x1="-19.177" y1="1.18" x2="-19.177" y2="2.45" width="0.1524" layer="48"/>
<wire x1="-19.177" y1="0" x2="-19.177" y2="-1.27" width="0.1524" layer="48"/>
<wire x1="-19.177" y1="1.18" x2="-19.304" y2="1.434" width="0.1524" layer="48"/>
<wire x1="-19.177" y1="1.18" x2="-19.05" y2="1.434" width="0.1524" layer="48"/>
<wire x1="-19.304" y1="1.434" x2="-19.05" y2="1.434" width="0.1524" layer="48"/>
<wire x1="-19.177" y1="0" x2="-19.304" y2="-0.254" width="0.1524" layer="48"/>
<wire x1="-19.177" y1="0" x2="-19.05" y2="-0.254" width="0.1524" layer="48"/>
<wire x1="-19.304" y1="-0.254" x2="-19.05" y2="-0.254" width="0.1524" layer="48"/>
<wire x1="-8.763" y1="1.18" x2="-18.288" y2="1.18" width="0.1524" layer="48"/>
<wire x1="-8.763" y1="-8.98" x2="-18.288" y2="-8.98" width="0.1524" layer="48"/>
<wire x1="-17.907" y1="1.18" x2="-17.907" y2="-8.98" width="0.1524" layer="48"/>
<wire x1="-17.907" y1="1.18" x2="-18.034" y2="0.926" width="0.1524" layer="48"/>
<wire x1="-17.907" y1="1.18" x2="-17.78" y2="0.926" width="0.1524" layer="48"/>
<wire x1="-18.034" y1="0.926" x2="-17.78" y2="0.926" width="0.1524" layer="48"/>
<wire x1="-17.907" y1="-8.98" x2="-18.034" y2="-8.726" width="0.1524" layer="48"/>
<wire x1="-17.907" y1="-8.98" x2="-17.78" y2="-8.726" width="0.1524" layer="48"/>
<wire x1="-18.034" y1="-8.726" x2="-17.78" y2="-8.726" width="0.1524" layer="48"/>
<text x="-19.5897" y="-13.044" size="1.27" layer="48" ratio="6">Default Padstyle: EX62Y62D42P</text>
<text x="-20.3524" y="-14.949" size="1.27" layer="48" ratio="6">1st Mtg Padstyle: RX80Y110D50P</text>
<text x="-20.5388" y="-16.854" size="1.27" layer="48" ratio="6">2nd Mtg Padstyle: RX50Y100D40P</text>
<text x="-20.5388" y="-18.759" size="1.27" layer="48" ratio="6">3rd Mtg Padstyle: RX100Y50D40P</text>
<text x="-20.7423" y="-20.664" size="1.27" layer="48" ratio="6">Left Mtg Padstyle: RX50Y100D30P</text>
<text x="-21.3185" y="-22.569" size="1.27" layer="48" ratio="6">Right Mtg Padstyle: RX50Y100D30P</text>
<text x="-18.6236" y="-24.474" size="1.27" layer="48" ratio="6">Alt Padstyle 1: OX60Y90D30P</text>
<text x="-18.6236" y="-26.379" size="1.27" layer="48" ratio="6">Alt Padstyle 2: OX90Y60D30P</text>
<text x="-4.448" y="6.387" size="0.635" layer="48" ratio="4">0.1in/2.54mm</text>
<text x="-7.5643" y="12.102" size="0.635" layer="48" ratio="4">0.39in/9.906mm</text>
<text x="4.191" y="-0.3175" size="0.635" layer="48" ratio="4">0in/0mm</text>
<text x="-27.1936" y="0.2725" size="0.635" layer="48" ratio="4">0.046in/1.18mm</text>
<text x="-25.3473" y="-4.2175" size="0.635" layer="48" ratio="4">0.4in/10.16mm</text>
<wire x1="-8.89" y1="-9.107" x2="1.27" y2="-9.107" width="0.1524" layer="21"/>
<wire x1="1.27" y1="-9.107" x2="1.27" y2="1.307" width="0.1524" layer="21"/>
<wire x1="1.27" y1="1.307" x2="-8.89" y2="1.307" width="0.1524" layer="21"/>
<wire x1="-8.89" y1="1.307" x2="-8.89" y2="-9.107" width="0.1524" layer="21"/>
<wire x1="2.54" y1="0" x2="1.778" y2="0" width="0.508" layer="21" curve="-180"/>
<wire x1="1.778" y1="0" x2="2.54" y2="0" width="0.508" layer="21" curve="-180"/>
<wire x1="-8.763" y1="-8.98" x2="1.143" y2="-8.98" width="0.1524" layer="51"/>
<wire x1="1.143" y1="-8.98" x2="1.143" y2="1.18" width="0.1524" layer="51"/>
<wire x1="1.143" y1="1.18" x2="-8.763" y2="1.18" width="0.1524" layer="51"/>
<wire x1="-8.763" y1="1.18" x2="-8.763" y2="-8.98" width="0.1524" layer="51"/>
<wire x1="0.381" y1="0" x2="-0.381" y2="0" width="0.508" layer="51" curve="-180"/>
<wire x1="-0.381" y1="0" x2="0.381" y2="0" width="0.508" layer="51" curve="-180"/>
<wire x1="2.54" y1="0" x2="1.778" y2="0" width="0.508" layer="22" curve="-180"/>
<wire x1="1.778" y1="0" x2="2.54" y2="0" width="0.508" layer="22" curve="-180"/>
<text x="-7.0812" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Name</text>
<text x="-5.5388" y="-0.635" size="1.27" layer="27" ratio="6">&gt;Value</text>
</package>
</packages>
<symbols>
<symbol name="PCA9306_DCU_8" library_version="4">
<pin name="GND" x="2.54" y="0" length="middle" direction="pwr"/>
<pin name="VREF1" x="2.54" y="-2.54" length="middle" direction="pwr"/>
<pin name="SCL1" x="2.54" y="-5.08" length="middle" direction="pas"/>
<pin name="SDA1" x="2.54" y="-7.62" length="middle" direction="pas"/>
<pin name="SDA2" x="63.5" y="-7.62" length="middle" direction="pas" rot="R180"/>
<pin name="SCL2" x="63.5" y="-5.08" length="middle" direction="pas" rot="R180"/>
<pin name="VREF2" x="63.5" y="-2.54" length="middle" direction="pwr" rot="R180"/>
<pin name="EN" x="63.5" y="0" length="middle" direction="pas" rot="R180"/>
<wire x1="7.62" y1="5.08" x2="7.62" y2="-12.7" width="0.1524" layer="94"/>
<wire x1="7.62" y1="-12.7" x2="58.42" y2="-12.7" width="0.1524" layer="94"/>
<wire x1="58.42" y1="-12.7" x2="58.42" y2="5.08" width="0.1524" layer="94"/>
<wire x1="58.42" y1="5.08" x2="7.62" y2="5.08" width="0.1524" layer="94"/>
<text x="28.2946" y="9.1186" size="2.083" layer="95" ratio="6">&gt;Name</text>
<text x="27.6552" y="6.5786" size="2.083" layer="96" ratio="6">&gt;Value</text>
</symbol>
<symbol name="TCAN1044A-Q1D" library_version="5">
<pin name="TXD" x="0" y="-7.62" length="middle" direction="in"/>
<pin name="GND" x="40.64" y="-20.32" length="middle" direction="pwr" rot="R180"/>
<pin name="VCC" x="0" y="0" length="middle" direction="pwr"/>
<pin name="RXD" x="0" y="-12.7" length="middle" direction="out"/>
<pin name="VIO" x="0" y="-2.54" length="middle" direction="pwr"/>
<pin name="CANL" x="40.64" y="-7.62" length="middle" rot="R180"/>
<pin name="CANH" x="40.64" y="0" length="middle" rot="R180"/>
<pin name="STB" x="0" y="-20.32" length="middle" direction="in"/>
<wire x1="5.08" y1="-22.86" x2="35.56" y2="-22.86" width="0.2032" layer="94"/>
<wire x1="35.56" y1="-22.86" x2="35.56" y2="5.08" width="0.2032" layer="94"/>
<wire x1="35.56" y1="5.08" x2="5.08" y2="5.08" width="0.2032" layer="94"/>
<wire x1="5.08" y1="5.08" x2="5.08" y2="-22.86" width="0.2032" layer="94"/>
<text x="-4.7254" y="1.4986" size="2.083" layer="95" ratio="6">&gt;Name</text>
<text x="-5.3648" y="-1.0414" size="2.083" layer="96" ratio="6">&gt;Value</text>
<text x="-5.3648" y="-1.0414" size="2.083" layer="96" ratio="6">&gt;Value</text>
</symbol>
<symbol name="SN74AXC2T45DCTR" library_version="7">
<pin name="VCCA" x="2.54" y="0" length="middle" direction="pwr"/>
<pin name="A1" x="2.54" y="-2.54" length="middle"/>
<pin name="A2" x="2.54" y="-5.08" length="middle"/>
<pin name="GND" x="2.54" y="-7.62" length="middle" direction="pas"/>
<pin name="DIR" x="38.1" y="-7.62" length="middle" direction="pas" rot="R180"/>
<pin name="B2" x="38.1" y="-5.08" length="middle" rot="R180"/>
<pin name="B1" x="38.1" y="-2.54" length="middle" rot="R180"/>
<pin name="VCCB" x="38.1" y="0" length="middle" direction="pwr" rot="R180"/>
<wire x1="7.62" y1="5.08" x2="7.62" y2="-12.7" width="0.1524" layer="94"/>
<wire x1="7.62" y1="-12.7" x2="33.02" y2="-12.7" width="0.1524" layer="94"/>
<wire x1="33.02" y1="-12.7" x2="33.02" y2="5.08" width="0.1524" layer="94"/>
<wire x1="33.02" y1="5.08" x2="7.62" y2="5.08" width="0.1524" layer="94"/>
<text x="15.5946" y="9.1186" size="2.083" layer="95" ratio="6">&gt;Name</text>
<text x="14.9552" y="6.5786" size="2.083" layer="96" ratio="6">&gt;Value</text>
</symbol>
<symbol name="TPS63020_DSJ_14" library_version="8">
<pin name="VINA" x="2.54" y="0" length="middle" direction="in"/>
<pin name="GND" x="2.54" y="-2.54" length="middle" direction="pwr"/>
<pin name="FB" x="2.54" y="-5.08" length="middle" direction="in"/>
<pin name="VOUT_2" x="2.54" y="-7.62" length="middle" direction="out"/>
<pin name="VOUT" x="2.54" y="-10.16" length="middle" direction="out"/>
<pin name="L2_2" x="2.54" y="-12.7" length="middle" direction="in"/>
<pin name="L2" x="2.54" y="-15.24" length="middle" direction="in"/>
<pin name="L1_2" x="63.5" y="-17.78" length="middle" direction="in" rot="R180"/>
<pin name="L1" x="63.5" y="-15.24" length="middle" direction="in" rot="R180"/>
<pin name="VIN_2" x="63.5" y="-12.7" length="middle" direction="in" rot="R180"/>
<pin name="VIN" x="63.5" y="-10.16" length="middle" direction="in" rot="R180"/>
<pin name="EN" x="63.5" y="-7.62" length="middle" direction="in" rot="R180"/>
<pin name="PS/SYNC" x="63.5" y="-5.08" length="middle" direction="in" rot="R180"/>
<pin name="PG" x="63.5" y="-2.54" length="middle" direction="out" rot="R180"/>
<pin name="EPAD" x="63.5" y="0" length="middle" direction="pas" rot="R180"/>
<wire x1="7.62" y1="5.08" x2="7.62" y2="-22.86" width="0.1524" layer="94"/>
<wire x1="7.62" y1="-22.86" x2="58.42" y2="-22.86" width="0.1524" layer="94"/>
<wire x1="58.42" y1="-22.86" x2="58.42" y2="5.08" width="0.1524" layer="94"/>
<wire x1="58.42" y1="5.08" x2="7.62" y2="5.08" width="0.1524" layer="94"/>
<text x="28.2946" y="9.1186" size="2.083" layer="95" ratio="6">&gt;Name</text>
<text x="27.6552" y="6.5786" size="2.083" layer="96" ratio="6">&gt;Value</text>
</symbol>
<symbol name="CD74HC4051_PW_16" library_version="10">
<pin name="A4" x="2.54" y="0" length="middle"/>
<pin name="A6" x="2.54" y="-2.54" length="middle"/>
<pin name="A" x="2.54" y="-5.08" length="middle"/>
<pin name="A7" x="2.54" y="-7.62" length="middle"/>
<pin name="A5" x="2.54" y="-10.16" length="middle"/>
<pin name="!E" x="2.54" y="-12.7" length="middle" direction="in"/>
<pin name="VEE" x="2.54" y="-15.24" length="middle" direction="pwr"/>
<pin name="GND" x="2.54" y="-17.78" length="middle" direction="pwr"/>
<pin name="S2" x="53.34" y="-17.78" length="middle" rot="R180"/>
<pin name="S1" x="53.34" y="-15.24" length="middle" rot="R180"/>
<pin name="S0" x="53.34" y="-12.7" length="middle" rot="R180"/>
<pin name="A3" x="53.34" y="-10.16" length="middle" rot="R180"/>
<pin name="A0" x="53.34" y="-7.62" length="middle" rot="R180"/>
<pin name="A1" x="53.34" y="-5.08" length="middle" rot="R180"/>
<pin name="A2" x="53.34" y="-2.54" length="middle" rot="R180"/>
<pin name="VCC" x="53.34" y="0" length="middle" direction="pwr" rot="R180"/>
<wire x1="7.62" y1="5.08" x2="7.62" y2="-22.86" width="0.1524" layer="94"/>
<wire x1="7.62" y1="-22.86" x2="48.26" y2="-22.86" width="0.1524" layer="94"/>
<wire x1="48.26" y1="-22.86" x2="48.26" y2="5.08" width="0.1524" layer="94"/>
<wire x1="48.26" y1="5.08" x2="7.62" y2="5.08" width="0.1524" layer="94"/>
<text x="23.2146" y="9.1186" size="2.083" layer="95" ratio="6">&gt;Name</text>
<text x="22.5752" y="6.5786" size="2.083" layer="96" ratio="6">&gt;Value</text>
</symbol>
<symbol name="TS5A23157_DGS_10" library_version="12">
<pin name="IN1" x="2.54" y="0" length="middle" direction="in"/>
<pin name="NO1" x="2.54" y="-2.54" length="middle" direction="out"/>
<pin name="GND" x="2.54" y="-5.08" length="middle" direction="pwr"/>
<pin name="NO2" x="2.54" y="-7.62" length="middle" direction="out"/>
<pin name="IN2" x="2.54" y="-10.16" length="middle" direction="in"/>
<pin name="COM2" x="53.34" y="-10.16" length="middle" direction="pas" rot="R180"/>
<pin name="NC2" x="53.34" y="-7.62" length="middle" direction="pas" rot="R180"/>
<pin name="V+" x="53.34" y="-5.08" length="middle" direction="pwr" rot="R180"/>
<pin name="NC1" x="53.34" y="-2.54" length="middle" direction="pas" rot="R180"/>
<pin name="COM1" x="53.34" y="0" length="middle" direction="pas" rot="R180"/>
<wire x1="7.62" y1="5.08" x2="7.62" y2="-15.24" width="0.1524" layer="94"/>
<wire x1="7.62" y1="-15.24" x2="48.26" y2="-15.24" width="0.1524" layer="94"/>
<wire x1="48.26" y1="-15.24" x2="48.26" y2="5.08" width="0.1524" layer="94"/>
<wire x1="48.26" y1="5.08" x2="7.62" y2="5.08" width="0.1524" layer="94"/>
<text x="23.2146" y="9.1186" size="2.083" layer="95" ratio="6">&gt;Name</text>
<text x="22.5752" y="6.5786" size="2.083" layer="96" ratio="6">&gt;Value</text>
</symbol>
<symbol name="USBLC6-2SC6" library_version="14">
<pin name="1" x="2.54" y="0" visible="pad" length="middle" direction="pas"/>
<pin name="2" x="2.54" y="-5.08" visible="pad" length="middle" direction="pas"/>
<pin name="3" x="2.54" y="-10.16" visible="pad" length="middle" direction="pas"/>
<pin name="4" x="30.48" y="-10.16" visible="pad" length="middle" direction="pas" rot="R180"/>
<pin name="5" x="30.48" y="-5.08" visible="pad" length="middle" direction="pas" rot="R180"/>
<pin name="6" x="30.48" y="0" visible="pad" length="middle" direction="pas" rot="R180"/>
<wire x1="7.62" y1="2.54" x2="7.62" y2="-12.7" width="0.1524" layer="94"/>
<wire x1="7.62" y1="-12.7" x2="25.4" y2="-12.7" width="0.1524" layer="94"/>
<wire x1="25.4" y1="-12.7" x2="25.4" y2="2.54" width="0.1524" layer="94"/>
<wire x1="25.4" y1="2.54" x2="7.62" y2="2.54" width="0.1524" layer="94"/>
<wire x1="7.62" y1="-5.08" x2="25.4" y2="-5.08" width="0.1524" layer="94"/>
<wire x1="15.24" y1="-3.81" x2="15.24" y2="-6.35" width="0.1524" layer="94"/>
<wire x1="15.24" y1="-6.35" x2="17.78" y2="-5.08" width="0.1524" layer="94"/>
<wire x1="17.78" y1="-5.08" x2="15.24" y2="-3.81" width="0.1524" layer="94"/>
<wire x1="17.78" y1="-3.81" x2="17.78" y2="-6.35" width="0.1524" layer="94"/>
<wire x1="17.78" y1="-3.81" x2="18.0975" y2="-3.4925" width="0.1524" layer="94"/>
<wire x1="17.78" y1="-6.35" x2="17.4625" y2="-6.6675" width="0.1524" layer="94"/>
<wire x1="7.62" y1="0" x2="25.4" y2="0" width="0.1524" layer="94"/>
<wire x1="7.62" y1="-10.16" x2="25.4" y2="-10.16" width="0.1524" layer="94"/>
<wire x1="13.97" y1="-2.54" x2="19.05" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="10.16" y1="-2.54" x2="10.16" y2="-7.62" width="0.1524" layer="94"/>
<wire x1="21.59" y1="-7.62" x2="21.59" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="16.1925" y1="-2.54" x2="16.1925" y2="0" width="0.1524" layer="94"/>
<wire x1="12.7" y1="-2.54" x2="10.16" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="12.7" y1="-1.778" x2="12.7" y2="-3.302" width="0.1524" layer="94"/>
<wire x1="12.7" y1="-3.302" x2="13.97" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="13.97" y1="-2.54" x2="12.7" y2="-1.778" width="0.1524" layer="94"/>
<wire x1="13.97" y1="-1.778" x2="13.97" y2="-3.302" width="0.1524" layer="94"/>
<wire x1="16.1925" y1="-7.62" x2="16.1925" y2="-10.16" width="0.1524" layer="94"/>
<wire x1="19.05" y1="-3.302" x2="19.05" y2="-1.778" width="0.1524" layer="94"/>
<wire x1="19.05" y1="-1.778" x2="20.32" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="20.32" y1="-2.54" x2="19.05" y2="-3.302" width="0.1524" layer="94"/>
<wire x1="20.32" y1="-3.302" x2="20.32" y2="-1.778" width="0.1524" layer="94"/>
<wire x1="20.32" y1="-2.54" x2="21.59" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="10.16" y1="-7.62" x2="12.7" y2="-7.62" width="0.1524" layer="94"/>
<wire x1="13.97" y1="-7.62" x2="19.05" y2="-7.62" width="0.1524" layer="94"/>
<wire x1="12.7" y1="-6.858" x2="12.7" y2="-8.382" width="0.1524" layer="94"/>
<wire x1="12.7" y1="-8.382" x2="13.97" y2="-7.62" width="0.1524" layer="94"/>
<wire x1="13.97" y1="-7.62" x2="12.7" y2="-6.858" width="0.1524" layer="94"/>
<wire x1="13.97" y1="-6.858" x2="13.97" y2="-8.382" width="0.1524" layer="94"/>
<wire x1="19.05" y1="-8.382" x2="19.05" y2="-6.858" width="0.1524" layer="94"/>
<wire x1="19.05" y1="-6.858" x2="20.32" y2="-7.62" width="0.1524" layer="94"/>
<wire x1="20.32" y1="-7.62" x2="19.05" y2="-8.382" width="0.1524" layer="94"/>
<wire x1="20.32" y1="-8.382" x2="20.32" y2="-6.858" width="0.1524" layer="94"/>
<wire x1="20.32" y1="-7.62" x2="21.59" y2="-7.62" width="0.1524" layer="94"/>
<wire x1="16.1925" y1="-2.667" x2="16.1925" y2="-2.413" width="0.254" layer="94" curve="-180"/>
<wire x1="16.1925" y1="-2.413" x2="16.1925" y2="-2.667" width="0.254" layer="94" curve="-180"/>
<wire x1="16.1925" y1="-7.747" x2="16.1925" y2="-7.493" width="0.254" layer="94" curve="-180"/>
<wire x1="16.1925" y1="-7.493" x2="16.1925" y2="-7.747" width="0.254" layer="94" curve="-180"/>
<wire x1="16.1925" y1="-0.127" x2="16.1925" y2="0.127" width="0.254" layer="94" curve="-180"/>
<wire x1="16.1925" y1="0.127" x2="16.1925" y2="-0.127" width="0.254" layer="94" curve="-180"/>
<wire x1="16.1925" y1="-10.287" x2="16.1925" y2="-10.033" width="0.254" layer="94" curve="-180"/>
<wire x1="16.1925" y1="-10.033" x2="16.1925" y2="-10.287" width="0.254" layer="94" curve="-180"/>
<wire x1="21.59" y1="-5.207" x2="21.59" y2="-4.953" width="0.254" layer="94" curve="-180"/>
<wire x1="21.59" y1="-4.953" x2="21.59" y2="-5.207" width="0.254" layer="94" curve="-180"/>
<wire x1="10.16" y1="-5.207" x2="10.16" y2="-4.953" width="0.254" layer="94" curve="-180"/>
<wire x1="10.16" y1="-4.953" x2="10.16" y2="-5.207" width="0.254" layer="94" curve="-180"/>
<polygon width="0.1524" layer="94" pour="solid">
<vertex x="15.3035" y="-3.912746875"/>
<vertex x="15.3035" y="-6.24725625"/>
<vertex x="17.638009375" y="-5.08"/>
</polygon>
<text x="11.7846" y="6.5786" size="2.083" layer="95" ratio="6">&gt;Name</text>
<text x="11.1452" y="4.0386" size="2.083" layer="96" ratio="6">&gt;Value</text>
</symbol>
<symbol name="CONN_004P_000C_1" library_version="17">
<pin name="1" x="0" y="0" visible="pad" length="middle" direction="pas"/>
<pin name="2" x="0" y="-2.54" visible="pad" length="middle" direction="pas"/>
<pin name="3" x="0" y="-5.08" visible="pad" length="middle" direction="pas"/>
<pin name="4" x="0" y="-7.62" visible="pad" length="middle" direction="pas"/>
<wire x1="10.16" y1="0" x2="5.08" y2="0" width="0.1524" layer="94"/>
<wire x1="10.16" y1="-2.54" x2="5.08" y2="-2.54" width="0.1524" layer="94"/>
<wire x1="10.16" y1="-5.08" x2="5.08" y2="-5.08" width="0.1524" layer="94"/>
<wire x1="10.16" y1="-7.62" x2="5.08" y2="-7.62" width="0.1524" layer="94"/>
<wire x1="10.16" y1="0" x2="8.89" y2="0.8467" width="0.1524" layer="94"/>
<wire x1="10.16" y1="-2.54" x2="8.89" y2="-1.6933" width="0.1524" layer="94"/>
<wire x1="10.16" y1="-5.08" x2="8.89" y2="-4.2333" width="0.1524" layer="94"/>
<wire x1="10.16" y1="-7.62" x2="8.89" y2="-6.7733" width="0.1524" layer="94"/>
<wire x1="10.16" y1="0" x2="8.89" y2="-0.8467" width="0.1524" layer="94"/>
<wire x1="10.16" y1="-2.54" x2="8.89" y2="-3.3867" width="0.1524" layer="94"/>
<wire x1="10.16" y1="-5.08" x2="8.89" y2="-5.9267" width="0.1524" layer="94"/>
<wire x1="10.16" y1="-7.62" x2="8.89" y2="-8.4667" width="0.1524" layer="94"/>
<wire x1="5.08" y1="2.54" x2="5.08" y2="-10.16" width="0.1524" layer="94"/>
<wire x1="5.08" y1="-10.16" x2="12.7" y2="-10.16" width="0.1524" layer="94"/>
<wire x1="12.7" y1="-10.16" x2="12.7" y2="2.54" width="0.1524" layer="94"/>
<wire x1="12.7" y1="2.54" x2="5.08" y2="2.54" width="0.1524" layer="94"/>
<text x="4.1646" y="5.3086" size="2.083" layer="95" ratio="6">&gt;Name</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="PCA9306DCUR" prefix="U" library_version="4">
<gates>
<gate name="A" symbol="PCA9306_DCU_8" x="0" y="0"/>
</gates>
<devices>
<device name="DCU8" package="DCU8">
<connects>
<connect gate="A" pin="EN" pad="8"/>
<connect gate="A" pin="GND" pad="1"/>
<connect gate="A" pin="SCL1" pad="3"/>
<connect gate="A" pin="SCL2" pad="6"/>
<connect gate="A" pin="SDA1" pad="4"/>
<connect gate="A" pin="SDA2" pad="5"/>
<connect gate="A" pin="VREF1" pad="2"/>
<connect gate="A" pin="VREF2" pad="7"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="2-bit bidirectional 400-kHz I2C/SMBus voltage level translator 8-VSSOP -40 to 85" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/pca9306" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="PCA9306DCUR" constant="no"/>
</technology>
</technologies>
</device>
<device name="DCU8-M" package="DCU8-M">
<connects>
<connect gate="A" pin="EN" pad="8"/>
<connect gate="A" pin="GND" pad="1"/>
<connect gate="A" pin="SCL1" pad="3"/>
<connect gate="A" pin="SCL2" pad="6"/>
<connect gate="A" pin="SDA1" pad="4"/>
<connect gate="A" pin="SDA2" pad="5"/>
<connect gate="A" pin="VREF1" pad="2"/>
<connect gate="A" pin="VREF2" pad="7"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="2-bit bidirectional 400-kHz I2C/SMBus voltage level translator 8-VSSOP -40 to 85" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/pca9306" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="PCA9306DCUR" constant="no"/>
</technology>
</technologies>
</device>
<device name="DCU8-L" package="DCU8-L">
<connects>
<connect gate="A" pin="EN" pad="8"/>
<connect gate="A" pin="GND" pad="1"/>
<connect gate="A" pin="SCL1" pad="3"/>
<connect gate="A" pin="SCL2" pad="6"/>
<connect gate="A" pin="SDA1" pad="4"/>
<connect gate="A" pin="SDA2" pad="5"/>
<connect gate="A" pin="VREF1" pad="2"/>
<connect gate="A" pin="VREF2" pad="7"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="2-bit bidirectional 400-kHz I2C/SMBus voltage level translator 8-VSSOP -40 to 85" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/pca9306" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="PCA9306DCUR" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="TCAN1044AVDRQ1.A" prefix="U" library_version="5">
<gates>
<gate name="A" symbol="TCAN1044A-Q1D" x="0" y="0"/>
</gates>
<devices>
<device name="D0008A-IPC_A" package="D0008A-IPC_A">
<connects>
<connect gate="A" pin="CANH" pad="7"/>
<connect gate="A" pin="CANL" pad="6"/>
<connect gate="A" pin="GND" pad="2"/>
<connect gate="A" pin="RXD" pad="4"/>
<connect gate="A" pin="STB" pad="8"/>
<connect gate="A" pin="TXD" pad="1"/>
<connect gate="A" pin="VCC" pad="3"/>
<connect gate="A" pin="VIO" pad="5"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="Enhanced automotive CAN transceiver with standby 8-SOIC -40 to 150" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/tcan1044a-q1" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="TCAN1044AVDRQ1.A" constant="no"/>
<attribute name="TYPE" value="TYPE" constant="no"/>
<attribute name="REFDES" value="RefDes" constant="no"/>
</technology>
</technologies>
</device>
<device name="D0008A-IPC_B" package="D0008A-IPC_B">
<connects>
<connect gate="A" pin="CANH" pad="7"/>
<connect gate="A" pin="CANL" pad="6"/>
<connect gate="A" pin="GND" pad="2"/>
<connect gate="A" pin="RXD" pad="4"/>
<connect gate="A" pin="STB" pad="8"/>
<connect gate="A" pin="TXD" pad="1"/>
<connect gate="A" pin="VCC" pad="3"/>
<connect gate="A" pin="VIO" pad="5"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="Enhanced automotive CAN transceiver with standby 8-SOIC -40 to 150" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/tcan1044a-q1" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="TCAN1044AVDRQ1.A" constant="no"/>
<attribute name="TYPE" value="TYPE" constant="no"/>
<attribute name="REFDES" value="RefDes" constant="no"/>
</technology>
</technologies>
</device>
<device name="D0008A-IPC_C" package="D0008A-IPC_C">
<connects>
<connect gate="A" pin="CANH" pad="7"/>
<connect gate="A" pin="CANL" pad="6"/>
<connect gate="A" pin="GND" pad="2"/>
<connect gate="A" pin="RXD" pad="4"/>
<connect gate="A" pin="STB" pad="8"/>
<connect gate="A" pin="TXD" pad="1"/>
<connect gate="A" pin="VCC" pad="3"/>
<connect gate="A" pin="VIO" pad="5"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="Enhanced automotive CAN transceiver with standby 8-SOIC -40 to 150" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/tcan1044a-q1" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="TCAN1044AVDRQ1.A" constant="no"/>
<attribute name="TYPE" value="TYPE" constant="no"/>
<attribute name="REFDES" value="RefDes" constant="no"/>
</technology>
</technologies>
</device>
<device name="D0008A-MFG" package="D0008A-MFG">
<connects>
<connect gate="A" pin="CANH" pad="7"/>
<connect gate="A" pin="CANL" pad="6"/>
<connect gate="A" pin="GND" pad="2"/>
<connect gate="A" pin="RXD" pad="4"/>
<connect gate="A" pin="STB" pad="8"/>
<connect gate="A" pin="TXD" pad="1"/>
<connect gate="A" pin="VCC" pad="3"/>
<connect gate="A" pin="VIO" pad="5"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="Enhanced automotive CAN transceiver with standby 8-SOIC -40 to 150" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/tcan1044a-q1" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="TCAN1044AVDRQ1.A" constant="no"/>
<attribute name="TYPE" value="TYPE" constant="no"/>
<attribute name="REFDES" value="RefDes" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="SN74AXC2T45DCTR" prefix="U" library_version="7">
<gates>
<gate name="A" symbol="SN74AXC2T45DCTR" x="0" y="0"/>
</gates>
<devices>
<device name="SSOP_T45DCTR_TEX" package="SSOP_T45DCTR_TEX">
<connects>
<connect gate="A" pin="A1" pad="2"/>
<connect gate="A" pin="A2" pad="3"/>
<connect gate="A" pin="B1" pad="7"/>
<connect gate="A" pin="B2" pad="6"/>
<connect gate="A" pin="DIR" pad="5"/>
<connect gate="A" pin="GND" pad="4"/>
<connect gate="A" pin="VCCA" pad="1"/>
<connect gate="A" pin="VCCB" pad="8"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="Dual-bit dual-supply bus transceiver with configurable voltage translation 8-SSOP -40 to 125" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/sn74axc2t45" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="SN74AXC2T45DCTR" constant="no"/>
</technology>
</technologies>
</device>
<device name="SSOP_T45DCTR_TEX-M" package="SSOP_T45DCTR_TEX-M">
<connects>
<connect gate="A" pin="A1" pad="2"/>
<connect gate="A" pin="A2" pad="3"/>
<connect gate="A" pin="B1" pad="7"/>
<connect gate="A" pin="B2" pad="6"/>
<connect gate="A" pin="DIR" pad="5"/>
<connect gate="A" pin="GND" pad="4"/>
<connect gate="A" pin="VCCA" pad="1"/>
<connect gate="A" pin="VCCB" pad="8"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="Dual-bit dual-supply bus transceiver with configurable voltage translation 8-SSOP -40 to 125" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/sn74axc2t45" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="SN74AXC2T45DCTR" constant="no"/>
</technology>
</technologies>
</device>
<device name="SSOP_T45DCTR_TEX-L" package="SSOP_T45DCTR_TEX-L">
<connects>
<connect gate="A" pin="A1" pad="2"/>
<connect gate="A" pin="A2" pad="3"/>
<connect gate="A" pin="B1" pad="7"/>
<connect gate="A" pin="B2" pad="6"/>
<connect gate="A" pin="DIR" pad="5"/>
<connect gate="A" pin="GND" pad="4"/>
<connect gate="A" pin="VCCA" pad="1"/>
<connect gate="A" pin="VCCB" pad="8"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="Dual-bit dual-supply bus transceiver with configurable voltage translation 8-SSOP -40 to 125" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/sn74axc2t45" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="SN74AXC2T45DCTR" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="TPS63020DSJR" prefix="U" library_version="8">
<gates>
<gate name="A" symbol="TPS63020_DSJ_14" x="0" y="0"/>
</gates>
<devices>
<device name="DSJ14_2P85X1P58" package="DSJ14_2P85X1P58">
<connects>
<connect gate="A" pin="EN" pad="12"/>
<connect gate="A" pin="EPAD" pad="15"/>
<connect gate="A" pin="FB" pad="3"/>
<connect gate="A" pin="GND" pad="2"/>
<connect gate="A" pin="L1" pad="9"/>
<connect gate="A" pin="L1_2" pad="8"/>
<connect gate="A" pin="L2" pad="7"/>
<connect gate="A" pin="L2_2" pad="6"/>
<connect gate="A" pin="PG" pad="14"/>
<connect gate="A" pin="PS/SYNC" pad="13"/>
<connect gate="A" pin="VIN" pad="11"/>
<connect gate="A" pin="VINA" pad="1"/>
<connect gate="A" pin="VIN_2" pad="10"/>
<connect gate="A" pin="VOUT" pad="5"/>
<connect gate="A" pin="VOUT_2" pad="4"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="High Efficiency Single Inductor Buck-Boost Converter with 4A Switch 14-VSON -40 to 125" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/tps63020" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="TPS63020DSJR" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="CD74HC4051PWR" prefix="U" library_version="10">
<gates>
<gate name="A" symbol="CD74HC4051_PW_16" x="0" y="0"/>
</gates>
<devices>
<device name="PW16" package="PW16">
<connects>
<connect gate="A" pin="!E" pad="6"/>
<connect gate="A" pin="A" pad="3"/>
<connect gate="A" pin="A0" pad="13"/>
<connect gate="A" pin="A1" pad="14"/>
<connect gate="A" pin="A2" pad="15"/>
<connect gate="A" pin="A3" pad="12"/>
<connect gate="A" pin="A4" pad="1"/>
<connect gate="A" pin="A5" pad="5"/>
<connect gate="A" pin="A6" pad="2"/>
<connect gate="A" pin="A7" pad="4"/>
<connect gate="A" pin="GND" pad="8"/>
<connect gate="A" pin="S0" pad="11"/>
<connect gate="A" pin="S1" pad="10"/>
<connect gate="A" pin="S2" pad="9"/>
<connect gate="A" pin="VCC" pad="16"/>
<connect gate="A" pin="VEE" pad="7"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="5V, 8:1, 1-channel, analog multiplexer 16-TSSOP -55 to 125" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/cd74hc4051" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="CD74HC4051PWR" constant="no"/>
</technology>
</technologies>
</device>
<device name="PW16-M" package="PW16-M">
<connects>
<connect gate="A" pin="!E" pad="6"/>
<connect gate="A" pin="A" pad="3"/>
<connect gate="A" pin="A0" pad="13"/>
<connect gate="A" pin="A1" pad="14"/>
<connect gate="A" pin="A2" pad="15"/>
<connect gate="A" pin="A3" pad="12"/>
<connect gate="A" pin="A4" pad="1"/>
<connect gate="A" pin="A5" pad="5"/>
<connect gate="A" pin="A6" pad="2"/>
<connect gate="A" pin="A7" pad="4"/>
<connect gate="A" pin="GND" pad="8"/>
<connect gate="A" pin="S0" pad="11"/>
<connect gate="A" pin="S1" pad="10"/>
<connect gate="A" pin="S2" pad="9"/>
<connect gate="A" pin="VCC" pad="16"/>
<connect gate="A" pin="VEE" pad="7"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="5V, 8:1, 1-channel, analog multiplexer 16-TSSOP -55 to 125" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/cd74hc4051" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="CD74HC4051PWR" constant="no"/>
</technology>
</technologies>
</device>
<device name="PW16-L" package="PW16-L">
<connects>
<connect gate="A" pin="!E" pad="6"/>
<connect gate="A" pin="A" pad="3"/>
<connect gate="A" pin="A0" pad="13"/>
<connect gate="A" pin="A1" pad="14"/>
<connect gate="A" pin="A2" pad="15"/>
<connect gate="A" pin="A3" pad="12"/>
<connect gate="A" pin="A4" pad="1"/>
<connect gate="A" pin="A5" pad="5"/>
<connect gate="A" pin="A6" pad="2"/>
<connect gate="A" pin="A7" pad="4"/>
<connect gate="A" pin="GND" pad="8"/>
<connect gate="A" pin="S0" pad="11"/>
<connect gate="A" pin="S1" pad="10"/>
<connect gate="A" pin="S2" pad="9"/>
<connect gate="A" pin="VCC" pad="16"/>
<connect gate="A" pin="VEE" pad="7"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="5V, 8:1, 1-channel, analog multiplexer 16-TSSOP -55 to 125" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/cd74hc4051" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="CD74HC4051PWR" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="TS5A23157DGSR" prefix="U" library_version="12">
<gates>
<gate name="A" symbol="TS5A23157_DGS_10" x="0" y="0"/>
</gates>
<devices>
<device name="DGS10" package="DGS10">
<connects>
<connect gate="A" pin="COM1" pad="10"/>
<connect gate="A" pin="COM2" pad="6"/>
<connect gate="A" pin="GND" pad="3"/>
<connect gate="A" pin="IN1" pad="1"/>
<connect gate="A" pin="IN2" pad="5"/>
<connect gate="A" pin="NC1" pad="9"/>
<connect gate="A" pin="NC2" pad="7"/>
<connect gate="A" pin="NO1" pad="2"/>
<connect gate="A" pin="NO2" pad="4"/>
<connect gate="A" pin="V+" pad="8"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="5V, 2:1 (SPDT), 2-channel, analog switch 10-VSSOP -40 to 125" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/ts5a23157" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="TS5A23157DGSR" constant="no"/>
</technology>
</technologies>
</device>
<device name="DGS10-M" package="DGS10-M">
<connects>
<connect gate="A" pin="COM1" pad="10"/>
<connect gate="A" pin="COM2" pad="6"/>
<connect gate="A" pin="GND" pad="3"/>
<connect gate="A" pin="IN1" pad="1"/>
<connect gate="A" pin="IN2" pad="5"/>
<connect gate="A" pin="NC1" pad="9"/>
<connect gate="A" pin="NC2" pad="7"/>
<connect gate="A" pin="NO1" pad="2"/>
<connect gate="A" pin="NO2" pad="4"/>
<connect gate="A" pin="V+" pad="8"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="5V, 2:1 (SPDT), 2-channel, analog switch 10-VSSOP -40 to 125" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/ts5a23157" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="TS5A23157DGSR" constant="no"/>
</technology>
</technologies>
</device>
<device name="DGS10-L" package="DGS10-L">
<connects>
<connect gate="A" pin="COM1" pad="10"/>
<connect gate="A" pin="COM2" pad="6"/>
<connect gate="A" pin="GND" pad="3"/>
<connect gate="A" pin="IN1" pad="1"/>
<connect gate="A" pin="IN2" pad="5"/>
<connect gate="A" pin="NC1" pad="9"/>
<connect gate="A" pin="NC2" pad="7"/>
<connect gate="A" pin="NO1" pad="2"/>
<connect gate="A" pin="NO2" pad="4"/>
<connect gate="A" pin="V+" pad="8"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Texas Instruments" constant="no"/>
<attribute name="DESCRIPTION" value="5V, 2:1 (SPDT), 2-channel, analog switch 10-VSSOP -40 to 125" constant="no"/>
<attribute name="DATASHEET" value="https://www.ti.com/lit/gpn/ts5a23157" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="TS5A23157DGSR" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="USBLC6-2SC6" prefix="CR" library_version="14">
<gates>
<gate name="A" symbol="USBLC6-2SC6" x="0" y="0"/>
</gates>
<devices>
<device name="SOT23-6L_STM" package="SOT23-6L_STM">
<connects>
<connect gate="A" pin="1" pad="1"/>
<connect gate="A" pin="2" pad="2"/>
<connect gate="A" pin="3" pad="3"/>
<connect gate="A" pin="4" pad="4"/>
<connect gate="A" pin="5" pad="5"/>
<connect gate="A" pin="6" pad="6"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="STMicroelectronics" constant="no"/>
<attribute name="DESCRIPTION" value="ESD Protection for USB 2.0 High Speed" constant="no"/>
<attribute name="DATASHEET" value="https://www.st.com/resource/en/datasheet/usblc6-2.pdf" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="USBLC6-2SC6" constant="no"/>
</technology>
</technologies>
</device>
<device name="SOT23-6L_STM-M" package="SOT23-6L_STM-M">
<connects>
<connect gate="A" pin="1" pad="1"/>
<connect gate="A" pin="2" pad="2"/>
<connect gate="A" pin="3" pad="3"/>
<connect gate="A" pin="4" pad="4"/>
<connect gate="A" pin="5" pad="5"/>
<connect gate="A" pin="6" pad="6"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="STMicroelectronics" constant="no"/>
<attribute name="DESCRIPTION" value="ESD Protection for USB 2.0 High Speed" constant="no"/>
<attribute name="DATASHEET" value="https://www.st.com/resource/en/datasheet/usblc6-2.pdf" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="USBLC6-2SC6" constant="no"/>
</technology>
</technologies>
</device>
<device name="SOT23-6L_STM-L" package="SOT23-6L_STM-L">
<connects>
<connect gate="A" pin="1" pad="1"/>
<connect gate="A" pin="2" pad="2"/>
<connect gate="A" pin="3" pad="3"/>
<connect gate="A" pin="4" pad="4"/>
<connect gate="A" pin="5" pad="5"/>
<connect gate="A" pin="6" pad="6"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="STMicroelectronics" constant="no"/>
<attribute name="DESCRIPTION" value="ESD Protection for USB 2.0 High Speed" constant="no"/>
<attribute name="DATASHEET" value="https://www.st.com/resource/en/datasheet/usblc6-2.pdf" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="USBLC6-2SC6" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="22122041" prefix="J" library_version="17">
<gates>
<gate name="A" symbol="CONN_004P_000C_1" x="0" y="0"/>
</gates>
<devices>
<device name="CONN_A-4094-04A_MOL" package="CONN_A-4094-04A_MOL">
<connects>
<connect gate="A" pin="1" pad="1"/>
<connect gate="A" pin="2" pad="2"/>
<connect gate="A" pin="3" pad="3"/>
<connect gate="A" pin="4" pad="4"/>
</connects>
<technologies>
<technology name="">
<attribute name="COPYRIGHT" value="Copyright (C) 2026 Ultra Librarian. All rights reserved." constant="no"/>
<attribute name="MANUFACTURER_NAME" value="Molex" constant="no"/>
<attribute name="DESCRIPTION" value="KK 254 Wire-to-Board Header, Single Row, Right-Angle, 4 Circuits, PA Polyamide Nylon, Gold (Au) Plating" constant="no"/>
<attribute name="DATASHEET" value="https://www.molex.com/en-us/products/part-detail-pdf/22122041?display=pdf" constant="no"/>
<attribute name="MANUFACTURER_PART_NUMBER" value="22122041" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="Connector" urn="urn:adsk.eagle:library:16378166">
<description>Pin Headers |Terminal blocks | D-Sub | Backplane | FFC/FPC | Socket</description>
<packages>
<package name="1X10" urn="urn:adsk.eagle:footprint:47493518/11" library_version="65">
<description>Pin Header</description>
<pad name="1" x="-11.43" y="0" drill="1.016" shape="octagon" first="yes"/>
<pad name="2" x="-8.89" y="0" drill="1.016" shape="octagon"/>
<pad name="3" x="-6.35" y="0" drill="1.016" shape="octagon"/>
<pad name="4" x="-3.81" y="0" drill="1.016" shape="octagon"/>
<pad name="5" x="-1.27" y="0" drill="1.016" shape="octagon"/>
<pad name="6" x="1.27" y="0" drill="1.016" shape="octagon"/>
<pad name="7" x="3.81" y="0" drill="1.016" shape="octagon"/>
<pad name="8" x="6.35" y="0" drill="1.016" shape="octagon"/>
<pad name="9" x="8.89" y="0" drill="1.016" shape="octagon"/>
<pad name="10" x="11.43" y="0" drill="1.016" shape="octagon"/>
<wire x1="8.255" y1="1.27" x2="9.525" y2="1.27" width="0.1" layer="51"/>
<wire x1="9.525" y1="1.27" x2="10.16" y2="0.635" width="0.1" layer="51"/>
<wire x1="10.16" y1="0.635" x2="10.16" y2="-0.635" width="0.1" layer="51"/>
<wire x1="10.16" y1="-0.635" x2="9.525" y2="-1.27" width="0.1" layer="51"/>
<wire x1="5.08" y1="0.635" x2="5.715" y2="1.27" width="0.1" layer="51"/>
<wire x1="5.715" y1="1.27" x2="6.985" y2="1.27" width="0.1" layer="51"/>
<wire x1="6.985" y1="1.27" x2="7.62" y2="0.635" width="0.1" layer="51"/>
<wire x1="7.62" y1="0.635" x2="7.62" y2="-0.635" width="0.1" layer="51"/>
<wire x1="7.62" y1="-0.635" x2="6.985" y2="-1.27" width="0.1" layer="51"/>
<wire x1="6.985" y1="-1.27" x2="5.715" y2="-1.27" width="0.1" layer="51"/>
<wire x1="5.715" y1="-1.27" x2="5.08" y2="-0.635" width="0.1" layer="51"/>
<wire x1="8.255" y1="1.27" x2="7.62" y2="0.635" width="0.1" layer="51"/>
<wire x1="7.62" y1="-0.635" x2="8.255" y2="-1.27" width="0.1" layer="51"/>
<wire x1="9.525" y1="-1.27" x2="8.255" y2="-1.27" width="0.1" layer="51"/>
<wire x1="0.635" y1="1.27" x2="1.905" y2="1.27" width="0.1" layer="51"/>
<wire x1="1.905" y1="1.27" x2="2.54" y2="0.635" width="0.1" layer="51"/>
<wire x1="2.54" y1="0.635" x2="2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="2.54" y1="-0.635" x2="1.905" y2="-1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="0.635" x2="3.175" y2="1.27" width="0.1" layer="51"/>
<wire x1="3.175" y1="1.27" x2="4.445" y2="1.27" width="0.1" layer="51"/>
<wire x1="4.445" y1="1.27" x2="5.08" y2="0.635" width="0.1" layer="51"/>
<wire x1="5.08" y1="0.635" x2="5.08" y2="-0.635" width="0.1" layer="51"/>
<wire x1="5.08" y1="-0.635" x2="4.445" y2="-1.27" width="0.1" layer="51"/>
<wire x1="4.445" y1="-1.27" x2="3.175" y2="-1.27" width="0.1" layer="51"/>
<wire x1="3.175" y1="-1.27" x2="2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-2.54" y1="0.635" x2="-1.905" y2="1.27" width="0.1" layer="51"/>
<wire x1="-1.905" y1="1.27" x2="-0.635" y2="1.27" width="0.1" layer="51"/>
<wire x1="-0.635" y1="1.27" x2="0" y2="0.635" width="0.1" layer="51"/>
<wire x1="0" y1="0.635" x2="0" y2="-0.635" width="0.1" layer="51"/>
<wire x1="0" y1="-0.635" x2="-0.635" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-0.635" y1="-1.27" x2="-1.905" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-1.905" y1="-1.27" x2="-2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="0.635" y1="1.27" x2="0" y2="0.635" width="0.1" layer="51"/>
<wire x1="0" y1="-0.635" x2="0.635" y2="-1.27" width="0.1" layer="51"/>
<wire x1="1.905" y1="-1.27" x2="0.635" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-6.985" y1="1.27" x2="-5.715" y2="1.27" width="0.1" layer="51"/>
<wire x1="-5.715" y1="1.27" x2="-5.08" y2="0.635" width="0.1" layer="51"/>
<wire x1="-5.08" y1="0.635" x2="-5.08" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-5.08" y1="-0.635" x2="-5.715" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-5.08" y1="0.635" x2="-4.445" y2="1.27" width="0.1" layer="51"/>
<wire x1="-4.445" y1="1.27" x2="-3.175" y2="1.27" width="0.1" layer="51"/>
<wire x1="-3.175" y1="1.27" x2="-2.54" y2="0.635" width="0.1" layer="51"/>
<wire x1="-2.54" y1="0.635" x2="-2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-2.54" y1="-0.635" x2="-3.175" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-3.175" y1="-1.27" x2="-4.445" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-4.445" y1="-1.27" x2="-5.08" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-10.16" y1="0.635" x2="-9.525" y2="1.27" width="0.1" layer="51"/>
<wire x1="-9.525" y1="1.27" x2="-8.255" y2="1.27" width="0.1" layer="51"/>
<wire x1="-8.255" y1="1.27" x2="-7.62" y2="0.635" width="0.1" layer="51"/>
<wire x1="-7.62" y1="0.635" x2="-7.62" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-7.62" y1="-0.635" x2="-8.255" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-8.255" y1="-1.27" x2="-9.525" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-9.525" y1="-1.27" x2="-10.16" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-6.985" y1="1.27" x2="-7.62" y2="0.635" width="0.1" layer="51"/>
<wire x1="-7.62" y1="-0.635" x2="-6.985" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-5.715" y1="-1.27" x2="-6.985" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-12.7" y1="0.635" x2="-12.7" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-12.7" y1="0.635" x2="-12.065" y2="1.27" width="0.1" layer="51"/>
<wire x1="-12.065" y1="1.27" x2="-10.795" y2="1.27" width="0.1" layer="51"/>
<wire x1="-10.795" y1="1.27" x2="-10.16" y2="0.635" width="0.1" layer="51"/>
<wire x1="-10.16" y1="0.635" x2="-10.16" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-10.16" y1="-0.635" x2="-10.795" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-10.795" y1="-1.27" x2="-12.065" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-12.065" y1="-1.27" x2="-12.7" y2="-0.635" width="0.1" layer="51"/>
<wire x1="10.16" y1="0.635" x2="10.795" y2="1.27" width="0.1" layer="51"/>
<wire x1="10.795" y1="1.27" x2="12.065" y2="1.27" width="0.1" layer="51"/>
<wire x1="12.065" y1="1.27" x2="12.7" y2="0.635" width="0.1" layer="51"/>
<wire x1="12.7" y1="0.635" x2="12.7" y2="-0.635" width="0.1" layer="51"/>
<wire x1="12.7" y1="-0.635" x2="12.065" y2="-1.27" width="0.1" layer="51"/>
<wire x1="12.065" y1="-1.27" x2="10.795" y2="-1.27" width="0.1" layer="51"/>
<wire x1="10.795" y1="-1.27" x2="10.16" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-12.8" y1="1.37" x2="12.8" y2="1.37" width="0.2" layer="21"/>
<wire x1="12.8" y1="1.37" x2="12.8" y2="-1.37" width="0.2" layer="21"/>
<wire x1="12.8" y1="-1.37" x2="-12.8" y2="-1.37" width="0.2" layer="21"/>
<wire x1="-12.8" y1="-1.37" x2="-12.8" y2="1.37" width="0.2" layer="21"/>
<rectangle x1="8.636" y1="-0.254" x2="9.144" y2="0.254" layer="51"/>
<rectangle x1="6.096" y1="-0.254" x2="6.604" y2="0.254" layer="51"/>
<rectangle x1="3.556" y1="-0.254" x2="4.064" y2="0.254" layer="51"/>
<rectangle x1="1.016" y1="-0.254" x2="1.524" y2="0.254" layer="51"/>
<rectangle x1="-1.524" y1="-0.254" x2="-1.016" y2="0.254" layer="51"/>
<rectangle x1="-4.064" y1="-0.254" x2="-3.556" y2="0.254" layer="51"/>
<rectangle x1="-6.604" y1="-0.254" x2="-6.096" y2="0.254" layer="51"/>
<rectangle x1="-9.144" y1="-0.254" x2="-8.636" y2="0.254" layer="51"/>
<rectangle x1="-11.684" y1="-0.254" x2="-11.176" y2="0.254" layer="51"/>
<rectangle x1="11.176" y1="-0.254" x2="11.684" y2="0.254" layer="51"/>
<text x="0" y="2.54" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="center">&gt;VALUE</text>
<polygon width="0.1524" layer="39" pour="solid">
<vertex x="-12.9238" y="-1.4938"/>
<vertex x="12.9238" y="-1.4938"/>
<vertex x="12.9238" y="1.4938"/>
<vertex x="-12.9238" y="1.4938"/>
</polygon>
</package>
<package name="1X10_90" urn="urn:adsk.eagle:footprint:47493519/11" library_version="65">
<description>Pin Header</description>
<wire x1="-12.7" y1="-1.27" x2="-10.16" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-10.16" y1="-1.27" x2="-10.16" y2="1.27" width="0.1" layer="51"/>
<wire x1="-10.16" y1="1.27" x2="-12.7" y2="1.27" width="0.1" layer="51"/>
<wire x1="-12.7" y1="1.27" x2="-12.7" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-10.16" y1="-1.27" x2="-7.62" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-7.62" y1="-1.27" x2="-7.62" y2="1.27" width="0.1" layer="51"/>
<wire x1="-7.62" y1="1.27" x2="-10.16" y2="1.27" width="0.1" layer="51"/>
<wire x1="-7.62" y1="-1.27" x2="-5.08" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-5.08" y1="-1.27" x2="-5.08" y2="1.27" width="0.1" layer="51"/>
<wire x1="-5.08" y1="1.27" x2="-7.62" y2="1.27" width="0.1" layer="51"/>
<wire x1="-5.08" y1="-1.27" x2="-2.54" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="-1.27" x2="-2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="1.27" x2="-5.08" y2="1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="-1.27" x2="0" y2="-1.27" width="0.1" layer="51"/>
<wire x1="0" y1="-1.27" x2="0" y2="1.27" width="0.1" layer="51"/>
<wire x1="0" y1="1.27" x2="-2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="0" y1="-1.27" x2="2.54" y2="-1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="-1.27" x2="2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="1.27" x2="0" y2="1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="-1.27" x2="5.08" y2="-1.27" width="0.1" layer="51"/>
<wire x1="5.08" y1="-1.27" x2="5.08" y2="1.27" width="0.1" layer="51"/>
<wire x1="5.08" y1="1.27" x2="2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="5.08" y1="-1.27" x2="7.62" y2="-1.27" width="0.1" layer="51"/>
<wire x1="7.62" y1="-1.27" x2="7.62" y2="1.27" width="0.1" layer="51"/>
<wire x1="7.62" y1="1.27" x2="5.08" y2="1.27" width="0.1" layer="51"/>
<wire x1="7.62" y1="-1.27" x2="10.16" y2="-1.27" width="0.1" layer="51"/>
<wire x1="10.16" y1="-1.27" x2="10.16" y2="1.27" width="0.1" layer="51"/>
<wire x1="10.16" y1="1.27" x2="7.62" y2="1.27" width="0.1" layer="51"/>
<wire x1="10.16" y1="-1.27" x2="12.7" y2="-1.27" width="0.1" layer="51"/>
<wire x1="12.7" y1="-1.27" x2="12.7" y2="1.27" width="0.1" layer="51"/>
<wire x1="12.7" y1="1.27" x2="10.16" y2="1.27" width="0.1" layer="51"/>
<wire x1="-12.8" y1="1.37" x2="12.8" y2="1.37" width="0.2" layer="21"/>
<wire x1="12.8" y1="1.37" x2="12.8" y2="-1.37" width="0.2" layer="21"/>
<wire x1="12.8" y1="-1.37" x2="-12.8" y2="-1.37" width="0.2" layer="21"/>
<wire x1="-12.8" y1="-1.37" x2="-12.8" y2="1.37" width="0.2" layer="21"/>
<wire x1="-11.75" y1="7.27" x2="-11.11" y2="7.27" width="0.127" layer="51"/>
<wire x1="-11.11" y1="7.27" x2="-11.11" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-11.11" y1="-3.09" x2="-11.75" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-11.75" y1="-3.09" x2="-11.75" y2="7.27" width="0.127" layer="51"/>
<wire x1="-9.21" y1="7.27" x2="-8.57" y2="7.27" width="0.127" layer="51"/>
<wire x1="-8.57" y1="7.27" x2="-8.57" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-8.57" y1="-3.09" x2="-9.21" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-9.21" y1="-3.09" x2="-9.21" y2="7.27" width="0.127" layer="51"/>
<wire x1="-6.67" y1="7.27" x2="-6.03" y2="7.27" width="0.127" layer="51"/>
<wire x1="-6.03" y1="7.27" x2="-6.03" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-6.03" y1="-3.09" x2="-6.67" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-6.67" y1="-3.09" x2="-6.67" y2="7.27" width="0.127" layer="51"/>
<wire x1="-4.13" y1="7.27" x2="-3.49" y2="7.27" width="0.127" layer="51"/>
<wire x1="-3.49" y1="7.27" x2="-3.49" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-3.49" y1="-3.09" x2="-4.13" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-4.13" y1="-3.09" x2="-4.13" y2="7.27" width="0.127" layer="51"/>
<wire x1="-1.59" y1="7.27" x2="-0.95" y2="7.27" width="0.127" layer="51"/>
<wire x1="-0.95" y1="7.27" x2="-0.95" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-0.95" y1="-3.09" x2="-1.59" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-1.59" y1="-3.09" x2="-1.59" y2="7.27" width="0.127" layer="51"/>
<wire x1="0.95" y1="7.27" x2="1.59" y2="7.27" width="0.127" layer="51"/>
<wire x1="1.59" y1="7.27" x2="1.59" y2="-3.09" width="0.127" layer="51"/>
<wire x1="1.59" y1="-3.09" x2="0.95" y2="-3.09" width="0.127" layer="51"/>
<wire x1="0.95" y1="-3.09" x2="0.95" y2="7.27" width="0.127" layer="51"/>
<wire x1="3.49" y1="7.27" x2="4.13" y2="7.27" width="0.127" layer="51"/>
<wire x1="4.13" y1="7.27" x2="4.13" y2="-3.09" width="0.127" layer="51"/>
<wire x1="4.13" y1="-3.09" x2="3.49" y2="-3.09" width="0.127" layer="51"/>
<wire x1="3.49" y1="-3.09" x2="3.49" y2="7.27" width="0.127" layer="51"/>
<wire x1="6.03" y1="7.27" x2="6.67" y2="7.27" width="0.127" layer="51"/>
<wire x1="6.67" y1="7.27" x2="6.67" y2="-3.09" width="0.127" layer="51"/>
<wire x1="6.67" y1="-3.09" x2="6.03" y2="-3.09" width="0.127" layer="51"/>
<wire x1="6.03" y1="-3.09" x2="6.03" y2="7.27" width="0.127" layer="51"/>
<wire x1="8.57" y1="7.27" x2="9.21" y2="7.27" width="0.127" layer="51"/>
<wire x1="9.21" y1="7.27" x2="9.21" y2="-3.09" width="0.127" layer="51"/>
<wire x1="9.21" y1="-3.09" x2="8.57" y2="-3.09" width="0.127" layer="51"/>
<wire x1="8.57" y1="-3.09" x2="8.57" y2="7.27" width="0.127" layer="51"/>
<wire x1="11.11" y1="7.27" x2="11.75" y2="7.27" width="0.127" layer="51"/>
<wire x1="11.75" y1="7.27" x2="11.75" y2="-3.09" width="0.127" layer="51"/>
<wire x1="11.75" y1="-3.09" x2="11.11" y2="-3.09" width="0.127" layer="51"/>
<wire x1="11.11" y1="-3.09" x2="11.11" y2="7.27" width="0.127" layer="51"/>
<pad name="1" x="-11.43" y="-2.77" drill="1.016" shape="octagon" first="yes"/>
<pad name="2" x="-8.89" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="3" x="-6.35" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="4" x="-3.81" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="5" x="-1.27" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="6" x="1.27" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="7" x="3.81" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="8" x="6.35" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="9" x="8.89" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="10" x="11.43" y="-2.77" drill="1.016" shape="octagon"/>
<rectangle x1="-11.75" y1="-3.09" x2="-11.11" y2="7.27" layer="51"/>
<rectangle x1="-9.21" y1="-3.09" x2="-8.57" y2="7.27" layer="51"/>
<rectangle x1="-6.67" y1="-3.09" x2="-6.03" y2="7.27" layer="51"/>
<rectangle x1="-4.13" y1="-3.09" x2="-3.49" y2="7.27" layer="51"/>
<rectangle x1="-1.59" y1="-3.09" x2="-0.95" y2="7.27" layer="51"/>
<rectangle x1="0.95" y1="-3.09" x2="1.59" y2="7.27" layer="51"/>
<rectangle x1="3.49" y1="-3.09" x2="4.13" y2="7.27" layer="51"/>
<rectangle x1="6.03" y1="-3.09" x2="6.67" y2="7.27" layer="51"/>
<rectangle x1="8.57" y1="-3.09" x2="9.21" y2="7.27" layer="51"/>
<rectangle x1="11.11" y1="-3.09" x2="11.75" y2="7.27" layer="51"/>
<text x="0" y="8.89" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-5.08" size="1.27" layer="27" align="center">&gt;VALUE</text>
<polygon width="0.1524" layer="39" pour="solid">
<vertex x="-12.9238" y="-3.8238"/>
<vertex x="12.9238" y="-3.8238"/>
<vertex x="12.9238" y="7.5238"/>
<vertex x="-12.9238" y="7.5238"/>
</polygon>
</package>
<package name="1X08" urn="urn:adsk.eagle:footprint:47493511/11" library_version="65">
<description>Pin Header</description>
<pad name="1" x="-8.89" y="0" drill="1.016" shape="octagon" first="yes"/>
<pad name="2" x="-6.35" y="0" drill="1.016" shape="octagon"/>
<pad name="3" x="-3.81" y="0" drill="1.016" shape="octagon"/>
<pad name="4" x="-1.27" y="0" drill="1.016" shape="octagon" rot="R90"/>
<pad name="5" x="1.27" y="0" drill="1.016" shape="octagon"/>
<pad name="6" x="3.81" y="0" drill="1.016" shape="octagon"/>
<pad name="7" x="6.35" y="0" drill="1.016" shape="octagon"/>
<pad name="8" x="8.89" y="0" drill="1.016" shape="octagon"/>
<wire x1="5.715" y1="1.27" x2="6.985" y2="1.27" width="0.1" layer="51"/>
<wire x1="6.985" y1="1.27" x2="7.62" y2="0.635" width="0.1" layer="51"/>
<wire x1="7.62" y1="0.635" x2="7.62" y2="-0.635" width="0.1" layer="51"/>
<wire x1="7.62" y1="-0.635" x2="6.985" y2="-1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="0.635" x2="3.175" y2="1.27" width="0.1" layer="51"/>
<wire x1="3.175" y1="1.27" x2="4.445" y2="1.27" width="0.1" layer="51"/>
<wire x1="4.445" y1="1.27" x2="5.08" y2="0.635" width="0.1" layer="51"/>
<wire x1="5.08" y1="0.635" x2="5.08" y2="-0.635" width="0.1" layer="51"/>
<wire x1="5.08" y1="-0.635" x2="4.445" y2="-1.27" width="0.1" layer="51"/>
<wire x1="4.445" y1="-1.27" x2="3.175" y2="-1.27" width="0.1" layer="51"/>
<wire x1="3.175" y1="-1.27" x2="2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="5.715" y1="1.27" x2="5.08" y2="0.635" width="0.1" layer="51"/>
<wire x1="5.08" y1="-0.635" x2="5.715" y2="-1.27" width="0.1" layer="51"/>
<wire x1="6.985" y1="-1.27" x2="5.715" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-1.905" y1="1.27" x2="-0.635" y2="1.27" width="0.1" layer="51"/>
<wire x1="-0.635" y1="1.27" x2="0" y2="0.635" width="0.1" layer="51"/>
<wire x1="0" y1="0.635" x2="0" y2="-0.635" width="0.1" layer="51"/>
<wire x1="0" y1="-0.635" x2="-0.635" y2="-1.27" width="0.1" layer="51"/>
<wire x1="0" y1="0.635" x2="0.635" y2="1.27" width="0.1" layer="51"/>
<wire x1="0.635" y1="1.27" x2="1.905" y2="1.27" width="0.1" layer="51"/>
<wire x1="1.905" y1="1.27" x2="2.54" y2="0.635" width="0.1" layer="51"/>
<wire x1="2.54" y1="0.635" x2="2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="2.54" y1="-0.635" x2="1.905" y2="-1.27" width="0.1" layer="51"/>
<wire x1="1.905" y1="-1.27" x2="0.635" y2="-1.27" width="0.1" layer="51"/>
<wire x1="0.635" y1="-1.27" x2="0" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-5.08" y1="0.635" x2="-4.445" y2="1.27" width="0.1" layer="51"/>
<wire x1="-4.445" y1="1.27" x2="-3.175" y2="1.27" width="0.1" layer="51"/>
<wire x1="-3.175" y1="1.27" x2="-2.54" y2="0.635" width="0.1" layer="51"/>
<wire x1="-2.54" y1="0.635" x2="-2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-2.54" y1="-0.635" x2="-3.175" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-3.175" y1="-1.27" x2="-4.445" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-4.445" y1="-1.27" x2="-5.08" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-1.905" y1="1.27" x2="-2.54" y2="0.635" width="0.1" layer="51"/>
<wire x1="-2.54" y1="-0.635" x2="-1.905" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-0.635" y1="-1.27" x2="-1.905" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-9.525" y1="1.27" x2="-8.255" y2="1.27" width="0.1" layer="51"/>
<wire x1="-8.255" y1="1.27" x2="-7.62" y2="0.635" width="0.1" layer="51"/>
<wire x1="-7.62" y1="0.635" x2="-7.62" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-7.62" y1="-0.635" x2="-8.255" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-7.62" y1="0.635" x2="-6.985" y2="1.27" width="0.1" layer="51"/>
<wire x1="-6.985" y1="1.27" x2="-5.715" y2="1.27" width="0.1" layer="51"/>
<wire x1="-5.715" y1="1.27" x2="-5.08" y2="0.635" width="0.1" layer="51"/>
<wire x1="-5.08" y1="0.635" x2="-5.08" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-5.08" y1="-0.635" x2="-5.715" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-5.715" y1="-1.27" x2="-6.985" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-6.985" y1="-1.27" x2="-7.62" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-10.16" y1="0.635" x2="-10.16" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-9.525" y1="1.27" x2="-10.16" y2="0.635" width="0.1" layer="51"/>
<wire x1="-10.16" y1="-0.635" x2="-9.525" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-8.255" y1="-1.27" x2="-9.525" y2="-1.27" width="0.1" layer="51"/>
<wire x1="7.62" y1="0.635" x2="8.255" y2="1.27" width="0.1" layer="51"/>
<wire x1="8.255" y1="1.27" x2="9.525" y2="1.27" width="0.1" layer="51"/>
<wire x1="9.525" y1="1.27" x2="10.16" y2="0.635" width="0.1" layer="51"/>
<wire x1="10.16" y1="0.635" x2="10.16" y2="-0.635" width="0.1" layer="51"/>
<wire x1="10.16" y1="-0.635" x2="9.525" y2="-1.27" width="0.1" layer="51"/>
<wire x1="9.525" y1="-1.27" x2="8.255" y2="-1.27" width="0.1" layer="51"/>
<wire x1="8.255" y1="-1.27" x2="7.62" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-10.26" y1="1.37" x2="10.26" y2="1.37" width="0.2" layer="21"/>
<wire x1="10.26" y1="1.37" x2="10.26" y2="-1.37" width="0.2" layer="21"/>
<wire x1="10.26" y1="-1.37" x2="-10.26" y2="-1.37" width="0.2" layer="21"/>
<wire x1="-10.26" y1="-1.37" x2="-10.26" y2="1.37" width="0.2" layer="21"/>
<rectangle x1="6.096" y1="-0.254" x2="6.604" y2="0.254" layer="51"/>
<rectangle x1="3.556" y1="-0.254" x2="4.064" y2="0.254" layer="51"/>
<rectangle x1="1.016" y1="-0.254" x2="1.524" y2="0.254" layer="51"/>
<rectangle x1="-1.524" y1="-0.254" x2="-1.016" y2="0.254" layer="51"/>
<rectangle x1="-4.064" y1="-0.254" x2="-3.556" y2="0.254" layer="51"/>
<rectangle x1="-6.604" y1="-0.254" x2="-6.096" y2="0.254" layer="51"/>
<rectangle x1="-9.144" y1="-0.254" x2="-8.636" y2="0.254" layer="51"/>
<rectangle x1="8.636" y1="-0.254" x2="9.144" y2="0.254" layer="51"/>
<text x="0" y="2.54" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="center">&gt;VALUE</text>
<polygon width="0.1524" layer="39" pour="solid">
<vertex x="-10.3838" y="-1.4938"/>
<vertex x="10.3838" y="-1.4938"/>
<vertex x="10.3838" y="1.4938"/>
<vertex x="-10.3838" y="1.4938"/>
</polygon>
</package>
<package name="1X08_90" urn="urn:adsk.eagle:footprint:47493510/11" library_version="65">
<description>Pin Header</description>
<pad name="1" x="-8.89" y="-2.77" drill="1.016" shape="octagon" first="yes"/>
<pad name="2" x="-6.35" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="3" x="-3.81" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="4" x="-1.27" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="5" x="1.27" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="6" x="3.81" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="7" x="6.35" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="8" x="8.89" y="-2.77" drill="1.016" shape="octagon"/>
<text x="0" y="8.89" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-5.08" size="1.27" layer="27" align="center">&gt;VALUE</text>
<wire x1="-10.16" y1="-1.27" x2="-10.16" y2="1.27" width="0.1" layer="51"/>
<wire x1="-10.16" y1="-1.27" x2="-7.62" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-7.62" y1="-1.27" x2="-7.62" y2="1.27" width="0.1" layer="51"/>
<wire x1="-7.62" y1="1.27" x2="-10.16" y2="1.27" width="0.1" layer="51"/>
<wire x1="-7.62" y1="-1.27" x2="-5.08" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-5.08" y1="-1.27" x2="-5.08" y2="1.27" width="0.1" layer="51"/>
<wire x1="-5.08" y1="1.27" x2="-7.62" y2="1.27" width="0.1" layer="51"/>
<wire x1="-5.08" y1="-1.27" x2="-2.54" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="-1.27" x2="-2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="1.27" x2="-5.08" y2="1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="-1.27" x2="0" y2="-1.27" width="0.1" layer="51"/>
<wire x1="0" y1="-1.27" x2="0" y2="1.27" width="0.1" layer="51"/>
<wire x1="0" y1="1.27" x2="-2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="0" y1="-1.27" x2="2.54" y2="-1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="-1.27" x2="2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="1.27" x2="0" y2="1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="-1.27" x2="5.08" y2="-1.27" width="0.1" layer="51"/>
<wire x1="5.08" y1="-1.27" x2="5.08" y2="1.27" width="0.1" layer="51"/>
<wire x1="5.08" y1="1.27" x2="2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="5.08" y1="-1.27" x2="7.62" y2="-1.27" width="0.1" layer="51"/>
<wire x1="7.62" y1="-1.27" x2="7.62" y2="1.27" width="0.1" layer="51"/>
<wire x1="7.62" y1="1.27" x2="5.08" y2="1.27" width="0.1" layer="51"/>
<wire x1="7.62" y1="-1.27" x2="10.16" y2="-1.27" width="0.1" layer="51"/>
<wire x1="10.16" y1="-1.27" x2="10.16" y2="1.27" width="0.1" layer="51"/>
<wire x1="10.16" y1="1.27" x2="7.62" y2="1.27" width="0.1" layer="51"/>
<wire x1="-10.26" y1="1.37" x2="10.26" y2="1.37" width="0.2" layer="21"/>
<wire x1="10.26" y1="1.37" x2="10.26" y2="-1.37" width="0.2" layer="21"/>
<wire x1="10.26" y1="-1.37" x2="-10.26" y2="-1.37" width="0.2" layer="21"/>
<wire x1="-10.26" y1="-1.37" x2="-10.26" y2="1.37" width="0.2" layer="21"/>
<wire x1="-9.21" y1="7.27" x2="-8.57" y2="7.27" width="0.127" layer="51"/>
<wire x1="-8.57" y1="7.27" x2="-8.57" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-8.57" y1="-3.09" x2="-9.21" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-9.21" y1="-3.09" x2="-9.21" y2="7.27" width="0.127" layer="51"/>
<wire x1="-6.67" y1="7.27" x2="-6.03" y2="7.27" width="0.127" layer="51"/>
<wire x1="-6.03" y1="7.27" x2="-6.03" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-6.03" y1="-3.09" x2="-6.67" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-6.67" y1="-3.09" x2="-6.67" y2="7.27" width="0.127" layer="51"/>
<wire x1="-4.13" y1="7.27" x2="-3.49" y2="7.27" width="0.127" layer="51"/>
<wire x1="-3.49" y1="7.27" x2="-3.49" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-3.49" y1="-3.09" x2="-4.13" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-4.13" y1="-3.09" x2="-4.13" y2="7.27" width="0.127" layer="51"/>
<wire x1="-1.59" y1="7.27" x2="-0.95" y2="7.27" width="0.127" layer="51"/>
<wire x1="-0.95" y1="7.27" x2="-0.95" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-0.95" y1="-3.09" x2="-1.59" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-1.59" y1="-3.09" x2="-1.59" y2="7.27" width="0.127" layer="51"/>
<wire x1="0.95" y1="7.27" x2="1.59" y2="7.27" width="0.127" layer="51"/>
<wire x1="1.59" y1="7.27" x2="1.59" y2="-3.09" width="0.127" layer="51"/>
<wire x1="1.59" y1="-3.09" x2="0.95" y2="-3.09" width="0.127" layer="51"/>
<wire x1="0.95" y1="-3.09" x2="0.95" y2="7.27" width="0.127" layer="51"/>
<wire x1="3.49" y1="7.27" x2="4.13" y2="7.27" width="0.127" layer="51"/>
<wire x1="4.13" y1="7.27" x2="4.13" y2="-3.09" width="0.127" layer="51"/>
<wire x1="4.13" y1="-3.09" x2="3.49" y2="-3.09" width="0.127" layer="51"/>
<wire x1="3.49" y1="-3.09" x2="3.49" y2="7.27" width="0.127" layer="51"/>
<wire x1="6.03" y1="7.27" x2="6.67" y2="7.27" width="0.127" layer="51"/>
<wire x1="6.67" y1="7.27" x2="6.67" y2="-3.09" width="0.127" layer="51"/>
<wire x1="6.67" y1="-3.09" x2="6.03" y2="-3.09" width="0.127" layer="51"/>
<wire x1="6.03" y1="-3.09" x2="6.03" y2="7.27" width="0.127" layer="51"/>
<wire x1="8.57" y1="7.27" x2="9.21" y2="7.27" width="0.127" layer="51"/>
<wire x1="9.21" y1="7.27" x2="9.21" y2="-3.09" width="0.127" layer="51"/>
<wire x1="9.21" y1="-3.09" x2="8.57" y2="-3.09" width="0.127" layer="51"/>
<wire x1="8.57" y1="-3.09" x2="8.57" y2="7.27" width="0.127" layer="51"/>
<rectangle x1="-9.21" y1="-3.09" x2="-8.57" y2="7.27" layer="51"/>
<rectangle x1="-6.67" y1="-3.09" x2="-6.03" y2="7.27" layer="51"/>
<rectangle x1="-4.13" y1="-3.09" x2="-3.49" y2="7.27" layer="51"/>
<rectangle x1="-1.59" y1="-3.09" x2="-0.95" y2="7.27" layer="51"/>
<rectangle x1="0.95" y1="-3.09" x2="1.59" y2="7.27" layer="51"/>
<rectangle x1="3.49" y1="-3.09" x2="4.13" y2="7.27" layer="51"/>
<rectangle x1="6.03" y1="-3.09" x2="6.67" y2="7.27" layer="51"/>
<rectangle x1="8.57" y1="-3.09" x2="9.21" y2="7.27" layer="51"/>
<polygon width="0.1524" layer="39" pour="solid">
<vertex x="-10.3838" y="-3.8238"/>
<vertex x="10.3838" y="-3.8238"/>
<vertex x="10.3838" y="7.5238"/>
<vertex x="-10.3838" y="7.5238"/>
</polygon>
</package>
<package name="1X06" urn="urn:adsk.eagle:footprint:47493513/11" library_version="65">
<description>Pin Header</description>
<pad name="1" x="-6.35" y="0" drill="1.016" shape="octagon" first="yes"/>
<pad name="2" x="-3.81" y="0" drill="1.016" shape="octagon"/>
<pad name="3" x="-1.27" y="0" drill="1.016" shape="octagon"/>
<pad name="4" x="1.27" y="0" drill="1.016" shape="octagon"/>
<pad name="5" x="3.81" y="0" drill="1.016" shape="octagon"/>
<pad name="6" x="6.35" y="0" drill="1.016" shape="octagon"/>
<wire x1="3.175" y1="1.27" x2="4.445" y2="1.27" width="0.1" layer="51"/>
<wire x1="4.445" y1="1.27" x2="5.08" y2="0.635" width="0.1" layer="51"/>
<wire x1="5.08" y1="0.635" x2="5.08" y2="-0.635" width="0.1" layer="51"/>
<wire x1="5.08" y1="-0.635" x2="4.445" y2="-1.27" width="0.1" layer="51"/>
<wire x1="0" y1="0.635" x2="0.635" y2="1.27" width="0.1" layer="51"/>
<wire x1="0.635" y1="1.27" x2="1.905" y2="1.27" width="0.1" layer="51"/>
<wire x1="1.905" y1="1.27" x2="2.54" y2="0.635" width="0.1" layer="51"/>
<wire x1="2.54" y1="0.635" x2="2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="2.54" y1="-0.635" x2="1.905" y2="-1.27" width="0.1" layer="51"/>
<wire x1="1.905" y1="-1.27" x2="0.635" y2="-1.27" width="0.1" layer="51"/>
<wire x1="0.635" y1="-1.27" x2="0" y2="-0.635" width="0.1" layer="51"/>
<wire x1="3.175" y1="1.27" x2="2.54" y2="0.635" width="0.1" layer="51"/>
<wire x1="2.54" y1="-0.635" x2="3.175" y2="-1.27" width="0.1" layer="51"/>
<wire x1="4.445" y1="-1.27" x2="3.175" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-4.445" y1="1.27" x2="-3.175" y2="1.27" width="0.1" layer="51"/>
<wire x1="-3.175" y1="1.27" x2="-2.54" y2="0.635" width="0.1" layer="51"/>
<wire x1="-2.54" y1="0.635" x2="-2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-2.54" y1="-0.635" x2="-3.175" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="0.635" x2="-1.905" y2="1.27" width="0.1" layer="51"/>
<wire x1="-1.905" y1="1.27" x2="-0.635" y2="1.27" width="0.1" layer="51"/>
<wire x1="-0.635" y1="1.27" x2="0" y2="0.635" width="0.1" layer="51"/>
<wire x1="0" y1="0.635" x2="0" y2="-0.635" width="0.1" layer="51"/>
<wire x1="0" y1="-0.635" x2="-0.635" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-0.635" y1="-1.27" x2="-1.905" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-1.905" y1="-1.27" x2="-2.54" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-7.62" y1="0.635" x2="-6.985" y2="1.27" width="0.1" layer="51"/>
<wire x1="-6.985" y1="1.27" x2="-5.715" y2="1.27" width="0.1" layer="51"/>
<wire x1="-5.715" y1="1.27" x2="-5.08" y2="0.635" width="0.1" layer="51"/>
<wire x1="-5.08" y1="0.635" x2="-5.08" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-5.08" y1="-0.635" x2="-5.715" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-5.715" y1="-1.27" x2="-6.985" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-6.985" y1="-1.27" x2="-7.62" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-4.445" y1="1.27" x2="-5.08" y2="0.635" width="0.1" layer="51"/>
<wire x1="-5.08" y1="-0.635" x2="-4.445" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-3.175" y1="-1.27" x2="-4.445" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-7.62" y1="0.635" x2="-7.62" y2="-0.635" width="0.1" layer="51"/>
<wire x1="5.08" y1="0.635" x2="5.715" y2="1.27" width="0.1" layer="51"/>
<wire x1="5.715" y1="1.27" x2="6.985" y2="1.27" width="0.1" layer="51"/>
<wire x1="6.985" y1="1.27" x2="7.62" y2="0.635" width="0.1" layer="51"/>
<wire x1="7.62" y1="0.635" x2="7.62" y2="-0.635" width="0.1" layer="51"/>
<wire x1="7.62" y1="-0.635" x2="6.985" y2="-1.27" width="0.1" layer="51"/>
<wire x1="6.985" y1="-1.27" x2="5.715" y2="-1.27" width="0.1" layer="51"/>
<wire x1="5.715" y1="-1.27" x2="5.08" y2="-0.635" width="0.1" layer="51"/>
<wire x1="-7.72" y1="1.37" x2="7.72" y2="1.37" width="0.2" layer="21"/>
<wire x1="7.72" y1="1.37" x2="7.72" y2="-1.37" width="0.2" layer="21"/>
<wire x1="7.72" y1="-1.37" x2="-7.72" y2="-1.37" width="0.2" layer="21"/>
<wire x1="-7.72" y1="-1.37" x2="-7.72" y2="1.37" width="0.2" layer="21"/>
<rectangle x1="3.556" y1="-0.254" x2="4.064" y2="0.254" layer="51"/>
<rectangle x1="1.016" y1="-0.254" x2="1.524" y2="0.254" layer="51"/>
<rectangle x1="-1.524" y1="-0.254" x2="-1.016" y2="0.254" layer="51"/>
<rectangle x1="-4.064" y1="-0.254" x2="-3.556" y2="0.254" layer="51"/>
<rectangle x1="-6.604" y1="-0.254" x2="-6.096" y2="0.254" layer="51"/>
<rectangle x1="6.096" y1="-0.254" x2="6.604" y2="0.254" layer="51"/>
<text x="0" y="2.54" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="center">&gt;VALUE</text>
<polygon width="0.1524" layer="39" pour="solid">
<vertex x="-7.8438" y="-1.4938"/>
<vertex x="7.8438" y="-1.4938"/>
<vertex x="7.8438" y="1.4938"/>
<vertex x="-7.8438" y="1.4938"/>
</polygon>
</package>
<package name="1X06_90" urn="urn:adsk.eagle:footprint:47493512/11" library_version="65">
<description>Pin Header</description>
<pad name="1" x="-6.35" y="-2.77" drill="1.016" shape="octagon" first="yes"/>
<pad name="2" x="-3.81" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="3" x="-1.27" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="4" x="1.27" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="5" x="3.81" y="-2.77" drill="1.016" shape="octagon"/>
<pad name="6" x="6.35" y="-2.77" drill="1.016" shape="octagon"/>
<text x="0" y="8.89" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-5.08" size="1.27" layer="27" align="center">&gt;VALUE</text>
<wire x1="-7.62" y1="-1.27" x2="-7.62" y2="1.27" width="0.1" layer="51"/>
<wire x1="-7.62" y1="-1.27" x2="-5.08" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-5.08" y1="-1.27" x2="-5.08" y2="1.27" width="0.1" layer="51"/>
<wire x1="-5.08" y1="1.27" x2="-7.62" y2="1.27" width="0.1" layer="51"/>
<wire x1="-5.08" y1="-1.27" x2="-2.54" y2="-1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="-1.27" x2="-2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="1.27" x2="-5.08" y2="1.27" width="0.1" layer="51"/>
<wire x1="-2.54" y1="-1.27" x2="0" y2="-1.27" width="0.1" layer="51"/>
<wire x1="0" y1="-1.27" x2="0" y2="1.27" width="0.1" layer="51"/>
<wire x1="0" y1="1.27" x2="-2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="0" y1="-1.27" x2="2.54" y2="-1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="-1.27" x2="2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="1.27" x2="0" y2="1.27" width="0.1" layer="51"/>
<wire x1="2.54" y1="-1.27" x2="5.08" y2="-1.27" width="0.1" layer="51"/>
<wire x1="5.08" y1="-1.27" x2="5.08" y2="1.27" width="0.1" layer="51"/>
<wire x1="5.08" y1="1.27" x2="2.54" y2="1.27" width="0.1" layer="51"/>
<wire x1="5.08" y1="-1.27" x2="7.62" y2="-1.27" width="0.1" layer="51"/>
<wire x1="7.62" y1="-1.27" x2="7.62" y2="1.27" width="0.1" layer="51"/>
<wire x1="7.62" y1="1.27" x2="5.08" y2="1.27" width="0.1" layer="51"/>
<wire x1="-7.72" y1="1.37" x2="7.72" y2="1.37" width="0.2" layer="21"/>
<wire x1="7.72" y1="1.37" x2="7.72" y2="-1.37" width="0.2" layer="21"/>
<wire x1="7.72" y1="-1.37" x2="-7.72" y2="-1.37" width="0.2" layer="21"/>
<wire x1="-7.72" y1="-1.37" x2="-7.72" y2="1.37" width="0.2" layer="21"/>
<wire x1="-6.67" y1="7.27" x2="-6.03" y2="7.27" width="0.127" layer="51"/>
<wire x1="-6.03" y1="7.27" x2="-6.03" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-6.03" y1="-3.09" x2="-6.67" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-6.67" y1="-3.09" x2="-6.67" y2="7.27" width="0.127" layer="51"/>
<wire x1="-4.13" y1="7.27" x2="-3.49" y2="7.27" width="0.127" layer="51"/>
<wire x1="-3.49" y1="7.27" x2="-3.49" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-3.49" y1="-3.09" x2="-4.13" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-4.13" y1="-3.09" x2="-4.13" y2="7.27" width="0.127" layer="51"/>
<wire x1="-1.59" y1="7.27" x2="-0.95" y2="7.27" width="0.127" layer="51"/>
<wire x1="-0.95" y1="7.27" x2="-0.95" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-0.95" y1="-3.09" x2="-1.59" y2="-3.09" width="0.127" layer="51"/>
<wire x1="-1.59" y1="-3.09" x2="-1.59" y2="7.27" width="0.127" layer="51"/>
<wire x1="0.95" y1="7.27" x2="1.59" y2="7.27" width="0.127" layer="51"/>
<wire x1="1.59" y1="7.27" x2="1.59" y2="-3.09" width="0.127" layer="51"/>
<wire x1="1.59" y1="-3.09" x2="0.95" y2="-3.09" width="0.127" layer="51"/>
<wire x1="0.95" y1="-3.09" x2="0.95" y2="7.27" width="0.127" layer="51"/>
<wire x1="3.49" y1="7.27" x2="4.13" y2="7.27" width="0.127" layer="51"/>
<wire x1="4.13" y1="7.27" x2="4.13" y2="-3.09" width="0.127" layer="51"/>
<wire x1="4.13" y1="-3.09" x2="3.49" y2="-3.09" width="0.127" layer="51"/>
<wire x1="3.49" y1="-3.09" x2="3.49" y2="7.27" width="0.127" layer="51"/>
<wire x1="6.03" y1="7.27" x2="6.67" y2="7.27" width="0.127" layer="51"/>
<wire x1="6.67" y1="7.27" x2="6.67" y2="-3.09" width="0.127" layer="51"/>
<wire x1="6.67" y1="-3.09" x2="6.03" y2="-3.09" width="0.127" layer="51"/>
<wire x1="6.03" y1="-3.09" x2="6.03" y2="7.27" width="0.127" layer="51"/>
<rectangle x1="-6.67" y1="-3.09" x2="-6.03" y2="7.27" layer="51"/>
<rectangle x1="-4.13" y1="-3.09" x2="-3.49" y2="7.27" layer="51"/>
<rectangle x1="-1.59" y1="-3.09" x2="-0.95" y2="7.27" layer="51"/>
<rectangle x1="0.95" y1="-3.09" x2="1.59" y2="7.27" layer="51"/>
<rectangle x1="3.49" y1="-3.09" x2="4.13" y2="7.27" layer="51"/>
<rectangle x1="6.03" y1="-3.09" x2="6.67" y2="7.27" layer="51"/>
<polygon width="0.1524" layer="39" pour="solid">
<vertex x="-7.8438" y="-3.8238"/>
<vertex x="7.8438" y="-3.8238"/>
<vertex x="7.8438" y="7.5238"/>
<vertex x="-7.8438" y="7.5238"/>
</polygon>
</package>
</packages>
<packages3d>
<package3d name="1X10" urn="urn:adsk.eagle:package:51802615/2" type="model">
<description>Pin Header</description>
<packageinstances>
<packageinstance name="1X10"/>
</packageinstances>
</package3d>
<package3d name="1X10_90" urn="urn:adsk.eagle:package:51802619/2" type="model">
<description>Pin Header</description>
<packageinstances>
<packageinstance name="1X10_90"/>
</packageinstances>
</package3d>
<package3d name="1X08" urn="urn:adsk.eagle:package:51802583/2" type="model">
<description>Pin Header</description>
<packageinstances>
<packageinstance name="1X08"/>
</packageinstances>
</package3d>
<package3d name="1X08_90" urn="urn:adsk.eagle:package:51802575/2" type="model">
<description>Pin Header</description>
<packageinstances>
<packageinstance name="1X08_90"/>
</packageinstances>
</package3d>
<package3d name="1X06" urn="urn:adsk.eagle:package:51802562/2" type="model">
<description>Pin Header</description>
<packageinstances>
<packageinstance name="1X06"/>
</packageinstances>
</package3d>
<package3d name="1X06_90" urn="urn:adsk.eagle:package:51802563/2" type="model">
<description>Pin Header</description>
<packageinstances>
<packageinstance name="1X06_90"/>
</packageinstances>
</package3d>
</packages3d>
<symbols>
<symbol name="PINHD10" urn="urn:adsk.eagle:symbol:47493484/10" library_version="65">
<pin name="1" x="-5.08" y="10.16" visible="off" length="middle" direction="pas"/>
<pin name="2" x="-5.08" y="7.62" visible="off" length="middle" direction="pas"/>
<pin name="3" x="-5.08" y="5.08" visible="off" length="middle" direction="pas"/>
<pin name="4" x="-5.08" y="2.54" visible="off" length="middle" direction="pas"/>
<pin name="5" x="-5.08" y="0" visible="off" length="middle" direction="pas"/>
<pin name="6" x="-5.08" y="-2.54" visible="off" length="middle" direction="pas"/>
<pin name="7" x="-5.08" y="-5.08" visible="off" length="middle" direction="pas"/>
<pin name="8" x="-5.08" y="-7.62" visible="off" length="middle" direction="pas"/>
<pin name="9" x="-5.08" y="-10.16" visible="off" length="middle" direction="pas"/>
<pin name="10" x="-5.08" y="-12.7" visible="off" length="middle" direction="pas"/>
<wire x1="-1.27" y1="-15.24" x2="2.54" y2="-15.24" width="0.1524" layer="94"/>
<wire x1="2.54" y1="-15.24" x2="2.54" y2="12.7" width="0.1524" layer="94"/>
<wire x1="2.54" y1="12.7" x2="-1.27" y2="12.7" width="0.1524" layer="94"/>
<wire x1="-1.27" y1="12.7" x2="-1.27" y2="-15.24" width="0.1524" layer="94"/>
<wire x1="0" y1="10.16" x2="1.27" y2="10.16" width="0.6096" layer="94"/>
<wire x1="0" y1="7.62" x2="1.27" y2="7.62" width="0.6096" layer="94"/>
<wire x1="0" y1="5.08" x2="1.27" y2="5.08" width="0.6096" layer="94"/>
<wire x1="0" y1="2.54" x2="1.27" y2="2.54" width="0.6096" layer="94"/>
<wire x1="0" y1="0" x2="1.27" y2="0" width="0.6096" layer="94"/>
<wire x1="0" y1="-2.54" x2="1.27" y2="-2.54" width="0.6096" layer="94"/>
<wire x1="0" y1="-5.08" x2="1.27" y2="-5.08" width="0.6096" layer="94"/>
<wire x1="0" y1="-7.62" x2="1.27" y2="-7.62" width="0.6096" layer="94"/>
<wire x1="0" y1="-10.16" x2="1.27" y2="-10.16" width="0.6096" layer="94"/>
<wire x1="0" y1="-12.7" x2="1.27" y2="-12.7" width="0.6096" layer="94"/>
<text x="0" y="15.24" size="1.778" layer="95" align="top-center">&gt;NAME</text>
<text x="0" y="-17.78" size="1.778" layer="96" align="bottom-center">&gt;VALUE</text>
</symbol>
<symbol name="PINHD8" urn="urn:adsk.eagle:symbol:47493491/1" library_version="65">
<pin name="1" x="-5.08" y="10.16" visible="pad" length="middle" direction="pas"/>
<pin name="2" x="-5.08" y="7.62" visible="pad" length="middle" direction="pas"/>
<pin name="3" x="-5.08" y="5.08" visible="pad" length="middle" direction="pas"/>
<pin name="4" x="-5.08" y="2.54" visible="pad" length="middle" direction="pas"/>
<pin name="5" x="-5.08" y="0" visible="pad" length="middle" direction="pas"/>
<pin name="6" x="-5.08" y="-2.54" visible="pad" length="middle" direction="pas"/>
<pin name="7" x="-5.08" y="-5.08" visible="pad" length="middle" direction="pas"/>
<pin name="8" x="-5.08" y="-7.62" visible="pad" length="middle" direction="pas"/>
<wire x1="-1.27" y1="-10.16" x2="2.54" y2="-10.16" width="0.1524" layer="94"/>
<wire x1="2.54" y1="-10.16" x2="2.54" y2="12.7" width="0.1524" layer="94"/>
<wire x1="2.54" y1="12.7" x2="-1.27" y2="12.7" width="0.1524" layer="94"/>
<wire x1="-1.27" y1="12.7" x2="-1.27" y2="-10.16" width="0.1524" layer="94"/>
<wire x1="0" y1="10.16" x2="1.27" y2="10.16" width="0.6096" layer="94"/>
<wire x1="0" y1="7.62" x2="1.27" y2="7.62" width="0.6096" layer="94"/>
<wire x1="0" y1="5.08" x2="1.27" y2="5.08" width="0.6096" layer="94"/>
<wire x1="0" y1="2.54" x2="1.27" y2="2.54" width="0.6096" layer="94"/>
<wire x1="0" y1="0" x2="1.27" y2="0" width="0.6096" layer="94"/>
<wire x1="0" y1="-2.54" x2="1.27" y2="-2.54" width="0.6096" layer="94"/>
<wire x1="0" y1="-5.08" x2="1.27" y2="-5.08" width="0.6096" layer="94"/>
<wire x1="0" y1="-7.62" x2="1.27" y2="-7.62" width="0.6096" layer="94"/>
<text x="0" y="15.24" size="1.778" layer="95" align="top-center">&gt;NAME</text>
<text x="0" y="-12.7" size="1.778" layer="96" align="bottom-center">&gt;VALUE</text>
</symbol>
<symbol name="PINHD6" urn="urn:adsk.eagle:symbol:47493488/1" library_version="65">
<pin name="1" x="-5.08" y="7.62" visible="pad" length="middle" direction="pas"/>
<pin name="2" x="-5.08" y="5.08" visible="pad" length="middle" direction="pas"/>
<pin name="3" x="-5.08" y="2.54" visible="pad" length="middle" direction="pas"/>
<pin name="4" x="-5.08" y="0" visible="pad" length="middle" direction="pas"/>
<pin name="5" x="-5.08" y="-2.54" visible="pad" length="middle" direction="pas"/>
<pin name="6" x="-5.08" y="-5.08" visible="pad" length="middle" direction="pas"/>
<wire x1="-1.27" y1="-7.62" x2="2.54" y2="-7.62" width="0.1524" layer="94"/>
<wire x1="2.54" y1="-7.62" x2="2.54" y2="10.16" width="0.1524" layer="94"/>
<wire x1="2.54" y1="10.16" x2="-1.27" y2="10.16" width="0.1524" layer="94"/>
<wire x1="-1.27" y1="10.16" x2="-1.27" y2="-7.62" width="0.1524" layer="94"/>
<wire x1="0" y1="7.62" x2="1.27" y2="7.62" width="0.6096" layer="94"/>
<wire x1="0" y1="5.08" x2="1.27" y2="5.08" width="0.6096" layer="94"/>
<wire x1="0" y1="2.54" x2="1.27" y2="2.54" width="0.6096" layer="94"/>
<wire x1="0" y1="0" x2="1.27" y2="0" width="0.6096" layer="94"/>
<wire x1="0" y1="-2.54" x2="1.27" y2="-2.54" width="0.6096" layer="94"/>
<wire x1="0" y1="-5.08" x2="1.27" y2="-5.08" width="0.6096" layer="94"/>
<text x="0" y="12.7" size="1.778" layer="95" align="top-center">&gt;NAME</text>
<text x="0" y="-10.16" size="1.778" layer="96" align="bottom-center">&gt;VALUE</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="PINHD-1X10" urn="urn:adsk.eagle:component:16494880/14" prefix="JP" library_version="65">
<description>Pin Header</description>
<gates>
<gate name="A" symbol="PINHD10" x="0" y="0"/>
</gates>
<devices>
<device name="" package="1X10">
<connects>
<connect gate="A" pin="1" pad="1"/>
<connect gate="A" pin="10" pad="10"/>
<connect gate="A" pin="2" pad="2"/>
<connect gate="A" pin="3" pad="3"/>
<connect gate="A" pin="4" pad="4"/>
<connect gate="A" pin="5" pad="5"/>
<connect gate="A" pin="6" pad="6"/>
<connect gate="A" pin="7" pad="7"/>
<connect gate="A" pin="8" pad="8"/>
<connect gate="A" pin="9" pad="9"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:51802615/2"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="Connectors" constant="no"/>
<attribute name="CATEGORY_L3" value="Male Pins" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="Headers" constant="no"/>
<attribute name="DESCRIPTION" value="Header-Straight-10 Position " constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="PITCH" value="0.100&quot; (2.54mm)" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Through Hole" constant="no"/>
</technology>
</technologies>
</device>
<device name="/90" package="1X10_90">
<connects>
<connect gate="A" pin="1" pad="1"/>
<connect gate="A" pin="10" pad="10"/>
<connect gate="A" pin="2" pad="2"/>
<connect gate="A" pin="3" pad="3"/>
<connect gate="A" pin="4" pad="4"/>
<connect gate="A" pin="5" pad="5"/>
<connect gate="A" pin="6" pad="6"/>
<connect gate="A" pin="7" pad="7"/>
<connect gate="A" pin="8" pad="8"/>
<connect gate="A" pin="9" pad="9"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:51802619/2"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="Connectors" constant="no"/>
<attribute name="CATEGORY_L3" value="Male Pins" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="Headers" constant="no"/>
<attribute name="DESCRIPTION" value="Header-Right  Angle-10 Position " constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="PITCH" value="0.100&quot; (2.54mm)" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Through Hole" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="PINHD-1X8" urn="urn:adsk.eagle:component:16494884/14" prefix="JP" library_version="65">
<description>Pin Header</description>
<gates>
<gate name="A" symbol="PINHD8" x="0" y="0"/>
</gates>
<devices>
<device name="" package="1X08">
<connects>
<connect gate="A" pin="1" pad="1"/>
<connect gate="A" pin="2" pad="2"/>
<connect gate="A" pin="3" pad="3"/>
<connect gate="A" pin="4" pad="4"/>
<connect gate="A" pin="5" pad="5"/>
<connect gate="A" pin="6" pad="6"/>
<connect gate="A" pin="7" pad="7"/>
<connect gate="A" pin="8" pad="8"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:51802583/2"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="Connectors" constant="no"/>
<attribute name="CATEGORY_L3" value="Male Pins" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="Headers" constant="no"/>
<attribute name="DESCRIPTION" value="Header-Straight-8 Position" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="PITCH" value="0.100&quot; (2.54mm)" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Through Hole" constant="no"/>
</technology>
</technologies>
</device>
<device name="/90" package="1X08_90">
<connects>
<connect gate="A" pin="1" pad="1"/>
<connect gate="A" pin="2" pad="2"/>
<connect gate="A" pin="3" pad="3"/>
<connect gate="A" pin="4" pad="4"/>
<connect gate="A" pin="5" pad="5"/>
<connect gate="A" pin="6" pad="6"/>
<connect gate="A" pin="7" pad="7"/>
<connect gate="A" pin="8" pad="8"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:51802575/2"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="Connectors" constant="no"/>
<attribute name="CATEGORY_L3" value="Male Pins" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="Headers" constant="no"/>
<attribute name="DESCRIPTION" value="Header-Right Angle-8 Position" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="PITCH" value="0.100&quot; (2.54mm)" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Through Hole" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="PINHD-1X6" urn="urn:adsk.eagle:component:16494859/14" prefix="JP" library_version="65">
<description>Pin Header</description>
<gates>
<gate name="A" symbol="PINHD6" x="0" y="-2.54"/>
</gates>
<devices>
<device name="" package="1X06">
<connects>
<connect gate="A" pin="1" pad="1"/>
<connect gate="A" pin="2" pad="2"/>
<connect gate="A" pin="3" pad="3"/>
<connect gate="A" pin="4" pad="4"/>
<connect gate="A" pin="5" pad="5"/>
<connect gate="A" pin="6" pad="6"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:51802562/2"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="Connectors" constant="no"/>
<attribute name="CATEGORY_L3" value="Male Pins" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="Headers" constant="no"/>
<attribute name="DESCRIPTION" value="Header-Straight-6 Position" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="PITCH" value="0.100&quot; (2.54mm)" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Through Hole" constant="no"/>
</technology>
</technologies>
</device>
<device name="/90" package="1X06_90">
<connects>
<connect gate="A" pin="1" pad="1"/>
<connect gate="A" pin="2" pad="2"/>
<connect gate="A" pin="3" pad="3"/>
<connect gate="A" pin="4" pad="4"/>
<connect gate="A" pin="5" pad="5"/>
<connect gate="A" pin="6" pad="6"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:51802563/2"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="Connectors" constant="no"/>
<attribute name="CATEGORY_L3" value="Male Pins" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="Headers" constant="no"/>
<attribute name="DESCRIPTION" value="Header-Right Angle-6 Position" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="PITCH" value="0.100&quot; (2.54mm)" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Through Hole" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="Power_Symbols" urn="urn:adsk.eagle:library:16502351">
<description>&lt;B&gt;Supply &amp; Ground symbols</description>
<packages>
</packages>
<symbols>
<symbol name="+5V" urn="urn:adsk.eagle:symbol:18498226/3" library_version="25">
<description>5 Volt (5V0) Bar</description>
<wire x1="1.905" y1="2.54" x2="-1.905" y2="2.54" width="0.1524" layer="94"/>
<pin name="+5V" x="0" y="0" visible="off" length="short" direction="sup" rot="R90"/>
<text x="0" y="5.08" size="1.778" layer="96" align="top-center">&gt;VALUE</text>
</symbol>
<symbol name="+3.3V" urn="urn:adsk.eagle:symbol:18498252/3" library_version="25">
<description>3.3 Volt (3V3) Bar</description>
<wire x1="1.905" y1="2.54" x2="-1.905" y2="2.54" width="0.1524" layer="94"/>
<pin name="+3.3V" x="0" y="0" visible="off" length="short" direction="sup" rot="R90"/>
<text x="0" y="5.08" size="1.778" layer="96" align="top-center">&gt;VALUE</text>
</symbol>
<symbol name="GND" urn="urn:adsk.eagle:symbol:16502380/3" library_version="25">
<description>Ground (GND) Arrow</description>
<wire x1="-1.27" y1="0" x2="1.27" y2="0" width="0.1524" layer="94"/>
<wire x1="1.27" y1="0" x2="0" y2="-1.27" width="0.1524" layer="94"/>
<wire x1="0" y1="-1.27" x2="-1.27" y2="0" width="0.1524" layer="94"/>
<pin name="GND" x="0" y="2.54" visible="off" length="short" direction="sup" rot="R270"/>
<text x="0" y="-2.54" size="1.778" layer="96" align="top-center">&gt;VALUE</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="+5V" urn="urn:adsk.eagle:component:16502432/8" prefix="SUPPLY" uservalue="yes" library_version="25">
<description>&lt;b&gt;SUPPLY SYMBOL&lt;/b&gt;  5 Volt (5V0) Bar</description>
<gates>
<gate name="G$1" symbol="+5V" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name="">
<attribute name="CATEGORY" value="Supply" constant="no"/>
<attribute name="VALUE" value="+5V" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="+3.3V" urn="urn:adsk.eagle:component:16502431/8" prefix="SUPPLY" uservalue="yes" library_version="25">
<description>&lt;b&gt;SUPPLY SYMBOL&lt;/b&gt;  3.3 Volt (3V3) Bar</description>
<gates>
<gate name="G$1" symbol="+3.3V" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name="">
<attribute name="CATEGORY" value="Supply" constant="no"/>
<attribute name="VALUE" value="+3.3V" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
<deviceset name="GND" urn="urn:adsk.eagle:component:16502425/6" prefix="SUPPLY" uservalue="yes" library_version="25">
<description>&lt;b&gt;SUPPLY SYMBOL&lt;/b&gt; - Ground (GND) Arrow</description>
<gates>
<gate name="G$1" symbol="GND" x="0" y="0"/>
</gates>
<devices>
<device name="">
<technologies>
<technology name="">
<attribute name="CATEGORY" value="Supply" constant="no"/>
<attribute name="VALUE" value="GND" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="Tinkercad" urn="urn:adsk.eagle:library:30890021">
<packages>
<package name="INDC1006X60N" urn="urn:adsk.eagle:footprint:16378444/3" library_version="100">
<description>Chip, 1.00 X 0.60 X 0.60 mm body
&lt;p&gt;Chip package with body size 1.00 X 0.60 X 0.60 mm&lt;/p&gt;</description>
<wire x1="0.55" y1="0.6786" x2="-0.55" y2="0.6786" width="0.12" layer="21"/>
<wire x1="0.55" y1="-0.6786" x2="-0.55" y2="-0.6786" width="0.12" layer="21"/>
<wire x1="0.55" y1="-0.35" x2="-0.55" y2="-0.35" width="0.12" layer="51"/>
<wire x1="-0.55" y1="-0.35" x2="-0.55" y2="0.35" width="0.12" layer="51"/>
<wire x1="-0.55" y1="0.35" x2="0.55" y2="0.35" width="0.12" layer="51"/>
<wire x1="0.55" y1="0.35" x2="0.55" y2="-0.35" width="0.12" layer="51"/>
<smd name="1" x="-0.4846" y="0" dx="0.56" dy="0.7291" layer="1"/>
<smd name="2" x="0.4846" y="0" dx="0.56" dy="0.7291" layer="1"/>
<text x="0" y="1.3136" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.3136" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="INDC1608X95N" urn="urn:adsk.eagle:footprint:16378451/3" library_version="100">
<description>Chip, 1.60 X 0.80 X 0.95 mm body
&lt;p&gt;Chip package with body size 1.60 X 0.80 X 0.95 mm&lt;/p&gt;</description>
<wire x1="0.875" y1="0.7991" x2="-0.875" y2="0.7991" width="0.12" layer="21"/>
<wire x1="0.875" y1="-0.7991" x2="-0.875" y2="-0.7991" width="0.12" layer="21"/>
<wire x1="0.875" y1="-0.475" x2="-0.875" y2="-0.475" width="0.12" layer="51"/>
<wire x1="-0.875" y1="-0.475" x2="-0.875" y2="0.475" width="0.12" layer="51"/>
<wire x1="-0.875" y1="0.475" x2="0.875" y2="0.475" width="0.12" layer="51"/>
<wire x1="0.875" y1="0.475" x2="0.875" y2="-0.475" width="0.12" layer="51"/>
<smd name="1" x="-0.7851" y="0" dx="0.9" dy="0.9702" layer="1"/>
<smd name="2" x="0.7688" y="0" dx="0.9326" dy="0.9702" layer="1"/>
<text x="0" y="1.4341" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.4341" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="INDC2009X120" urn="urn:adsk.eagle:footprint:16378448/3" library_version="100">
<description>Chip, 2.00 X 0.90 X 1.20 mm body
&lt;p&gt;Chip package with body size 2.00 X 0.90 X 1.20 mm&lt;/p&gt;</description>
<wire x1="1.15" y1="0.9192" x2="-1.15" y2="0.9192" width="0.12" layer="21"/>
<wire x1="1.15" y1="-0.9192" x2="-1.15" y2="-0.9192" width="0.12" layer="21"/>
<wire x1="1.15" y1="-0.6" x2="-1.15" y2="-0.6" width="0.12" layer="51"/>
<wire x1="-1.15" y1="-0.6" x2="-1.15" y2="0.6" width="0.12" layer="51"/>
<wire x1="-1.15" y1="0.6" x2="1.15" y2="0.6" width="0.12" layer="51"/>
<wire x1="1.15" y1="0.6" x2="1.15" y2="-0.6" width="0.12" layer="51"/>
<smd name="1" x="-1.0673" y="0" dx="0.8757" dy="1.2103" layer="1"/>
<smd name="2" x="1.0673" y="0" dx="0.8757" dy="1.2103" layer="1"/>
<text x="0" y="1.5542" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.5542" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="INDC2520X120N" urn="urn:adsk.eagle:footprint:16378452/3" library_version="100">
<description>Chip, 2.50 X 2.00 X 1.20 mm body
&lt;p&gt;Chip package with body size 2.50 X 2.00 X 1.20 mm&lt;/p&gt;</description>
<wire x1="1.3" y1="1.3786" x2="-1.3" y2="1.3786" width="0.12" layer="21"/>
<wire x1="1.3" y1="-1.3786" x2="-1.3" y2="-1.3786" width="0.12" layer="21"/>
<wire x1="1.3" y1="-1.05" x2="-1.3" y2="-1.05" width="0.12" layer="51"/>
<wire x1="-1.3" y1="-1.05" x2="-1.3" y2="1.05" width="0.12" layer="51"/>
<wire x1="-1.3" y1="1.05" x2="1.3" y2="1.05" width="0.12" layer="51"/>
<wire x1="1.3" y1="1.05" x2="1.3" y2="-1.05" width="0.12" layer="51"/>
<smd name="1" x="-1.125" y="0" dx="1.0791" dy="2.1291" layer="1"/>
<smd name="2" x="1.125" y="0" dx="1.0791" dy="2.1291" layer="1"/>
<text x="0" y="2.0136" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.0136" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="INDC3216X190" urn="urn:adsk.eagle:footprint:16378443/3" library_version="100">
<description>Chip, 3.20 X 1.60 X 1.90 mm body
&lt;p&gt;Chip package with body size 3.20 X 1.60 X 1.90 mm&lt;/p&gt;</description>
<wire x1="1.75" y1="1.2692" x2="-1.75" y2="1.2692" width="0.12" layer="21"/>
<wire x1="1.75" y1="-1.2692" x2="-1.75" y2="-1.2692" width="0.12" layer="21"/>
<wire x1="1.75" y1="-0.95" x2="-1.75" y2="-0.95" width="0.12" layer="51"/>
<wire x1="-1.75" y1="-0.95" x2="-1.75" y2="0.95" width="0.12" layer="51"/>
<wire x1="-1.75" y1="0.95" x2="1.75" y2="0.95" width="0.12" layer="51"/>
<wire x1="1.75" y1="0.95" x2="1.75" y2="-0.95" width="0.12" layer="51"/>
<smd name="1" x="-1.5836" y="0" dx="1.0431" dy="1.9103" layer="1"/>
<smd name="2" x="1.5836" y="0" dx="1.0431" dy="1.9103" layer="1"/>
<text x="0" y="1.9042" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.9042" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="INDC4509X190" urn="urn:adsk.eagle:footprint:16378447/3" library_version="100">
<description>Chip, 4.50 X 0.90 X 1.90 mm body
&lt;p&gt;Chip package with body size 4.50 X 0.90 X 1.90 mm&lt;/p&gt;</description>
<wire x1="2.4" y1="0.9192" x2="-2.4" y2="0.9192" width="0.12" layer="21"/>
<wire x1="2.4" y1="-0.9192" x2="-2.4" y2="-0.9192" width="0.12" layer="21"/>
<wire x1="2.4" y1="-0.6" x2="-2.4" y2="-0.6" width="0.12" layer="51"/>
<wire x1="-2.4" y1="-0.6" x2="-2.4" y2="0.6" width="0.12" layer="51"/>
<wire x1="-2.4" y1="0.6" x2="2.4" y2="0.6" width="0.12" layer="51"/>
<wire x1="2.4" y1="0.6" x2="2.4" y2="-0.6" width="0.12" layer="51"/>
<smd name="1" x="-2.11" y="0" dx="1.2904" dy="1.2103" layer="1"/>
<smd name="2" x="2.11" y="0" dx="1.2904" dy="1.2103" layer="1"/>
<text x="0" y="1.5542" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.5542" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="INDM11072X750N" urn="urn:adsk.eagle:footprint:16378449/3" library_version="100">
<description>Molded Body, 11.00 X 7.20 X 7.50 mm body
&lt;p&gt;Molded Body package with body size 11.00 X 7.20 X 7.50 mm&lt;/p&gt;</description>
<wire x1="-5.5" y1="3.6" x2="5.5" y2="3.6" width="0.12" layer="21"/>
<wire x1="-5.5" y1="-3.6" x2="5.5" y2="-3.6" width="0.12" layer="21"/>
<wire x1="5.5" y1="-3.6" x2="-5.5" y2="-3.6" width="0.12" layer="51"/>
<wire x1="-5.5" y1="-3.6" x2="-5.5" y2="3.6" width="0.12" layer="51"/>
<wire x1="-5.5" y1="3.6" x2="5.5" y2="3.6" width="0.12" layer="51"/>
<wire x1="5.5" y1="3.6" x2="5.5" y2="-3.6" width="0.12" layer="51"/>
<smd name="1" x="-4.125" y="0" dx="3.8618" dy="2.1118" layer="1"/>
<smd name="2" x="4.125" y="0" dx="3.8618" dy="2.1118" layer="1"/>
<text x="0" y="4.235" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-4.235" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="INDM3225X240" urn="urn:adsk.eagle:footprint:16378450/3" library_version="100">
<description>Molded Body, 3.20 X 2.50 X 2.40 mm body
&lt;p&gt;Molded Body package with body size 3.20 X 2.50 X 2.40 mm&lt;/p&gt;</description>
<wire x1="-1.7" y1="1.35" x2="1.7" y2="1.35" width="0.12" layer="21"/>
<wire x1="-1.7" y1="-1.35" x2="1.7" y2="-1.35" width="0.12" layer="21"/>
<wire x1="1.7" y1="-1.35" x2="-1.7" y2="-1.35" width="0.12" layer="51"/>
<wire x1="-1.7" y1="-1.35" x2="-1.7" y2="1.35" width="0.12" layer="51"/>
<wire x1="-1.7" y1="1.35" x2="1.7" y2="1.35" width="0.12" layer="51"/>
<wire x1="1.7" y1="1.35" x2="1.7" y2="-1.35" width="0.12" layer="51"/>
<smd name="1" x="-1.4783" y="0" dx="1.4588" dy="1.9291" layer="1"/>
<smd name="2" x="1.4783" y="0" dx="1.4588" dy="1.9291" layer="1"/>
<text x="0" y="1.985" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.985" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="INDM4030X267" urn="urn:adsk.eagle:footprint:16378445/3" library_version="100">
<description>Molded Body, 4.07 X 3.05 X 2.67 mm body
&lt;p&gt;Molded Body package with body size 4.07 X 3.05 X 2.67 mm&lt;/p&gt;</description>
<wire x1="-2.16" y1="1.59" x2="2.16" y2="1.59" width="0.12" layer="21"/>
<wire x1="-2.16" y1="-1.59" x2="2.16" y2="-1.59" width="0.12" layer="21"/>
<wire x1="2.16" y1="-1.59" x2="-2.16" y2="-1.59" width="0.12" layer="51"/>
<wire x1="-2.16" y1="-1.59" x2="-2.16" y2="1.59" width="0.12" layer="51"/>
<wire x1="-2.16" y1="1.59" x2="2.16" y2="1.59" width="0.12" layer="51"/>
<wire x1="2.16" y1="1.59" x2="2.16" y2="-1.59" width="0.12" layer="51"/>
<smd name="1" x="-1.514" y="0" dx="2.3041" dy="1.4202" layer="1"/>
<smd name="2" x="1.514" y="0" dx="2.3041" dy="1.4202" layer="1"/>
<text x="0" y="2.225" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.225" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="INDM4532X340" urn="urn:adsk.eagle:footprint:16378453/3" library_version="100">
<description>Molded Body, 4.50 X 3.20 X 3.40 mm body
&lt;p&gt;Molded Body package with body size 4.50 X 3.20 X 3.40 mm&lt;/p&gt;</description>
<wire x1="-2.4" y1="1.7" x2="2.4" y2="1.7" width="0.12" layer="21"/>
<wire x1="-2.4" y1="-1.7" x2="2.4" y2="-1.7" width="0.12" layer="21"/>
<wire x1="2.4" y1="-1.7" x2="-2.4" y2="-1.7" width="0.12" layer="51"/>
<wire x1="-2.4" y1="-1.7" x2="-2.4" y2="1.7" width="0.12" layer="51"/>
<wire x1="-2.4" y1="1.7" x2="2.4" y2="1.7" width="0.12" layer="51"/>
<wire x1="2.4" y1="1.7" x2="2.4" y2="-1.7" width="0.12" layer="51"/>
<smd name="1" x="-2.0086" y="0" dx="1.7931" dy="2.1291" layer="1"/>
<smd name="2" x="2.0086" y="0" dx="1.7931" dy="2.1291" layer="1"/>
<text x="0" y="2.335" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.335" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="INDM5450X580" urn="urn:adsk.eagle:footprint:16378446/3" library_version="100">
<description>Molded Body, 5.40 X 5.00 X 5.80 mm body
&lt;p&gt;Molded Body package with body size 5.40 X 5.00 X 5.80 mm&lt;/p&gt;</description>
<wire x1="-2.75" y1="2.65" x2="2.75" y2="2.65" width="0.12" layer="21"/>
<wire x1="-2.75" y1="-2.65" x2="2.75" y2="-2.65" width="0.12" layer="21"/>
<wire x1="2.75" y1="-2.65" x2="-2.75" y2="-2.65" width="0.12" layer="51"/>
<wire x1="-2.75" y1="-2.65" x2="-2.75" y2="2.65" width="0.12" layer="51"/>
<wire x1="-2.75" y1="2.65" x2="2.75" y2="2.65" width="0.12" layer="51"/>
<wire x1="2.75" y1="2.65" x2="2.75" y2="-2.65" width="0.12" layer="51"/>
<smd name="1" x="-2.4383" y="0" dx="1.6525" dy="4.1153" layer="1"/>
<smd name="2" x="2.4383" y="0" dx="1.6525" dy="4.1153" layer="1"/>
<text x="0" y="3.285" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-3.285" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="INDM8530X267" urn="urn:adsk.eagle:footprint:16378454/3" library_version="100">
<description>Molded Body, 8.51 X 3.05 X 2.67 mm body
&lt;p&gt;Molded Body package with body size 8.51 X 3.05 X 2.67 mm&lt;/p&gt;</description>
<wire x1="-4.38" y1="1.59" x2="4.38" y2="1.59" width="0.12" layer="21"/>
<wire x1="-4.38" y1="-1.59" x2="4.38" y2="-1.59" width="0.12" layer="21"/>
<wire x1="4.38" y1="-1.59" x2="-4.38" y2="-1.59" width="0.12" layer="51"/>
<wire x1="-4.38" y1="-1.59" x2="-4.38" y2="1.59" width="0.12" layer="51"/>
<wire x1="-4.38" y1="1.59" x2="4.38" y2="1.59" width="0.12" layer="51"/>
<wire x1="4.38" y1="1.59" x2="4.38" y2="-1.59" width="0.12" layer="51"/>
<smd name="1" x="-3.734" y="0" dx="2.3041" dy="1.4202" layer="1"/>
<smd name="2" x="3.734" y="0" dx="2.3041" dy="1.4202" layer="1"/>
<text x="0" y="2.225" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.225" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="INDRD2743W50D3810H2616B" urn="urn:adsk.eagle:footprint:16378442/3" library_version="100">
<description>Radial Non-Polarized Inductor, 27.43 mm pitch, 38.10 mm body diameter, 26.16 mm body height
&lt;p&gt;Radial Non-Polarized Inductor package with 27.43 mm pitch (lead spacing), 0.51 mm lead diameter, 38.10 mm body diameter and 26.16 mm body height&lt;/p&gt;</description>
<circle x="0" y="0" radius="19.05" width="0.12" layer="21"/>
<circle x="0" y="0" radius="19.05" width="0.12" layer="51"/>
<pad name="1" x="-13.716" y="0" drill="0.708" diameter="1.308"/>
<pad name="2" x="13.716" y="0" drill="0.708" diameter="1.308"/>
<text x="0" y="19.685" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-19.685" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="LEDRD254W60D565H860B_W" urn="urn:adsk.eagle:footprint:16378495/3" library_version="100">
<description>Radial LED (Round), 2.54 mm pitch, 5.65 mm body diameter, 8.60 mm body height
&lt;p&gt;Radial LED (Round) package with 2.54 mm pitch (lead spacing), 0.60 mm lead width, 0.50 mm lead thickness, 5.65 mm body diameter and 8.60 mm body height&lt;/p&gt;</description>
<wire x1="2.5425" y1="1.2314" x2="-2.825" y2="0" width="0.12" layer="21" curve="154.1581"/>
<wire x1="2.5425" y1="-1.2314" x2="-2.825" y2="0" width="0.12" layer="21" curve="-154.1581"/>
<wire x1="2.5425" y1="1.2314" x2="2.5425" y2="-1.2314" width="0.12" layer="21"/>
<wire x1="-2.5946" y1="2.5946" x2="-1.8446" y2="2.5946" width="0.12" layer="21"/>
<wire x1="-2.2196" y1="2.9696" x2="-2.2196" y2="2.2196" width="0.12" layer="21"/>
<pad name="1" x="-1.27" y="0" drill="0.981" diameter="1.581"/>
<pad name="2" x="1.27" y="0" drill="0.981" diameter="1.581"/>
<circle x="0" y="0" radius="2.825" width="0.12" layer="51"/>
<text x="0" y="3.6046" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-3.4642" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="LEDRD254W60D565H860B_Y" urn="urn:adsk.eagle:footprint:16378494/2" library_version="100">
<description>Radial LED (Round), 2.54 mm pitch, 5.65 mm body diameter, 8.60 mm body height
&lt;p&gt;Radial LED (Round) package with 2.54 mm pitch (lead spacing), 0.60 mm lead width, 0.50 mm lead thickness, 5.65 mm body diameter and 8.60 mm body height&lt;/p&gt;</description>
<wire x1="2.5425" y1="1.2314" x2="-2.825" y2="0" width="0.12" layer="21" curve="154.1581"/>
<wire x1="2.5425" y1="-1.2314" x2="-2.825" y2="0" width="0.12" layer="21" curve="-154.1581"/>
<wire x1="2.5425" y1="1.2314" x2="2.5425" y2="-1.2314" width="0.12" layer="21"/>
<wire x1="-2.5946" y1="2.5946" x2="-1.8446" y2="2.5946" width="0.12" layer="21"/>
<wire x1="-2.2196" y1="2.9696" x2="-2.2196" y2="2.2196" width="0.12" layer="21"/>
<pad name="1" x="-1.27" y="0" drill="0.981" diameter="1.581"/>
<pad name="2" x="1.27" y="0" drill="0.981" diameter="1.581"/>
<circle x="0" y="0" radius="2.825" width="0.12" layer="51"/>
<text x="0" y="3.6046" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-3.4642" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="LEDRD254W60D565H860B_B" urn="urn:adsk.eagle:footprint:16378493/2" library_version="100">
<description>Radial LED (Round), 2.54 mm pitch, 5.65 mm body diameter, 8.60 mm body height
&lt;p&gt;Radial LED (Round) package with 2.54 mm pitch (lead spacing), 0.60 mm lead width, 0.50 mm lead thickness, 5.65 mm body diameter and 8.60 mm body height&lt;/p&gt;</description>
<wire x1="2.5425" y1="1.2314" x2="-2.825" y2="0" width="0.12" layer="21" curve="154.1581"/>
<wire x1="2.5425" y1="-1.2314" x2="-2.825" y2="0" width="0.12" layer="21" curve="-154.1581"/>
<wire x1="2.5425" y1="1.2314" x2="2.5425" y2="-1.2314" width="0.12" layer="21"/>
<wire x1="-2.5946" y1="2.5946" x2="-1.8446" y2="2.5946" width="0.12" layer="21"/>
<wire x1="-2.2196" y1="2.9696" x2="-2.2196" y2="2.2196" width="0.12" layer="21"/>
<pad name="1" x="-1.27" y="0" drill="0.981" diameter="1.581"/>
<pad name="2" x="1.27" y="0" drill="0.981" diameter="1.581"/>
<circle x="0" y="0" radius="2.825" width="0.12" layer="51"/>
<text x="0" y="3.6046" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-3.4642" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="LEDRD254W60D565H860B" urn="urn:adsk.eagle:footprint:16378492/2" library_version="100">
<description>Radial LED (Round), 2.54 mm pitch, 5.65 mm body diameter, 8.60 mm body height
&lt;p&gt;Radial LED (Round) package with 2.54 mm pitch (lead spacing), 0.60 mm lead width, 0.50 mm lead thickness, 5.65 mm body diameter and 8.60 mm body height&lt;/p&gt;</description>
<wire x1="2.5425" y1="1.2314" x2="-2.825" y2="0" width="0.12" layer="21" curve="154.1581"/>
<wire x1="2.5425" y1="-1.2314" x2="-2.825" y2="0" width="0.12" layer="21" curve="-154.1581"/>
<wire x1="2.5425" y1="1.2314" x2="2.5425" y2="-1.2314" width="0.12" layer="21"/>
<wire x1="-2.5946" y1="2.5946" x2="-1.8446" y2="2.5946" width="0.12" layer="21"/>
<wire x1="-2.2196" y1="2.9696" x2="-2.2196" y2="2.2196" width="0.12" layer="21"/>
<pad name="1" x="-1.27" y="0" drill="0.981" diameter="1.581"/>
<pad name="2" x="1.27" y="0" drill="0.981" diameter="1.581"/>
<circle x="0" y="0" radius="2.825" width="0.12" layer="51"/>
<text x="0" y="3.6046" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-3.4642" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="LEDRD254W60D565H860B_G" urn="urn:adsk.eagle:footprint:31997106/2" library_version="100">
<description>Radial LED (Round), 2.54 mm pitch, 5.65 mm body diameter, 8.60 mm body height
&lt;p&gt;Radial LED (Round) package with 2.54 mm pitch (lead spacing), 0.60 mm lead width, 0.50 mm lead thickness, 5.65 mm body diameter and 8.60 mm body height&lt;/p&gt;</description>
<wire x1="2.5425" y1="1.2314" x2="-2.825" y2="0" width="0.12" layer="21" curve="154.1581"/>
<wire x1="2.5425" y1="-1.2314" x2="-2.825" y2="0" width="0.12" layer="21" curve="-154.1581"/>
<wire x1="2.5425" y1="1.2314" x2="2.5425" y2="-1.2314" width="0.12" layer="21"/>
<wire x1="-2.5946" y1="2.5946" x2="-1.8446" y2="2.5946" width="0.12" layer="21"/>
<wire x1="-2.2196" y1="2.9696" x2="-2.2196" y2="2.2196" width="0.12" layer="21"/>
<pad name="1" x="-1.27" y="0" drill="0.981" diameter="1.581"/>
<pad name="2" x="1.27" y="0" drill="0.981" diameter="1.581"/>
<circle x="0" y="0" radius="2.825" width="0.12" layer="51"/>
<text x="0" y="3.6046" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-3.4642" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="LEDRD254W60D565H860B_O" urn="urn:adsk.eagle:footprint:31997107/2" library_version="100">
<description>Radial LED (Round), 2.54 mm pitch, 5.65 mm body diameter, 8.60 mm body height
&lt;p&gt;Radial LED (Round) package with 2.54 mm pitch (lead spacing), 0.60 mm lead width, 0.50 mm lead thickness, 5.65 mm body diameter and 8.60 mm body height&lt;/p&gt;</description>
<wire x1="2.5425" y1="1.2314" x2="-2.825" y2="0" width="0.12" layer="21" curve="154.1581"/>
<wire x1="2.5425" y1="-1.2314" x2="-2.825" y2="0" width="0.12" layer="21" curve="-154.1581"/>
<wire x1="2.5425" y1="1.2314" x2="2.5425" y2="-1.2314" width="0.12" layer="21"/>
<wire x1="-2.5946" y1="2.5946" x2="-1.8446" y2="2.5946" width="0.12" layer="21"/>
<wire x1="-2.2196" y1="2.9696" x2="-2.2196" y2="2.2196" width="0.12" layer="21"/>
<pad name="1" x="-1.27" y="0" drill="0.981" diameter="1.581"/>
<pad name="2" x="1.27" y="0" drill="0.981" diameter="1.581"/>
<circle x="0" y="0" radius="2.825" width="0.12" layer="51"/>
<text x="0" y="3.6046" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-3.4642" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
</packages>
<packages3d>
<package3d name="INDC1006X60N" urn="urn:adsk.eagle:package:16378468/3" type="model">
<description>Chip, 1.00 X 0.60 X 0.60 mm body
&lt;p&gt;Chip package with body size 1.00 X 0.60 X 0.60 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="INDC1006X60N"/>
</packageinstances>
</package3d>
<package3d name="INDC1608X95N" urn="urn:adsk.eagle:package:16378473/3" type="model">
<description>Chip, 1.60 X 0.80 X 0.95 mm body
&lt;p&gt;Chip package with body size 1.60 X 0.80 X 0.95 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="INDC1608X95N"/>
</packageinstances>
</package3d>
<package3d name="INDC2009X120" urn="urn:adsk.eagle:package:16378480/3" type="model">
<description>Chip, 2.00 X 0.90 X 1.20 mm body
&lt;p&gt;Chip package with body size 2.00 X 0.90 X 1.20 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="INDC2009X120"/>
</packageinstances>
</package3d>
<package3d name="INDC2520X120N" urn="urn:adsk.eagle:package:16378469/3" type="model">
<description>Chip, 2.50 X 2.00 X 1.20 mm body
&lt;p&gt;Chip package with body size 2.50 X 2.00 X 1.20 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="INDC2520X120N"/>
</packageinstances>
</package3d>
<package3d name="INDC3216X190" urn="urn:adsk.eagle:package:16378477/3" type="model">
<description>Chip, 3.20 X 1.60 X 1.90 mm body
&lt;p&gt;Chip package with body size 3.20 X 1.60 X 1.90 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="INDC3216X190"/>
</packageinstances>
</package3d>
<package3d name="INDC4509X190" urn="urn:adsk.eagle:package:16378476/3" type="model">
<description>Chip, 4.50 X 0.90 X 1.90 mm body
&lt;p&gt;Chip package with body size 4.50 X 0.90 X 1.90 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="INDC4509X190"/>
</packageinstances>
</package3d>
<package3d name="INDM11072X750N" urn="urn:adsk.eagle:package:16378471/4" type="model">
<description>Molded Body, 11.00 X 7.20 X 7.50 mm body
&lt;p&gt;Molded Body package with body size 11.00 X 7.20 X 7.50 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="INDM11072X750N"/>
</packageinstances>
</package3d>
<package3d name="INDM3225X240" urn="urn:adsk.eagle:package:16378472/3" type="model">
<description>Molded Body, 3.20 X 2.50 X 2.40 mm body
&lt;p&gt;Molded Body package with body size 3.20 X 2.50 X 2.40 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="INDM3225X240"/>
</packageinstances>
</package3d>
<package3d name="INDM4030X267" urn="urn:adsk.eagle:package:16378478/3" type="model">
<description>Molded Body, 4.07 X 3.05 X 2.67 mm body
&lt;p&gt;Molded Body package with body size 4.07 X 3.05 X 2.67 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="INDM4030X267"/>
</packageinstances>
</package3d>
<package3d name="INDM4532X340" urn="urn:adsk.eagle:package:16378474/3" type="model">
<description>Molded Body, 4.50 X 3.20 X 3.40 mm body
&lt;p&gt;Molded Body package with body size 4.50 X 3.20 X 3.40 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="INDM4532X340"/>
</packageinstances>
</package3d>
<package3d name="INDM5450X580" urn="urn:adsk.eagle:package:16378479/3" type="model">
<description>Molded Body, 5.40 X 5.00 X 5.80 mm body
&lt;p&gt;Molded Body package with body size 5.40 X 5.00 X 5.80 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="INDM5450X580"/>
</packageinstances>
</package3d>
<package3d name="INDM8530X267" urn="urn:adsk.eagle:package:16378475/4" type="model">
<description>Molded Body, 8.51 X 3.05 X 2.67 mm body
&lt;p&gt;Molded Body package with body size 8.51 X 3.05 X 2.67 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="INDM8530X267"/>
</packageinstances>
</package3d>
<package3d name="INDRD2743W50D3810H2616B" urn="urn:adsk.eagle:package:16378465/3" type="model">
<description>Radial Non-Polarized Inductor, 27.43 mm pitch, 38.10 mm body diameter, 26.16 mm body height
&lt;p&gt;Radial Non-Polarized Inductor package with 27.43 mm pitch (lead spacing), 0.51 mm lead diameter, 38.10 mm body diameter and 26.16 mm body height&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="INDRD2743W50D3810H2616B"/>
</packageinstances>
</package3d>
<package3d name="LEDRD254W60D565H860B" urn="urn:adsk.eagle:package:16378509/3" type="model">
<description>Radial LED (Round), 2.54 mm pitch, 5.65 mm body diameter, 8.60 mm body height
&lt;p&gt;Radial LED (Round) package with 2.54 mm pitch (lead spacing), 0.60 mm lead width, 0.50 mm lead thickness, 5.65 mm body diameter and 8.60 mm body height&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="LEDRD254W60D565H860B_W"/>
</packageinstances>
</package3d>
<package3d name="LEDRD254W60D565H860B" urn="urn:adsk.eagle:package:16378506/2" type="model">
<description>Radial LED (Round), 2.54 mm pitch, 5.65 mm body diameter, 8.60 mm body height
&lt;p&gt;Radial LED (Round) package with 2.54 mm pitch (lead spacing), 0.60 mm lead width, 0.50 mm lead thickness, 5.65 mm body diameter and 8.60 mm body height&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="LEDRD254W60D565H860B_Y"/>
</packageinstances>
</package3d>
<package3d name="LEDRD254W60D565H860B" urn="urn:adsk.eagle:package:16378507/2" type="model">
<description>Radial LED (Round), 2.54 mm pitch, 5.65 mm body diameter, 8.60 mm body height
&lt;p&gt;Radial LED (Round) package with 2.54 mm pitch (lead spacing), 0.60 mm lead width, 0.50 mm lead thickness, 5.65 mm body diameter and 8.60 mm body height&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="LEDRD254W60D565H860B_B"/>
</packageinstances>
</package3d>
<package3d name="LEDRD254W60D565H860B" urn="urn:adsk.eagle:package:16378508/2" type="model">
<description>Radial LED (Round), 2.54 mm pitch, 5.65 mm body diameter, 8.60 mm body height
&lt;p&gt;Radial LED (Round) package with 2.54 mm pitch (lead spacing), 0.60 mm lead width, 0.50 mm lead thickness, 5.65 mm body diameter and 8.60 mm body height&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="LEDRD254W60D565H860B"/>
</packageinstances>
</package3d>
<package3d name="LEDRD254W60D565H860B_G" urn="urn:adsk.eagle:package:31997108/3" type="model">
<description>Radial LED (Round), 2.54 mm pitch, 5.65 mm body diameter, 8.60 mm body height
&lt;p&gt;Radial LED (Round) package with 2.54 mm pitch (lead spacing), 0.60 mm lead width, 0.50 mm lead thickness, 5.65 mm body diameter and 8.60 mm body height&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="LEDRD254W60D565H860B_G"/>
</packageinstances>
</package3d>
<package3d name="LEDRD254W60D565H860B_O" urn="urn:adsk.eagle:package:31997109/2" type="model">
<description>Radial LED (Round), 2.54 mm pitch, 5.65 mm body diameter, 8.60 mm body height
&lt;p&gt;Radial LED (Round) package with 2.54 mm pitch (lead spacing), 0.60 mm lead width, 0.50 mm lead thickness, 5.65 mm body diameter and 8.60 mm body height&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="LEDRD254W60D565H860B_O"/>
</packageinstances>
</package3d>
</packages3d>
<symbols>
<symbol name="L" urn="urn:adsk.eagle:symbol:30890046/1" library_version="100">
<description>INDUCTOR</description>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas" swaplevel="1"/>
<pin name="2" x="7.62" y="0" visible="off" length="short" direction="pas" swaplevel="1" rot="R180"/>
<text x="0" y="2.54" size="1.778" layer="95" align="center">&gt;NAME</text>
<text x="0" y="-5.08" size="1.778" layer="97" align="center">&gt;SPICEMODEL</text>
<text x="0" y="-2.54" size="1.778" layer="96" align="center">&gt;VALUE</text>
<text x="0" y="-7.62" size="1.778" layer="97" align="center">&gt;SPICEEXTRA</text>
<wire x1="-2.54" y1="0" x2="0" y2="0" width="0.254" layer="94" curve="-180"/>
<wire x1="0" y1="0" x2="2.54" y2="0" width="0.254" layer="94" curve="-180"/>
<wire x1="2.54" y1="0" x2="5.08" y2="0" width="0.254" layer="94" curve="-180"/>
</symbol>
<symbol name="LED" urn="urn:adsk.eagle:symbol:30890033/4" library_version="100">
<wire x1="2.54" y1="1.27" x2="2.54" y2="0" width="0.254" layer="94"/>
<wire x1="2.54" y1="0" x2="2.54" y2="-1.27" width="0.254" layer="94"/>
<wire x1="0.762" y1="2.032" x2="2.159" y2="3.429" width="0.1524" layer="94"/>
<wire x1="1.905" y1="1.905" x2="3.302" y2="3.302" width="0.1524" layer="94"/>
<wire x1="0" y1="1.27" x2="2.54" y2="0" width="0.254" layer="94"/>
<wire x1="2.54" y1="0" x2="0" y2="-1.27" width="0.254" layer="94"/>
<wire x1="0" y1="-1.27" x2="0" y2="1.27" width="0.254" layer="94"/>
<text x="-1.27" y="-4.064" size="1.778" layer="95" rot="R180" align="top-right">&gt;NAME</text>
<text x="-1.27" y="-6.35" size="1.778" layer="96" rot="R180" align="top-right">&gt;VALUE</text>
<pin name="C" x="5.08" y="0" visible="off" length="short" direction="pas" rot="R180"/>
<pin name="A" x="-2.54" y="0" visible="off" length="short" direction="pas"/>
<polygon width="0.1524" layer="94" pour="solid">
<vertex x="1.27" y="3.048"/>
<vertex x="1.778" y="2.54"/>
<vertex x="2.159" y="3.429"/>
</polygon>
<polygon width="0.1524" layer="94" pour="solid">
<vertex x="2.413" y="2.921"/>
<vertex x="2.921" y="2.413"/>
<vertex x="3.302" y="3.302"/>
</polygon>
</symbol>
</symbols>
<devicesets>
<deviceset name="INDUCTOR" urn="urn:adsk.eagle:component:30890070/4" prefix="L" uservalue="yes" library_version="100">
<description>&lt;B&gt;Inductor Fixed - Generic</description>
<gates>
<gate name="G$1" symbol="L" x="0" y="0"/>
</gates>
<devices>
<device name="CHIP-0402(1006-METRIC)" package="INDC1006X60N">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378468/3"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Inductor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="CURRENT_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-0603(1608-METRIC)" package="INDC1608X95N">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378473/3"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Inductor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="CURRENT_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-0805(2012-METRIC)" package="INDC2009X120">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378480/3"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Inductor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="CURRENT_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-1008(2520-METRIC)" package="INDC2520X120N">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378469/3"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Inductor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="CURRENT_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-1206(3216-METRIC)" package="INDC3216X190">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378477/3"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Inductor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="CURRENT_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP(4509-METRIC)" package="INDC4509X190">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378476/3"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Inductor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="CURRENT_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="MOLDED-(11072-METRIC)" package="INDM11072X750N">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378471/4"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Inductor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="CURRENT_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="MOLDED-1210(3225-METRIC)" package="INDM3225X240">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378472/3"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Inductor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="CURRENT_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="MOLDED-1612(4030-METRIC)" package="INDM4030X267">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378478/3"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Inductor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="CURRENT_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="MOLDED-1812(4532-METRIC)" package="INDM4532X340">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378474/3"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Inductor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="CURRENT_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="MOLDED(5450-METRIC)" package="INDM5450X580">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378479/3"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Inductor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="CURRENT_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="MOLDED(8530-METRIC)" package="INDM8530X267">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378475/4"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Inductor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="CURRENT_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="RADIAL-26MM-DIA" package="INDRD2743W50D3810H2616B">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378465/3"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Inductor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="Fixed" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="CURRENT_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
<spice>
<pinmapping spiceprefix="L">
<pinmap gate="G$1" pin="1" pinorder="1"/>
<pinmap gate="G$1" pin="2" pinorder="2"/>
</pinmapping>
</spice>
</deviceset>
<deviceset name="LED_RADIAL" urn="urn:adsk.eagle:component:30890058/10" prefix="D" uservalue="yes" library_version="100">
<description>&lt;B&gt; LED - Generic</description>
<gates>
<gate name="G$1" symbol="LED" x="0" y="0"/>
</gates>
<devices>
<device name="WHITE" package="LEDRD254W60D565H860B_W">
<connects>
<connect gate="G$1" pin="A" pad="1"/>
<connect gate="G$1" pin="C" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378509/3"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Opto-Electronic" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="LED" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="DESCRIPTION" value="" constant="no"/>
<attribute name="COLOR" value="" constant="no"/>
<attribute name="VALUE" value="LED_WHITE" constant="no"/>
</technology>
</technologies>
</device>
<device name="YELLOW" package="LEDRD254W60D565H860B_Y">
<connects>
<connect gate="G$1" pin="A" pad="1"/>
<connect gate="G$1" pin="C" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378506/2"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Opto-Electronic" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="LED" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="DESCRIPTION" value="" constant="no"/>
<attribute name="COLOR" value="" constant="no"/>
<attribute name="VALUE" value="LED_YELLOW" constant="no"/>
</technology>
</technologies>
</device>
<device name="BLUE" package="LEDRD254W60D565H860B_B">
<connects>
<connect gate="G$1" pin="A" pad="1"/>
<connect gate="G$1" pin="C" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378507/2"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Opto-Electronic" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="LED" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="DESCRIPTION" value="" constant="no"/>
<attribute name="COLOR" value="" constant="no"/>
<attribute name="VALUE" value="LED_BLUE" constant="no"/>
</technology>
</technologies>
</device>
<device name="RED" package="LEDRD254W60D565H860B">
<connects>
<connect gate="G$1" pin="A" pad="1"/>
<connect gate="G$1" pin="C" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378508/2"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Opto-Electronic" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="LED" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="DESCRIPTION" value="" constant="no"/>
<attribute name="COLOR" value="" constant="no"/>
<attribute name="VALUE" value="LED_RED" constant="no"/>
</technology>
</technologies>
</device>
<device name="GREEN" package="LEDRD254W60D565H860B_G">
<connects>
<connect gate="G$1" pin="A" pad="1"/>
<connect gate="G$1" pin="C" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:31997108/3"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Opto-Electronic" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="LED" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="DESCRIPTION" value="" constant="no"/>
<attribute name="COLOR" value="" constant="no"/>
<attribute name="VALUE" value="LED_GREEN" constant="no"/>
</technology>
</technologies>
</device>
<device name="ORANGE" package="LEDRD254W60D565H860B_O">
<connects>
<connect gate="G$1" pin="A" pad="1"/>
<connect gate="G$1" pin="C" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:31997109/2"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Opto-Electronic" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="LED" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="DESCRIPTION" value="" constant="no"/>
<attribute name="COLOR" value="" constant="no"/>
<attribute name="VALUE" value="LED_ORANGE" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
<library name="Tutorial - Fusion 360" urn="urn:adsk.eagle:library:16997205">
<description>Library of several components used in the Getting Started With Fusion Electronics tutorial.</description>
<packages>
<package name="CAPC1005X60" urn="urn:adsk.eagle:footprint:16290849/5" library_version="24">
<description>Chip, 1.00 X 0.50 X 0.60 mm body
&lt;p&gt;Chip package with body size 1.00 X 0.50 X 0.60 mm&lt;/p&gt;</description>
<wire x1="0.55" y1="0.6286" x2="-0.55" y2="0.6286" width="0.127" layer="21"/>
<wire x1="0.55" y1="-0.6286" x2="-0.55" y2="-0.6286" width="0.127" layer="21"/>
<wire x1="0.55" y1="-0.3" x2="-0.55" y2="-0.3" width="0.12" layer="51"/>
<wire x1="-0.55" y1="-0.3" x2="-0.55" y2="0.3" width="0.12" layer="51"/>
<wire x1="-0.55" y1="0.3" x2="0.55" y2="0.3" width="0.12" layer="51"/>
<wire x1="0.55" y1="0.3" x2="0.55" y2="-0.3" width="0.12" layer="51"/>
<smd name="1" x="-0.4846" y="0" dx="0.56" dy="0.6291" layer="1"/>
<smd name="2" x="0.4846" y="0" dx="0.56" dy="0.6291" layer="1"/>
<text x="0" y="1.2636" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.2636" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="CAPC1110X102" urn="urn:adsk.eagle:footprint:16290845/5" library_version="24">
<description>Chip, 1.17 X 1.02 X 1.02 mm body
&lt;p&gt;Chip package with body size 1.17 X 1.02 X 1.02 mm&lt;/p&gt;</description>
<wire x1="0.66" y1="0.9552" x2="-0.66" y2="0.9552" width="0.127" layer="21"/>
<wire x1="0.66" y1="-0.9552" x2="-0.66" y2="-0.9552" width="0.127" layer="21"/>
<wire x1="0.66" y1="-0.635" x2="-0.66" y2="-0.635" width="0.12" layer="51"/>
<wire x1="-0.66" y1="-0.635" x2="-0.66" y2="0.635" width="0.12" layer="51"/>
<wire x1="-0.66" y1="0.635" x2="0.66" y2="0.635" width="0.12" layer="51"/>
<wire x1="0.66" y1="0.635" x2="0.66" y2="-0.635" width="0.12" layer="51"/>
<smd name="1" x="-0.5388" y="0" dx="0.6626" dy="1.2823" layer="1"/>
<smd name="2" x="0.5388" y="0" dx="0.6626" dy="1.2823" layer="1"/>
<text x="0" y="1.5902" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.5902" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="CAPC1608X85" urn="urn:adsk.eagle:footprint:16290847/5" library_version="24">
<description>Chip, 1.60 X 0.80 X 0.85 mm body
&lt;p&gt;Chip package with body size 1.60 X 0.80 X 0.85 mm&lt;/p&gt;</description>
<wire x1="0.875" y1="0.7991" x2="-0.875" y2="0.7991" width="0.127" layer="21"/>
<wire x1="0.875" y1="-0.7991" x2="-0.875" y2="-0.7991" width="0.127" layer="21"/>
<wire x1="0.875" y1="-0.475" x2="-0.875" y2="-0.475" width="0.12" layer="51"/>
<wire x1="-0.875" y1="-0.475" x2="-0.875" y2="0.475" width="0.12" layer="51"/>
<wire x1="-0.875" y1="0.475" x2="0.875" y2="0.475" width="0.12" layer="51"/>
<wire x1="0.875" y1="0.475" x2="0.875" y2="-0.475" width="0.12" layer="51"/>
<smd name="1" x="-0.7746" y="0" dx="0.9209" dy="0.9702" layer="1"/>
<smd name="2" x="0.7746" y="0" dx="0.9209" dy="0.9702" layer="1"/>
<text x="0" y="1.4341" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.4341" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="CAPC2012X110" urn="urn:adsk.eagle:footprint:16290848/5" library_version="24">
<description>Chip, 2.00 X 1.25 X 1.10 mm body
&lt;p&gt;Chip package with body size 2.00 X 1.25 X 1.10 mm&lt;/p&gt;</description>
<wire x1="1.1" y1="1.0467" x2="-1.1" y2="1.0467" width="0.127" layer="21"/>
<wire x1="1.1" y1="-1.0467" x2="-1.1" y2="-1.0467" width="0.127" layer="21"/>
<wire x1="1.1" y1="-0.725" x2="-1.1" y2="-0.725" width="0.12" layer="51"/>
<wire x1="-1.1" y1="-0.725" x2="-1.1" y2="0.725" width="0.12" layer="51"/>
<wire x1="-1.1" y1="0.725" x2="1.1" y2="0.725" width="0.12" layer="51"/>
<wire x1="1.1" y1="0.725" x2="1.1" y2="-0.725" width="0.12" layer="51"/>
<smd name="1" x="-0.8754" y="0" dx="1.1646" dy="1.4653" layer="1"/>
<smd name="2" x="0.8754" y="0" dx="1.1646" dy="1.4653" layer="1"/>
<text x="0" y="1.6817" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.6817" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="CAPC3216X135" urn="urn:adsk.eagle:footprint:16290836/5" library_version="24">
<description>Chip, 3.20 X 1.60 X 1.35 mm body
&lt;p&gt;Chip package with body size 3.20 X 1.60 X 1.35 mm&lt;/p&gt;</description>
<wire x1="1.7" y1="1.2217" x2="-1.7" y2="1.2217" width="0.127" layer="21"/>
<wire x1="1.7" y1="-1.2217" x2="-1.7" y2="-1.2217" width="0.127" layer="21"/>
<wire x1="1.7" y1="-0.9" x2="-1.7" y2="-0.9" width="0.12" layer="51"/>
<wire x1="-1.7" y1="-0.9" x2="-1.7" y2="0.9" width="0.12" layer="51"/>
<wire x1="-1.7" y1="0.9" x2="1.7" y2="0.9" width="0.12" layer="51"/>
<wire x1="1.7" y1="0.9" x2="1.7" y2="-0.9" width="0.12" layer="51"/>
<smd name="1" x="-1.4754" y="0" dx="1.1646" dy="1.8153" layer="1"/>
<smd name="2" x="1.4754" y="0" dx="1.1646" dy="1.8153" layer="1"/>
<text x="0" y="1.8567" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.8567" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="CAPC3225X135" urn="urn:adsk.eagle:footprint:16290843/5" library_version="24">
<description>Chip, 3.20 X 2.50 X 1.35 mm body
&lt;p&gt;Chip package with body size 3.20 X 2.50 X 1.35 mm&lt;/p&gt;</description>
<wire x1="1.7" y1="1.6717" x2="-1.7" y2="1.6717" width="0.127" layer="21"/>
<wire x1="1.7" y1="-1.6717" x2="-1.7" y2="-1.6717" width="0.12" layer="21"/>
<wire x1="1.7" y1="-1.35" x2="-1.7" y2="-1.35" width="0.12" layer="51"/>
<wire x1="-1.7" y1="-1.35" x2="-1.7" y2="1.35" width="0.12" layer="51"/>
<wire x1="-1.7" y1="1.35" x2="1.7" y2="1.35" width="0.12" layer="51"/>
<wire x1="1.7" y1="1.35" x2="1.7" y2="-1.35" width="0.12" layer="51"/>
<smd name="1" x="-1.4754" y="0" dx="1.1646" dy="2.7153" layer="1"/>
<smd name="2" x="1.4754" y="0" dx="1.1646" dy="2.7153" layer="1"/>
<text x="0" y="2.3067" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.3067" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="CAPC4532X135" urn="urn:adsk.eagle:footprint:16290841/5" library_version="24">
<description>Chip, 4.50 X 3.20 X 1.35 mm body
&lt;p&gt;Chip package with body size 4.50 X 3.20 X 1.35 mm&lt;/p&gt;</description>
<wire x1="2.4" y1="2.0217" x2="-2.4" y2="2.0217" width="0.127" layer="21"/>
<wire x1="2.4" y1="-2.0217" x2="-2.4" y2="-2.0217" width="0.127" layer="21"/>
<wire x1="2.4" y1="-1.7" x2="-2.4" y2="-1.7" width="0.12" layer="51"/>
<wire x1="-2.4" y1="-1.7" x2="-2.4" y2="1.7" width="0.12" layer="51"/>
<wire x1="-2.4" y1="1.7" x2="2.4" y2="1.7" width="0.12" layer="51"/>
<wire x1="2.4" y1="1.7" x2="2.4" y2="-1.7" width="0.12" layer="51"/>
<smd name="1" x="-2.0565" y="0" dx="1.3973" dy="3.4153" layer="1"/>
<smd name="2" x="2.0565" y="0" dx="1.3973" dy="3.4153" layer="1"/>
<text x="0" y="2.6567" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.6567" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="CAPM3216X180" urn="urn:adsk.eagle:footprint:16290835/5" library_version="24">
<description>Molded Body, 3.20 X 1.60 X 1.80 mm body
&lt;p&gt;Molded Body package with body size 3.20 X 1.60 X 1.80 mm&lt;/p&gt;</description>
<wire x1="-1.7" y1="0.9084" x2="1.7" y2="0.9084" width="0.127" layer="21"/>
<wire x1="-1.7" y1="-0.9084" x2="1.7" y2="-0.9084" width="0.127" layer="21"/>
<wire x1="1.7" y1="-0.9" x2="-1.7" y2="-0.9" width="0.12" layer="51"/>
<wire x1="-1.7" y1="-0.9" x2="-1.7" y2="0.9" width="0.12" layer="51"/>
<wire x1="-1.7" y1="0.9" x2="1.7" y2="0.9" width="0.12" layer="51"/>
<wire x1="1.7" y1="0.9" x2="1.7" y2="-0.9" width="0.12" layer="51"/>
<smd name="1" x="-1.3099" y="0" dx="1.7955" dy="1.1887" layer="1"/>
<smd name="2" x="1.3099" y="0" dx="1.7955" dy="1.1887" layer="1"/>
<text x="0" y="1.5434" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-1.5434" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="CAPM3528X210" urn="urn:adsk.eagle:footprint:16290844/5" library_version="24">
<description>Molded Body, 3.50 X 2.80 X 2.10 mm body
&lt;p&gt;Molded Body package with body size 3.50 X 2.80 X 2.10 mm&lt;/p&gt;</description>
<wire x1="-1.85" y1="1.5" x2="1.85" y2="1.5" width="0.127" layer="21"/>
<wire x1="-1.85" y1="-1.5" x2="1.85" y2="-1.5" width="0.127" layer="21"/>
<wire x1="1.85" y1="-1.5" x2="-1.85" y2="-1.5" width="0.12" layer="51"/>
<wire x1="-1.85" y1="-1.5" x2="-1.85" y2="1.5" width="0.12" layer="51"/>
<wire x1="-1.85" y1="1.5" x2="1.85" y2="1.5" width="0.12" layer="51"/>
<wire x1="1.85" y1="1.5" x2="1.85" y2="-1.5" width="0.12" layer="51"/>
<smd name="1" x="-1.4599" y="0" dx="1.7955" dy="2.2036" layer="1"/>
<smd name="2" x="1.4599" y="0" dx="1.7955" dy="2.2036" layer="1"/>
<text x="0" y="2.135" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.135" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="CAPM6032X280" urn="urn:adsk.eagle:footprint:16290839/5" library_version="24">
<description>Molded Body, 6.00 X 3.20 X 2.80 mm body
&lt;p&gt;Molded Body package with body size 6.00 X 3.20 X 2.80 mm&lt;/p&gt;</description>
<wire x1="-3.15" y1="1.75" x2="3.15" y2="1.75" width="0.127" layer="21"/>
<wire x1="-3.15" y1="-1.75" x2="3.15" y2="-1.75" width="0.127" layer="21"/>
<wire x1="3.15" y1="-1.75" x2="-3.15" y2="-1.75" width="0.12" layer="51"/>
<wire x1="-3.15" y1="-1.75" x2="-3.15" y2="1.75" width="0.12" layer="51"/>
<wire x1="-3.15" y1="1.75" x2="3.15" y2="1.75" width="0.12" layer="51"/>
<wire x1="3.15" y1="1.75" x2="3.15" y2="-1.75" width="0.12" layer="51"/>
<smd name="1" x="-2.4712" y="0" dx="2.368" dy="2.2036" layer="1"/>
<smd name="2" x="2.4712" y="0" dx="2.368" dy="2.2036" layer="1"/>
<text x="0" y="2.385" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.385" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="CAPM7343X310" urn="urn:adsk.eagle:footprint:16290840/5" library_version="24">
<description>Molded Body, 7.30 X 4.30 X 3.10 mm body
&lt;p&gt;Molded Body package with body size 7.30 X 4.30 X 3.10 mm&lt;/p&gt;</description>
<wire x1="-3.8" y1="2.3" x2="3.8" y2="2.3" width="0.127" layer="21"/>
<wire x1="-3.8" y1="-2.3" x2="3.8" y2="-2.3" width="0.127" layer="21"/>
<wire x1="3.8" y1="-2.3" x2="-3.8" y2="-2.3" width="0.12" layer="51"/>
<wire x1="-3.8" y1="-2.3" x2="-3.8" y2="2.3" width="0.12" layer="51"/>
<wire x1="-3.8" y1="2.3" x2="3.8" y2="2.3" width="0.12" layer="51"/>
<wire x1="3.8" y1="2.3" x2="3.8" y2="-2.3" width="0.12" layer="51"/>
<smd name="1" x="-3.1212" y="0" dx="2.368" dy="2.4036" layer="1"/>
<smd name="2" x="3.1212" y="0" dx="2.368" dy="2.4036" layer="1"/>
<text x="0" y="2.935" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.935" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="CAPC4564X110" urn="urn:adsk.eagle:footprint:16290837/5" library_version="24">
<description>Chip, 4.50 X 6.40 X 1.10 mm body
&lt;p&gt;Chip package with body size 4.50 X 6.40 X 1.10 mm&lt;/p&gt;</description>
<wire x1="2.4" y1="3.7179" x2="-2.4" y2="3.7179" width="0.127" layer="21"/>
<wire x1="2.4" y1="-3.7179" x2="-2.4" y2="-3.7179" width="0.127" layer="21"/>
<wire x1="2.4" y1="-3.4" x2="-2.4" y2="-3.4" width="0.12" layer="51"/>
<wire x1="-2.4" y1="-3.4" x2="-2.4" y2="3.4" width="0.12" layer="51"/>
<wire x1="-2.4" y1="3.4" x2="2.4" y2="3.4" width="0.12" layer="51"/>
<wire x1="2.4" y1="3.4" x2="2.4" y2="-3.4" width="0.12" layer="51"/>
<smd name="1" x="-2.0565" y="0" dx="1.3973" dy="6.8078" layer="1"/>
<smd name="2" x="2.0565" y="0" dx="1.3973" dy="6.8078" layer="1"/>
<text x="0" y="4.3529" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-4.3529" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="CAPRD550W60D1025H1250B" urn="urn:adsk.eagle:footprint:16290829/5" library_version="24">
<description>Radial Non-Polarized Capacitor, 5.50 mm pitch, 10.25 mm body diameter, 12.50 mm body height
&lt;p&gt;Radial Non-Polarized Capacitor package with 5.50 mm pitch (lead spacing), 0.60 mm lead diameter, 10.25 mm body diameter and 12.50 mm body height&lt;/p&gt;</description>
<circle x="0" y="0" radius="5.25" width="0.127" layer="21"/>
<circle x="0" y="0" radius="5.25" width="0.12" layer="51"/>
<pad name="1" x="-2.75" y="0" drill="0.8" diameter="1.4"/>
<pad name="2" x="2.75" y="0" drill="0.8" diameter="1.4"/>
<text x="0" y="5.885" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-5.885" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
<package name="CAPRD2261W240D5080H5555B" urn="urn:adsk.eagle:footprint:16290850/5" library_version="24">
<description>Radial Non-Polarized Capacitor, 22.61 mm pitch, 50.80 mm body diameter, 55.55 mm body height
&lt;p&gt;Radial Non-Polarized Capacitor package with 22.61 mm pitch (lead spacing), 2.40 mm lead diameter, 50.80 mm body diameter and 55.55 mm body height&lt;/p&gt;</description>
<circle x="0" y="0" radius="25.79" width="0.127" layer="21"/>
<circle x="0" y="0" radius="25.79" width="0.12" layer="51"/>
<pad name="1" x="-11.305" y="0" drill="2.6" diameter="3.9"/>
<pad name="2" x="11.305" y="0" drill="2.6" diameter="3.9"/>
<text x="0" y="26.425" size="1.27" layer="25" align="bottom-center">&gt;NAME</text>
<text x="0" y="-26.425" size="1.27" layer="27" align="top-center">&gt;VALUE</text>
</package>
</packages>
<packages3d>
<package3d name="CAPC1005X60" urn="urn:adsk.eagle:package:16290895/5" type="model">
<description>Chip, 1.00 X 0.50 X 0.60 mm body
&lt;p&gt;Chip package with body size 1.00 X 0.50 X 0.60 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="CAPC1005X60"/>
</packageinstances>
</package3d>
<package3d name="CAPC1110X102" urn="urn:adsk.eagle:package:16290904/5" type="model">
<description>Chip, 1.17 X 1.02 X 1.02 mm body
&lt;p&gt;Chip package with body size 1.17 X 1.02 X 1.02 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="CAPC1110X102"/>
</packageinstances>
</package3d>
<package3d name="CAPC1608X85" urn="urn:adsk.eagle:package:16290898/5" type="model">
<description>Chip, 1.60 X 0.80 X 0.85 mm body
&lt;p&gt;Chip package with body size 1.60 X 0.80 X 0.85 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="CAPC1608X85"/>
</packageinstances>
</package3d>
<package3d name="CAPC2012X110" urn="urn:adsk.eagle:package:16290897/5" type="model">
<description>Chip, 2.00 X 1.25 X 1.10 mm body
&lt;p&gt;Chip package with body size 2.00 X 1.25 X 1.10 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="CAPC2012X110"/>
</packageinstances>
</package3d>
<package3d name="CAPC3216X135" urn="urn:adsk.eagle:package:16290893/5" type="model">
<description>Chip, 3.20 X 1.60 X 1.35 mm body
&lt;p&gt;Chip package with body size 3.20 X 1.60 X 1.35 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="CAPC3216X135"/>
</packageinstances>
</package3d>
<package3d name="CAPC3225X135" urn="urn:adsk.eagle:package:16290903/5" type="model">
<description>Chip, 3.20 X 2.50 X 1.35 mm body
&lt;p&gt;Chip package with body size 3.20 X 2.50 X 1.35 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="CAPC3225X135"/>
</packageinstances>
</package3d>
<package3d name="CAPC4532X135" urn="urn:adsk.eagle:package:16290900/5" type="model">
<description>Chip, 4.50 X 3.20 X 1.35 mm body
&lt;p&gt;Chip package with body size 4.50 X 3.20 X 1.35 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="CAPC4532X135"/>
</packageinstances>
</package3d>
<package3d name="CAPM3216X180" urn="urn:adsk.eagle:package:16290894/5" type="model">
<description>Molded Body, 3.20 X 1.60 X 1.80 mm body
&lt;p&gt;Molded Body package with body size 3.20 X 1.60 X 1.80 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="CAPM3216X180"/>
</packageinstances>
</package3d>
<package3d name="CAPM3528X210" urn="urn:adsk.eagle:package:16290902/5" type="model">
<description>Molded Body, 3.50 X 2.80 X 2.10 mm body
&lt;p&gt;Molded Body package with body size 3.50 X 2.80 X 2.10 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="CAPM3528X210"/>
</packageinstances>
</package3d>
<package3d name="CAPM6032X280" urn="urn:adsk.eagle:package:16290896/5" type="model">
<description>Molded Body, 6.00 X 3.20 X 2.80 mm body
&lt;p&gt;Molded Body package with body size 6.00 X 3.20 X 2.80 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="CAPM6032X280"/>
</packageinstances>
</package3d>
<package3d name="CAPM7343X310" urn="urn:adsk.eagle:package:16290891/5" type="model">
<description>Molded Body, 7.30 X 4.30 X 3.10 mm body
&lt;p&gt;Molded Body package with body size 7.30 X 4.30 X 3.10 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="CAPM7343X310"/>
</packageinstances>
</package3d>
<package3d name="CAPC4564X110L" urn="urn:adsk.eagle:package:16290887/6" type="model">
<description>Chip, 4.50 X 6.40 X 1.10 mm body
&lt;p&gt;Chip package with body size 4.50 X 6.40 X 1.10 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="CAPC4564X110"/>
</packageinstances>
</package3d>
<package3d name="CAPRD550W60D1025H1250B" urn="urn:adsk.eagle:package:16290858/5" type="model">
<description>Radial Non-Polarized Capacitor, 5.50 mm pitch, 10.25 mm body diameter, 12.50 mm body height
&lt;p&gt;Radial Non-Polarized Capacitor package with 5.50 mm pitch (lead spacing), 0.60 mm lead diameter, 10.25 mm body diameter and 12.50 mm body height&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="CAPRD550W60D1025H1250B"/>
</packageinstances>
</package3d>
<package3d name="CAPRD2261W240D5080H5555B" urn="urn:adsk.eagle:package:16290864/5" type="model">
<description>Radial Non-Polarized Capacitor, 22.61 mm pitch, 50.80 mm body diameter, 55.55 mm body height
&lt;p&gt;Radial Non-Polarized Capacitor package with 22.61 mm pitch (lead spacing), 2.40 mm lead diameter, 50.80 mm body diameter and 55.55 mm body height&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="CAPRD2261W240D5080H5555B"/>
</packageinstances>
</package3d>
</packages3d>
<symbols>
<symbol name="C" urn="urn:adsk.eagle:symbol:16997215/1" library_version="24">
<description>Capacitor</description>
<rectangle x1="-2.032" y1="-2.032" x2="2.032" y2="-1.524" layer="94"/>
<rectangle x1="-2.032" y1="-1.016" x2="2.032" y2="-0.508" layer="94"/>
<wire x1="0" y1="0" x2="0" y2="-0.508" width="0.1524" layer="94"/>
<wire x1="0" y1="-2.54" x2="0" y2="-2.032" width="0.1524" layer="94"/>
<pin name="1" x="0" y="2.54" visible="off" length="short" direction="pas" swaplevel="1" rot="R270"/>
<pin name="2" x="0" y="-5.08" visible="off" length="short" direction="pas" swaplevel="1" rot="R90"/>
<text x="2.54" y="2.54" size="1.778" layer="95">&gt;NAME</text>
<text x="2.54" y="-2.54" size="1.778" layer="97">&gt;SPICEMODEL</text>
<text x="2.54" y="0" size="1.778" layer="96">&gt;VALUE</text>
<text x="2.54" y="-5.08" size="1.778" layer="97">&gt;SPICEEXTRA</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="C" urn="urn:adsk.eagle:component:16997223/6" prefix="C" uservalue="yes" library_version="24">
<description>&lt;B&gt;Capacitor - Generic</description>
<gates>
<gate name="G$1" symbol="C" x="0" y="0"/>
</gates>
<devices>
<device name="CHIP-0402(1005-METRIC)" package="CAPC1005X60">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16290895/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Capacitor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="VOLTAGE_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-0504(1310-METRIC)" package="CAPC1110X102">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16290904/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Capacitor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="VOLTAGE_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-0603(1608-METRIC)" package="CAPC1608X85">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16290898/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Capacitor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="VOLTAGE_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-0805(2012-METRIC)" package="CAPC2012X110">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16290897/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Capacitor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="VOLTAGE_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-1206(3216-METRIC)" package="CAPC3216X135">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16290893/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Capacitor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="VOLTAGE_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-1210(3225-METRIC)" package="CAPC3225X135">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16290903/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Capacitor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="VOLTAGE_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-1812(4532-METRIC)" package="CAPC4532X135">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16290900/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Capacitor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="VOLTAGE_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="TANTALUM-1206(3216-METRIC)" package="CAPM3216X180">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16290894/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Capacitor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="VOLTAGE_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="TANTALUM-1411(3528-METRIC)" package="CAPM3528X210">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16290902/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Capacitor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="VOLTAGE_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="TANTALUM-2412(6032-METRIC)" package="CAPM6032X280">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16290896/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Capacitor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="VOLTAGE_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="TANTALUM-2917(7343-METRIC)" package="CAPM7343X310">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16290891/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Capacitor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="VOLTAGE_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-1825(4564-METRIC)" package="CAPC4564X110">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16290887/6"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Capacitor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="VOLTAGE_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="RADIAL-12.5MM-DIA" package="CAPRD550W60D1025H1250B">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16290858/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Capacitor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="VOLTAGE_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="RADIAL-55.5MM-DIA" package="CAPRD2261W240D5080H5555B">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16290864/5"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY" value="Capacitor" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="OPERATING_TEMP" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS_COMPLIANT" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="SUB-CATEGORY" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TYPE" value="" constant="no"/>
<attribute name="VOLTAGE_RATING" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
<spice>
<pinmapping spiceprefix="C">
<pinmap gate="G$1" pin="1" pinorder="1"/>
<pinmap gate="G$1" pin="2" pinorder="2"/>
</pinmapping>
</spice>
</deviceset>
</devicesets>
</library>
<library name="Resistor" urn="urn:adsk.eagle:library:16378527">
<description>Resistors, Potentiometers, TrimPot</description>
<packages>
<package name="RESC1005X40" urn="urn:adsk.eagle:footprint:16378540/6" library_version="29">
<description>Chip, 1.05 X 0.54 X 0.40 mm body
&lt;p&gt;Chip package with body size 1.05 X 0.54 X 0.40 mm&lt;/p&gt;</description>
<wire x1="0.55" y1="0.636" x2="-0.55" y2="0.636" width="0.127" layer="21"/>
<wire x1="0.55" y1="-0.636" x2="-0.55" y2="-0.636" width="0.127" layer="21"/>
<wire x1="0.55" y1="-0.3" x2="-0.55" y2="-0.3" width="0.12" layer="51"/>
<wire x1="-0.55" y1="-0.3" x2="-0.55" y2="0.3" width="0.12" layer="51"/>
<wire x1="-0.55" y1="0.3" x2="0.55" y2="0.3" width="0.12" layer="51"/>
<wire x1="0.55" y1="0.3" x2="0.55" y2="-0.3" width="0.12" layer="51"/>
<smd name="1" x="-0.5075" y="0" dx="0.5351" dy="0.644" layer="1"/>
<smd name="2" x="0.5075" y="0" dx="0.5351" dy="0.644" layer="1"/>
<text x="0" y="2.54" size="1.27" layer="25" align="top-center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="bottom-center">&gt;VALUE</text>
</package>
<package name="RESC1608X60" urn="urn:adsk.eagle:footprint:16378537/6" library_version="29">
<description>Chip, 1.60 X 0.82 X 0.60 mm body
&lt;p&gt;Chip package with body size 1.60 X 0.82 X 0.60 mm&lt;/p&gt;</description>
<wire x1="0.85" y1="0.8009" x2="-0.85" y2="0.8009" width="0.127" layer="21"/>
<wire x1="0.85" y1="-0.8009" x2="-0.85" y2="-0.8009" width="0.127" layer="21"/>
<wire x1="0.85" y1="-0.475" x2="-0.85" y2="-0.475" width="0.12" layer="51"/>
<wire x1="-0.85" y1="-0.475" x2="-0.85" y2="0.475" width="0.12" layer="51"/>
<wire x1="-0.85" y1="0.475" x2="0.85" y2="0.475" width="0.12" layer="51"/>
<wire x1="0.85" y1="0.475" x2="0.85" y2="-0.475" width="0.12" layer="51"/>
<smd name="1" x="-0.8152" y="0" dx="0.7987" dy="0.9739" layer="1"/>
<smd name="2" x="0.8152" y="0" dx="0.7987" dy="0.9739" layer="1"/>
<text x="0" y="2.54" size="1.27" layer="25" align="top-center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="bottom-center">&gt;VALUE</text>
</package>
<package name="RESC2012X65" urn="urn:adsk.eagle:footprint:16378532/6" library_version="29">
<description>Chip, 2.00 X 1.25 X 0.65 mm body
&lt;p&gt;Chip package with body size 2.00 X 1.25 X 0.65 mm&lt;/p&gt;</description>
<wire x1="1.075" y1="1.0241" x2="-1.075" y2="1.0241" width="0.127" layer="21"/>
<wire x1="1.075" y1="-1.0241" x2="-1.075" y2="-1.0241" width="0.127" layer="21"/>
<wire x1="1.075" y1="-0.7" x2="-1.075" y2="-0.7" width="0.12" layer="51"/>
<wire x1="-1.075" y1="-0.7" x2="-1.075" y2="0.7" width="0.12" layer="51"/>
<wire x1="-1.075" y1="0.7" x2="1.075" y2="0.7" width="0.12" layer="51"/>
<wire x1="1.075" y1="0.7" x2="1.075" y2="-0.7" width="0.12" layer="51"/>
<smd name="1" x="-0.9195" y="0" dx="1.0312" dy="1.4202" layer="1"/>
<smd name="2" x="0.9195" y="0" dx="1.0312" dy="1.4202" layer="1"/>
<text x="0" y="2.54" size="1.27" layer="25" align="top-center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="bottom-center">&gt;VALUE</text>
</package>
<package name="RESC3216X70" urn="urn:adsk.eagle:footprint:16378539/6" library_version="29">
<description>Chip, 3.20 X 1.60 X 0.70 mm body
&lt;p&gt;Chip package with body size 3.20 X 1.60 X 0.70 mm&lt;/p&gt;</description>
<wire x1="1.7" y1="1.2217" x2="-1.7" y2="1.2217" width="0.127" layer="21"/>
<wire x1="1.7" y1="-1.2217" x2="-1.7" y2="-1.2217" width="0.127" layer="21"/>
<wire x1="1.7" y1="-0.9" x2="-1.7" y2="-0.9" width="0.12" layer="51"/>
<wire x1="-1.7" y1="-0.9" x2="-1.7" y2="0.9" width="0.12" layer="51"/>
<wire x1="-1.7" y1="0.9" x2="1.7" y2="0.9" width="0.12" layer="51"/>
<wire x1="1.7" y1="0.9" x2="1.7" y2="-0.9" width="0.12" layer="51"/>
<smd name="1" x="-1.4754" y="0" dx="1.1646" dy="1.8153" layer="1"/>
<smd name="2" x="1.4754" y="0" dx="1.1646" dy="1.8153" layer="1"/>
<text x="0" y="2.54" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="center">&gt;VALUE</text>
</package>
<package name="RESC3224X71" urn="urn:adsk.eagle:footprint:16378536/6" library_version="29">
<description>Chip, 3.20 X 2.49 X 0.71 mm body
&lt;p&gt;Chip package with body size 3.20 X 2.49 X 0.71 mm&lt;/p&gt;</description>
<wire x1="1.675" y1="1.6441" x2="-1.675" y2="1.6441" width="0.127" layer="21"/>
<wire x1="1.675" y1="-1.6441" x2="-1.675" y2="-1.6441" width="0.127" layer="21"/>
<wire x1="1.675" y1="-1.32" x2="-1.675" y2="-1.32" width="0.12" layer="51"/>
<wire x1="-1.675" y1="-1.32" x2="-1.675" y2="1.32" width="0.12" layer="51"/>
<wire x1="-1.675" y1="1.32" x2="1.675" y2="1.32" width="0.12" layer="51"/>
<wire x1="1.675" y1="1.32" x2="1.675" y2="-1.32" width="0.12" layer="51"/>
<smd name="1" x="-1.4695" y="0" dx="1.1312" dy="2.6602" layer="1"/>
<smd name="2" x="1.4695" y="0" dx="1.1312" dy="2.6602" layer="1"/>
<text x="0" y="2.54" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="center">&gt;VALUE</text>
</package>
<package name="RESC5025X71" urn="urn:adsk.eagle:footprint:16378538/6" library_version="29">
<description>Chip, 5.00 X 2.50 X 0.71 mm body
&lt;p&gt;Chip package with body size 5.00 X 2.50 X 0.71 mm&lt;/p&gt;</description>
<wire x1="2.575" y1="1.6491" x2="-2.575" y2="1.6491" width="0.127" layer="21"/>
<wire x1="2.575" y1="-1.6491" x2="-2.575" y2="-1.6491" width="0.127" layer="21"/>
<wire x1="2.575" y1="-1.325" x2="-2.575" y2="-1.325" width="0.12" layer="51"/>
<wire x1="-2.575" y1="-1.325" x2="-2.575" y2="1.325" width="0.12" layer="51"/>
<wire x1="-2.575" y1="1.325" x2="2.575" y2="1.325" width="0.12" layer="51"/>
<wire x1="2.575" y1="1.325" x2="2.575" y2="-1.325" width="0.12" layer="51"/>
<smd name="1" x="-2.3195" y="0" dx="1.2312" dy="2.6702" layer="1"/>
<smd name="2" x="2.3195" y="0" dx="1.2312" dy="2.6702" layer="1"/>
<text x="0" y="2.54" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="center">&gt;VALUE</text>
</package>
<package name="RESC6332X71" urn="urn:adsk.eagle:footprint:16378533/6" library_version="29">
<description>Chip, 6.30 X 3.20 X 0.71 mm body
&lt;p&gt;Chip package with body size 6.30 X 3.20 X 0.71 mm&lt;/p&gt;</description>
<wire x1="3.225" y1="1.9991" x2="-3.225" y2="1.9991" width="0.127" layer="21"/>
<wire x1="3.225" y1="-1.9991" x2="-3.225" y2="-1.9991" width="0.127" layer="21"/>
<wire x1="3.225" y1="-1.675" x2="-3.225" y2="-1.675" width="0.12" layer="51"/>
<wire x1="-3.225" y1="-1.675" x2="-3.225" y2="1.675" width="0.12" layer="51"/>
<wire x1="-3.225" y1="1.675" x2="3.225" y2="1.675" width="0.12" layer="51"/>
<wire x1="3.225" y1="1.675" x2="3.225" y2="-1.675" width="0.12" layer="51"/>
<smd name="1" x="-2.9695" y="0" dx="1.2312" dy="3.3702" layer="1"/>
<smd name="2" x="2.9695" y="0" dx="1.2312" dy="3.3702" layer="1"/>
<text x="0" y="3.81" size="1.27" layer="25" align="top-center">&gt;NAME</text>
<text x="0" y="-3.81" size="1.27" layer="27" align="bottom-center">&gt;VALUE</text>
</package>
<package name="RESAD1176W63L850D250B" urn="urn:adsk.eagle:footprint:16378542/6" library_version="29">
<description>AXIAL Resistor, 11.76 mm pitch, 8.5 mm body length, 2.5 mm body diameter
&lt;p&gt;AXIAL Resistor package with 11.76 mm pitch, 0.63 mm lead diameter, 8.5 mm body length and 2.5 mm body diameter&lt;/p&gt;</description>
<wire x1="-4.25" y1="1.25" x2="-4.25" y2="-1.25" width="0.127" layer="21"/>
<wire x1="-4.25" y1="-1.25" x2="4.25" y2="-1.25" width="0.127" layer="21"/>
<wire x1="4.25" y1="-1.25" x2="4.25" y2="1.25" width="0.127" layer="21"/>
<wire x1="4.25" y1="1.25" x2="-4.25" y2="1.25" width="0.127" layer="21"/>
<wire x1="-4.25" y1="0" x2="-4.911" y2="0" width="0.127" layer="21"/>
<wire x1="4.25" y1="0" x2="4.911" y2="0" width="0.127" layer="21"/>
<wire x1="4.25" y1="-1.25" x2="-4.25" y2="-1.25" width="0.12" layer="51"/>
<wire x1="-4.25" y1="-1.25" x2="-4.25" y2="1.25" width="0.12" layer="51"/>
<wire x1="-4.25" y1="1.25" x2="4.25" y2="1.25" width="0.12" layer="51"/>
<wire x1="4.25" y1="1.25" x2="4.25" y2="-1.25" width="0.12" layer="51"/>
<pad name="1" x="-5.88" y="0" drill="0.83" diameter="1.43"/>
<pad name="2" x="5.88" y="0" drill="0.83" diameter="1.43"/>
<text x="0" y="2.54" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="center">&gt;VALUE</text>
</package>
<package name="RESMELF3515" urn="urn:adsk.eagle:footprint:16378534/6" library_version="29">
<description>MELF, 3.50 mm length, 1.52 mm diameter
&lt;p&gt;MELF Resistor package with 3.50 mm length and 1.52 mm diameter&lt;/p&gt;</description>
<wire x1="1.105" y1="1.1825" x2="-1.105" y2="1.1825" width="0.127" layer="21"/>
<wire x1="-1.105" y1="-1.1825" x2="1.105" y2="-1.1825" width="0.127" layer="21"/>
<wire x1="1.85" y1="-0.8" x2="-1.85" y2="-0.8" width="0.12" layer="51"/>
<wire x1="-1.85" y1="-0.8" x2="-1.85" y2="0.8" width="0.12" layer="51"/>
<wire x1="-1.85" y1="0.8" x2="1.85" y2="0.8" width="0.12" layer="51"/>
<wire x1="1.85" y1="0.8" x2="1.85" y2="-0.8" width="0.12" layer="51"/>
<smd name="1" x="-1.6813" y="0" dx="1.1527" dy="1.7371" layer="1"/>
<smd name="2" x="1.6813" y="0" dx="1.1527" dy="1.7371" layer="1"/>
<text x="0" y="2.54" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="center">&gt;VALUE</text>
</package>
<package name="RESMELF2014" urn="urn:adsk.eagle:footprint:16378535/6" library_version="29">
<description>MELF, 2.00 mm length, 1.40 mm diameter
&lt;p&gt;MELF Resistor package with 2.00 mm length and 1.40 mm diameter&lt;/p&gt;</description>
<wire x1="0.5189" y1="1.114" x2="-0.5189" y2="1.114" width="0.127" layer="21"/>
<wire x1="-0.5189" y1="-1.114" x2="0.5189" y2="-1.114" width="0.127" layer="21"/>
<wire x1="1.05" y1="-0.725" x2="-1.05" y2="-0.725" width="0.12" layer="51"/>
<wire x1="-1.05" y1="-0.725" x2="-1.05" y2="0.725" width="0.12" layer="51"/>
<wire x1="-1.05" y1="0.725" x2="1.05" y2="0.725" width="0.12" layer="51"/>
<wire x1="1.05" y1="0.725" x2="1.05" y2="-0.725" width="0.12" layer="51"/>
<smd name="1" x="-0.9918" y="0" dx="0.9456" dy="1.6" layer="1"/>
<smd name="2" x="0.9918" y="0" dx="0.9456" dy="1.6" layer="1"/>
<text x="0" y="2.54" size="1.27" layer="25" align="top-center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="bottom-center">&gt;VALUE</text>
</package>
<package name="RESMELF5924" urn="urn:adsk.eagle:footprint:16378541/6" library_version="29">
<description>MELF, 5.90 mm length, 2.45 mm diameter
&lt;p&gt;MELF Resistor package with 5.90 mm length and 2.45 mm diameter&lt;/p&gt;</description>
<wire x1="2.1315" y1="1.639" x2="-2.1315" y2="1.639" width="0.127" layer="21"/>
<wire x1="-2.1315" y1="-1.639" x2="2.1315" y2="-1.639" width="0.127" layer="21"/>
<wire x1="3.05" y1="-1.25" x2="-3.05" y2="-1.25" width="0.12" layer="51"/>
<wire x1="-3.05" y1="-1.25" x2="-3.05" y2="1.25" width="0.12" layer="51"/>
<wire x1="-3.05" y1="1.25" x2="3.05" y2="1.25" width="0.12" layer="51"/>
<wire x1="3.05" y1="1.25" x2="3.05" y2="-1.25" width="0.12" layer="51"/>
<smd name="1" x="-2.7946" y="0" dx="1.3261" dy="2.65" layer="1"/>
<smd name="2" x="2.7946" y="0" dx="1.3261" dy="2.65" layer="1"/>
<text x="0" y="2.54" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="center">&gt;VALUE</text>
</package>
<package name="RESMELF3218" urn="urn:adsk.eagle:footprint:16378531/6" library_version="29">
<description>MELF, 3.20 mm length, 1.80 mm diameter
&lt;p&gt;MELF Resistor package with 3.20 mm length and 1.80 mm diameter&lt;/p&gt;</description>
<wire x1="0.8815" y1="1.314" x2="-0.8815" y2="1.314" width="0.127" layer="21"/>
<wire x1="-0.8815" y1="-1.314" x2="0.8815" y2="-1.314" width="0.127" layer="21"/>
<wire x1="1.7" y1="-0.925" x2="-1.7" y2="-0.925" width="0.12" layer="51"/>
<wire x1="-1.7" y1="-0.925" x2="-1.7" y2="0.925" width="0.12" layer="51"/>
<wire x1="-1.7" y1="0.925" x2="1.7" y2="0.925" width="0.12" layer="51"/>
<wire x1="1.7" y1="0.925" x2="1.7" y2="-0.925" width="0.12" layer="51"/>
<smd name="1" x="-1.4946" y="0" dx="1.2261" dy="2" layer="1"/>
<smd name="2" x="1.4946" y="0" dx="1.2261" dy="2" layer="1"/>
<text x="0" y="2.54" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="center">&gt;VALUE</text>
</package>
<package name="RESAD724W46L381D178B" urn="urn:adsk.eagle:footprint:16378530/6" library_version="29">
<description>Axial Resistor, 7.24 mm pitch, 3.81 mm body length, 1.78 mm body diameter
&lt;p&gt;Axial Resistor package with 7.24 mm pitch (lead spacing), 0.46 mm lead diameter, 3.81 mm body length and 1.78 mm body diameter&lt;/p&gt;</description>
<wire x1="-2.16" y1="1.015" x2="-2.16" y2="-1.015" width="0.127" layer="21"/>
<wire x1="-2.16" y1="-1.015" x2="2.16" y2="-1.015" width="0.127" layer="21"/>
<wire x1="2.16" y1="-1.015" x2="2.16" y2="1.015" width="0.127" layer="21"/>
<wire x1="2.16" y1="1.015" x2="-2.16" y2="1.015" width="0.127" layer="21"/>
<wire x1="-2.16" y1="0" x2="-2.736" y2="0" width="0.127" layer="21"/>
<wire x1="2.16" y1="0" x2="2.736" y2="0" width="0.127" layer="21"/>
<wire x1="2.16" y1="-1.015" x2="-2.16" y2="-1.015" width="0.12" layer="51"/>
<wire x1="-2.16" y1="-1.015" x2="-2.16" y2="1.015" width="0.12" layer="51"/>
<wire x1="-2.16" y1="1.015" x2="2.16" y2="1.015" width="0.12" layer="51"/>
<wire x1="2.16" y1="1.015" x2="2.16" y2="-1.015" width="0.12" layer="51"/>
<pad name="1" x="-3.62" y="0" drill="0.66" diameter="1.26"/>
<pad name="2" x="3.62" y="0" drill="0.66" diameter="1.26"/>
<text x="0" y="2.54" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="center">&gt;VALUE</text>
</package>
<package name="RESAD840W70L381D165B" urn="urn:adsk.eagle:footprint:52696920/1" library_version="29">
<description>Axial Resistor package with 8.4mm pitch (lead spacing), 0.7mm lead diameter, 3.81mm body length and 1.65mm (0.065") body diameter</description>
<pad name="1" x="-4.2" y="0" drill="0.7" first="yes"/>
<pad name="2" x="4.2" y="0" drill="0.7" rot="R180"/>
<wire x1="-2.4982" y1="-1.143" x2="2.5056" y2="-1.143" width="0.2" layer="21"/>
<wire x1="2.5056" y1="-1.143" x2="2.5056" y2="1.143" width="0.2" layer="21"/>
<wire x1="2.5056" y1="1.143" x2="-2.4982" y2="1.143" width="0.2" layer="21"/>
<wire x1="-2.4982" y1="1.143" x2="-2.4982" y2="-1.143" width="0.2" layer="21"/>
<wire x1="-4.2" y1="0" x2="-2.3712" y2="0" width="0.1" layer="51"/>
<wire x1="4.2074" y1="0" x2="2.3786" y2="0" width="0.1" layer="51"/>
<wire x1="-2.3712" y1="-1.016" x2="2.3786" y2="-1.016" width="0.1" layer="51"/>
<wire x1="2.3786" y1="-1.016" x2="2.3786" y2="1.016" width="0.1" layer="51"/>
<wire x1="2.3786" y1="1.016" x2="-2.3712" y2="1.016" width="0.1" layer="51"/>
<wire x1="-2.3712" y1="1.016" x2="-2.3712" y2="-1.016" width="0.1" layer="51"/>
<polygon width="0.1524" layer="39" pour="solid">
<vertex x="-5.0238" y="-1.3238"/>
<vertex x="5.0238" y="-1.3238"/>
<vertex x="5.0238" y="1.3238"/>
<vertex x="-5.0238" y="1.3238"/>
</polygon>
<text x="0" y="2.54" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.27" layer="27" align="center">&gt;VALUE</text>
</package>
</packages>
<packages3d>
<package3d name="RESC1005X40" urn="urn:adsk.eagle:package:16378568/8" type="model">
<description>Chip, 1.05 X 0.54 X 0.40 mm body
&lt;p&gt;Chip package with body size 1.05 X 0.54 X 0.40 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESC1005X40"/>
</packageinstances>
</package3d>
<package3d name="RESC1608X60" urn="urn:adsk.eagle:package:16378565/8" type="model">
<description>Chip, 1.60 X 0.82 X 0.60 mm body
&lt;p&gt;Chip package with body size 1.60 X 0.82 X 0.60 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESC1608X60"/>
</packageinstances>
</package3d>
<package3d name="RESC2012X65" urn="urn:adsk.eagle:package:16378559/8" type="model">
<description>Chip, 2.00 X 1.25 X 0.65 mm body
&lt;p&gt;Chip package with body size 2.00 X 1.25 X 0.65 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESC2012X65"/>
</packageinstances>
</package3d>
<package3d name="RESC3216X70" urn="urn:adsk.eagle:package:16378566/8" type="model">
<description>Chip, 3.20 X 1.60 X 0.70 mm body
&lt;p&gt;Chip package with body size 3.20 X 1.60 X 0.70 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESC3216X70"/>
</packageinstances>
</package3d>
<package3d name="RESC3224X71" urn="urn:adsk.eagle:package:16378563/9" type="model">
<description>Chip, 3.20 X 2.49 X 0.71 mm body
&lt;p&gt;Chip package with body size 3.20 X 2.49 X 0.71 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESC3224X71"/>
</packageinstances>
</package3d>
<package3d name="RESC5025X71" urn="urn:adsk.eagle:package:16378564/8" type="model">
<description>Chip, 5.00 X 2.50 X 0.71 mm body
&lt;p&gt;Chip package with body size 5.00 X 2.50 X 0.71 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESC5025X71"/>
</packageinstances>
</package3d>
<package3d name="RESC6332X71L" urn="urn:adsk.eagle:package:16378557/9" type="model">
<description>Chip, 6.30 X 3.20 X 0.71 mm body
&lt;p&gt;Chip package with body size 6.30 X 3.20 X 0.71 mm&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESC6332X71"/>
</packageinstances>
</package3d>
<package3d name="RESAD1176W63L850D250B" urn="urn:adsk.eagle:package:16378560/8" type="model">
<description>AXIAL Resistor, 11.76 mm pitch, 8.5 mm body length, 2.5 mm body diameter
&lt;p&gt;AXIAL Resistor package with 11.76 mm pitch, 0.63 mm lead diameter, 8.5 mm body length and 2.5 mm body diameter&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESAD1176W63L850D250B"/>
</packageinstances>
</package3d>
<package3d name="RESMELF3515" urn="urn:adsk.eagle:package:16378562/8" type="model">
<description>MELF, 3.50 mm length, 1.52 mm diameter
&lt;p&gt;MELF Resistor package with 3.50 mm length and 1.52 mm diameter&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESMELF3515"/>
</packageinstances>
</package3d>
<package3d name="RESMELF2014" urn="urn:adsk.eagle:package:16378558/8" type="model">
<description>MELF, 2.00 mm length, 1.40 mm diameter
&lt;p&gt;MELF Resistor package with 2.00 mm length and 1.40 mm diameter&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESMELF2014"/>
</packageinstances>
</package3d>
<package3d name="RESMELF5924" urn="urn:adsk.eagle:package:16378567/9" type="model">
<description>MELF, 5.90 mm length, 2.45 mm diameter
&lt;p&gt;MELF Resistor package with 5.90 mm length and 2.45 mm diameter&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESMELF5924"/>
</packageinstances>
</package3d>
<package3d name="RESMELF3218" urn="urn:adsk.eagle:package:16378556/8" type="model">
<description>MELF, 3.20 mm length, 1.80 mm diameter
&lt;p&gt;MELF Resistor package with 3.20 mm length and 1.80 mm diameter&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESMELF3218"/>
</packageinstances>
</package3d>
<package3d name="RESAD724W46L381D178B" urn="urn:adsk.eagle:package:16378561/8" type="model">
<description>Axial Resistor, 7.24 mm pitch, 3.81 mm body length, 1.78 mm body diameter
&lt;p&gt;Axial Resistor package with 7.24 mm pitch (lead spacing), 0.46 mm lead diameter, 3.81 mm body length and 1.78 mm body diameter&lt;/p&gt;</description>
<packageinstances>
<packageinstance name="RESAD724W46L381D178B"/>
</packageinstances>
</package3d>
<package3d name="RESAD840W70L381D165B" urn="urn:adsk.eagle:package:52696921/2" type="model">
<description>Axial Resistor package with 8.4mm pitch (lead spacing), 0.7mm lead diameter, 3.81mm body length and 1.65mm (0.065") body diameter</description>
<packageinstances>
<packageinstance name="RESAD840W70L381D165B"/>
</packageinstances>
</package3d>
</packages3d>
<symbols>
<symbol name="R" urn="urn:adsk.eagle:symbol:16378529/8" library_version="29">
<description>IEC‑style: Resistor</description>
<wire x1="-2.54" y1="-0.889" x2="2.54" y2="-0.889" width="0.1524" layer="94"/>
<wire x1="2.54" y1="0.889" x2="-2.54" y2="0.889" width="0.1524" layer="94"/>
<wire x1="2.54" y1="-0.889" x2="2.54" y2="0.889" width="0.1524" layer="94"/>
<wire x1="-2.54" y1="-0.889" x2="-2.54" y2="0.889" width="0.1524" layer="94"/>
<pin name="1" x="-5.08" y="0" visible="off" length="short" direction="pas" swaplevel="1"/>
<pin name="2" x="5.08" y="0" visible="off" length="short" direction="pas" swaplevel="1" rot="R180"/>
<text x="0" y="-5.08" size="1.778" layer="95" align="top-center">&gt;SPICEMODEL</text>
<text x="0" y="-7.62" size="1.778" layer="95" align="top-center">&gt;SPICEEXTRA</text>
<text x="0" y="2.54" size="1.778" layer="95" align="bottom-center">&gt;NAME</text>
<text x="0" y="-2.54" size="1.778" layer="96" align="top-center">&gt;VALUE</text>
</symbol>
</symbols>
<devicesets>
<deviceset name="R" urn="urn:adsk.eagle:component:16378570/18" prefix="R" uservalue="yes" library_version="29">
<description>Resistor Fixed - Generic</description>
<gates>
<gate name="G$1" symbol="R" x="0" y="0"/>
</gates>
<devices>
<device name="CHIP-0402(1005-METRIC)" package="RESC1005X40">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378568/8"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY_L1" value="Resistors" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="CATEGORY_L3" value="" constant="no"/>
<attribute name="DESCRIPTION" value="Chip Resistor 1.05 X 0.54 X 0.40 mm body 0402(1005-METRIC) Package" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="0402" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="TEMPERATURE_COEFFICIENT" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Surface Mount" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-0603(1608-METRIC)" package="RESC1608X60">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378565/8"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY_L1" value="Resistors" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="CATEGORY_L3" value="" constant="no"/>
<attribute name="DESCRIPTION" value="Chip Resistor 1.60 X 0.82 X 0.60 mm body 0603(1608-METRIC) Package" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="0603" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="TEMPERATURE_COEFFICIENT" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Surface Mount" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-0805(2012-METRIC)" package="RESC2012X65">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378559/8"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY_L1" value="Resistors" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="CATEGORY_L3" value="" constant="no"/>
<attribute name="DESCRIPTION" value="Chip Resistor 2.00 X 1.25 X 0.65 mm body 0805(2012-METRIC) Package" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="0805" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="TEMPERATURE_COEFFICIENT" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Surface Mount" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-1206(3216-METRIC)" package="RESC3216X70">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378566/8"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY_L1" value="Resistors" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="CATEGORY_L3" value="" constant="no"/>
<attribute name="DESCRIPTION" value="Chip Resistor 3.20 X 1.60 X 0.70 mm body 1206(3216-METRIC) Package" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="1206" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="TEMPERATURE_COEFFICIENT" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Surface Mount" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-1210(3225-METRIC)" package="RESC3224X71">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378563/9"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY_L1" value="Resistors" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="CATEGORY_L3" value="" constant="no"/>
<attribute name="DESCRIPTION" value="Chip Resistor 3.20 X 2.49 X 0.71 mm body 1210(3225-METRIC) Package" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="1210" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="TEMPERATURE_COEFFICIENT" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Surface Mount" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-2010(5025-METRIC)" package="RESC5025X71">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378564/8"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY_L1" value="Resistors" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="CATEGORY_L3" value="" constant="no"/>
<attribute name="DESCRIPTION" value="Chip Resistor 5.00 X 2.50 X 0.71 mm body 2010(5025-METRIC) Package" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="2010" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="TEMPERATURE_COEFFICIENT" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Surface Mount" constant="no"/>
</technology>
</technologies>
</device>
<device name="CHIP-2512(6332-METRIC)" package="RESC6332X71">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378557/9"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY_L1" value="Resistors" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="CATEGORY_L3" value="" constant="no"/>
<attribute name="DESCRIPTION" value="Chip Resistor 6.30 X 3.20 X 0.71 mm body 2512(6332-METRIC) Package" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="2512" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="TEMPERATURE_COEFFICIENT" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Surface Mount" constant="no"/>
</technology>
</technologies>
</device>
<device name="AXIAL-11.7MM-PITCH" package="RESAD1176W63L850D250B">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378560/8"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY_L1" value="Resistors" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="CATEGORY_L3" value="" constant="no"/>
<attribute name="DESCRIPTION" value="Axial Resistor 11.76 mm pitch 8.5 mm body length 2.5 mm body diameter" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="Axial" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="TEMPERATURE_COEFFICIENT" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Through Hole" constant="no"/>
</technology>
</technologies>
</device>
<device name="MELF(3515-METRIC)" package="RESMELF3515">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378562/8"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY_L1" value="Resistors" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="CATEGORY_L3" value="" constant="no"/>
<attribute name="DESCRIPTION" value="MELF Resistor 3.50 mm length Resistor 1.52 mm diameter 3515-METRIC Package" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="MELF" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="TEMPERATURE_COEFFICIENT" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Surface Mount" constant="no"/>
</technology>
</technologies>
</device>
<device name="MELF(2014-METRIC)" package="RESMELF2014">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378558/8"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY_L1" value="Resistors" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="CATEGORY_L3" value="" constant="no"/>
<attribute name="DESCRIPTION" value="MELF Resistor 2.00 mm length Resistor 1.40 mm diameter 2014-METRIC Package" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="MELF" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="TEMPERATURE_COEFFICIENT" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Surface Mount" constant="no"/>
</technology>
</technologies>
</device>
<device name="MELF(5924-METRIC)" package="RESMELF5924">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378567/9"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY_L1" value="Resistors" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="CATEGORY_L3" value="" constant="no"/>
<attribute name="DESCRIPTION" value="MELF Resistor 5.90 mm length Resistor 2.45 mm diameter 5924-METRIC Package" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="MELF" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="TEMPERATURE_COEFFICIENT" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Surface Mount" constant="no"/>
</technology>
</technologies>
</device>
<device name="MELF(3218-METRIC)" package="RESMELF3218">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378556/8"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY_L1" value="Resistors" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="CATEGORY_L3" value="" constant="no"/>
<attribute name="DESCRIPTION" value="MELF Resistor 3.20 mm length Resistor 1.80 mm diameter 3218-METRIC Package" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="MELF" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="TEMPERATURE_COEFFICIENT" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Surface Mount" constant="no"/>
</technology>
</technologies>
</device>
<device name="AXIAL-7.2MM-PITCH" package="RESAD724W46L381D178B">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:16378561/8"/>
</package3dinstances>
<technologies>
<technology name="_">
<attribute name="CATEGORY_L1" value="Resistors" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="" constant="no"/>
<attribute name="CATEGORY_L3" value="" constant="no"/>
<attribute name="DESCRIPTION" value="Axial Resistor 7.24 mm pitch 3.81 mm body length 1.78 mm body diameter" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="Axial" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="TEMPERATURE_COEFFICIENT" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Through Hole" constant="no"/>
</technology>
</technologies>
</device>
<device name="AXIAL-8.4MM-PITCH" package="RESAD840W70L381D165B">
<connects>
<connect gate="G$1" pin="1" pad="1"/>
<connect gate="G$1" pin="2" pad="2"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:52696921/2"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="Resistors" constant="no"/>
<attribute name="DATASHEET" value="" constant="no"/>
<attribute name="MANUFACTURER" value="" constant="no"/>
<attribute name="CATEGORY_L2" value="Axial Resistor" constant="no"/>
<attribute name="CATEGORY_L3" value="" constant="no"/>
<attribute name="DESCRIPTION" value="Axial Resistor package with 8.4mm pitch (lead spacing), 0.7mm lead diameter, 3.81mm body length and 1.65mm (0.065&quot;) body diameter" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="" constant="no"/>
<attribute name="PACKAGE_SIZE" value="" constant="no"/>
<attribute name="PART_STATUS" value="" constant="no"/>
<attribute name="ROHS" value="" constant="no"/>
<attribute name="SERIES" value="" constant="no"/>
<attribute name="TEMPERATURE_COEFFICIENT" value="" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
<attribute name="TOLERANCE" value="" constant="no"/>
<attribute name="MPN" value="" constant="no"/>
<attribute name="PACKAGE" value="Through Hole" constant="no"/>
</technology>
</technologies>
</device>
</devices>
<spice>
<pinmapping spiceprefix="R">
<pinmap gate="G$1" pin="1" pinorder="1"/>
<pinmap gate="G$1" pin="2" pinorder="2"/>
</pinmapping>
</spice>
</deviceset>
</devicesets>
</library>
<library name="Switch" urn="urn:adsk.eagle:library:16378657">
<description>DIP | Tactile Switches</description>
<packages>
<package name="CL-SB-12B-01T" urn="urn:adsk.eagle:footprint:49025906/2" library_version="7">
<description>Slide Switch SPDT Surface Mount </description>
<wire x1="-1.8" y1="0.8" x2="-1.8" y2="-0.8" width="0.127" layer="51"/>
<wire x1="-1.8" y1="-0.8" x2="1.8" y2="-0.8" width="0.127" layer="51"/>
<wire x1="1.8" y1="-0.8" x2="1.8" y2="0.8" width="0.127" layer="51"/>
<wire x1="1.8" y1="0.8" x2="-1.8" y2="0.8" width="0.127" layer="51"/>
<wire x1="-1.5" y1="0.5" x2="-1.5" y2="-0.5" width="0.127" layer="51"/>
<wire x1="-1.5" y1="-0.5" x2="0" y2="-0.5" width="0.127" layer="51"/>
<wire x1="0" y1="-0.5" x2="0" y2="0.5" width="0.127" layer="51"/>
<wire x1="0" y1="0.5" x2="-1.5" y2="0.5" width="0.127" layer="51"/>
<wire x1="-4.35" y1="1.85" x2="-4.35" y2="1.1" width="0.2" layer="21"/>
<wire x1="-4.35" y1="-1.1" x2="-4.35" y2="-1.85" width="0.2" layer="21"/>
<wire x1="-4.35" y1="-1.85" x2="-3.4" y2="-1.85" width="0.2" layer="21"/>
<wire x1="-1.65" y1="-1.85" x2="1.65" y2="-1.85" width="0.2" layer="21"/>
<wire x1="4.35" y1="-1.9" x2="3.4" y2="-1.9" width="0.2" layer="21"/>
<wire x1="4.35" y1="-1.9" x2="4.35" y2="-1.15" width="0.2" layer="21"/>
<wire x1="-4.35" y1="1.85" x2="-0.85" y2="1.85" width="0.2" layer="21"/>
<wire x1="0.85" y1="1.85" x2="4.35" y2="1.85" width="0.2" layer="21"/>
<wire x1="4.35" y1="1.85" x2="4.35" y2="1.15" width="0.2" layer="21"/>
<wire x1="3.8" y1="1.4" x2="4" y2="1.2" width="0.1" layer="51" curve="-90.000007"/>
<wire x1="4" y1="-1.2" x2="3.8" y2="-1.4" width="0.1" layer="51" curve="-90"/>
<wire x1="3.05" y1="1.6" x2="3.25" y2="1.4" width="0.1" layer="51" curve="90"/>
<wire x1="3.25" y1="-1.4" x2="3.05" y2="-1.6" width="0.1" layer="51" curve="90"/>
<wire x1="2" y1="-1.45" x2="1.75" y2="-1.45" width="0.1" layer="51" curve="180"/>
<wire x1="0.85" y1="1.45" x2="1.05" y2="1.65" width="0.1" layer="51" curve="90"/>
<wire x1="-1.75" y1="-1.45" x2="-2" y2="-1.45" width="0.1" layer="51" curve="180"/>
<wire x1="-2.05" y1="1.45" x2="-1.8" y2="1.45" width="0.1" layer="51" curve="180"/>
<wire x1="-3.05" y1="-1.6" x2="-3.25" y2="-1.4" width="0.1" layer="51" curve="90"/>
<wire x1="-4" y1="1.2" x2="-3.8" y2="1.4" width="0.1" layer="51" curve="-90.000006"/>
<wire x1="-3.8" y1="-1.4" x2="-4" y2="-1.2" width="0.1" layer="51" curve="-90"/>
<wire x1="4.25" y1="-1.75" x2="4.25" y2="1.75" width="0.1" layer="51"/>
<wire x1="4.25" y1="1.75" x2="0.3" y2="1.75" width="0.1" layer="51"/>
<wire x1="4" y1="1.2" x2="4" y2="-1.2" width="0.1" layer="51"/>
<wire x1="3.8" y1="-1.4" x2="3.25" y2="-1.4" width="0.1" layer="51"/>
<wire x1="3.25" y1="1.4" x2="3.8" y2="1.4" width="0.1" layer="51"/>
<wire x1="3.05" y1="1.75" x2="3.05" y2="1.6" width="0.1" layer="51"/>
<wire x1="3.05" y1="-1.6" x2="3.05" y2="-1.75" width="0.1" layer="51"/>
<wire x1="3.05" y1="-1.75" x2="2" y2="-1.75" width="0.1" layer="51"/>
<wire x1="2.8" y1="-1.75" x2="4.25" y2="-1.75" width="0.1" layer="51"/>
<wire x1="2.8" y1="-2.5" x2="2.8" y2="-1.75" width="0.1" layer="51"/>
<wire x1="2.2" y1="-1.75" x2="2.2" y2="-2.5" width="0.1" layer="51"/>
<wire x1="2.2" y1="-2.5" x2="2.8" y2="-2.5" width="0.1" layer="51"/>
<wire x1="2" y1="-1.75" x2="2" y2="-1.45" width="0.1" layer="51"/>
<wire x1="1.75" y1="-1.45" x2="-1.75" y2="-1.45" width="0.1" layer="51"/>
<wire x1="1.05" y1="1.75" x2="3.05" y2="1.75" width="0.1" layer="51"/>
<wire x1="1.05" y1="1.65" x2="1.05" y2="1.75" width="0.1" layer="51"/>
<wire x1="0.3" y1="2.5" x2="-0.3" y2="2.5" width="0.1" layer="51"/>
<wire x1="0.3" y1="1.75" x2="0.3" y2="2.5" width="0.1" layer="51"/>
<wire x1="-0.3" y1="2.5" x2="-0.3" y2="1.75" width="0.1" layer="51"/>
<wire x1="-0.3" y1="1.75" x2="-4.25" y2="1.75" width="0.1" layer="51"/>
<wire x1="-1.8" y1="1.45" x2="0.85" y2="1.45" width="0.1" layer="51"/>
<wire x1="-2" y1="-1.45" x2="-2" y2="-1.75" width="0.1" layer="51"/>
<wire x1="-2" y1="-1.75" x2="-3.05" y2="-1.75" width="0.1" layer="51"/>
<wire x1="-2.2" y1="-1.75" x2="2.2" y2="-1.75" width="0.1" layer="51"/>
<wire x1="-2.2" y1="-2.5" x2="-2.2" y2="-1.75" width="0.1" layer="51"/>
<wire x1="-2.8" y1="-1.75" x2="-2.8" y2="-2.5" width="0.1" layer="51"/>
<wire x1="-2.8" y1="-2.5" x2="-2.2" y2="-2.5" width="0.1" layer="51"/>
<wire x1="-3.05" y1="1.45" x2="-2.05" y2="1.45" width="0.1" layer="51"/>
<wire x1="-3.05" y1="1.4" x2="-3.05" y2="1.45" width="0.1" layer="51"/>
<wire x1="-3.05" y1="-1.75" x2="-3.05" y2="-1.6" width="0.1" layer="51"/>
<wire x1="-3.25" y1="-1.4" x2="-3.8" y2="-1.4" width="0.1" layer="51"/>
<wire x1="-3.8" y1="1.4" x2="-3.05" y2="1.4" width="0.1" layer="51"/>
<wire x1="-4" y1="-1.2" x2="-4" y2="1.2" width="0.1" layer="51"/>
<wire x1="-4.25" y1="-1.75" x2="-2.8" y2="-1.75" width="0.1" layer="51"/>
<wire x1="-4.25" y1="1.75" x2="-4.25" y2="-1.75" width="0.1" layer="51"/>
<smd name="1" x="-2.5" y="-2.2" dx="1.2" dy="1.4" layer="1"/>
<smd name="3" x="2.5" y="-2.2" dx="1.2" dy="1.4" layer="1"/>
<smd name="C" x="0" y="2.2" dx="1.2" dy="1.4" layer="1"/>
<polygon width="0.1524" layer="51" pour="solid">
<vertex x="-0.0127" y="0.4065375"/>
<vertex x="-0.0203375" y="0.3989"/>
<vertex x="-0.04834375" y="0.3873"/>
<vertex x="-1.4873" y="0.3873"/>
<vertex x="-1.4873" y="-0.4873"/>
<vertex x="-0.0127" y="-0.4873"/>
</polygon>
<polygon width="0.1524" layer="39" pour="solid">
<vertex x="-3.2354" y="-1.9568375"/>
<vertex x="-3.2238" y="-1.98484375"/>
<vertex x="-3.2238" y="-3.0238"/>
<vertex x="-1.7762" y="-3.0238"/>
<vertex x="-1.7762" y="-1.98484375"/>
<vertex x="-1.7646" y="-1.9568375"/>
<vertex x="-1.7431625" y="-1.9354"/>
<vertex x="-1.71515625" y="-1.9238"/>
<vertex x="1.71515625" y="-1.9238"/>
<vertex x="1.7431625" y="-1.9354"/>
<vertex x="1.7646" y="-1.9568375"/>
<vertex x="1.7762" y="-1.98484375"/>
<vertex x="1.7762" y="-3.0238"/>
<vertex x="3.2238" y="-3.0238"/>
<vertex x="3.2238" y="-2.08484375"/>
<vertex x="3.2354" y="-2.0568375"/>
<vertex x="3.2568375" y="-2.0354"/>
<vertex x="3.28484375" y="-2.0238"/>
<vertex x="4.4238" y="-2.0238"/>
<vertex x="4.4238" y="1.9238"/>
<vertex x="0.78484375" y="1.9238"/>
<vertex x="0.7568375" y="1.9354"/>
<vertex x="0.7354" y="1.9568375"/>
<vertex x="0.7238" y="1.98484375"/>
<vertex x="0.7238" y="3.0238"/>
<vertex x="-0.7238" y="3.0238"/>
<vertex x="-0.7238" y="1.98484375"/>
<vertex x="-0.7354" y="1.9568375"/>
<vertex x="-0.7568375" y="1.9354"/>
<vertex x="-0.78484375" y="1.9238"/>
<vertex x="-4.4238" y="1.9238"/>
<vertex x="-4.4238" y="-1.9238"/>
<vertex x="-3.28484375" y="-1.9238"/>
<vertex x="-3.2568375" y="-1.9354"/>
</polygon>
<text x="0" y="3.81" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-3.81" size="1.27" layer="27" align="center">&gt;VALUE</text>
<hole x="-3.4" y="0" drill="0.9"/>
<hole x="3.4" y="0" drill="0.9"/>
</package>
<package name="COM-10860" urn="urn:adsk.eagle:footprint:49025907/2" library_version="6">
<description>SMD Single-pole double-throw (SPDT) Slide switch </description>
<wire x1="-3.477" y1="0.427" x2="-3.477" y2="-0.427" width="0.2032" layer="21"/>
<wire x1="3.477" y1="0.427" x2="3.477" y2="-0.427" width="0.2032" layer="21"/>
<wire x1="2.7" y1="1.427" x2="-2.7" y2="1.427" width="0.2032" layer="21"/>
<wire x1="1.627" y1="-1.427" x2="-0.127" y2="-1.427" width="0.2032" layer="21"/>
<wire x1="3.850375" y1="1.3008875" x2="3.850375" y2="0.9008875" width="0.1" layer="51"/>
<wire x1="3.850375" y1="0.9008875" x2="3.350375" y2="0.9008875" width="0.1" layer="51"/>
<wire x1="3.850375" y1="-0.8991125" x2="3.850375" y2="-1.2991125" width="0.1" layer="51"/>
<wire x1="3.850375" y1="-1.2991125" x2="2.450375" y2="-1.2991125" width="0.1" layer="51"/>
<wire x1="3.350375" y1="0.9008875" x2="3.350375" y2="-0.8991125" width="0.1" layer="51"/>
<wire x1="3.350375" y1="-0.8991125" x2="3.850375" y2="-0.8991125" width="0.1" layer="51"/>
<wire x1="3.250375" y1="1.2008875" x2="1.400375" y2="1.2008875" width="0.1" layer="51"/>
<wire x1="3.250375" y1="-1.1991125" x2="3.250375" y2="1.2008875" width="0.1" layer="51"/>
<wire x1="2.450375" y1="-1.2991125" x2="2.450375" y2="-2.1991125" width="0.1" layer="51"/>
<wire x1="2.450375" y1="-2.1991125" x2="2.050375" y2="-2.1991125" width="0.1" layer="51"/>
<wire x1="2.050375" y1="-1.2991125" x2="-0.549625" y2="-1.2991125" width="0.1" layer="51"/>
<wire x1="2.050375" y1="-2.1991125" x2="2.050375" y2="-1.2991125" width="0.1" layer="51"/>
<wire x1="1.400375" y1="2.6008875" x2="1.400375" y2="1.3008875" width="0.1" layer="51"/>
<wire x1="1.400375" y1="1.3008875" x2="3.850375" y2="1.3008875" width="0.1" layer="51"/>
<wire x1="1.400375" y1="1.2008875" x2="1.400375" y2="1.194534375" width="0.1" layer="51"/>
<wire x1="1.400375" y1="1.194534375" x2="0.100375" y2="1.194534375" width="0.1" layer="51"/>
<wire x1="1.200375" y1="2.8008875" x2="1.400375" y2="2.6008875" width="0.1" layer="51"/>
<wire x1="0.300375" y1="2.8008875" x2="1.200375" y2="2.8008875" width="0.1" layer="51"/>
<wire x1="0.100375" y1="2.6008875" x2="0.300375" y2="2.8008875" width="0.1" layer="51"/>
<wire x1="0.100375" y1="1.3008875" x2="0.100375" y2="2.6008875" width="0.1" layer="51"/>
<wire x1="0.100375" y1="1.2008875" x2="-3.249625" y2="1.2008875" width="0.1" layer="51"/>
<wire x1="0.100375" y1="1.194534375" x2="0.100375" y2="1.2008875" width="0.1" layer="51"/>
<wire x1="-0.549625" y1="-1.2991125" x2="-0.549625" y2="-2.1991125" width="0.1" layer="51"/>
<wire x1="-0.549625" y1="-2.1991125" x2="-0.949625" y2="-2.1991125" width="0.1" layer="51"/>
<wire x1="-0.949625" y1="-1.2991125" x2="-2.049625" y2="-1.2991125" width="0.1" layer="51"/>
<wire x1="-0.949625" y1="-2.1991125" x2="-0.949625" y2="-1.2991125" width="0.1" layer="51"/>
<wire x1="-2.049625" y1="-1.2991125" x2="-2.049625" y2="-2.1991125" width="0.1" layer="51"/>
<wire x1="-2.049625" y1="-2.1991125" x2="-2.449625" y2="-2.1991125" width="0.1" layer="51"/>
<wire x1="-2.449625" y1="-1.2991125" x2="-3.849625" y2="-1.2991125" width="0.1" layer="51"/>
<wire x1="-2.449625" y1="-2.1991125" x2="-2.449625" y2="-1.2991125" width="0.1" layer="51"/>
<wire x1="-3.249625" y1="1.2008875" x2="-3.249625" y2="-1.1991125" width="0.1" layer="51"/>
<wire x1="-3.249625" y1="-1.1991125" x2="3.250375" y2="-1.1991125" width="0.1" layer="51"/>
<wire x1="-3.349625" y1="0.9008875" x2="-3.849625" y2="0.9008875" width="0.1" layer="51"/>
<wire x1="-3.349625" y1="-0.8991125" x2="-3.349625" y2="0.9008875" width="0.1" layer="51"/>
<wire x1="-3.849625" y1="1.3008875" x2="0.100375" y2="1.3008875" width="0.1" layer="51"/>
<wire x1="-3.849625" y1="0.9008875" x2="-3.849625" y2="1.3008875" width="0.1" layer="51"/>
<wire x1="-3.849625" y1="-0.8991125" x2="-3.349625" y2="-0.8991125" width="0.1" layer="51"/>
<wire x1="-3.849625" y1="-1.2991125" x2="-3.849625" y2="-0.8991125" width="0.1" layer="51"/>
<smd name="1" x="-2.25" y="-1.75" dx="0.7" dy="1.5" layer="1" rot="R180"/>
<smd name="2" x="-0.75" y="-1.75" dx="0.7" dy="1.5" layer="1" rot="R180"/>
<smd name="3" x="2.25" y="-1.75" dx="0.7" dy="1.5" layer="1" rot="R180"/>
<smd name="GND1" x="-3.65" y="1.1" dx="1" dy="0.8" layer="1"/>
<smd name="GND2" x="-3.65" y="-1.1" dx="1" dy="0.8" layer="1"/>
<smd name="GND3" x="3.65" y="1.1" dx="1" dy="0.8" layer="1"/>
<smd name="GND4" x="3.65" y="-1.1" dx="1" dy="0.8" layer="1"/>
<text x="0" y="3.81" size="1.27" layer="25" align="center">&gt;NAME</text>
<text x="0" y="-3.81" size="1.27" layer="27" align="center">&gt;VALUE</text>
<hole x="1.5" y="0" drill="0.9"/>
<hole x="-1.5" y="0" drill="0.9"/>
<polygon width="0.1524" layer="39" pour="solid">
<vertex x="-0.2431625" y="-1.5354"/>
<vertex x="-0.21515625" y="-1.5238"/>
<vertex x="1.71515625" y="-1.5238"/>
<vertex x="1.7431625" y="-1.5354"/>
<vertex x="1.7646" y="-1.5568375"/>
<vertex x="1.7762" y="-1.58484375"/>
<vertex x="1.7762" y="-2.6238"/>
<vertex x="2.7238" y="-2.6238"/>
<vertex x="2.7238" y="-1.68484375"/>
<vertex x="2.7354" y="-1.6568375"/>
<vertex x="2.7568375" y="-1.6354"/>
<vertex x="2.78484375" y="-1.6238"/>
<vertex x="4.3238" y="-1.6238"/>
<vertex x="4.3238" y="-0.5762"/>
<vertex x="3.68484375" y="-0.5762"/>
<vertex x="3.6568375" y="-0.5646"/>
<vertex x="3.6354" y="-0.5431625"/>
<vertex x="3.6238" y="-0.51515625"/>
<vertex x="3.6238" y="0.51515625"/>
<vertex x="3.6354" y="0.5431625"/>
<vertex x="3.6568375" y="0.5646"/>
<vertex x="3.68484375" y="0.5762"/>
<vertex x="4.3238" y="0.5762"/>
<vertex x="4.3238" y="1.6238"/>
<vertex x="1.58484375" y="1.6238"/>
<vertex x="1.5568375" y="1.6354"/>
<vertex x="1.5354" y="1.6568375"/>
<vertex x="1.5238" y="1.68484375"/>
<vertex x="1.5238" y="2.6684375"/>
<vertex x="1.2684375" y="2.9238"/>
<vertex x="0.2315625" y="2.9238"/>
<vertex x="-0.0238" y="2.6684375"/>
<vertex x="-0.0238" y="1.68484375"/>
<vertex x="-0.0354" y="1.6568375"/>
<vertex x="-0.0568375" y="1.6354"/>
<vertex x="-0.08484375" y="1.6238"/>
<vertex x="-4.3238" y="1.6238"/>
<vertex x="-4.3238" y="0.5762"/>
<vertex x="-3.68484375" y="0.5762"/>
<vertex x="-3.6568375" y="0.5646"/>
<vertex x="-3.6354" y="0.5431625"/>
<vertex x="-3.6238" y="0.51515625"/>
<vertex x="-3.6238" y="-0.51515625"/>
<vertex x="-3.6354" y="-0.5431625"/>
<vertex x="-3.6568375" y="-0.5646"/>
<vertex x="-3.68484375" y="-0.5762"/>
<vertex x="-4.3238" y="-0.5762"/>
<vertex x="-4.3238" y="-1.6238"/>
<vertex x="-3.0762" y="-1.6238"/>
<vertex x="-3.0762" y="-1.48484375"/>
<vertex x="-3.0646" y="-1.4568375"/>
<vertex x="-3.0431625" y="-1.4354"/>
<vertex x="-3.01515625" y="-1.4238"/>
<vertex x="-2.78484375" y="-1.4238"/>
<vertex x="-2.7568375" y="-1.4354"/>
<vertex x="-2.7354" y="-1.4568375"/>
<vertex x="-2.7238" y="-1.48484375"/>
<vertex x="-2.7238" y="-2.6238"/>
<vertex x="-1.7762" y="-2.6238"/>
<vertex x="-1.7762" y="-1.48484375"/>
<vertex x="-1.7646" y="-1.4568375"/>
<vertex x="-1.7431625" y="-1.4354"/>
<vertex x="-1.71515625" y="-1.4238"/>
<vertex x="-1.28484375" y="-1.4238"/>
<vertex x="-1.2568375" y="-1.4354"/>
<vertex x="-1.2354" y="-1.4568375"/>
<vertex x="-1.2238" y="-1.48484375"/>
<vertex x="-1.2238" y="-2.6238"/>
<vertex x="-0.2762" y="-2.6238"/>
<vertex x="-0.2762" y="-1.58484375"/>
<vertex x="-0.2646" y="-1.5568375"/>
</polygon>
</package>
</packages>
<packages3d>
<package3d name="CL-SB-12B-01T" urn="urn:adsk.eagle:package:49025929/4" type="model">
<description>Slide Switch SPDT Surface Mount </description>
<packageinstances>
<packageinstance name="CL-SB-12B-01T"/>
</packageinstances>
</package3d>
<package3d name="COM-10860" urn="urn:adsk.eagle:package:49025923/2" type="model">
<description>SMD Single-pole double-throw (SPDT) Slide switch </description>
<packageinstances>
<packageinstance name="COM-10860"/>
</packageinstances>
</package3d>
</packages3d>
<symbols>
<symbol name="SPDT" urn="urn:adsk.eagle:symbol:49025903/1" library_version="30">
<description>Single Pole Double Throw (SPDT) Switch</description>
<pin name="NC" x="-5.08" y="2.54" visible="pad" length="short" direction="pas"/>
<pin name="NO" x="-5.08" y="-2.54" visible="pad" length="short" direction="pas"/>
<pin name="COM" x="5.08" y="0" visible="pad" length="short" direction="pas" rot="R180"/>
<circle x="-1.905" y="2.54" radius="0.635" width="0.1524" layer="94"/>
<circle x="1.905" y="0" radius="0.635" width="0.1524" layer="94"/>
<circle x="-1.905" y="-2.54" radius="0.635" width="0.1524" layer="94"/>
<text x="0" y="5.08" size="1.778" layer="95" align="top-center">&gt;NAME</text>
<text x="0" y="-5.08" size="1.778" layer="96" align="bottom-center">&gt;VALUE</text>
<wire x1="-2.032" y1="1.778" x2="1.3208" y2="0.3048" width="0.1524" layer="94"/>
</symbol>
</symbols>
<devicesets>
<deviceset name="SPDT_SWITCH" urn="urn:adsk.eagle:component:49025932/4" prefix="S" library_version="30">
<description>SPDT Switches</description>
<gates>
<gate name="G$1" symbol="SPDT" x="0" y="0"/>
</gates>
<devices>
<device name="_CL-SB-12B-01T" package="CL-SB-12B-01T">
<connects>
<connect gate="G$1" pin="COM" pad="C"/>
<connect gate="G$1" pin="NC" pad="1"/>
<connect gate="G$1" pin="NO" pad="3"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:49025929/4"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="Switches" constant="no"/>
<attribute name="DATASHEET" value="https://www.nidec-components.com/e/catalog/switch/cl-sb.pdf" constant="no"/>
<attribute name="MANUFACTURER" value="Nidec Components Corporation" constant="no"/>
<attribute name="CATEGORY_L2" value="Slide Switches" constant="no"/>
<attribute name="CATEGORY_L3" value="SPDT" constant="no"/>
<attribute name="DESCRIPTION" value="Slide Switch SPDT Surface Mount" constant="no"/>
<attribute name="MPN" value="CL-SB-12B-01T" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="-40°C ~ 85°C" constant="no"/>
<attribute name="PACKAGE_SIZE" value="NA" constant="no"/>
<attribute name="PACKAGE" value="Surface Mount" constant="no"/>
<attribute name="PART_STATUS" value="Active" constant="no"/>
<attribute name="ROHS" value="Compliant" constant="no"/>
<attribute name="SERIES" value="CL-SB" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
</technology>
</technologies>
</device>
<device name="_COM-10860" package="COM-10860">
<connects>
<connect gate="G$1" pin="COM" pad="2"/>
<connect gate="G$1" pin="NC" pad="1"/>
<connect gate="G$1" pin="NO" pad="3"/>
</connects>
<package3dinstances>
<package3dinstance package3d_urn="urn:adsk.eagle:package:49025923/2"/>
</package3dinstances>
<technologies>
<technology name="">
<attribute name="CATEGORY_L1" value="Switches" constant="no"/>
<attribute name="DATASHEET" value="https://cdn.sparkfun.com/datasheets/Components/Switches/SLIDE.pdf" constant="no"/>
<attribute name="MANUFACTURER" value="SparkFun Electronics" constant="no"/>
<attribute name="CATEGORY_L2" value="Slide Switches" constant="no"/>
<attribute name="CATEGORY_L3" value="SPDT" constant="no"/>
<attribute name="DESCRIPTION" value="Slide Switch SPDT Surface Mount &amp; Right Angle" constant="no"/>
<attribute name="MPN" value="10860" constant="no"/>
<attribute name="OPERATING_TEMPERATURE" value="NA" constant="no"/>
<attribute name="PACKAGE_SIZE" value="NA" constant="no"/>
<attribute name="PACKAGE" value="Surface Mount" constant="no"/>
<attribute name="PART_STATUS" value="Active" constant="no"/>
<attribute name="ROHS" value="Compliant" constant="no"/>
<attribute name="SERIES" value="NA" constant="no"/>
<attribute name="THERMALLOSS" value="" constant="no"/>
</technology>
</technologies>
</device>
</devices>
</deviceset>
</devicesets>
</library>
</libraries>
<attributes>
</attributes>
<variantdefs>
</variantdefs>
<classes>
<class number="0" name="default" width="0" drill="0">
</class>
</classes>
<parts>
<part name="U2" library="MyElectronic_Lib" library_urn="urn:adsk.wipprod:fs.file:vf.ByWHATrXQmeulsNMfxdqBA" deviceset="PCA9306DCUR" device="DCU8"/>
<part name="U1" library="MyElectronic_Lib" library_urn="urn:adsk.wipprod:fs.file:vf.ByWHATrXQmeulsNMfxdqBA" deviceset="TCAN1044AVDRQ1.A" device="D0008A-IPC_A"/>
<part name="U3" library="MyElectronic_Lib" library_urn="urn:adsk.wipprod:fs.file:vf.ByWHATrXQmeulsNMfxdqBA" deviceset="SN74AXC2T45DCTR" device="SSOP_T45DCTR_TEX"/>
<part name="U4" library="MyElectronic_Lib" library_urn="urn:adsk.wipprod:fs.file:vf.ByWHATrXQmeulsNMfxdqBA" deviceset="TPS63020DSJR" device="DSJ14_2P85X1P58"/>
<part name="U5" library="MyElectronic_Lib" library_urn="urn:adsk.wipprod:fs.file:vf.ByWHATrXQmeulsNMfxdqBA" deviceset="CD74HC4051PWR" device="PW16"/>
<part name="U6" library="MyElectronic_Lib" library_urn="urn:adsk.wipprod:fs.file:vf.ByWHATrXQmeulsNMfxdqBA" deviceset="TS5A23157DGSR" device="DGS10"/>
<part name="CR1" library="MyElectronic_Lib" library_urn="urn:adsk.wipprod:fs.file:vf.ByWHATrXQmeulsNMfxdqBA" deviceset="USBLC6-2SC6" device="SOT23-6L_STM"/>
<part name="CR2" library="MyElectronic_Lib" library_urn="urn:adsk.wipprod:fs.file:vf.ByWHATrXQmeulsNMfxdqBA" deviceset="USBLC6-2SC6" device="SOT23-6L_STM"/>
<part name="CR3" library="MyElectronic_Lib" library_urn="urn:adsk.wipprod:fs.file:vf.ByWHATrXQmeulsNMfxdqBA" deviceset="USBLC6-2SC6" device="SOT23-6L_STM"/>
<part name="J1" library="MyElectronic_Lib" library_urn="urn:adsk.wipprod:fs.file:vf.ByWHATrXQmeulsNMfxdqBA" deviceset="22122041" device="CONN_A-4094-04A_MOL"/>
<part name="J2" library="MyElectronic_Lib" library_urn="urn:adsk.wipprod:fs.file:vf.ByWHATrXQmeulsNMfxdqBA" deviceset="22122041" device="CONN_A-4094-04A_MOL"/>
<part name="J3" library="MyElectronic_Lib" library_urn="urn:adsk.wipprod:fs.file:vf.ByWHATrXQmeulsNMfxdqBA" deviceset="22122041" device="CONN_A-4094-04A_MOL"/>
<part name="JP1" library="Connector" library_urn="urn:adsk.eagle:library:16378166" deviceset="PINHD-1X10" device="" package3d_urn="urn:adsk.eagle:package:51802615/2"/>
<part name="JP2" library="Connector" library_urn="urn:adsk.eagle:library:16378166" deviceset="PINHD-1X8" device="" package3d_urn="urn:adsk.eagle:package:51802583/2"/>
<part name="JP3" library="Connector" library_urn="urn:adsk.eagle:library:16378166" deviceset="PINHD-1X8" device="" package3d_urn="urn:adsk.eagle:package:51802583/2"/>
<part name="JP4" library="Connector" library_urn="urn:adsk.eagle:library:16378166" deviceset="PINHD-1X6" device="" package3d_urn="urn:adsk.eagle:package:51802562/2"/>
<part name="SUPPLY1" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+5V" device="" value="+5V"/>
<part name="SUPPLY3" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="C1" library="Tutorial - Fusion 360" library_urn="urn:adsk.eagle:library:16997205" deviceset="C" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16290895/5" technology="_" value="0.1uF"/>
<part name="C2" library="Tutorial - Fusion 360" library_urn="urn:adsk.eagle:library:16997205" deviceset="C" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16290895/5" technology="_" value="0.1uF"/>
<part name="R1" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16378568/8" technology="_" value="120"/>
<part name="R2" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16378568/8" technology="_" value="1.13M"/>
<part name="R5" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16378568/8" technology="_" value="330"/>
<part name="R7" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16378568/8" technology="_" value="330"/>
<part name="R8" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16378568/8" technology="_" value="330"/>
<part name="R9" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16378568/8" technology="_" value="330"/>
<part name="D1" library="Tinkercad" library_urn="urn:adsk.eagle:library:30890021" deviceset="LED_RADIAL" device="WHITE" package3d_urn="urn:adsk.eagle:package:16378509/3" technology="_" value="LED_WHITE"/>
<part name="D2" library="Tinkercad" library_urn="urn:adsk.eagle:library:30890021" deviceset="LED_RADIAL" device="WHITE" package3d_urn="urn:adsk.eagle:package:16378509/3" technology="_" value="LED_WHITE"/>
<part name="D3" library="Tinkercad" library_urn="urn:adsk.eagle:library:30890021" deviceset="LED_RADIAL" device="WHITE" package3d_urn="urn:adsk.eagle:package:16378509/3" technology="_" value="LED_WHITE"/>
<part name="D4" library="Tinkercad" library_urn="urn:adsk.eagle:library:30890021" deviceset="LED_RADIAL" device="WHITE" package3d_urn="urn:adsk.eagle:package:16378509/3" technology="_" value="LED_WHITE"/>
<part name="C3" library="Tutorial - Fusion 360" library_urn="urn:adsk.eagle:library:16997205" deviceset="C" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16290895/5" technology="_" value="0.1uF"/>
<part name="C4" library="Tutorial - Fusion 360" library_urn="urn:adsk.eagle:library:16997205" deviceset="C" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16290895/5" technology="_" value="0.1uF"/>
<part name="C5" library="Tutorial - Fusion 360" library_urn="urn:adsk.eagle:library:16997205" deviceset="C" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16290895/5" technology="_" value="0.1uF"/>
<part name="C6" library="Tutorial - Fusion 360" library_urn="urn:adsk.eagle:library:16997205" deviceset="C" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16290895/5" technology="_" value="0.1uF"/>
<part name="C7" library="Tutorial - Fusion 360" library_urn="urn:adsk.eagle:library:16997205" deviceset="C" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16290895/5" technology="_" value="0.1uF"/>
<part name="C8" library="Tutorial - Fusion 360" library_urn="urn:adsk.eagle:library:16997205" deviceset="C" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16290895/5" technology="_" value="0.1uF"/>
<part name="R10" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16378568/8" technology="_" value="100k"/>
<part name="S2" library="Switch" library_urn="urn:adsk.eagle:library:16378657" deviceset="SPDT_SWITCH" device="_CL-SB-12B-01T" package3d_urn="urn:adsk.eagle:package:49025929/4"/>
<part name="SUPPLY6" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY8" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+3.3V" device="" value="+3.3V"/>
<part name="SUPPLY9" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY10" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+3.3V" device="" value="+3.3V"/>
<part name="SUPPLY11" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+3.3V" device="" value="+3.3V"/>
<part name="SUPPLY12" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY14" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+3.3V" device="" value="+3.3V"/>
<part name="SUPPLY15" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY17" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+3.3V" device="" value="+3.3V"/>
<part name="SUPPLY18" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+5V" device="" value="+5V"/>
<part name="SUPPLY19" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY22" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+5V" device="" value="+5V"/>
<part name="SUPPLY23" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+5V" device="" value="+5V"/>
<part name="SUPPLY24" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY25" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="L2" library="Tinkercad" library_urn="urn:adsk.eagle:library:30890021" deviceset="INDUCTOR" device="CHIP-0402(1006-METRIC)" package3d_urn="urn:adsk.eagle:package:16378468/3" technology="_" value="2.2uH"/>
<part name="SUPPLY26" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY27" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY28" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY29" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+3.3V" device="" value="+3.3V"/>
<part name="SUPPLY30" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="R12" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16378568/8" technology="_" value="200k"/>
<part name="R13" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16378568/8" technology="_" value="806k"/>
<part name="R14" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16378568/8" technology="_" value="200k"/>
<part name="R15" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16378568/8" technology="_" value="523k"/>
<part name="R16" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16378568/8" technology="_" value="200k"/>
<part name="R17" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16378568/8" technology="_" value="1.8M"/>
<part name="R18" library="Resistor" library_urn="urn:adsk.eagle:library:16378527" deviceset="R" device="CHIP-0402(1005-METRIC)" package3d_urn="urn:adsk.eagle:package:16378568/8" technology="_" value="200k"/>
<part name="SUPPLY31" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY32" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY33" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY34" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY39" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY40" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+3.3V" device="" value="+3.3V"/>
<part name="SUPPLY41" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY42" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY43" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY49" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY50" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY51" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY52" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+5V" device="" value="+5V"/>
<part name="SUPPLY53" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY54" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY55" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY56" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+5V" device="" value="+5V"/>
<part name="SUPPLY57" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+3.3V" device="" value="+3.3V"/>
<part name="SUPPLY58" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY59" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY60" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY61" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY62" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+3.3V" device="" value="+3.3V"/>
<part name="SUPPLY63" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY64" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY65" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY66" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY67" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY68" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY69" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY70" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
<part name="SUPPLY71" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+5V" device="" value="+5V"/>
<part name="SUPPLY72" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+3.3V" device="" value="+3.3V"/>
<part name="SUPPLY73" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+3.3V" device="" value="+3.3V"/>
<part name="SUPPLY74" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+3.3V" device="" value="+3.3V"/>
<part name="SUPPLY75" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+3.3V" device="" value="+3.3V"/>
<part name="SUPPLY76" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="+3.3V" device="" value="+3.3V"/>
<part name="SUPPLY2" library="Power_Symbols" library_urn="urn:adsk.eagle:library:16502351" deviceset="GND" device="" value="GND"/>
</parts>
<sheets>
<sheet>
<plain>
</plain>
<instances>
<instance part="U2" gate="A" x="-299.72" y="485.14" smashed="yes">
<attribute name="NAME" x="-271.4254" y="494.2586" size="2.083" layer="95" ratio="6"/>
<attribute name="VALUE" x="-282.2248" y="491.7186" size="2.083" layer="96" ratio="6"/>
</instance>
<instance part="U1" gate="A" x="-284.48" y="548.64" smashed="yes">
<attribute name="NAME" x="-266.3454" y="557.7586" size="2.083" layer="95" ratio="6"/>
<attribute name="VALUE" x="-287.3048" y="555.2186" size="2.083" layer="96" ratio="6"/>
</instance>
<instance part="U3" gate="A" x="-287.02" y="426.72" smashed="yes">
<attribute name="NAME" x="-271.4254" y="435.8386" size="2.083" layer="95" ratio="6"/>
<attribute name="VALUE" x="-292.3848" y="433.2986" size="2.083" layer="96" ratio="6"/>
</instance>
<instance part="U4" gate="A" x="-119.38" y="556.26" smashed="yes">
<attribute name="NAME" x="-91.0854" y="565.3786" size="2.083" layer="95" ratio="6"/>
<attribute name="VALUE" x="-109.5048" y="562.8386" size="2.083" layer="96" ratio="6"/>
</instance>
<instance part="U5" gate="A" x="-134.62" y="490.22" smashed="yes">
<attribute name="NAME" x="-111.4054" y="499.3386" size="2.083" layer="95" ratio="6"/>
<attribute name="VALUE" x="-112.0448" y="496.7986" size="2.083" layer="96" ratio="6"/>
</instance>
<instance part="U6" gate="A" x="-132.08" y="421.64" smashed="yes">
<attribute name="NAME" x="-108.8654" y="430.7586" size="2.083" layer="95" ratio="6"/>
<attribute name="VALUE" x="-109.5048" y="428.2186" size="2.083" layer="96" ratio="6"/>
</instance>
<instance part="CR1" gate="A" x="68.58" y="546.1" smashed="yes">
<attribute name="NAME" x="80.3646" y="552.6786" size="2.083" layer="95" ratio="6"/>
<attribute name="VALUE" x="67.0252" y="550.1386" size="2.083" layer="96" ratio="6"/>
</instance>
<instance part="CR2" gate="A" x="68.58" y="505.46" smashed="yes">
<attribute name="NAME" x="80.3646" y="512.0386" size="2.083" layer="95" ratio="6"/>
<attribute name="VALUE" x="67.0252" y="509.4986" size="2.083" layer="96" ratio="6"/>
</instance>
<instance part="CR3" gate="A" x="68.58" y="464.82" smashed="yes">
<attribute name="NAME" x="80.3646" y="471.3986" size="2.083" layer="95" ratio="6"/>
<attribute name="VALUE" x="67.0252" y="468.8586" size="2.083" layer="96" ratio="6"/>
</instance>
<instance part="J1" gate="A" x="198.12" y="548.64" smashed="yes">
<attribute name="NAME" x="202.2846" y="553.9486" size="2.083" layer="95" ratio="6"/>
</instance>
<instance part="J2" gate="A" x="198.12" y="518.16" smashed="yes">
<attribute name="NAME" x="202.2846" y="523.4686" size="2.083" layer="95" ratio="6"/>
</instance>
<instance part="J3" gate="A" x="198.12" y="487.68" smashed="yes">
<attribute name="NAME" x="202.2846" y="492.9886" size="2.083" layer="95" ratio="6"/>
</instance>
<instance part="JP1" gate="A" x="325.12" y="535.94" smashed="yes">
<attribute name="NAME" x="325.12" y="551.18" size="1.778" layer="95" align="top-center"/>
<attribute name="VALUE" x="325.12" y="518.16" size="1.778" layer="96" align="bottom-center"/>
</instance>
<instance part="JP2" gate="A" x="325.12" y="487.68" smashed="yes">
<attribute name="NAME" x="325.12" y="502.92" size="1.778" layer="95" align="top-center"/>
<attribute name="VALUE" x="325.12" y="474.98" size="1.778" layer="96" align="bottom-center"/>
</instance>
<instance part="JP3" gate="A" x="276.86" y="538.48" smashed="yes">
<attribute name="NAME" x="276.86" y="553.72" size="1.778" layer="95" align="top-center"/>
<attribute name="VALUE" x="276.86" y="525.78" size="1.778" layer="96" align="bottom-center"/>
</instance>
<instance part="JP4" gate="A" x="274.32" y="482.6" smashed="yes">
<attribute name="NAME" x="274.32" y="495.3" size="1.778" layer="95" align="top-center"/>
<attribute name="VALUE" x="274.32" y="472.44" size="1.778" layer="96" align="bottom-center"/>
</instance>
<instance part="SUPPLY1" gate="G$1" x="-292.1" y="553.72" smashed="yes">
<attribute name="VALUE" x="-292.1" y="558.8" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY3" gate="G$1" x="-53.34" y="459.74" smashed="yes">
<attribute name="VALUE" x="-53.34" y="457.2" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="C1" gate="G$1" x="403.86" y="439.42" smashed="yes">
<attribute name="NAME" x="406.4" y="441.96" size="1.778" layer="95"/>
<attribute name="VALUE" x="406.4" y="439.42" size="1.778" layer="96"/>
</instance>
<instance part="C2" gate="G$1" x="388.62" y="439.42" smashed="yes">
<attribute name="NAME" x="391.16" y="441.96" size="1.778" layer="95"/>
<attribute name="VALUE" x="391.16" y="439.42" size="1.778" layer="96"/>
</instance>
<instance part="R1" gate="G$1" x="-71.12" y="421.64" smashed="yes">
<attribute name="NAME" x="-71.12" y="424.18" size="1.778" layer="95" align="bottom-center"/>
<attribute name="VALUE" x="-71.12" y="419.1" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="R2" gate="G$1" x="-53.34" y="495.3" smashed="yes" rot="R90">
<attribute name="NAME" x="-55.88" y="495.3" size="1.778" layer="95" rot="R90" align="bottom-center"/>
<attribute name="VALUE" x="-50.8" y="495.3" size="1.778" layer="96" rot="R90" align="top-center"/>
</instance>
<instance part="R5" gate="G$1" x="383.54" y="482.6" smashed="yes">
<attribute name="NAME" x="383.54" y="485.14" size="1.778" layer="95" align="bottom-center"/>
<attribute name="VALUE" x="383.54" y="480.06" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="R7" gate="G$1" x="383.54" y="520.7" smashed="yes">
<attribute name="NAME" x="383.54" y="523.24" size="1.778" layer="95" align="bottom-center"/>
<attribute name="VALUE" x="383.54" y="518.16" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="R8" gate="G$1" x="383.54" y="502.92" smashed="yes">
<attribute name="NAME" x="383.54" y="505.46" size="1.778" layer="95" align="bottom-center"/>
<attribute name="VALUE" x="383.54" y="500.38" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="R9" gate="G$1" x="383.54" y="538.48" smashed="yes">
<attribute name="NAME" x="383.54" y="541.02" size="1.778" layer="95" align="bottom-center"/>
<attribute name="VALUE" x="383.54" y="535.94" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="D1" gate="G$1" x="403.86" y="538.48" smashed="yes">
<attribute name="NAME" x="402.59" y="534.416" size="1.778" layer="95" rot="R180" align="top-right"/>
<attribute name="VALUE" x="402.59" y="532.13" size="1.778" layer="96" rot="R180" align="top-right"/>
</instance>
<instance part="D2" gate="G$1" x="403.86" y="520.7" smashed="yes">
<attribute name="NAME" x="402.59" y="516.636" size="1.778" layer="95" rot="R180" align="top-right"/>
<attribute name="VALUE" x="402.59" y="514.35" size="1.778" layer="96" rot="R180" align="top-right"/>
</instance>
<instance part="D3" gate="G$1" x="403.86" y="502.92" smashed="yes">
<attribute name="NAME" x="402.59" y="498.856" size="1.778" layer="95" rot="R180" align="top-right"/>
<attribute name="VALUE" x="402.59" y="496.57" size="1.778" layer="96" rot="R180" align="top-right"/>
</instance>
<instance part="D4" gate="G$1" x="403.86" y="482.6" smashed="yes">
<attribute name="NAME" x="402.59" y="478.536" size="1.778" layer="95" rot="R180" align="top-right"/>
<attribute name="VALUE" x="402.59" y="476.25" size="1.778" layer="96" rot="R180" align="top-right"/>
</instance>
<instance part="C3" gate="G$1" x="373.38" y="439.42" smashed="yes">
<attribute name="NAME" x="375.92" y="441.96" size="1.778" layer="95"/>
<attribute name="VALUE" x="375.92" y="439.42" size="1.778" layer="96"/>
</instance>
<instance part="C4" gate="G$1" x="358.14" y="439.42" smashed="yes">
<attribute name="NAME" x="360.68" y="441.96" size="1.778" layer="95"/>
<attribute name="VALUE" x="360.68" y="439.42" size="1.778" layer="96"/>
</instance>
<instance part="C5" gate="G$1" x="342.9" y="439.42" smashed="yes">
<attribute name="NAME" x="345.44" y="441.96" size="1.778" layer="95"/>
<attribute name="VALUE" x="345.44" y="439.42" size="1.778" layer="96"/>
</instance>
<instance part="C6" gate="G$1" x="325.12" y="439.42" smashed="yes">
<attribute name="NAME" x="327.66" y="441.96" size="1.778" layer="95"/>
<attribute name="VALUE" x="327.66" y="439.42" size="1.778" layer="96"/>
</instance>
<instance part="C7" gate="G$1" x="307.34" y="439.42" smashed="yes">
<attribute name="NAME" x="309.88" y="441.96" size="1.778" layer="95"/>
<attribute name="VALUE" x="309.88" y="439.42" size="1.778" layer="96"/>
</instance>
<instance part="C8" gate="G$1" x="289.56" y="439.42" smashed="yes">
<attribute name="NAME" x="292.1" y="441.96" size="1.778" layer="95"/>
<attribute name="VALUE" x="292.1" y="439.42" size="1.778" layer="96"/>
</instance>
<instance part="R10" gate="G$1" x="228.6" y="431.8" smashed="yes" rot="R270">
<attribute name="NAME" x="231.14" y="431.8" size="1.778" layer="95" rot="R270" align="bottom-center"/>
<attribute name="VALUE" x="226.06" y="431.8" size="1.778" layer="96" rot="R270" align="top-center"/>
</instance>
<instance part="S2" gate="G$1" x="236.22" y="439.42" smashed="yes">
<attribute name="NAME" x="236.22" y="444.5" size="1.778" layer="95" align="top-center"/>
<attribute name="VALUE" x="223.52" y="447.04" size="1.778" layer="96" align="bottom-center"/>
</instance>
<instance part="SUPPLY6" gate="G$1" x="-241.3" y="520.7" smashed="yes">
<attribute name="VALUE" x="-241.3" y="518.16" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY8" gate="G$1" x="-299.72" y="548.64" smashed="yes">
<attribute name="VALUE" x="-299.72" y="553.72" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY9" gate="G$1" x="-287.02" y="520.7" smashed="yes">
<attribute name="VALUE" x="-287.02" y="518.16" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY10" gate="G$1" x="-307.34" y="490.22" smashed="yes">
<attribute name="VALUE" x="-307.34" y="495.3" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY11" gate="G$1" x="-228.6" y="490.22" smashed="yes">
<attribute name="VALUE" x="-228.6" y="495.3" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY12" gate="G$1" x="-302.26" y="492.76" smashed="yes">
<attribute name="VALUE" x="-302.26" y="490.22" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY14" gate="G$1" x="-299.72" y="431.8" smashed="yes">
<attribute name="VALUE" x="-299.72" y="436.88" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY15" gate="G$1" x="-299.72" y="411.48" smashed="yes">
<attribute name="VALUE" x="-299.72" y="408.94" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY17" gate="G$1" x="-236.22" y="411.48" smashed="yes">
<attribute name="VALUE" x="-236.22" y="416.56" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY18" gate="G$1" x="-127" y="561.34" smashed="yes">
<attribute name="VALUE" x="-127" y="566.42" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY19" gate="G$1" x="-127" y="533.4" smashed="yes">
<attribute name="VALUE" x="-127" y="530.86" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY22" gate="G$1" x="-25.4" y="553.72" smashed="yes">
<attribute name="VALUE" x="-25.4" y="558.8" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY23" gate="G$1" x="-17.78" y="553.72" smashed="yes">
<attribute name="VALUE" x="-17.78" y="558.8" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY24" gate="G$1" x="-33.02" y="561.34" smashed="yes">
<attribute name="VALUE" x="-33.02" y="558.8" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY25" gate="G$1" x="-45.72" y="561.34" smashed="yes">
<attribute name="VALUE" x="-45.72" y="558.8" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="L2" gate="G$1" x="-88.9" y="528.32" smashed="yes">
<attribute name="NAME" x="-88.9" y="530.86" size="1.778" layer="95" align="center"/>
<attribute name="VALUE" x="-88.9" y="525.78" size="1.778" layer="96" align="center"/>
</instance>
<instance part="SUPPLY26" gate="G$1" x="-134.62" y="464.82" smashed="yes">
<attribute name="VALUE" x="-134.62" y="462.28" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY27" gate="G$1" x="-142.24" y="464.82" smashed="yes">
<attribute name="VALUE" x="-142.24" y="462.28" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY28" gate="G$1" x="-149.86" y="464.82" smashed="yes">
<attribute name="VALUE" x="-149.86" y="462.28" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY29" gate="G$1" x="-73.66" y="492.76" smashed="yes">
<attribute name="VALUE" x="-73.66" y="497.84" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY30" gate="G$1" x="-73.66" y="467.36" smashed="yes">
<attribute name="VALUE" x="-73.66" y="464.82" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="R12" gate="G$1" x="-53.34" y="472.44" smashed="yes" rot="R90">
<attribute name="NAME" x="-55.88" y="472.44" size="1.778" layer="95" rot="R90" align="bottom-center"/>
<attribute name="VALUE" x="-50.8" y="472.44" size="1.778" layer="96" rot="R90" align="top-center"/>
</instance>
<instance part="R13" gate="G$1" x="-40.64" y="495.3" smashed="yes" rot="R90">
<attribute name="NAME" x="-43.18" y="495.3" size="1.778" layer="95" rot="R90" align="bottom-center"/>
<attribute name="VALUE" x="-38.1" y="495.3" size="1.778" layer="96" rot="R90" align="top-center"/>
</instance>
<instance part="R14" gate="G$1" x="-40.64" y="472.44" smashed="yes" rot="R90">
<attribute name="NAME" x="-43.18" y="472.44" size="1.778" layer="95" rot="R90" align="bottom-center"/>
<attribute name="VALUE" x="-38.1" y="472.44" size="1.778" layer="96" rot="R90" align="top-center"/>
</instance>
<instance part="R15" gate="G$1" x="-27.94" y="495.3" smashed="yes" rot="R90">
<attribute name="NAME" x="-30.48" y="495.3" size="1.778" layer="95" rot="R90" align="bottom-center"/>
<attribute name="VALUE" x="-25.4" y="495.3" size="1.778" layer="96" rot="R90" align="top-center"/>
</instance>
<instance part="R16" gate="G$1" x="-27.94" y="472.44" smashed="yes" rot="R90">
<attribute name="NAME" x="-30.48" y="472.44" size="1.778" layer="95" rot="R90" align="bottom-center"/>
<attribute name="VALUE" x="-25.4" y="472.44" size="1.778" layer="96" rot="R90" align="top-center"/>
</instance>
<instance part="R17" gate="G$1" x="-15.24" y="495.3" smashed="yes" rot="R90">
<attribute name="NAME" x="-17.78" y="495.3" size="1.778" layer="95" rot="R90" align="bottom-center"/>
<attribute name="VALUE" x="-12.7" y="495.3" size="1.778" layer="96" rot="R90" align="top-center"/>
</instance>
<instance part="R18" gate="G$1" x="-15.24" y="472.44" smashed="yes" rot="R90">
<attribute name="NAME" x="-17.78" y="472.44" size="1.778" layer="95" rot="R90" align="bottom-center"/>
<attribute name="VALUE" x="-12.7" y="472.44" size="1.778" layer="96" rot="R90" align="top-center"/>
</instance>
<instance part="SUPPLY31" gate="G$1" x="-40.64" y="459.74" smashed="yes">
<attribute name="VALUE" x="-40.64" y="457.2" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY32" gate="G$1" x="-27.94" y="459.74" smashed="yes">
<attribute name="VALUE" x="-27.94" y="457.2" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY33" gate="G$1" x="-15.24" y="459.74" smashed="yes">
<attribute name="VALUE" x="-15.24" y="457.2" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY34" gate="G$1" x="403.86" y="426.72" smashed="yes">
<attribute name="VALUE" x="403.86" y="424.18" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY39" gate="G$1" x="-139.7" y="403.86" smashed="yes">
<attribute name="VALUE" x="-139.7" y="401.32" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY40" gate="G$1" x="-50.8" y="426.72" smashed="yes">
<attribute name="VALUE" x="-50.8" y="431.8" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY41" gate="G$1" x="45.72" y="528.32" smashed="yes">
<attribute name="VALUE" x="45.72" y="525.78" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY42" gate="G$1" x="45.72" y="492.76" smashed="yes">
<attribute name="VALUE" x="45.72" y="490.22" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY43" gate="G$1" x="48.26" y="449.58" smashed="yes">
<attribute name="VALUE" x="48.26" y="447.04" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY49" gate="G$1" x="187.96" y="535.94" smashed="yes">
<attribute name="VALUE" x="187.96" y="533.4" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY50" gate="G$1" x="187.96" y="502.92" smashed="yes">
<attribute name="VALUE" x="187.96" y="500.38" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY51" gate="G$1" x="187.96" y="472.44" smashed="yes">
<attribute name="VALUE" x="187.96" y="469.9" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY52" gate="G$1" x="187.96" y="490.22" smashed="yes">
<attribute name="VALUE" x="187.96" y="495.3" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY53" gate="G$1" x="302.26" y="533.4" smashed="yes">
<attribute name="VALUE" x="302.26" y="530.86" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY54" gate="G$1" x="269.24" y="523.24" smashed="yes">
<attribute name="VALUE" x="269.24" y="520.7" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY55" gate="G$1" x="261.62" y="523.24" smashed="yes">
<attribute name="VALUE" x="261.62" y="520.7" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY56" gate="G$1" x="261.62" y="548.64" smashed="yes">
<attribute name="VALUE" x="261.62" y="553.72" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY57" gate="G$1" x="266.7" y="543.56" smashed="yes">
<attribute name="VALUE" x="266.7" y="548.64" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY58" gate="G$1" x="421.64" y="477.52" smashed="yes">
<attribute name="VALUE" x="421.64" y="474.98" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY59" gate="G$1" x="421.64" y="497.84" smashed="yes">
<attribute name="VALUE" x="421.64" y="495.3" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY60" gate="G$1" x="421.64" y="515.62" smashed="yes">
<attribute name="VALUE" x="421.64" y="513.08" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY61" gate="G$1" x="421.64" y="533.4" smashed="yes">
<attribute name="VALUE" x="421.64" y="530.86" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY62" gate="G$1" x="248.92" y="444.5" smashed="yes">
<attribute name="VALUE" x="248.92" y="449.58" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY63" gate="G$1" x="228.6" y="421.64" smashed="yes">
<attribute name="VALUE" x="228.6" y="419.1" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY64" gate="G$1" x="388.62" y="426.72" smashed="yes">
<attribute name="VALUE" x="388.62" y="424.18" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY65" gate="G$1" x="373.38" y="426.72" smashed="yes">
<attribute name="VALUE" x="373.38" y="424.18" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY66" gate="G$1" x="358.14" y="426.72" smashed="yes">
<attribute name="VALUE" x="358.14" y="424.18" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY67" gate="G$1" x="342.9" y="426.72" smashed="yes">
<attribute name="VALUE" x="342.9" y="424.18" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY68" gate="G$1" x="325.12" y="426.72" smashed="yes">
<attribute name="VALUE" x="325.12" y="424.18" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY69" gate="G$1" x="307.34" y="426.72" smashed="yes">
<attribute name="VALUE" x="307.34" y="424.18" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY70" gate="G$1" x="289.56" y="426.72" smashed="yes">
<attribute name="VALUE" x="289.56" y="424.18" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY71" gate="G$1" x="403.86" y="449.58" smashed="yes">
<attribute name="VALUE" x="403.86" y="454.66" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY72" gate="G$1" x="388.62" y="449.58" smashed="yes">
<attribute name="VALUE" x="388.62" y="454.66" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY73" gate="G$1" x="373.38" y="449.58" smashed="yes">
<attribute name="VALUE" x="373.38" y="454.66" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY74" gate="G$1" x="342.9" y="449.58" smashed="yes">
<attribute name="VALUE" x="342.9" y="454.66" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY75" gate="G$1" x="307.34" y="449.58" smashed="yes">
<attribute name="VALUE" x="307.34" y="454.66" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY76" gate="G$1" x="289.56" y="449.58" smashed="yes">
<attribute name="VALUE" x="289.56" y="454.66" size="1.778" layer="96" align="top-center"/>
</instance>
<instance part="SUPPLY2" gate="G$1" x="-134.62" y="403.86" smashed="yes">
<attribute name="VALUE" x="-134.62" y="401.32" size="1.778" layer="96" align="top-center"/>
</instance>
</instances>
<busses>
</busses>
<nets>
<net name="+5V" class="0">
<segment>
<pinref part="U1" gate="A" pin="VCC"/>
<wire x1="-284.48" y1="548.64" x2="-292.1" y2="548.64" width="0.1524" layer="91"/>
<wire x1="-292.1" y1="548.64" x2="-292.1" y2="553.72" width="0.1524" layer="91"/>
<pinref part="SUPPLY1" gate="G$1" pin="+5V"/>
</segment>
<segment>
<pinref part="U4" gate="A" pin="VINA"/>
<wire x1="-116.84" y1="556.26" x2="-127" y2="556.26" width="0.1524" layer="91"/>
<wire x1="-127" y1="556.26" x2="-127" y2="561.34" width="0.1524" layer="91"/>
<pinref part="SUPPLY18" gate="G$1" pin="+5V"/>
</segment>
<segment>
<pinref part="U4" gate="A" pin="VIN"/>
<wire x1="-55.88" y1="546.1" x2="-25.4" y2="546.1" width="0.1524" layer="91"/>
<wire x1="-25.4" y1="546.1" x2="-25.4" y2="553.72" width="0.1524" layer="91"/>
<pinref part="SUPPLY22" gate="G$1" pin="+5V"/>
</segment>
<segment>
<pinref part="U4" gate="A" pin="VIN_2"/>
<wire x1="-55.88" y1="543.56" x2="-17.78" y2="543.56" width="0.1524" layer="91"/>
<wire x1="-17.78" y1="543.56" x2="-17.78" y2="553.72" width="0.1524" layer="91"/>
<pinref part="SUPPLY23" gate="G$1" pin="+5V"/>
</segment>
<segment>
<pinref part="SUPPLY52" gate="G$1" pin="+5V"/>
<wire x1="187.96" y1="490.22" x2="187.96" y2="487.68" width="0.1524" layer="91"/>
<wire x1="187.96" y1="487.68" x2="198.12" y2="487.68" width="0.1524" layer="91"/>
<pinref part="J3" gate="A" pin="1"/>
</segment>
<segment>
<pinref part="JP3" gate="A" pin="5"/>
<wire x1="271.78" y1="538.48" x2="261.62" y2="538.48" width="0.1524" layer="91"/>
<wire x1="261.62" y1="538.48" x2="261.62" y2="548.64" width="0.1524" layer="91"/>
<pinref part="SUPPLY56" gate="G$1" pin="+5V"/>
</segment>
<segment>
<pinref part="SUPPLY71" gate="G$1" pin="+5V"/>
<wire x1="403.86" y1="449.58" x2="403.86" y2="441.96" width="0.1524" layer="91"/>
<pinref part="C1" gate="G$1" pin="1"/>
</segment>
</net>
<net name="+3.3V" class="0">
<segment>
<pinref part="SUPPLY8" gate="G$1" pin="+3.3V"/>
<wire x1="-299.72" y1="548.64" x2="-299.72" y2="546.1" width="0.1524" layer="91"/>
<wire x1="-299.72" y1="546.1" x2="-284.48" y2="546.1" width="0.1524" layer="91"/>
<pinref part="U1" gate="A" pin="VIO"/>
</segment>
<segment>
<pinref part="U2" gate="A" pin="VREF1"/>
<wire x1="-297.18" y1="482.6" x2="-307.34" y2="482.6" width="0.1524" layer="91"/>
<wire x1="-307.34" y1="482.6" x2="-307.34" y2="490.22" width="0.1524" layer="91"/>
<pinref part="SUPPLY10" gate="G$1" pin="+3.3V"/>
</segment>
<segment>
<pinref part="U2" gate="A" pin="EN"/>
<wire x1="-236.22" y1="485.14" x2="-228.6" y2="485.14" width="0.1524" layer="91"/>
<wire x1="-228.6" y1="485.14" x2="-228.6" y2="490.22" width="0.1524" layer="91"/>
<pinref part="SUPPLY11" gate="G$1" pin="+3.3V"/>
</segment>
<segment>
<pinref part="U3" gate="A" pin="VCCA"/>
<wire x1="-284.48" y1="426.72" x2="-299.72" y2="426.72" width="0.1524" layer="91"/>
<wire x1="-299.72" y1="426.72" x2="-299.72" y2="431.8" width="0.1524" layer="91"/>
<pinref part="SUPPLY14" gate="G$1" pin="+3.3V"/>
</segment>
<segment>
<pinref part="U3" gate="A" pin="DIR"/>
<wire x1="-248.92" y1="419.1" x2="-243.84" y2="419.1" width="0.1524" layer="91"/>
<wire x1="-243.84" y1="419.1" x2="-243.84" y2="408.94" width="0.1524" layer="91"/>
<wire x1="-243.84" y1="408.94" x2="-236.22" y2="408.94" width="0.1524" layer="91"/>
<wire x1="-236.22" y1="408.94" x2="-236.22" y2="411.48" width="0.1524" layer="91"/>
<pinref part="SUPPLY17" gate="G$1" pin="+3.3V"/>
</segment>
<segment>
<pinref part="U5" gate="A" pin="VCC"/>
<wire x1="-81.28" y1="490.22" x2="-73.66" y2="490.22" width="0.1524" layer="91"/>
<wire x1="-73.66" y1="490.22" x2="-73.66" y2="492.76" width="0.1524" layer="91"/>
<pinref part="SUPPLY29" gate="G$1" pin="+3.3V"/>
</segment>
<segment>
<pinref part="U6" gate="A" pin="V+"/>
<wire x1="-78.74" y1="416.56" x2="-50.8" y2="416.56" width="0.1524" layer="91"/>
<wire x1="-50.8" y1="416.56" x2="-50.8" y2="426.72" width="0.1524" layer="91"/>
<pinref part="SUPPLY40" gate="G$1" pin="+3.3V"/>
</segment>
<segment>
<pinref part="JP3" gate="A" pin="4"/>
<wire x1="271.78" y1="541.02" x2="266.7" y2="541.02" width="0.1524" layer="91"/>
<wire x1="266.7" y1="541.02" x2="266.7" y2="543.56" width="0.1524" layer="91"/>
<pinref part="SUPPLY57" gate="G$1" pin="+3.3V"/>
</segment>
<segment>
<pinref part="SUPPLY62" gate="G$1" pin="+3.3V"/>
<wire x1="248.92" y1="444.5" x2="248.92" y2="439.42" width="0.1524" layer="91"/>
<wire x1="248.92" y1="439.42" x2="241.3" y2="439.42" width="0.1524" layer="91"/>
<pinref part="S2" gate="G$1" pin="COM"/>
</segment>
<segment>
<pinref part="C2" gate="G$1" pin="1"/>
<wire x1="388.62" y1="441.96" x2="388.62" y2="449.58" width="0.1524" layer="91"/>
<pinref part="SUPPLY72" gate="G$1" pin="+3.3V"/>
</segment>
<segment>
<pinref part="SUPPLY73" gate="G$1" pin="+3.3V"/>
<wire x1="373.38" y1="449.58" x2="373.38" y2="441.96" width="0.1524" layer="91"/>
<pinref part="C3" gate="G$1" pin="1"/>
</segment>
<segment>
<pinref part="C5" gate="G$1" pin="1"/>
<wire x1="342.9" y1="441.96" x2="342.9" y2="449.58" width="0.1524" layer="91"/>
<pinref part="SUPPLY74" gate="G$1" pin="+3.3V"/>
</segment>
<segment>
<pinref part="SUPPLY75" gate="G$1" pin="+3.3V"/>
<wire x1="307.34" y1="449.58" x2="307.34" y2="441.96" width="0.1524" layer="91"/>
<pinref part="C7" gate="G$1" pin="1"/>
</segment>
<segment>
<pinref part="SUPPLY76" gate="G$1" pin="+3.3V"/>
<wire x1="289.56" y1="449.58" x2="289.56" y2="441.96" width="0.1524" layer="91"/>
<pinref part="C8" gate="G$1" pin="1"/>
</segment>
</net>
<net name="CAN_H" class="0">
<segment>
<pinref part="U1" gate="A" pin="CANH"/>
<wire x1="-243.84" y1="548.64" x2="-238.76" y2="548.64" width="0.1524" layer="91"/>
<label x="-236.22" y="548.64" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="U6" gate="A" pin="NO1"/>
<wire x1="-129.54" y1="419.1" x2="-134.62" y2="419.1" width="0.1524" layer="91"/>
<label x="-144.78" y="419.1" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="CR3" gate="A" pin="1"/>
<wire x1="71.12" y1="464.82" x2="68.58" y2="464.82" width="0.1524" layer="91"/>
<label x="58.42" y="464.82" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="CR3" gate="A" pin="6"/>
<wire x1="99.06" y1="464.82" x2="101.6" y2="464.82" width="0.1524" layer="91"/>
<label x="104.14" y="464.82" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J3" gate="A" pin="2"/>
<wire x1="198.12" y1="485.14" x2="195.58" y2="485.14" width="0.1524" layer="91"/>
<label x="185.42" y="485.14" size="1.778" layer="95"/>
</segment>
</net>
<net name="CAN_L" class="0">
<segment>
<pinref part="U1" gate="A" pin="CANL"/>
<wire x1="-243.84" y1="541.02" x2="-238.76" y2="541.02" width="0.1524" layer="91"/>
<label x="-236.22" y="541.02" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="R1" gate="G$1" pin="2"/>
<wire x1="-66.04" y1="421.64" x2="-63.5" y2="421.64" width="0.1524" layer="91"/>
<label x="-63.5" y="421.64" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="CR3" gate="A" pin="3"/>
<wire x1="71.12" y1="454.66" x2="68.58" y2="454.66" width="0.1524" layer="91"/>
<label x="58.42" y="454.66" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="CR3" gate="A" pin="4"/>
<wire x1="99.06" y1="454.66" x2="101.6" y2="454.66" width="0.1524" layer="91"/>
<label x="104.14" y="454.66" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J3" gate="A" pin="3"/>
<wire x1="198.12" y1="482.6" x2="195.58" y2="482.6" width="0.1524" layer="91"/>
<label x="185.42" y="482.6" size="1.778" layer="95"/>
</segment>
</net>
<net name="ARD_D4" class="0">
<segment>
<pinref part="U1" gate="A" pin="TXD"/>
<wire x1="-284.48" y1="541.02" x2="-289.56" y2="541.02" width="0.1524" layer="91"/>
<label x="-299.72" y="541.02" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="JP2" gate="A" pin="4"/>
<wire x1="320.04" y1="490.22" x2="317.5" y2="490.22" width="0.1524" layer="91"/>
<label x="304.8" y="490.22" size="1.778" layer="95"/>
</segment>
</net>
<net name="ARD_D5" class="0">
<segment>
<pinref part="U1" gate="A" pin="RXD"/>
<wire x1="-284.48" y1="535.94" x2="-289.56" y2="535.94" width="0.1524" layer="91"/>
<label x="-299.72" y="535.94" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="JP2" gate="A" pin="3"/>
<wire x1="320.04" y1="492.76" x2="317.5" y2="492.76" width="0.1524" layer="91"/>
<label x="304.8" y="492.76" size="1.778" layer="95"/>
</segment>
</net>
<net name="GND" class="0">
<segment>
<pinref part="U1" gate="A" pin="GND"/>
<wire x1="-243.84" y1="528.32" x2="-241.3" y2="528.32" width="0.1524" layer="91"/>
<wire x1="-241.3" y1="528.32" x2="-241.3" y2="523.24" width="0.1524" layer="91"/>
<pinref part="SUPPLY6" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="U1" gate="A" pin="STB"/>
<wire x1="-284.48" y1="528.32" x2="-287.02" y2="528.32" width="0.1524" layer="91"/>
<wire x1="-287.02" y1="528.32" x2="-287.02" y2="523.24" width="0.1524" layer="91"/>
<pinref part="SUPPLY9" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="U2" gate="A" pin="GND"/>
<wire x1="-297.18" y1="485.14" x2="-297.18" y2="495.3" width="0.1524" layer="91"/>
<wire x1="-297.18" y1="495.3" x2="-302.26" y2="495.3" width="0.1524" layer="91"/>
<pinref part="SUPPLY12" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="U3" gate="A" pin="GND"/>
<wire x1="-284.48" y1="419.1" x2="-299.72" y2="419.1" width="0.1524" layer="91"/>
<wire x1="-299.72" y1="419.1" x2="-299.72" y2="414.02" width="0.1524" layer="91"/>
<pinref part="SUPPLY15" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="U4" gate="A" pin="GND"/>
<wire x1="-116.84" y1="553.72" x2="-127" y2="553.72" width="0.1524" layer="91"/>
<wire x1="-127" y1="553.72" x2="-127" y2="535.94" width="0.1524" layer="91"/>
<pinref part="SUPPLY19" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="U4" gate="A" pin="EPAD"/>
<wire x1="-55.88" y1="556.26" x2="-53.34" y2="556.26" width="0.1524" layer="91"/>
<wire x1="-53.34" y1="556.26" x2="-53.34" y2="566.42" width="0.1524" layer="91"/>
<wire x1="-53.34" y1="566.42" x2="-45.72" y2="566.42" width="0.1524" layer="91"/>
<wire x1="-45.72" y1="566.42" x2="-45.72" y2="563.88" width="0.1524" layer="91"/>
<pinref part="SUPPLY25" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="U4" gate="A" pin="PS/SYNC"/>
<wire x1="-55.88" y1="551.18" x2="-38.1" y2="551.18" width="0.1524" layer="91"/>
<wire x1="-38.1" y1="551.18" x2="-38.1" y2="566.42" width="0.1524" layer="91"/>
<wire x1="-38.1" y1="566.42" x2="-33.02" y2="566.42" width="0.1524" layer="91"/>
<wire x1="-33.02" y1="566.42" x2="-33.02" y2="563.88" width="0.1524" layer="91"/>
<pinref part="SUPPLY24" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="U5" gate="A" pin="GND"/>
<wire x1="-132.08" y1="472.44" x2="-134.62" y2="472.44" width="0.1524" layer="91"/>
<wire x1="-134.62" y1="472.44" x2="-134.62" y2="467.36" width="0.1524" layer="91"/>
<pinref part="SUPPLY26" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="U5" gate="A" pin="VEE"/>
<wire x1="-132.08" y1="474.98" x2="-142.24" y2="474.98" width="0.1524" layer="91"/>
<wire x1="-142.24" y1="474.98" x2="-142.24" y2="467.36" width="0.1524" layer="91"/>
<pinref part="SUPPLY27" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="U5" gate="A" pin="!E"/>
<wire x1="-132.08" y1="477.52" x2="-149.86" y2="477.52" width="0.1524" layer="91"/>
<wire x1="-149.86" y1="477.52" x2="-149.86" y2="467.36" width="0.1524" layer="91"/>
<pinref part="SUPPLY28" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="U5" gate="A" pin="S2"/>
<wire x1="-81.28" y1="472.44" x2="-73.66" y2="472.44" width="0.1524" layer="91"/>
<wire x1="-73.66" y1="472.44" x2="-73.66" y2="469.9" width="0.1524" layer="91"/>
<pinref part="SUPPLY30" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="R12" gate="G$1" pin="1"/>
<wire x1="-53.34" y1="467.36" x2="-53.34" y2="462.28" width="0.1524" layer="91"/>
<pinref part="SUPPLY3" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="R18" gate="G$1" pin="1"/>
<wire x1="-15.24" y1="467.36" x2="-15.24" y2="462.28" width="0.1524" layer="91"/>
<pinref part="SUPPLY33" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="R16" gate="G$1" pin="1"/>
<wire x1="-27.94" y1="467.36" x2="-27.94" y2="462.28" width="0.1524" layer="91"/>
<pinref part="SUPPLY32" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="R14" gate="G$1" pin="1"/>
<wire x1="-40.64" y1="467.36" x2="-40.64" y2="462.28" width="0.1524" layer="91"/>
<pinref part="SUPPLY31" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="U6" gate="A" pin="GND"/>
<wire x1="-129.54" y1="416.56" x2="-139.7" y2="416.56" width="0.1524" layer="91"/>
<wire x1="-139.7" y1="416.56" x2="-139.7" y2="406.4" width="0.1524" layer="91"/>
<pinref part="SUPPLY39" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="CR1" gate="A" pin="2"/>
<wire x1="71.12" y1="541.02" x2="45.72" y2="541.02" width="0.1524" layer="91"/>
<wire x1="45.72" y1="541.02" x2="45.72" y2="530.86" width="0.1524" layer="91"/>
<pinref part="SUPPLY41" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="CR2" gate="A" pin="2"/>
<wire x1="71.12" y1="500.38" x2="45.72" y2="500.38" width="0.1524" layer="91"/>
<wire x1="45.72" y1="500.38" x2="45.72" y2="495.3" width="0.1524" layer="91"/>
<pinref part="SUPPLY42" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="CR3" gate="A" pin="2"/>
<wire x1="71.12" y1="459.74" x2="48.26" y2="459.74" width="0.1524" layer="91"/>
<wire x1="48.26" y1="459.74" x2="48.26" y2="452.12" width="0.1524" layer="91"/>
<pinref part="SUPPLY43" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="J1" gate="A" pin="4"/>
<wire x1="198.12" y1="541.02" x2="187.96" y2="541.02" width="0.1524" layer="91"/>
<wire x1="187.96" y1="541.02" x2="187.96" y2="538.48" width="0.1524" layer="91"/>
<pinref part="SUPPLY49" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="SUPPLY50" gate="G$1" pin="GND"/>
<wire x1="187.96" y1="505.46" x2="187.96" y2="510.54" width="0.1524" layer="91"/>
<wire x1="187.96" y1="510.54" x2="198.12" y2="510.54" width="0.1524" layer="91"/>
<pinref part="J2" gate="A" pin="4"/>
</segment>
<segment>
<pinref part="J3" gate="A" pin="4"/>
<wire x1="198.12" y1="480.06" x2="187.96" y2="480.06" width="0.1524" layer="91"/>
<wire x1="187.96" y1="480.06" x2="187.96" y2="474.98" width="0.1524" layer="91"/>
<pinref part="SUPPLY51" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="JP1" gate="A" pin="4"/>
<wire x1="320.04" y1="538.48" x2="302.26" y2="538.48" width="0.1524" layer="91"/>
<wire x1="302.26" y1="538.48" x2="302.26" y2="535.94" width="0.1524" layer="91"/>
<pinref part="SUPPLY53" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="JP3" gate="A" pin="7"/>
<wire x1="271.78" y1="533.4" x2="269.24" y2="533.4" width="0.1524" layer="91"/>
<wire x1="269.24" y1="533.4" x2="269.24" y2="525.78" width="0.1524" layer="91"/>
<pinref part="SUPPLY54" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="JP3" gate="A" pin="6"/>
<wire x1="271.78" y1="535.94" x2="261.62" y2="535.94" width="0.1524" layer="91"/>
<wire x1="261.62" y1="525.78" x2="261.62" y2="535.94" width="0.1524" layer="91"/>
<pinref part="SUPPLY55" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="D1" gate="G$1" pin="C"/>
<wire x1="408.94" y1="538.48" x2="421.64" y2="538.48" width="0.1524" layer="91"/>
<wire x1="421.64" y1="538.48" x2="421.64" y2="535.94" width="0.1524" layer="91"/>
<pinref part="SUPPLY61" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="D2" gate="G$1" pin="C"/>
<wire x1="408.94" y1="520.7" x2="421.64" y2="520.7" width="0.1524" layer="91"/>
<wire x1="421.64" y1="520.7" x2="421.64" y2="518.16" width="0.1524" layer="91"/>
<pinref part="SUPPLY60" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="D3" gate="G$1" pin="C"/>
<wire x1="408.94" y1="502.92" x2="421.64" y2="502.92" width="0.1524" layer="91"/>
<wire x1="421.64" y1="502.92" x2="421.64" y2="500.38" width="0.1524" layer="91"/>
<pinref part="SUPPLY59" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="D4" gate="G$1" pin="C"/>
<wire x1="408.94" y1="482.6" x2="421.64" y2="482.6" width="0.1524" layer="91"/>
<wire x1="421.64" y1="482.6" x2="421.64" y2="480.06" width="0.1524" layer="91"/>
<pinref part="SUPPLY58" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="SUPPLY63" gate="G$1" pin="GND"/>
<wire x1="228.6" y1="424.18" x2="228.6" y2="426.72" width="0.1524" layer="91"/>
<pinref part="R10" gate="G$1" pin="2"/>
</segment>
<segment>
<pinref part="C1" gate="G$1" pin="2"/>
<wire x1="403.86" y1="434.34" x2="403.86" y2="429.26" width="0.1524" layer="91"/>
<pinref part="SUPPLY34" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="SUPPLY64" gate="G$1" pin="GND"/>
<wire x1="388.62" y1="429.26" x2="388.62" y2="434.34" width="0.1524" layer="91"/>
<pinref part="C2" gate="G$1" pin="2"/>
</segment>
<segment>
<pinref part="C3" gate="G$1" pin="2"/>
<wire x1="373.38" y1="434.34" x2="373.38" y2="429.26" width="0.1524" layer="91"/>
<pinref part="SUPPLY65" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="SUPPLY66" gate="G$1" pin="GND"/>
<wire x1="358.14" y1="429.26" x2="358.14" y2="434.34" width="0.1524" layer="91"/>
<pinref part="C4" gate="G$1" pin="2"/>
</segment>
<segment>
<pinref part="SUPPLY67" gate="G$1" pin="GND"/>
<wire x1="342.9" y1="429.26" x2="342.9" y2="434.34" width="0.1524" layer="91"/>
<pinref part="C5" gate="G$1" pin="2"/>
</segment>
<segment>
<pinref part="C8" gate="G$1" pin="2"/>
<wire x1="289.56" y1="434.34" x2="289.56" y2="429.26" width="0.1524" layer="91"/>
<pinref part="SUPPLY70" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="C7" gate="G$1" pin="2"/>
<wire x1="307.34" y1="434.34" x2="307.34" y2="429.26" width="0.1524" layer="91"/>
<pinref part="SUPPLY69" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="C6" gate="G$1" pin="2"/>
<wire x1="325.12" y1="434.34" x2="325.12" y2="429.26" width="0.1524" layer="91"/>
<pinref part="SUPPLY68" gate="G$1" pin="GND"/>
</segment>
<segment>
<pinref part="U6" gate="A" pin="IN2"/>
<wire x1="-129.54" y1="411.48" x2="-134.62" y2="411.48" width="0.1524" layer="91"/>
<wire x1="-134.62" y1="411.48" x2="-134.62" y2="406.4" width="0.1524" layer="91"/>
<pinref part="SUPPLY2" gate="G$1" pin="GND"/>
</segment>
</net>
<net name="VTARGET" class="0">
<segment>
<pinref part="U2" gate="A" pin="VREF2"/>
<wire x1="-236.22" y1="482.6" x2="-218.44" y2="482.6" width="0.1524" layer="91"/>
<wire x1="-218.44" y1="482.6" x2="-218.44" y2="490.22" width="0.1524" layer="91"/>
<label x="-220.98" y="492.76" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="U3" gate="A" pin="VCCB"/>
<wire x1="-248.92" y1="426.72" x2="-236.22" y2="426.72" width="0.1524" layer="91"/>
<wire x1="-236.22" y1="426.72" x2="-236.22" y2="436.88" width="0.1524" layer="91"/>
<label x="-238.76" y="436.88" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="U4" gate="A" pin="VOUT_2"/>
<wire x1="-116.84" y1="548.64" x2="-134.62" y2="548.64" width="0.1524" layer="91"/>
<wire x1="-134.62" y1="548.64" x2="-134.62" y2="553.72" width="0.1524" layer="91"/>
<label x="-139.7" y="553.72" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="U4" gate="A" pin="VOUT"/>
<wire x1="-116.84" y1="546.1" x2="-144.78" y2="546.1" width="0.1524" layer="91"/>
<wire x1="-144.78" y1="546.1" x2="-144.78" y2="548.64" width="0.1524" layer="91"/>
<label x="-149.86" y="548.64" size="1.778" layer="95"/>
</segment>
<segment>
<wire x1="-15.24" y1="505.46" x2="-15.24" y2="500.38" width="0.1524" layer="91"/>
<pinref part="R17" gate="G$1" pin="2"/>
<label x="-20.32" y="505.46" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="R15" gate="G$1" pin="2"/>
<wire x1="-27.94" y1="500.38" x2="-27.94" y2="505.46" width="0.1524" layer="91"/>
<label x="-33.02" y="505.46" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="R13" gate="G$1" pin="2"/>
<wire x1="-40.64" y1="500.38" x2="-40.64" y2="505.46" width="0.1524" layer="91"/>
<label x="-45.72" y="505.46" size="1.778" layer="95"/>
</segment>
<segment>
<wire x1="-53.34" y1="505.46" x2="-53.34" y2="500.38" width="0.1524" layer="91"/>
<pinref part="R2" gate="G$1" pin="2"/>
<label x="-58.42" y="505.46" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="CR1" gate="A" pin="5"/>
<wire x1="99.06" y1="541.02" x2="127" y2="541.02" width="0.1524" layer="91"/>
<wire x1="127" y1="541.02" x2="127" y2="551.18" width="0.1524" layer="91"/>
<label x="121.92" y="553.72" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="CR2" gate="A" pin="5"/>
<wire x1="99.06" y1="500.38" x2="127" y2="500.38" width="0.1524" layer="91"/>
<wire x1="127" y1="500.38" x2="127" y2="510.54" width="0.1524" layer="91"/>
<label x="121.92" y="513.08" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="CR3" gate="A" pin="5"/>
<wire x1="99.06" y1="459.74" x2="127" y2="459.74" width="0.1524" layer="91"/>
<wire x1="127" y1="459.74" x2="127" y2="469.9" width="0.1524" layer="91"/>
<label x="121.92" y="472.44" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J1" gate="A" pin="1"/>
<wire x1="198.12" y1="548.64" x2="187.96" y2="548.64" width="0.1524" layer="91"/>
<wire x1="187.96" y1="548.64" x2="187.96" y2="553.72" width="0.1524" layer="91"/>
<label x="182.88" y="556.26" size="1.778" layer="95"/>
</segment>
<segment>
<wire x1="187.96" y1="523.24" x2="187.96" y2="518.16" width="0.1524" layer="91"/>
<wire x1="187.96" y1="518.16" x2="198.12" y2="518.16" width="0.1524" layer="91"/>
<pinref part="J2" gate="A" pin="1"/>
<label x="182.88" y="525.78" size="1.778" layer="95"/>
</segment>
<segment>
<wire x1="358.14" y1="449.58" x2="358.14" y2="441.96" width="0.1524" layer="91"/>
<pinref part="C4" gate="G$1" pin="1"/>
<label x="353.06" y="452.12" size="1.778" layer="95"/>
</segment>
<segment>
<wire x1="325.12" y1="449.58" x2="325.12" y2="441.96" width="0.1524" layer="91"/>
<pinref part="C6" gate="G$1" pin="1"/>
<label x="320.04" y="452.12" size="1.778" layer="95"/>
</segment>
</net>
<net name="I2C_SCL_TGT" class="0">
<segment>
<pinref part="U2" gate="A" pin="SCL2"/>
<wire x1="-236.22" y1="480.06" x2="-231.14" y2="480.06" width="0.1524" layer="91"/>
<label x="-228.6" y="480.06" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="CR1" gate="A" pin="3"/>
<wire x1="71.12" y1="535.94" x2="68.58" y2="535.94" width="0.1524" layer="91"/>
<label x="50.8" y="535.94" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="CR1" gate="A" pin="4"/>
<wire x1="99.06" y1="535.94" x2="101.6" y2="535.94" width="0.1524" layer="91"/>
<label x="104.14" y="535.94" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J1" gate="A" pin="3"/>
<wire x1="198.12" y1="543.56" x2="195.58" y2="543.56" width="0.1524" layer="91"/>
<label x="177.8" y="543.56" size="1.778" layer="95"/>
</segment>
</net>
<net name="I2C_SDA_TGT" class="0">
<segment>
<pinref part="U2" gate="A" pin="SDA2"/>
<wire x1="-236.22" y1="477.52" x2="-231.14" y2="477.52" width="0.1524" layer="91"/>
<label x="-228.6" y="477.52" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="CR1" gate="A" pin="1"/>
<wire x1="71.12" y1="546.1" x2="68.58" y2="546.1" width="0.1524" layer="91"/>
<label x="50.8" y="546.1" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="CR1" gate="A" pin="6"/>
<wire x1="99.06" y1="546.1" x2="101.6" y2="546.1" width="0.1524" layer="91"/>
<label x="104.14" y="546.1" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J1" gate="A" pin="2"/>
<wire x1="198.12" y1="546.1" x2="195.58" y2="546.1" width="0.1524" layer="91"/>
<label x="177.8" y="546.1" size="1.778" layer="95"/>
</segment>
</net>
<net name="ARD_D21" class="0">
<segment>
<pinref part="U2" gate="A" pin="SCL1"/>
<wire x1="-297.18" y1="480.06" x2="-302.26" y2="480.06" width="0.1524" layer="91"/>
<label x="-314.96" y="480.06" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="JP1" gate="A" pin="1"/>
<wire x1="320.04" y1="546.1" x2="317.5" y2="546.1" width="0.1524" layer="91"/>
<label x="304.8" y="546.1" size="1.778" layer="95"/>
</segment>
</net>
<net name="ARD_D20" class="0">
<segment>
<pinref part="U2" gate="A" pin="SDA1"/>
<wire x1="-297.18" y1="477.52" x2="-302.26" y2="477.52" width="0.1524" layer="91"/>
<label x="-314.96" y="477.52" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="JP1" gate="A" pin="2"/>
<wire x1="320.04" y1="543.56" x2="317.5" y2="543.56" width="0.1524" layer="91"/>
<label x="304.8" y="543.56" size="1.778" layer="95"/>
</segment>
</net>
<net name="ARD_D0" class="0">
<segment>
<pinref part="U3" gate="A" pin="A1"/>
<wire x1="-284.48" y1="424.18" x2="-292.1" y2="424.18" width="0.1524" layer="91"/>
<label x="-302.26" y="424.18" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="JP2" gate="A" pin="8"/>
<wire x1="320.04" y1="480.06" x2="317.5" y2="480.06" width="0.1524" layer="91"/>
<label x="304.8" y="480.06" size="1.778" layer="95"/>
</segment>
</net>
<net name="UART_RX_TGT" class="0">
<segment>
<pinref part="U3" gate="A" pin="A2"/>
<wire x1="-284.48" y1="421.64" x2="-292.1" y2="421.64" width="0.1524" layer="91"/>
<label x="-309.88" y="421.64" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="CR2" gate="A" pin="3"/>
<wire x1="71.12" y1="495.3" x2="68.58" y2="495.3" width="0.1524" layer="91"/>
<label x="50.8" y="495.3" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="CR2" gate="A" pin="4"/>
<wire x1="99.06" y1="495.3" x2="101.6" y2="495.3" width="0.1524" layer="91"/>
<label x="104.14" y="495.3" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J2" gate="A" pin="3"/>
<wire x1="198.12" y1="513.08" x2="195.58" y2="513.08" width="0.1524" layer="91"/>
<label x="175.26" y="513.08" size="1.778" layer="95"/>
</segment>
</net>
<net name="UART_TX_TGT" class="0">
<segment>
<pinref part="U3" gate="A" pin="B1"/>
<wire x1="-248.92" y1="424.18" x2="-241.3" y2="424.18" width="0.1524" layer="91"/>
<label x="-238.76" y="424.18" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="CR2" gate="A" pin="1"/>
<wire x1="71.12" y1="505.46" x2="68.58" y2="505.46" width="0.1524" layer="91"/>
<label x="50.8" y="505.46" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="CR2" gate="A" pin="6"/>
<wire x1="99.06" y1="505.46" x2="101.6" y2="505.46" width="0.1524" layer="91"/>
<label x="104.14" y="505.46" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="J2" gate="A" pin="2"/>
<wire x1="198.12" y1="515.62" x2="195.58" y2="515.62" width="0.1524" layer="91"/>
<label x="175.26" y="515.62" size="1.778" layer="95"/>
</segment>
</net>
<net name="ARD_D1" class="0">
<segment>
<pinref part="U3" gate="A" pin="B2"/>
<wire x1="-248.92" y1="421.64" x2="-241.3" y2="421.64" width="0.1524" layer="91"/>
<label x="-238.76" y="421.64" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="JP2" gate="A" pin="7"/>
<wire x1="320.04" y1="482.6" x2="317.5" y2="482.6" width="0.1524" layer="91"/>
<label x="304.8" y="482.6" size="1.778" layer="95"/>
</segment>
</net>
<net name="N$1" class="0">
<segment>
<pinref part="U4" gate="A" pin="L2"/>
<wire x1="-116.84" y1="541.02" x2="-119.38" y2="541.02" width="0.1524" layer="91"/>
<wire x1="-119.38" y1="541.02" x2="-119.38" y2="543.56" width="0.1524" layer="91"/>
<wire x1="-119.38" y1="543.56" x2="-116.84" y2="543.56" width="0.1524" layer="91"/>
<pinref part="U4" gate="A" pin="L2_2"/>
<pinref part="L2" gate="G$1" pin="1"/>
<wire x1="-93.98" y1="528.32" x2="-119.38" y2="528.32" width="0.1524" layer="91"/>
<wire x1="-119.38" y1="528.32" x2="-119.38" y2="541.02" width="0.1524" layer="91"/>
<junction x="-119.38" y="541.02"/>
</segment>
</net>
<net name="N$2" class="0">
<segment>
<pinref part="U4" gate="A" pin="L1_2"/>
<wire x1="-55.88" y1="538.48" x2="-53.34" y2="538.48" width="0.1524" layer="91"/>
<wire x1="-53.34" y1="538.48" x2="-53.34" y2="541.02" width="0.1524" layer="91"/>
<wire x1="-53.34" y1="541.02" x2="-55.88" y2="541.02" width="0.1524" layer="91"/>
<pinref part="U4" gate="A" pin="L1"/>
<pinref part="L2" gate="G$1" pin="2"/>
<wire x1="-81.28" y1="528.32" x2="-53.34" y2="528.32" width="0.1524" layer="91"/>
<wire x1="-53.34" y1="528.32" x2="-53.34" y2="538.48" width="0.1524" layer="91"/>
<junction x="-53.34" y="538.48"/>
</segment>
</net>
<net name="VTARGET_FB" class="0">
<segment>
<pinref part="U4" gate="A" pin="FB"/>
<wire x1="-116.84" y1="551.18" x2="-119.38" y2="551.18" width="0.1524" layer="91"/>
<label x="-134.62" y="551.18" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="U5" gate="A" pin="A"/>
<wire x1="-132.08" y1="485.14" x2="-137.16" y2="485.14" width="0.1524" layer="91"/>
<label x="-154.94" y="485.14" size="1.778" layer="95"/>
</segment>
</net>
<net name="VTARGET_EN" class="0">
<segment>
<pinref part="U4" gate="A" pin="EN"/>
<wire x1="-55.88" y1="548.64" x2="-53.34" y2="548.64" width="0.1524" layer="91"/>
<label x="-53.34" y="548.64" size="1.778" layer="95"/>
</segment>
<segment>
<label x="208.28" y="441.96" size="1.778" layer="95"/>
<pinref part="R10" gate="G$1" pin="1"/>
<wire x1="228.6" y1="441.96" x2="226.06" y2="441.96" width="0.1524" layer="91"/>
<wire x1="228.6" y1="436.88" x2="228.6" y2="441.96" width="0.1524" layer="91"/>
<pinref part="S2" gate="G$1" pin="NO"/>
<wire x1="231.14" y1="436.88" x2="228.6" y2="436.88" width="0.1524" layer="91"/>
<junction x="228.6" y="436.88"/>
</segment>
</net>
<net name="VTARGET_SEL0" class="0">
<segment>
<pinref part="U5" gate="A" pin="S0"/>
<wire x1="-81.28" y1="477.52" x2="-78.74" y2="477.52" width="0.1524" layer="91"/>
<label x="-78.74" y="477.52" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="JP2" gate="A" pin="2"/>
<wire x1="320.04" y1="495.3" x2="317.5" y2="495.3" width="0.1524" layer="91"/>
<label x="297.18" y="495.3" size="1.778" layer="95"/>
</segment>
</net>
<net name="VTARGET_SEL1" class="0">
<segment>
<pinref part="U5" gate="A" pin="S1"/>
<wire x1="-81.28" y1="474.98" x2="-78.74" y2="474.98" width="0.1524" layer="91"/>
<label x="-78.74" y="474.98" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="JP2" gate="A" pin="6"/>
<wire x1="320.04" y1="485.14" x2="317.5" y2="485.14" width="0.1524" layer="91"/>
<label x="297.18" y="485.14" size="1.778" layer="95"/>
</segment>
</net>
<net name="N$3" class="0">
<segment>
<pinref part="R2" gate="G$1" pin="1"/>
<wire x1="-53.34" y1="490.22" x2="-53.34" y2="487.68" width="0.1524" layer="91"/>
<pinref part="R12" gate="G$1" pin="2"/>
<pinref part="U5" gate="A" pin="A2"/>
<wire x1="-53.34" y1="487.68" x2="-53.34" y2="477.52" width="0.1524" layer="91"/>
<wire x1="-81.28" y1="487.68" x2="-53.34" y2="487.68" width="0.1524" layer="91"/>
<junction x="-53.34" y="487.68"/>
</segment>
</net>
<net name="N$4" class="0">
<segment>
<pinref part="R13" gate="G$1" pin="1"/>
<wire x1="-40.64" y1="490.22" x2="-40.64" y2="485.14" width="0.1524" layer="91"/>
<pinref part="R14" gate="G$1" pin="2"/>
<pinref part="U5" gate="A" pin="A1"/>
<wire x1="-40.64" y1="485.14" x2="-40.64" y2="477.52" width="0.1524" layer="91"/>
<wire x1="-81.28" y1="485.14" x2="-40.64" y2="485.14" width="0.1524" layer="91"/>
<junction x="-40.64" y="485.14"/>
</segment>
</net>
<net name="N$5" class="0">
<segment>
<pinref part="R15" gate="G$1" pin="1"/>
<wire x1="-27.94" y1="490.22" x2="-27.94" y2="482.6" width="0.1524" layer="91"/>
<pinref part="R16" gate="G$1" pin="2"/>
<pinref part="U5" gate="A" pin="A0"/>
<wire x1="-27.94" y1="482.6" x2="-27.94" y2="477.52" width="0.1524" layer="91"/>
<wire x1="-81.28" y1="482.6" x2="-27.94" y2="482.6" width="0.1524" layer="91"/>
<junction x="-27.94" y="482.6"/>
</segment>
</net>
<net name="N$6" class="0">
<segment>
<pinref part="R17" gate="G$1" pin="1"/>
<wire x1="-15.24" y1="490.22" x2="-15.24" y2="480.06" width="0.1524" layer="91"/>
<pinref part="R18" gate="G$1" pin="2"/>
<pinref part="U5" gate="A" pin="A3"/>
<wire x1="-15.24" y1="480.06" x2="-15.24" y2="477.52" width="0.1524" layer="91"/>
<wire x1="-81.28" y1="480.06" x2="-15.24" y2="480.06" width="0.1524" layer="91"/>
<junction x="-15.24" y="480.06"/>
</segment>
</net>
<net name="CAN_TERM_EN" class="0">
<segment>
<pinref part="U6" gate="A" pin="IN1"/>
<wire x1="-129.54" y1="421.64" x2="-134.62" y2="421.64" width="0.1524" layer="91"/>
<label x="-154.94" y="421.64" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="JP4" gate="A" pin="1"/>
<wire x1="269.24" y1="490.22" x2="266.7" y2="490.22" width="0.1524" layer="91"/>
<label x="246.38" y="490.22" size="1.778" layer="95"/>
</segment>
</net>
<net name="N$9" class="0">
<segment>
<pinref part="U6" gate="A" pin="COM1"/>
<wire x1="-78.74" y1="421.64" x2="-76.2" y2="421.64" width="0.1524" layer="91"/>
<pinref part="R1" gate="G$1" pin="1"/>
</segment>
</net>
<net name="LED_2" class="0">
<segment>
<pinref part="JP1" gate="A" pin="9"/>
<wire x1="320.04" y1="525.78" x2="317.5" y2="525.78" width="0.1524" layer="91"/>
<label x="307.34" y="525.78" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="R7" gate="G$1" pin="1"/>
<wire x1="378.46" y1="520.7" x2="375.92" y2="520.7" width="0.1524" layer="91"/>
<label x="365.76" y="520.7" size="1.778" layer="95"/>
</segment>
</net>
<net name="LED_1" class="0">
<segment>
<pinref part="JP1" gate="A" pin="10"/>
<wire x1="320.04" y1="523.24" x2="317.5" y2="523.24" width="0.1524" layer="91"/>
<label x="307.34" y="523.24" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="R9" gate="G$1" pin="1"/>
<wire x1="378.46" y1="538.48" x2="375.92" y2="538.48" width="0.1524" layer="91"/>
<label x="365.76" y="538.48" size="1.778" layer="95"/>
</segment>
</net>
<net name="LED_4" class="0">
<segment>
<pinref part="JP2" gate="A" pin="1"/>
<wire x1="320.04" y1="497.84" x2="317.5" y2="497.84" width="0.1524" layer="91"/>
<label x="307.34" y="497.84" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="R5" gate="G$1" pin="1"/>
<wire x1="378.46" y1="482.6" x2="375.92" y2="482.6" width="0.1524" layer="91"/>
<label x="365.76" y="482.6" size="1.778" layer="95"/>
</segment>
</net>
<net name="LED_3" class="0">
<segment>
<pinref part="JP2" gate="A" pin="5"/>
<wire x1="320.04" y1="487.68" x2="317.5" y2="487.68" width="0.1524" layer="91"/>
<label x="307.34" y="487.68" size="1.778" layer="95"/>
</segment>
<segment>
<pinref part="R8" gate="G$1" pin="1"/>
<wire x1="378.46" y1="502.92" x2="375.92" y2="502.92" width="0.1524" layer="91"/>
<label x="365.76" y="502.92" size="1.778" layer="95"/>
</segment>
</net>
<net name="N$7" class="0">
<segment>
<pinref part="R9" gate="G$1" pin="2"/>
<wire x1="388.62" y1="538.48" x2="401.32" y2="538.48" width="0.1524" layer="91"/>
<pinref part="D1" gate="G$1" pin="A"/>
</segment>
</net>
<net name="N$8" class="0">
<segment>
<pinref part="R7" gate="G$1" pin="2"/>
<wire x1="388.62" y1="520.7" x2="401.32" y2="520.7" width="0.1524" layer="91"/>
<pinref part="D2" gate="G$1" pin="A"/>
</segment>
</net>
<net name="N$10" class="0">
<segment>
<pinref part="R8" gate="G$1" pin="2"/>
<wire x1="388.62" y1="502.92" x2="401.32" y2="502.92" width="0.1524" layer="91"/>
<pinref part="D3" gate="G$1" pin="A"/>
</segment>
</net>
<net name="N$11" class="0">
<segment>
<pinref part="R5" gate="G$1" pin="2"/>
<wire x1="388.62" y1="482.6" x2="401.32" y2="482.6" width="0.1524" layer="91"/>
<pinref part="D4" gate="G$1" pin="A"/>
</segment>
</net>
</nets>
</sheet>
</sheets>
</schematic>
</drawing>
<compatibility>
<note version="8.2" severity="warning">
Since Version 8.2, EAGLE supports online libraries. The ids
of those online libraries will not be understood (or retained)
with this version.
</note>
<note version="8.3" severity="warning">
Since Version 8.3, EAGLE supports URNs for individual library
assets (packages, symbols, and devices). The URNs of those assets
will not be understood (or retained) with this version.
</note>
<note version="8.3" severity="warning">
Since Version 8.3, EAGLE supports the association of 3D packages
with devices in libraries, schematics, and board files. Those 3D
packages will not be understood (or retained) with this version.
</note>
<note version="8.4" severity="warning">
Since Version 8.4, EAGLE supports properties for SPICE simulation. 
Probes in schematics and SPICE mapping objects found in parts and library devices
will not be understood with this version. Update EAGLE to the latest version
for full support of SPICE simulation. 
</note>
</compatibility>
</eagle>
