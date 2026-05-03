debImport "-sv" "-f" "flist.f"
wvCreateWindow
wvConvertFile -win $_nWave2 -o "/home/st23/HW4/waves.vcd.fsdb" \
           "/home/st23/HW4/waves.vcd"
wvSetPosition -win $_nWave2 {("G1" 0)}
wvOpenFile -win $_nWave2 {/home/st23/HW4/waves.vcd.fsdb}
wvSetPosition -win $_nWave2 {("G1" 0)}
nMemSetPreference
srcSetDisplayAttr -font {-fromGUI}
srcSetDisplayAttr -annotFont {Helvetica 10}
srcTBBTreeSelect -win $_nTrace1 -path "mem_if"
verdiSetActWin -dock widgetDock_<Decl._Tree>
verdiSetActWin -win $_nWave2
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/top"
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/top/mif/address\[15:0\]} \
{/top/mif/clk} \
{/top/mif/data_in\[7:0\]} \
{/top/mif/data_out\[8:0\]} \
{/top/mif/read} \
{/top/mif/write} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 2 3 4 5 6 )} 
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/top/mif/address\[15:0\]} \
{/top/mif/clk} \
{/top/mif/data_in\[7:0\]} \
{/top/mif/data_out\[8:0\]} \
{/top/mif/read} \
{/top/mif/write} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 2 3 4 5 6 )} 
wvSetPosition -win $_nWave2 {("G1" 6)}
wvGetSignalClose -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
