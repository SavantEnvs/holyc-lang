Content-Length: 83

{"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {"capabilities": {}}}Content-Length: 4584

{"jsonrpc": "2.0", "method": "textDocument/didOpen", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC", "languageId": "holyc", "version": 1, "text": "public U0 PrintResult(I64 correct, I64 total) {\n  if (correct != total) \"\\033[0;31mFAILED: %d/%d\\033[0;0m\\n\", correct, total;\n  else \"\\033[0;32mPASSED: %d/%d\\033[0;0m\\n\", correct, total;\n}\n\nBool SizeofString()\n{\n  if (sizeof(\"hello\") != 6) return FALSE;\n  if (sizeof(\"h\") != 2) return FALSE;\n  if (sizeof(\"hello world\") != 12) return FALSE;\n  if (sizeof(\"hello\" \" world\") != 12) return FALSE;\n  if (sizeof(\"hey\" \"how \" \"are \" \" you?\") != 17) return FALSE;\n  return TRUE;\n}\n\nBool SizeofChars()\n{\n  /* This is very quirky */\n  if (sizeof('f') != 1) return FALSE;\n  return TRUE;\n}\n\nBool SizeofEscapedChars()\n{\n  if (sizeof(\"\\f\\f\\f\") != 4) return FALSE;\n  if (sizeof(\"\\\\\\\\\\\\\") != 4) return FALSE;\n  if (sizeof(\"\\0\\0\\0\") != 4) return FALSE;\n  if (sizeof(\"\\n\\n\\n\") != 4) return FALSE;\n  if (sizeof(\"\\r\\r\\r\") != 4) return FALSE;\n  if (sizeof(\"\\t\\t\\t\") != 4) return FALSE;\n  if (sizeof(\"\\v\\v\\v\") != 4) return FALSE;\n  if (sizeof(\"\\\"\\\"\\\"\") != 4) return FALSE;\n  return TRUE;\n}\n\nBool SizeofBytes()\n{\n  if (sizeof(\"\\xa3\\xFF\") != 2) return FALSE;\n  return TRUE;\n}\n\nBool SizeofBuiltinTypes()\n{\n    if (sizeof(U0)   != 0) return FALSE;\n    if (sizeof(Bool) != 1) return FALSE;\n    if (sizeof(I8)   != 1) return FALSE;\n    if (sizeof(U8)   != 1) return FALSE;\n    if (sizeof(I16)  != 2) return FALSE;\n    if (sizeof(U16)  != 2) return FALSE;\n    if (sizeof(I32)  != 4) return FALSE;\n    if (sizeof(U32)  != 4) return FALSE;\n    if (sizeof(I64)  != 8) return FALSE;\n    if (sizeof(U64)  != 8) return FALSE;\n    if (sizeof(F64)  != 8) return FALSE;\n    return TRUE;\n}\n\nclass Type1\n{\n  I64 a;     /* 8 */\n  I16 b;     /* 2 */\n  U8 buf[8]; /* 8 */\n};\n\nclass Type2\n{\n  I64 a; /* 8 */\n};\n\nclass Type3\n{\n  I64 a;   /* 8 */\n  I16 b;   /* 2.. */\n  U8 *buf; /* 8 */\n};\n\nBool SizeofTypes()\n{\n  /* Structs are aligned */\n  if (sizeof(Type1) != 24) return FALSE;\n  if (sizeof(Type2) != 8) return FALSE;\n\n  return TRUE;\n}\n\nBool SizeofPointer()\n{ /* Our pointers are all of size 8 */\n  U8 *u8_ptr;\n  I16 *i16_ptr;\n  I32 *i32_ptr;\n  I64 *i64_ptr;\n\n  if (sizeof(u8_ptr) != 8) return FALSE;\n  if (sizeof(i16_ptr) != 8) return FALSE;\n  if (sizeof(i32_ptr) != 8) return FALSE;\n  if (sizeof(i64_ptr) != 8) return FALSE;\n\n  return TRUE;\n}\n\nBool SizeofArrays()\n{\n  I8  array1[] = {1,2,3};\n  I16 array2[] = {1,2,3};\n  I32 array3[] = {1,2,3};\n  I64 array4[] = {1,2,3};\n  Type3 array5[] = {\n    {1,1,\"a\"},\n    {2,2,\"b\"},\n    {3,3,\"c\"},\n  };\n  U8 *strs[] = {\"hello\", \" world\\n\"};\n\n  if (sizeof(array1) != sizeof(I8)  * 3) return FALSE;\n  if (sizeof(array2) != sizeof(I16) * 3) return FALSE;\n  if (sizeof(array3) != sizeof(I32) * 3) return FALSE;\n  if (sizeof(array4) != sizeof(I64) * 3) return FALSE;\n  if (sizeof(array5) != sizeof(Type3) * 3) return FALSE;\n\n\n  if (sizeof(array1) / sizeof(array1[0]) != 3) return FALSE;\n  if (sizeof(array2) / sizeof(array2[0]) != 3) return FALSE;\n  if (sizeof(array3) / sizeof(array3[0]) != 3) return FALSE;\n  if (sizeof(array4) / sizeof(array4[0]) != 3) return FALSE;\n  if (sizeof(array5) / sizeof(array5[0]) != 3) return FALSE;\n  if (sizeof(strs) / sizeof(strs[0]) != 2) return FALSE;\n\n  if (sizeof(strs)    != sizeof(U8 *) * 2) return FALSE;\n  if (sizeof(strs[0]) != 8) return FALSE;\n  if (sizeof(strs[1]) != 8) return FALSE;\n\n  return TRUE;\n}\n\nI32 Main()\n{\n  \"Test - sizeof(...): \\n\";\n  I64 tests = 8;\n  I64 correct = 0;\n  \n  if (SizeofString()) {\n    correct++;\n  } else {\n    \"Failed - SizeofString()\\n\";\n  }\n\n  if (SizeofChars()) {\n    correct++;\n  } else {\n    \"Failed - SizeofChars()\\n\";\n  }\n  \n  if (SizeofEscapedChars()) {\n    correct++;\n  } else {\n    \"Failed - SizeofEscapedChars()\\n\";\n  }\n\n  if (SizeofBytes()) {\n    correct++;\n  } else {\n    \"Failed - SizeofBytes()\\n\";\n  }\n\n  if (SizeofBuiltinTypes()) {\n    correct++;\n  } else {\n    \"Failed - SizeofBuiltinTypes()\\n\";\n  }\n  \n  if (SizeofTypes()) {\n    correct++;\n  } else {\n    \"Failed - SizeofTypes()\\n\";\n  }\n  \n  if (SizeofPointer()) {\n    correct++;\n  } else {\n    \"Failed - SizeofPointer()\\n\";\n  }\n\n  if (SizeofArrays()) {\n    correct++;\n  } else {\n    \"Failed - SizeofArrays()\\n\";\n  }\n\n  PrintResult(correct,tests);\n  \"====\\n\";\n  return 0;\n}\n"}}}Content-Length: 165

