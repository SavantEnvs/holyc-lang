public U0 PrintResult(I64 correct, I64 total) {
  if (correct != total) "\033[0;31mFAILED: %d/%d\033[0;0m\n", correct, total;
  else "\033[0;32mPASSED: %d/%d\033[0;0m\n", correct, total;
}

I64 Add(I64 a, I64 b=76)
{
  return a + b;
}

I64 Add2(I64 a=10, I64 b=43)
{
  return a + b;
}

I32 Main()
{
  "Test - Default function parameters: ";
  I64 i = Add(20);
  PrintResult(i == 96 && Add2(,43) == 53, 1);
  "====\n";
  return 0;
}
