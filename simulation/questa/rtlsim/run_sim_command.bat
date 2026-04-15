echo Simulator transcript file: %cd%/questa_transcript.log
echo Simulation may take a while to finish. User can review the progress of simulation in Simulator transcript file %cd%/questa_transcript.log
F:/altera/25.3.1/questa_fse/win64/vsim.exe -gui -l questa_transcript.log -do "aes_256_run_msim_rtl_verilog.do"
