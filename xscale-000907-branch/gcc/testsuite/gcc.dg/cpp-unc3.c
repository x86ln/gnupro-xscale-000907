/* Tests for unterminated conditionals: 3.  */
int a;

#if 1  /* { dg-error "#else" "unterminated #else" } */
#else
