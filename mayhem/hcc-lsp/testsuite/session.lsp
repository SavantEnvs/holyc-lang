Content-Length: 109

{"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"rootUri": "file:///tmp", "capabilities": {}}}Content-Length: 57

{"jsonrpc": "2.0", "method": "initialized", "params": {}}Content-Length: 341

{"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": "file:///tmp/fuzz_lsp_doc.HC", "languageId": "holyc", "version": 1, "text": "class Point\n{\n  I64 x;\n  I64 y;\n};\n\nI64 Add(Point *p)\n{\n  return p->x + p->y;\n}\n\nU0 Main()\n{\n  Point pt;\n  pt.x = 1;\n  pt.y = 2;\n  \"%d\\n\", Add(&pt);\n}\n"}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 10, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/fuzz_lsp_doc.HC"}, "position": {"line": 8, "character": 13}}}Content-Length: 175

{"jsonrpc": "2.0", "id": 11, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/fuzz_lsp_doc.HC"}, "position": {"line": 8, "character": 13}}}Content-Length: 175

{"jsonrpc": "2.0", "id": 12, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/fuzz_lsp_doc.HC"}, "position": {"line": 8, "character": 13}}}Content-Length: 216

{"jsonrpc": "2.0", "id": 13, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/fuzz_lsp_doc.HC"}, "position": {"line": 8, "character": 13}, "context": {"includeDeclaration": true}}}Content-Length: 182

{"jsonrpc": "2.0", "id": 14, "method": "textDocument/documentHighlight", "params": {"textDocument": {"uri": "file:///tmp/fuzz_lsp_doc.HC"}, "position": {"line": 8, "character": 13}}}Content-Length: 178

{"jsonrpc": "2.0", "id": 15, "method": "textDocument/prepareRename", "params": {"textDocument": {"uri": "file:///tmp/fuzz_lsp_doc.HC"}, "position": {"line": 8, "character": 13}}}Content-Length: 187

{"jsonrpc": "2.0", "id": 20, "method": "textDocument/rename", "params": {"textDocument": {"uri": "file:///tmp/fuzz_lsp_doc.HC"}, "position": {"line": 8, "character": 13}, "newName": "q"}}Content-Length: 342

{"jsonrpc": "2.0", "method": "textDocument/didChange", "params": {"textDocument": {"uri": "file:///tmp/fuzz_lsp_doc.HC", "version": 2}, "contentChanges": [{"text": "class Point\n{\n  I64 x;\n  I64 y;\n};\n\nI64 Add(Point *p)\n{\n  return p->x + p->z;\n}\n\nU0 Main()\n{\n  Point pt;\n  pt.x = 1;\n  pt.y = 2;\n  \"%d\\n\", Add(&pt);\n}\n"}]}}Content-Length: 170

{"jsonrpc": "2.0", "id": 21, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/fuzz_lsp_doc.HC"}, "position": {"line": 13, "character": 3}}}Content-Length: 50

{"jsonrpc": "2.0", "id": 30, "method": "shutdown"}Content-Length: 36

{"jsonrpc": "2.0", "method": "exit"}