{"jsonrpc": "2.0", "id": 2, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 3, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 170

{"jsonrpc": "2.0", "id": 4, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 0, "character": 4}}}Content-Length: 211

{"jsonrpc": "2.0", "id": 5, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 0, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 166

{"jsonrpc": "2.0", "id": 6, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 48, "character": 4}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 7, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 48, "character": 4}}}Content-Length: 171

{"jsonrpc": "2.0", "id": 8, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 48, "character": 4}}}Content-Length: 212

{"jsonrpc": "2.0", "id": 9, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 48, "character": 4}, "context": {"includeDeclaration": true}}}Content-Length: 167

{"jsonrpc": "2.0", "id": 10, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 96, "character": 0}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 11, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 96, "character": 0}}}Content-Length: 172

{"jsonrpc": "2.0", "id": 12, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 96, "character": 0}}}Content-Length: 213

{"jsonrpc": "2.0", "id": 13, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 96, "character": 0}, "context": {"includeDeclaration": true}}}Content-Length: 168

{"jsonrpc": "2.0", "id": 14, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 144, "character": 3}}}Content-Length: 173

{"jsonrpc": "2.0", "id": 15, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 144, "character": 3}}}Content-Length: 173

{"jsonrpc": "2.0", "id": 16, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 144, "character": 3}}}Content-Length: 214

{"jsonrpc": "2.0", "id": 17, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 144, "character": 3}, "context": {"includeDeclaration": true}}}Content-Length: 168

{"jsonrpc": "2.0", "id": 18, "method": "textDocument/hover", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 192, "character": 0}}}Content-Length: 173

{"jsonrpc": "2.0", "id": 19, "method": "textDocument/definition", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 192, "character": 0}}}Content-Length: 173

{"jsonrpc": "2.0", "id": 20, "method": "textDocument/completion", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 192, "character": 0}}}Content-Length: 214

{"jsonrpc": "2.0", "id": 21, "method": "textDocument/references", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}, "position": {"line": 192, "character": 0}, "context": {"includeDeclaration": true}}}Content-Length: 118

{"jsonrpc": "2.0", "method": "textDocument/didClose", "params": {"textDocument": {"uri": "file:///tmp/38_sizeof.HC"}}}Content-Length: 50

{"jsonrpc": "2.0", "id": 22, "method": "shutdown"}Content-Length: 36

{"jsonrpc": "2.0", "method": "exit"}