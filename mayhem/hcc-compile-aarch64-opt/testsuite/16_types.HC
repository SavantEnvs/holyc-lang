public U0 PrintResult(I64 correct, I64 total) {
  if (correct != total) "\033[0;31mFAILED: %d/%d\033[0;0m\n", correct, total;
  else "\033[0;32mPASSED: %d/%d\033[0;0m\n", correct, total;
}

I32 Main()
{
  "Test - comma separated declarators & types: ";
  I64 correct = 0, tests = 3;
  U8 *ptr, *ptr2 = "hey", ch;
  ptr = "hello";
  ch = 'f';

  if (!StrNCmp(ptr,"hello",5)) ++correct;
  if (!StrNCmp(ptr2,"hey",3)) ++correct;
  if (ch == 'f') ++correct;

  PrintResult(correct,tests);
  "====\n";
  return 0;
}
