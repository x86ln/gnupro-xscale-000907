set torture_eval_before_execute {

    set compiler_conditional_xfail_data {
        "C front-end bug" \
        "xscale-*-*" \
        { "-O2" "-O1" "-O3" "-Os"} \
        { "" }
        }    
}

return 0
