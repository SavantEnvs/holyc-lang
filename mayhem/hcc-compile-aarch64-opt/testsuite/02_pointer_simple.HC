public U0 PrintResult(I64 correct, I64 total) {
  if (correct != total) "\033[0;31mFAILED: %d/%d\033[0;0m\n", correct, total;
  else "\033[0;32mPASSED: %d/%d\033[0;0m\n", correct, total;
}

class Example
{
  I64 i1;
  I64 i2;
  I64 i3;
  I64 x;
  I64 i4;
};

U0 Assign(I64 *i)
{
  *i = 9;
}

I32 Main()
{
  "Test Assigning pointer to a pointer from a class, no brackets: ";
  Example *e = MAlloc(sizeof(Example));
  I64 *p = &e->x;
  Assign(p);
  PrintResult(*p == 9, 1);
  Free(e);
  "====\n";
  return 0;
}
