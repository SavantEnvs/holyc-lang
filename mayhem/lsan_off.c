/* Turn LeakSanitizer off at build time (SPEC 6.2 item 15): hcc allocates from arenas it never
 * frees, so leak reports are noise. ASan and UBSan stay fully active. */
int __lsan_is_turned_off(void) { return 1; }
