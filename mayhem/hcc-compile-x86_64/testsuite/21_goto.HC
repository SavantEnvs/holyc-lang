public U0 PrintResult(I64 correct, I64 total) {
  if (correct != total) "\033[0;31mFAILED: %d/%d\033[0;0m\n", correct, total;
  else "\033[0;32mPASSED: %d/%d\033[0;0m\n", correct, total;
}

Bool testGoto() {
  for (I64 i = 0; i < 9; ++i) {
    if (i == 4) {
      goto passed;
    }
  } 
  return FALSE;

passed:
  return TRUE;
}

/* test that we can use the same label between functions */
Bool testGoto2() {
  for (I64 i = 0; i < 9; ++i) {
    if (i == 4) {
      goto passed;
    }
  } 
  return FALSE;

passed:
  return TRUE;
}

I32 Main()
{
  I64 correct = 0, test_cases = 2;
  "Testing GOTO: ";
  if (testGoto()) ++correct;
  if (testGoto2()) ++correct;
  PrintResult(correct,test_cases);
  "=====\n";
  return 0;
}
