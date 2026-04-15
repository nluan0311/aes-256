transcript on
onerror {resume}

if {![info exists DPI_LIBRARY_ELAB]} { set DPI_LIBRARY_ELAB ""} 

###### Libraries for IPUTF cores 
###### End libraries for IPUTF cores 
###### MIF file copy and HDL compilation commands for IPUTF cores 

set QSYS_SIMDIR aes_256_iputf_input
source $QSYS_SIMDIR/mentor/msim_setup.tcl
dev_com
com

###### End MIF file copy and HDL compilation commands for IPUTF cores 

vmap pdipss_work ./libraries/work/

if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog  -work work    +incdir+F:/lab/AES_256/AES_256_V1/src/aes_256+F:/lab/AES_256/AES_256_V1 {F:/lab/AES_256/AES_256_V1/src/aes_256/shift_rows.v}
vlog  -work work    +incdir+F:/lab/AES_256/AES_256_V1/src/aes_256+F:/lab/AES_256/AES_256_V1 {F:/lab/AES_256/AES_256_V1/src/aes_256/sbox.v}
vlog  -work work    +incdir+F:/lab/AES_256/AES_256_V1/src/aes_256+F:/lab/AES_256/AES_256_V1 {F:/lab/AES_256/AES_256_V1/src/aes_256/rcon.v}
vlog  -work work    +incdir+F:/lab/AES_256/AES_256_V1/src/aes_256+F:/lab/AES_256/AES_256_V1 {F:/lab/AES_256/AES_256_V1/src/aes_256/mix_col.v}
vlog  -work work    +incdir+F:/lab/AES_256/AES_256_V1/src/aes_256+F:/lab/AES_256/AES_256_V1 {F:/lab/AES_256/AES_256_V1/src/aes_256/g_transform.v}
vlog  -work work    +incdir+F:/lab/AES_256/AES_256_V1/src/aes_256+F:/lab/AES_256/AES_256_V1 {F:/lab/AES_256/AES_256_V1/src/aes_256/aes_encrypt.v}
vlog  -work work    +incdir+F:/lab/AES_256/AES_256_V1/src/uart+F:/lab/AES_256/AES_256_V1 {F:/lab/AES_256/AES_256_V1/src/uart/uart_tx.v}
vlog  -work work    +incdir+F:/lab/AES_256/AES_256_V1/src/uart+F:/lab/AES_256/AES_256_V1 {F:/lab/AES_256/AES_256_V1/src/uart/uart_rx.v}
vlog  -work work    +incdir+F:/lab/AES_256/AES_256_V1/src/uart+F:/lab/AES_256/AES_256_V1 {F:/lab/AES_256/AES_256_V1/src/uart/nco.v}
vlog  -work work    +incdir+F:/lab/AES_256/AES_256_V1/src/uart+F:/lab/AES_256/AES_256_V1 {F:/lab/AES_256/AES_256_V1/src/uart/baud_generator.v}
vlog  -work work    +incdir+F:/lab/AES_256/AES_256_V1+F:/lab/AES_256/AES_256_V1 {F:/lab/AES_256/AES_256_V1/top.v}

vlog  -work work    +incdir+F:/lab/AES_256/AES_256_V1/src+F:/lab/AES_256/AES_256_V1 {F:/lab/AES_256/AES_256_V1/src/aes_256_tb.v}

if {![info exists ELAB_OPTIONS]} { set ELAB_OPTIONS ""} 
if {![info exists DPI_LIBRARIES_ELAB]} { set DPI_LIBRARIES_ELAB ""} 

if {![info exists logical_libraries]} { set logical_libraries ""} 
set pd_libs ""
foreach library $logical_libraries { append pd_libs " -L $library" }
if {$pd_libs != "" } {
    append pd_libs " -L pdipss_work"
}

eval "vsim -t 1ps $pd_libs -L work -L rtl_work -voptargs=\"+acc\"   $ELAB_OPTIONS $DPI_LIBRARIES_ELAB tb_aes_256"

add wave *
view structure
view signals
echo Press Enter key to get the command prompt...
run -all
