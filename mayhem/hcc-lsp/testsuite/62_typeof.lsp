Content-Length: 83

{"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {}}}Content-Length: 1099

{"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC", "languageId": "holyc", "version": 1, "text": "\"Test - typeof: \";\npublic U0 PrintResult(I64 correct, I64 total) {\n  if (correct != total) \"\\033[0;31mFAILED: %d/%d\\033[0;0m\\n\", correct, total;\n  else \"\\033[0;32mPASSED: %d/%d\\033[0;0m\\n\", correct, total;\n}\n\nclass TypeofVec2\n{\n  F64 x;\n  F64 y;\n};\n\nI64 correct = 0;\nI64 tests = 8;\n\nF64 Half(F64 v) { return v / 2.0; }\n\nU0 Main()\n{\n  I64 i = 5;\n  U8 *s = \"hi\";\n  TypeofVec2 v;\n\n  if (!StrCmp(typeof(1+1), \"I64\")) correct++;\n  if (!StrCmp(typeof(1.5), \"F64\")) correct++;\n  if (!StrCmp(typeof(i), \"I64\")) correct++;\n  if (!StrCmp(typeof(&i), \"I64 *\")) correct++;\n  if (!StrCmp(typeof(s), \"U8 *\")) correct++;\n  if (!StrCmp(typeof(v), \"TypeofVec2\")) correct++;\n  if (!StrCmp(typeof(U8*), \"U8 *\")) correct++;\n  /* The operand is type-checked, not evaluated. */\n  if (!StrCmp(typeof(Half(4.0)), \"F64\")) correct++;\n}\nMain;\n\nPrintResult(correct, tests);\n'===\\n';\nExit(0);\n"}}}Content-Length: 165

{"jsonrpc": "2.0", "id": 2, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 3, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 4, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 211

{"jsonrpc": "2.0", "id": 5, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 0, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 165

{"jsonrpc": "2.0", "id": 6, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 9, "character": 4}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 7, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 9, "character": 4}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 8, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 9, "character": 4}}}Content-Length: 211

{"jsonrpc": "2.0", "id": 9, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 9, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 167

{"jsonrpc": "2.0", "id": 10, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 18, "character": 1}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 11, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 18, "character": 1}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 12, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 18, "character": 1}}}Content-Length: 213

{"jsonrpc": "2.0", "id": 13, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 18, "character": 1}, "context": {"includeDeclaration": true}}}Content-Length: 167

{"jsonrpc": "2.0", "id": 14, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 27, "character": 4}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 15, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 27, "character": 4}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 16, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 27, "character": 4}}}Content-Length: 213

{"jsonrpc": "2.0", "id": 17, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 27, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 167

{"jsonrpc": "2.0", "id": 18, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 36, "character": 4}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 19, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 36, "character": 4}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 20, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 36, "character": 4}}}Content-Length: 213

{"jsonrpc": "2.0", "id": 21, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}, "position": {"line": 36, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 118

{"jsonrpc": "2.0", "method": "textDocument/didClose", "params": {"textDocument": {"uri": "file:///tmp/62_typeof.HC"}}}Content-Length: 50

{"jsonrpc": "2.0", "id": 22, "method": "shutdown"}Content-Length: 36

{"jsonrpc": "2.0", "method": "exit"}