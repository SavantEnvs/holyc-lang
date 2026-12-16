Content-Length: 83

{"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {}}}Content-Length: 1974

{"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC", "languageId": "holyc", "version": 1, "text": "public U0 PrintResult(I64 correct, I64 total) {\n  if (correct != total) \"\\033[0;31mFAILED: %d/%d\\033[0;0m\\n\", correct, total;\n  else \"\\033[0;32mPASSED: %d/%d\\033[0;0m\\n\", correct, total;\n}\n\n/* TempleOS \"flexible array\" trick: a trailing `U0 body;` member is a\n * zero-size placeholder whose address points to the byte just past the\n * real fields. Allocate `sizeof(Hdr) + N`, then read/write N payload\n * bytes via `&hdr->body`. */\n\nclass Hdr\n{\n  I64 size;\n  /* Flexibly array member */\n  U0  body;\n};\n\nBool LayoutMatchesSizeof()\n{\n  Hdr *h = MAlloc(64);\n  I64 base   = h(U8 *);\n  I64 bodyat = &h->body;\n  I64 ok = sizeof(Hdr) == 8 && bodyat - base == 8;\n  Free(h);\n  return ok;\n}\n\nBool RoundTripPayload()\n{\n  U8 *src = \"hello\";\n  I64 n = 5;\n  /* Creating the flexible Array, all be it dynamically. You can only `MemCpy`\n   * in and out of it*/\n  Hdr *h = MAlloc(sizeof(Hdr) + n);\n  h->size = n;\n  MemCpy(&h->body, src, n);\n\n  U8 buf[8];\n  MemCpy(buf, &h->body, h->size);\n  buf[h->size] = 0;\n\n  Bool ok = h->size == 5 && !StrCmp(buf, \"hello\");\n  Free(h);\n  return ok;\n}\n\nclass HdrMixed\n{\n  I64 a;\n  U8  b;\n  U0  body;\n};\n\nBool MixedFieldsAligned()\n{\n  HdrMixed *h = MAlloc(64);\n  I64 base   = h(U8 *);\n  I64 bodyat = &h->body;\n  /* Real fields occupy 0..8 (I64) + 8..9 (U8) = 9 bytes. body sits at\n   * offset 9; class size pads up to the next 8-byte boundary. */\n  Bool ok = bodyat - base == 9 && sizeof(HdrMixed) == 16;\n  Free(h);\n  return ok;\n}\n\nI32 Main()\n{\n  \"Test - Trailing U0 placeholder fields: \";\n  I64 correct = 0, tests = 3;\n  if (LayoutMatchesSizeof) correct++;\n  if (RoundTripPayload) correct++;\n  if (MixedFieldsAligned) correct++;\n  PrintResult(correct, tests);\n  \"====\\n\";\n  return 0;\n}\n"}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 2, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 177

{"jsonrpc": "2.0", "id": 3, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 177

{"jsonrpc": "2.0", "id": 4, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 218

{"jsonrpc": "2.0", "id": 5, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 0, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 173

{"jsonrpc": "2.0", "id": 6, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 19, "character": 4}}}Content-Length: 178

{"jsonrpc": "2.0", "id": 7, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 19, "character": 4}}}Content-Length: 178

{"jsonrpc": "2.0", "id": 8, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 19, "character": 4}}}Content-Length: 219

{"jsonrpc": "2.0", "id": 9, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 19, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 174

{"jsonrpc": "2.0", "id": 10, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 38, "character": 4}}}Content-Length: 179

{"jsonrpc": "2.0", "id": 11, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 38, "character": 4}}}Content-Length: 179

{"jsonrpc": "2.0", "id": 12, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 38, "character": 4}}}Content-Length: 220

{"jsonrpc": "2.0", "id": 13, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 38, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 174

{"jsonrpc": "2.0", "id": 14, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 57, "character": 4}}}Content-Length: 179

{"jsonrpc": "2.0", "id": 15, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 57, "character": 4}}}Content-Length: 179

{"jsonrpc": "2.0", "id": 16, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 57, "character": 4}}}Content-Length: 220

{"jsonrpc": "2.0", "id": 17, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 57, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 174

{"jsonrpc": "2.0", "id": 18, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 76, "character": 0}}}Content-Length: 179

{"jsonrpc": "2.0", "id": 19, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 76, "character": 0}}}Content-Length: 179

{"jsonrpc": "2.0", "id": 20, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 76, "character": 0}}}Content-Length: 220

{"jsonrpc": "2.0", "id": 21, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}, "position": {"line": 76, "character": 0}, "context": {"includeDeclaration": true}}}Content-Length: 125

{"jsonrpc": "2.0", "method": "textDocument/didClose", "params": {"textDocument": {"uri": "file:///tmp/42_class_u0_tail.HC"}}}Content-Length: 50

{"jsonrpc": "2.0", "id": 22, "method": "shutdown"}Content-Length: 36

{"jsonrpc": "2.0", "method": "exit"}