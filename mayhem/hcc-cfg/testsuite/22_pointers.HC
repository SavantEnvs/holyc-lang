public U0 PrintResult(I64 correct, I64 total) {
  if (correct != total) "\033[0;31mFAILED: %d/%d\033[0;0m\n", correct, total;
  else "\033[0;32mPASSED: %d/%d\033[0;0m\n", correct, total;
}

class Point
{
  I64 x;
  I64 y;
};

U0 PointerAddressing()
{
  I64 *j = 0, correct = 0, tests = 2;
  Point *ptr = MAlloc(sizeof(Point));

  ptr->x = 10;
  if (ptr->x == 10) {
    correct++;
  }

  j = &(ptr->x);
  if (*j == 10) {
    correct++;
  }
  Free(ptr);
  PrintResult(correct,tests);
}

I32 Main()
{
  "Addressing: ";
  PointerAddressing();
  "====\n";
  return 0;
}
