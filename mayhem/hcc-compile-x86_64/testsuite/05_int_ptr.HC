public U0 PrintResult(I64 correct, I64 total) {
  if (correct != total) "\033[0;31mFAILED: %d/%d\033[0;0m\n", correct, total;
  else "\033[0;32mPASSED: %d/%d\033[0;0m\n", correct, total;
}

I32 Main()
{
  "Test - Taking the address of a local: ";
  I64 i = 420;
  I64 *x = &i;
  *x = 69;

  PrintResult(*x == 69, 1);
  return 0;
}
