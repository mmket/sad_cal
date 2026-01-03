vlib work
vmap work work
vlog -sv12compat -mfcu -f sad_flist.f

vsim -novopt +nowarnTSCALE work.tb

radix hex
add wave -r /tb/*
run -all
