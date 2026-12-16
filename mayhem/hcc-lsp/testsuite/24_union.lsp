Content-Length: 83

{"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {}}}Content-Length: 3421

{"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC", "languageId": "holyc", "version": 1, "text": "public U0 PrintResult(I64 correct, I64 total) {\n  if (correct != total) \"\\033[0;31mFAILED: %d/%d\\033[0;0m\\n\", correct, total;\n  else \"\\033[0;32mPASSED: %d/%d\\033[0;0m\\n\", correct, total;\n}\n\nclass BaseClass\n{\n  I64 base;\n  U8 *base_name;\n};\n\nclass SuperClass:BaseClass\n{\n  I64 super;\n  U8 *super_name;\n};\n\nBool TestInheritanceOneLevel()\n{\n  I64 correct = 0, tests = 4;\n  SuperClass *s = MAlloc(sizeof(SuperClass));\n\n  s->base = 420;\n  s->base_name = \"base_class\";\n  s->super = 69;\n  s->super_name = \"super_name\";\n\n  if (!StrCmp(s->base_name,\"base_class\")) correct++;\n  if (s->base == 420) correct++;\n  if (!StrCmp(s->super_name,\"super_name\")) correct++;\n  if (s->super == 69) correct++;\n\n  Free(s);\n  return correct == tests;\n}\n\npublic class Another:SuperClass\n{\n  I64 another;\n  U8 *another_name;\n};\n\nBool TestInheritanceTwoLevels()\n{\n  I64 correct = 0, tests = 6;\n  Another *a = MAlloc(sizeof(Another)); \n\n  a->base = 420;\n  a->base_name = \"base_class\";\n  a->super = 69;\n  a->super_name = \"super_name\";\n  a->another = 42;\n  a->another_name = \"another_name\";\n\n  if (a->base == 420) correct++;\n  if (!StrCmp(a->base_name,\"base_class\")) correct++;\n\n  if (a->super == 69) correct++;\n  if (!StrCmp(a->super_name,\"super_name\")) correct++;\n\n  if (a->another == 42) correct++;\n  if (!StrCmp(a->another_name,\"another_name\")) correct++;\n\n  Free(a);\n  return correct == tests;\n}\n\nclass UnionClass \n{\n  I64 type;\n  union {\n    U8 *name;\n    Bool is_ok;\n  };\n};\n\nunion Cat\n{\n  U8 *fish;\n  I64 is;\n};\n\nBool TestSimpleUnion()\n{\n  I64 correct = 0, tests = 2;\n  UnionClass *u = MAlloc(sizeof(UnionClass));\n  Cat cat;\n  u->type = 0;\n  u->name = \"Foo\";\n\n  cat.fish = \"food\";\n  if (!StrCmp(cat.fish,\"food\")) {\n    correct++;\n  }\n\n  if (!StrCmp(u->name,\"Foo\")) {\n    correct++;\n  }\n  Free(u);\n  return correct == tests;\n}\n\nclass UnionClass2\n{\n  I64 type;\n  union {\n    class {\n      U8 *name;\n      I64 age;\n    };\n    class {\n      U8 *car;\n      I64 milage;\n    };\n  };\n};\n\n/**\n * This test looks very strange but is how unions work.\n * They allocate enough space for the largest member.\n * As both of the anonymous classes are the same size,\n * accessing a member of one references the other. ie:\n * car == name and age == milage\n */\nBool TestComplexUnion()\n{\n  I64 correct = 0, tests = 4;\n  UnionClass2 *u = MAlloc(sizeof(UnionClass2));\n  u->name = \"Brian\";\n  u->age = 46;\n\n  if (!StrCmp(u->name,\"Brian\") && u->age == 46) correct++;\n  /* This is how unions work, despite it looking weird*/\n  if (!StrCmp(u->car,\"Brian\") && u->milage == 46) correct++;\n\n  u->car = \"Suzuki\";\n  u->milage = 17;\n\n  if (!StrCmp(u->car,\"Suzuki\") && u->milage == 17) correct++;\n  if (!StrCmp(u->name,\"Suzuki\") && u->age == 17) correct++;\n\n  Free(u);\n  return correct == tests;\n}\n\n\nI32 Main()\n{\n  I64 correct = 0, tests = 4;\n  \"Test: Union and class inheritance: \";\n  if (TestInheritanceOneLevel()) correct++;\n  if (TestInheritanceTwoLevels()) correct++;\n  if (TestSimpleUnion()) correct++;\n  if (TestComplexUnion()) correct++;\n  PrintResult(correct,tests);\n  \"====\\n\";\n  return 0;\n}\n"}}}Content-Length: 164

{"jsonrpc": "2.0", "id": 2, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 169

{"jsonrpc": "2.0", "id": 3, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 169

{"jsonrpc": "2.0", "id": 4, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 210

{"jsonrpc": "2.0", "id": 5, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 0, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 165

{"jsonrpc": "2.0", "id": 6, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 39, "character": 4}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 7, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 39, "character": 4}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 8, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 39, "character": 4}}}Content-Length: 211

{"jsonrpc": "2.0", "id": 9, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 39, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 166

{"jsonrpc": "2.0", "id": 10, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 78, "character": 4}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 11, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 78, "character": 4}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 12, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 78, "character": 4}}}Content-Length: 212

{"jsonrpc": "2.0", "id": 13, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 78, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 167

{"jsonrpc": "2.0", "id": 14, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 117, "character": 3}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 15, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 117, "character": 3}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 16, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 117, "character": 3}}}Content-Length: 213

{"jsonrpc": "2.0", "id": 17, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 117, "character": 3}, "context": {"includeDeclaration": true}}}Content-Length: 167

{"jsonrpc": "2.0", "id": 18, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 156, "character": 4}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 19, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 156, "character": 4}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 20, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 156, "character": 4}}}Content-Length: 213

{"jsonrpc": "2.0", "id": 21, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}, "position": {"line": 156, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 117

{"jsonrpc": "2.0", "method": "textDocument/didClose", "params": {"textDocument": {"uri": "file:///tmp/24_union.HC"}}}Content-Length: 50

{"jsonrpc": "2.0", "id": 22, "method": "shutdown"}Content-Length: 36

{"jsonrpc": "2.0", "method": "exit"}