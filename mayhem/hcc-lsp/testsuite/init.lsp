Content-Length: 109

{"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"rootUri": "file:///tmp", "capabilities": {}}}Content-Length: 341

{"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": "file:///tmp/fuzz_lsp_doc.HC", "languageId": "holyc", "version": 1, "text": "class Point\n{\n  I64 x;\n  I64 y;\n};\n\nI64 Add(Point *p)\n{\n  return p->x + p->y;\n}\n\nU0 Main()\n{\n  Point pt;\n  pt.x = 1;\n  pt.y = 2;\n  \"%d\\n\", Add(&pt);\n}\n"}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 10, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/fuzz_lsp_doc.HC"}, "position": {"line": 8, "character": 13}}}