Content-Length: 83

{"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {}}}Content-Length: 3036

{"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC", "languageId": "holyc", "version": 1, "text": "public U0 PrintResult(I64 correct, I64 total) {\n  if (correct != total) \"\\033[0;31mFAILED: %d/%d\\033[0;0m\\n\", correct, total;\n  else \"\\033[0;32mPASSED: %d/%d\\033[0;0m\\n\", correct, total;\n}\n\nBool TestBreakInLoopCrazy()\n{\n  I64 i,j,k;\n  switch (1) {\n    case 1:\n      for (i = 0; i < 10; ++i) {\n        for (j = 0; j < 10; ++j) {\n          for (k = 0; k < 10; ++k) {\n            if (k == 5) break;\n          }\n          if (j == 6) break;\n        }\n        if (i == 7) break;\n      }\n      break;\n    case 2:  return FALSE;\n    default: return FALSE;\n  }\n\n  return i == 7 && \n         j == 6 && \n         k == 5;\n}\n\nBool TestBreakInLoop()\n{\n  I64 i = 0;\n  switch (1) {\n    case 1:\n      for (; i < 10; ++i) {\n        if (i == 5) {\n          break; // This break should be part of the loop\n        }\n      }\n      break;\n    case 2:  return FALSE;\n    default: return FALSE;\n  }\n  return i == 5;\n}\n\nBool UnNamedCase()\n{\n  I32 num = 0;\n  for (I32 i = 0; i <= 5; ++i) {\n    switch (i) {\n      case: num++; break; //0\n      case: num++; break; //1\n      case 3: num++; break; //3\n      case: num++; break; //4\n      case: num++; break; //5\n    }\n  }\n  return num == 5;\n}\n\nBool TestOutOfRange()\n{\n  I64 num = 2000;\n  I64 is_set = 0;\n\n  switch (num) {\n    case 10: is_set = -1; break;\n    case 20: is_set = -1; break;\n    case 30: is_set = -1; break;\n    default: is_set = 1; break;\n  }\n\n  return is_set == 1;\n}\n\nBool TestNoBoundsSwitch()\n{\n  I64 num = 0;\n  for (I64 i = 0; i < 5; ++i) {\n    switch [i] {\n      case:   num++; break;\n      case 1: num++; break;\n      case 2: num++; break;\n      case 4: num++; break;\n      default: break;\n    }\n  }\n\n  return num == 4;\n}\n\nI32 Main(I32 argc, U8 **argv)\n{\n  \"Test - Switch statement: \";\n  I64 correct = 0, tests = 7, count = 0;\n  I64 i = 0;\n\n  for (; i < 10; ++i) {\n    switch (i) {\n      case 1:  count++; break;\n      case 2:  count++; break;\n      case 3:  count++; break;\n      case 7:  count++; break;\n      case 8:  count++; break;\n      case 10: count++; break;\n      case 9:  count++; break;\n      default: count--; break;\n    }\n  }\n  if (count == 2) {\n    correct++;\n  }\n\n  count ^= count;\n  U8 *name = \"hello\", *ptr = name;\n  while (*ptr) {\n    switch (*ptr) {\n      case 'h': count++; break;\n      case 'e': count++; break;\n      case 'l': count++; break;\n      case 'o': count++; break;\n      case 'z': count++; break;\n      default:  count--; break;\n    }\n    ++ptr;\n  }\n\n  if (count == 5) {\n    correct++;\n  }\n\n  if (TestBreakInLoop())      correct++;\n  if (TestBreakInLoopCrazy()) correct++;\n  if (UnNamedCase())          correct++;\n  if (TestNoBoundsSwitch())   correct++;\n  if (TestOutOfRange())       correct++;\n\n  PrintResult(correct,tests);\n  return 0;\n}\n"}}}Content-Length: 165

{"jsonrpc": "2.0", "id": 2, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 3, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 4, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 211

{"jsonrpc": "2.0", "id": 5, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 0, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 166

{"jsonrpc": "2.0", "id": 6, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 35, "character": 4}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 7, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 35, "character": 4}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 8, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 35, "character": 4}}}Content-Length: 212

{"jsonrpc": "2.0", "id": 9, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 35, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 167

{"jsonrpc": "2.0", "id": 10, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 70, "character": 4}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 11, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 70, "character": 4}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 12, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 70, "character": 4}}}Content-Length: 213

{"jsonrpc": "2.0", "id": 13, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 70, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 168

{"jsonrpc": "2.0", "id": 14, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 105, "character": 4}}}Content-Length: 173

{"jsonrpc": "2.0", "id": 15, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 105, "character": 4}}}Content-Length: 173

{"jsonrpc": "2.0", "id": 16, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 105, "character": 4}}}Content-Length: 214

{"jsonrpc": "2.0", "id": 17, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 105, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 168

{"jsonrpc": "2.0", "id": 18, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 140, "character": 1}}}Content-Length: 173

{"jsonrpc": "2.0", "id": 19, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 140, "character": 1}}}Content-Length: 173

{"jsonrpc": "2.0", "id": 20, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 140, "character": 1}}}Content-Length: 214

{"jsonrpc": "2.0", "id": 21, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}, "position": {"line": 140, "character": 1}, "context": {"includeDeclaration": true}}}Content-Length: 118

{"jsonrpc": "2.0", "method": "textDocument/didClose", "params": {"textDocument": {"uri": "file:///tmp/19_switch.HC"}}}Content-Length: 50

{"jsonrpc": "2.0", "id": 22, "method": "shutdown"}Content-Length: 36

{"jsonrpc": "2.0", "method": "exit"}