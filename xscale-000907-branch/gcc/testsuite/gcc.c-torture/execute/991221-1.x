set torture_eval_before_execute {

    set compiler_conditional_xfail_data {
        "C front-end bug" \
        "xscale-*-*" \
        { "-O1" "-O2" "-O3" "-Os"} \
        { "" }
        }    
}

return 0
