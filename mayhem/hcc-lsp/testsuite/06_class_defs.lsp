Content-Length: 83

{"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {}}}Content-Length: 1538

{"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC", "languageId": "holyc", "version": 1, "text": "public U0 PrintResult(I64 correct, I64 total) {\n  if (correct != total) \"\\033[0;31mFAILED: %d/%d\\033[0;0m\\n\", correct, total;\n  else \"\\033[0;32mPASSED: %d/%d\\033[0;0m\\n\", correct, total;\n}\n\nclass Class1\n{\n  I64 val;\n};\n\nclass Class2\n{\n  Class1 *c1;\n  I64 val2;\n};\n\nclass Student\n{\n  I64 id, age;\n  U8 name[8];\n};\n\nclass SuperStudent\n{\n  Student *s;\n  I64 id;\n};\n\nI32 Main()\n{\n  \"Test - class definition: \";\n  I64 correct = 0, tests = 6;\n  Class2 *c2 = MAlloc(sizeof(Class2));\n  c2->val2 = 10;\n  \n  if (c2->val2 == 10) {\n    ++correct;\n  }\n\n  SuperStudent *spr = MAlloc(sizeof(SuperStudent));\n  \n  Student *s = MAlloc(sizeof(Student));\n  s->id = 420;\n  s->name[0] = 'J';\n  s->name[1] = 'a';\n  s->name[2] = 'm';\n  s->name[3] = 'e';\n  s->name[4] = 's';\n  s->name[5] = '\\0';\n  s->age = 31;\n\n  if (s->id == 420) ++correct;\n  if (s->age == 31) ++correct;\n  if (!StrNCmp(s->name,\"James\",5)) ++correct;\n\n  spr->s = MAlloc(sizeof(Student));\n  spr->id = 420;\n  spr->s->id = 419;\n  spr->s->name[0] = 'W';\n  spr->s->name[1] = 'i';\n  spr->s->name[2] = 'l';\n  spr->s->age = 40;\n  spr->s->name[3] = '\\0';\n  ++spr->s->age;\n\n  if (!StrNCmp(spr->s->name,\"Wil\",3)) ++correct;\n  if (spr->s->age == 41) ++correct;\n\n  PrintResult(correct,tests);\n  Free(c2);\n  Free(s);\n  \"====\\n\";\n  return 0;\n}\n"}}}Content-Length: 169

{"jsonrpc": "2.0", "id": 2, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 174

{"jsonrpc": "2.0", "id": 3, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 174

{"jsonrpc": "2.0", "id": 4, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 215

{"jsonrpc": "2.0", "id": 5, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 0, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 6, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 18, "character": 4}}}Content-Length: 175

{"jsonrpc": "2.0", "id": 7, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 18, "character": 4}}}Content-Length: 175

{"jsonrpc": "2.0", "id": 8, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 18, "character": 4}}}Content-Length: 216

{"jsonrpc": "2.0", "id": 9, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 18, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 10, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 36, "character": 4}}}Content-Length: 176

{"jsonrpc": "2.0", "id": 11, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 36, "character": 4}}}Content-Length: 176

{"jsonrpc": "2.0", "id": 12, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 36, "character": 4}}}Content-Length: 217

{"jsonrpc": "2.0", "id": 13, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 36, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 14, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 54, "character": 0}}}Content-Length: 176

{"jsonrpc": "2.0", "id": 15, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 54, "character": 0}}}Content-Length: 176

{"jsonrpc": "2.0", "id": 16, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 54, "character": 0}}}Content-Length: 217

{"jsonrpc": "2.0", "id": 17, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 54, "character": 0}, "context": {"includeDeclaration": true}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 18, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 72, "character": 4}}}Content-Length: 176

{"jsonrpc": "2.0", "id": 19, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 72, "character": 4}}}Content-Length: 176

{"jsonrpc": "2.0", "id": 20, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 72, "character": 4}}}Content-Length: 217

{"jsonrpc": "2.0", "id": 21, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}, "position": {"line": 72, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 122

{"jsonrpc": "2.0", "method": "textDocument/didClose", "params": {"textDocument": {"uri": "file:///tmp/06_class_defs.HC"}}}Content-Length: 50

{"jsonrpc": "2.0", "id": 22, "method": "shutdown"}Content-Length: 36

{"jsonrpc": "2.0", "method": "exit"}