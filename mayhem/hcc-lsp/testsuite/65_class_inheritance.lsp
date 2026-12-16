Content-Length: 83

{"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {}}}Content-Length: 1937

{"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC", "languageId": "holyc", "version": 1, "text": "public U0 PrintResult(I64 correct, I64 total) {\n  if (correct != total) \"\\033[0;31mFAILED: %d/%d\\033[0;0m\\n\", correct, total;\n  else \"\\033[0;32mPASSED: %d/%d\\033[0;0m\\n\", correct, total;\n}\n\n/* A derived class with NO fields of its own used to lose its entire\n * inheritance: parseClassOffsets early-returned on an empty field list\n * before flattening the base class in, so `class Empty:Base {};` had\n * no fields and size 0 - every member access was a compile error.\n * 24_union.HC covers inheritance where the derived class adds fields;\n * this covers the empty-derived shape plus layout/copy details. */\n\nclass Base\n{\n  I64 a;\n  U8 b;\n};\n\nclass Empty:Base\n{\n};\n\nclass Grand:Empty\n{\n  I64 c;\n};\n\nclass NarrowBase { U8 lo; };\nclass WideDerived:NarrowBase { I64 wide; };\n\nU0 FillBase(Base *base)\n{\n  base->a = 111;\n  base->b = 7;\n}\n\nI32 Main()\n{\n  \"Test - class inheritance (empty derived, layout, upcast): \";\n  I64 correct = 0, tests = 7;\n\n  if (sizeof(Empty) == sizeof(Base)) correct++;\n\n  Empty e;\n  e.a = 42;\n  e.b = 9;\n  if (e.a == 42 && e.b == 9) correct++;\n\n  /* An empty derived class still works as a base one level down. */\n  Grand g;\n  g.a = 1;\n  g.b = 2;\n  g.c = 3;\n  if (g.a == 1 && g.b == 2 && g.c == 3) correct++;\n  if (sizeof(Grand) == sizeof(Base) + 8) correct++;\n\n  /* Derived's first own field re-aligns past a small base. */\n  WideDerived w;\n  w.lo = 5;\n  w.wide = 123456789;\n  if (w.lo == 5 && w.wide == 123456789) correct++;\n  if (sizeof(WideDerived) == 16) correct++;\n\n  /* Upcast: base fields sit at offset 0, so a Base* view works. */\n  FillBase(&e);\n  if (e.a == 111 && e.b == 7) correct++;\n\n  PrintResult(correct,tests);\n  \"====\\n\";\n  return 0;\n}\n"}}}Content-Length: 176

{"jsonrpc": "2.0", "id": 2, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 181

{"jsonrpc": "2.0", "id": 3, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 181

{"jsonrpc": "2.0", "id": 4, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 222

{"jsonrpc": "2.0", "id": 5, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 0, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 177

{"jsonrpc": "2.0", "id": 6, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 18, "character": 4}}}Content-Length: 182

{"jsonrpc": "2.0", "id": 7, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 18, "character": 4}}}Content-Length: 182

{"jsonrpc": "2.0", "id": 8, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 18, "character": 4}}}Content-Length: 223

{"jsonrpc": "2.0", "id": 9, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 18, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 178

{"jsonrpc": "2.0", "id": 10, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 36, "character": 4}}}Content-Length: 183

{"jsonrpc": "2.0", "id": 11, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 36, "character": 4}}}Content-Length: 183

{"jsonrpc": "2.0", "id": 12, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 36, "character": 4}}}Content-Length: 224

{"jsonrpc": "2.0", "id": 13, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 36, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 178

{"jsonrpc": "2.0", "id": 14, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 54, "character": 4}}}Content-Length: 183

{"jsonrpc": "2.0", "id": 15, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 54, "character": 4}}}Content-Length: 183

{"jsonrpc": "2.0", "id": 16, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 54, "character": 4}}}Content-Length: 224

{"jsonrpc": "2.0", "id": 17, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}, "position": {"line": 54, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 129

{"jsonrpc": "2.0", "method": "textDocument/didClose", "params": {"textDocument": {"uri": "file:///tmp/65_class_inheritance.HC"}}}Content-Length: 50

{"jsonrpc": "2.0", "id": 18, "method": "shutdown"}Content-Length: 36

{"jsonrpc": "2.0", "method": "exit"}