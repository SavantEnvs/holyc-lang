Content-Length: 83

{"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {}}}Content-Length: 1179

{"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC", "languageId": "holyc", "version": 1, "text": "public U0 PrintResult(I64 correct, I64 total) {\n  if (correct != total) \"\\033[0;31mFAILED: %d/%d\\033[0;0m\\n\", correct, total;\n  else \"\\033[0;32mPASSED: %d/%d\\033[0;0m\\n\", correct, total;\n}\n\npublic U0 quickSort(I64 *arr, I64 hi, I64 lo=0)\n{\n  if (lo < hi) {\n    I64 pivot = arr[hi], idx = lo, i = lo;\n    while (i < hi) {\n      if (arr[i] <= pivot) {\n        I64 tmp = arr[i];\n        arr[i] = arr[idx];\n        arr[idx] = tmp;\n        ++idx;\n      }\n      ++i;\n    }\n    arr[hi] = arr[idx];\n    arr[idx] = pivot;\n    quickSort(arr,idx-1,lo);\n    quickSort(arr,hi,idx+1);\n  }\n}\n\nI32 Main()\n{\n  \"Test - qsort, recursion and default function params: \";\n  I64 correct = 0;\n  I64 nums[10] = {11,1,2,4,0,5,6,7,8,3};    \n  I64 expected[10] = {0,1,2,3,4,5,6,7,8,11};\n  quickSort(nums,10-1);\n\n  for (I64 i = 0; i < 10; ++i) {\n    if (nums[i] != expected[i]) {\n      break;\n    } \n    correct++;\n  }\n  PrintResult(correct == 10, 1);\n  \"====\\n\";\n  return 0;\n}\nMain;\n"}}}Content-Length: 164

{"jsonrpc": "2.0", "id": 2, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 169

{"jsonrpc": "2.0", "id": 3, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 169

{"jsonrpc": "2.0", "id": 4, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 210

{"jsonrpc": "2.0", "id": 5, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 0, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 165

{"jsonrpc": "2.0", "id": 6, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 11, "character": 4}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 7, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 11, "character": 4}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 8, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 11, "character": 4}}}Content-Length: 211

{"jsonrpc": "2.0", "id": 9, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 11, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 166

{"jsonrpc": "2.0", "id": 10, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 22, "character": 3}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 11, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 22, "character": 3}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 12, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 22, "character": 3}}}Content-Length: 212

{"jsonrpc": "2.0", "id": 13, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 22, "character": 3}, "context": {"includeDeclaration": true}}}Content-Length: 166

{"jsonrpc": "2.0", "id": 14, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 33, "character": 4}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 15, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 33, "character": 4}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 16, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 33, "character": 4}}}Content-Length: 212

{"jsonrpc": "2.0", "id": 17, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 33, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 166

{"jsonrpc": "2.0", "id": 18, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 44, "character": 0}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 19, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 44, "character": 0}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 20, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 44, "character": 0}}}Content-Length: 212

{"jsonrpc": "2.0", "id": 21, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}, "position": {"line": 44, "character": 0}, "context": {"includeDeclaration": true}}}Content-Length: 117

{"jsonrpc": "2.0", "method": "textDocument/didClose", "params": {"textDocument": {"uri": "file:///tmp/10_qsort.HC"}}}Content-Length: 50

{"jsonrpc": "2.0", "id": 22, "method": "shutdown"}Content-Length: 36

{"jsonrpc": "2.0", "method": "exit"}