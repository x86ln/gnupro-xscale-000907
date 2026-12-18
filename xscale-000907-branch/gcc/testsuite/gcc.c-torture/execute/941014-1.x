# This doesn't work for thumb-elf or xscale in thumb mode
 
if { [istarget "thumb-*-elf"] } {
        set torture_execute_xfail "thumb-*-elf"
}

set compiler_conditional_xfail_data {
        "cannot perform computations on function addresses" \
        "xscale-*-*" \
        { "-mthumb"} \
        { "" }
}

return 0
