Content-Length: 83

{"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {}}}Content-Length: 1175

{"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC", "languageId": "holyc", "version": 1, "text": "public U0 PrintResult(I64 correct, I64 total) {\n  if (correct != total) \"\\033[0;31mFAILED: %d/%d\\033[0;0m\\n\", correct, total;\n  else \"\\033[0;32mPASSED: %d/%d\\033[0;0m\\n\", correct, total;\n}\n\n#define _SOME_STRING      (\"Hello World\")\n#define _SOME_INT_MATHS   (10+(2*5+8-1))\n#define _SOME_FLOAT_MATHS (0.2+(2.2*5.2+8-1))\n\n#ifdef _SOME_STRING\n#define FOO 24\n#else\n#define FOO 0\n#endif\n\n#ifndef FOO_BAR\n#define BAR 32\n#else \n#define BAR 4\n#endif\n\n\n#if defined(__FOO__)\n#define _INTVAL (420)\n#elif defined(_SOME_STRING) && 32 && 1 && \\\n  defined(_SOME_INT_MATHS)\n#define _INTVAL (42)\n#endif\n\n\nI32 Main()\n{\n  I64 correct = 0, tests = 6;\n  \"Test - Preprocessor: \";\n\n  if (!StrCmp(_SOME_STRING,\"Hello World\")) correct++;\n  if (_SOME_INT_MATHS == 27) correct++;\n  if (_SOME_FLOAT_MATHS == 18.64) correct++;\n  if (FOO == 24) correct++;\n  if (BAR == 32) correct++;\n  if (_INTVAL == 42) correct++;\n  PrintResult(correct,tests);\n  \"====\\n\";\n  return 0;\n}\n\n"}}}Content-Length: 165

{"jsonrpc": "2.0", "id": 2, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 3, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 4, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 211

{"jsonrpc": "2.0", "id": 5, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 0, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 166

{"jsonrpc": "2.0", "id": 6, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 11, "character": 4}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 7, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 11, "character": 4}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 8, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 11, "character": 4}}}Content-Length: 212

{"jsonrpc": "2.0", "id": 9, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 11, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 167

{"jsonrpc": "2.0", "id": 10, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 22, "character": 4}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 11, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 22, "character": 4}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 12, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 22, "character": 4}}}Content-Length: 213

{"jsonrpc": "2.0", "id": 13, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 22, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 167

{"jsonrpc": "2.0", "id": 14, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 33, "character": 4}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 15, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 33, "character": 4}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 16, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 33, "character": 4}}}Content-Length: 213

{"jsonrpc": "2.0", "id": 17, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 33, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 167

{"jsonrpc": "2.0", "id": 18, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 44, "character": 1}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 19, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 44, "character": 1}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 20, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 44, "character": 1}}}Content-Length: 213

{"jsonrpc": "2.0", "id": 21, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}, "position": {"line": 44, "character": 1}, "context": {"includeDeclaration": true}}}Content-Length: 118

{"jsonrpc": "2.0", "method": "textDocument/didClose", "params": {"textDocument": {"uri": "file:///tmp/29_macros.HC"}}}Content-Length: 50

{"jsonrpc": "2.0", "id": 22, "method": "shutdown"}Content-Length: 36

{"jsonrpc": "2.0", "method": "exit"}