Content-Length: 83

{"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {}}}Content-Length: 2418

{"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC", "languageId": "holyc", "version": 1, "text": "public U0 PrintResult(I64 correct, I64 total) {\n  if (correct != total) \"\\033[0;31mFAILED: %d/%d\\033[0;0m\\n\", correct, total;\n  else \"\\033[0;32mPASSED: %d/%d\\033[0;0m\\n\", correct, total;\n}\n\nextern \"c\" I64 strcmp(U8 *p,U8*p2);\n\nclass Example\n{\n  U0 *(*fn)(U8 *name);\n};\n\nU8 *Identity(U8 *chars)\n{\n  return chars;\n}\n\nBool Test2()\n{\n  I64 correct, tests;\n  Example *e = MAlloc(sizeof(Example));\n  correct = 0;\n  tests = 4;\n\n  e->fn = &Identity;\n\n  U8 *(*fn)(U8 *arg);\n  U8 *(*fn2)(U8 *arg);\n  U8 *(*fn3)(U8 *arg) = &Identity;\n  fn = &Identity;\n  fn2 = fn;\n\n  if (!strcmp(fn(\"fn->hello\"), \"fn->hello\")) correct++;\n  if (!strcmp(fn2(\"fn2->hello\"), \"fn2->hello\")) correct++;\n  if (!strcmp(fn3(\"fn3->hello\"), \"fn3->hello\")) correct++;\n  if (!strcmp(e->fn(\"class->hello\"), \"class->hello\")) correct++;\n  Free(e);\n\n  return correct == tests;\n}\n\nBool Test3()\n{\n  I64 correct, tests;\n  Example *e = MAlloc(sizeof(Example));\n  U8 *(*fn)(U8 *arg);\n  U8 *(*fn2)(U8 *arg);\n  U8 *(*fn3)(U8 *arg);\n\n  fn = e->fn = fn2 = fn3 = &Identity;\n  correct = 0;\n  tests = 4;\n\n  if (!strcmp(fn(\" fn->hello\"), \" fn->hello\")) correct++;\n  if (!strcmp(fn2(\" fn2->hello\"), \" fn2->hello\")) correct++;\n  if (!strcmp(fn3(\" fn3->hello\"), \" fn3->hello\")) correct++;\n  if (!strcmp(e->fn(\" class->hello\"), \" class->hello\")) correct++;\n  Free(e);\n\n  return correct == tests;\n}\n\nBool Test4()\n{ // You need to add a '&'\n  U0 *(*fn)(U8 *arg) = &Identity;\n  if (!strcmp(fn(\"hey\"),\"hey\")) {\n    return TRUE;\n  }\n  return FALSE;\n}\n\nBool Test5()\n{ // You need to add a '&'\n  U0 *(*fn)(U8 *arg) = &Identity;\n  auto _ptr = fn;\n  if (!strcmp(_ptr(\"hey\"),\"hey\")) {\n    return TRUE;\n  }\n  return FALSE;\n}\n\nI64 Add(I64 x, I64 y)\n{\n  return x + y;\n}\n\nI64 DoMaths(I64 (*mathfunc)(I64 a, I64 b), I64 x, I64 y)\n{\n  return mathfunc(x,y);\n}\n\nI32 Main()\n{\n  \"Test - Function pointers: \";\n  I64 correct = 0, tests = 5;\n  I64 i = DoMaths(&Add,10,1);\n\n  if (i == 11) correct++;\n  if (Test2()) correct++;\n  if (Test3()) correct++;\n  if (Test4()) correct++;\n  if (Test5()) correct++;\n  \n  PrintResult(correct, tests);\n  \"====\\n\";\n  return 0;\n}\n"}}}Content-Length: 175

{"jsonrpc": "2.0", "id": 2, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 180

{"jsonrpc": "2.0", "id": 3, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 180

{"jsonrpc": "2.0", "id": 4, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 221

{"jsonrpc": "2.0", "id": 5, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 0, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 176

{"jsonrpc": "2.0", "id": 6, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 27, "character": 4}}}Content-Length: 181

{"jsonrpc": "2.0", "id": 7, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 27, "character": 4}}}Content-Length: 181

{"jsonrpc": "2.0", "id": 8, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 27, "character": 4}}}Content-Length: 222

{"jsonrpc": "2.0", "id": 9, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 27, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 177

{"jsonrpc": "2.0", "id": 10, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 54, "character": 4}}}Content-Length: 182

{"jsonrpc": "2.0", "id": 11, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 54, "character": 4}}}Content-Length: 182

{"jsonrpc": "2.0", "id": 12, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 54, "character": 4}}}Content-Length: 223

{"jsonrpc": "2.0", "id": 13, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 54, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 177

{"jsonrpc": "2.0", "id": 14, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 81, "character": 4}}}Content-Length: 182

{"jsonrpc": "2.0", "id": 15, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 81, "character": 4}}}Content-Length: 182

{"jsonrpc": "2.0", "id": 16, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 81, "character": 4}}}Content-Length: 223

{"jsonrpc": "2.0", "id": 17, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}, "position": {"line": 81, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 128

{"jsonrpc": "2.0", "method": "textDocument/didClose", "params": {"textDocument": {"uri": "file:///tmp/12_function_pointer.HC"}}}Content-Length: 50

{"jsonrpc": "2.0", "id": 18, "method": "shutdown"}Content-Length: 36

{"jsonrpc": "2.0", "method": "exit"}