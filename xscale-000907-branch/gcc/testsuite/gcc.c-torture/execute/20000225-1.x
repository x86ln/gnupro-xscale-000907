# Bug in loop optimiser code.

set torture_eval_before_execute {

    set compiler_conditional_xfail_data {
        "loop optimiser bug" \
        "*-*-*" \
        { "-O2" "-O3" "-Os"} \
        { "" }
        }    
}

return 0



