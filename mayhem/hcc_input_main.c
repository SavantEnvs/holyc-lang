/*
 * mayhem/hcc_input_main.c: input-staging front end for the file-input Mayhem targets.
 *
 * hcc picks what to do with a file by its name: cliGetFileType() (src/cli.c) accepts only
 * *.HC / *.HH / *.s / *.o / *.so, and anything else is "Unknown commandline options", exit 1,
 * before the lexer runs. Mayhem's mfuzz stages each test case under a name of its own, so on
 * the cloud every input stopped in CLI parsing (the same ~1.4k edges for every input).
 *
 * This wrapper copies the input file (the LAST argv, i.e. `@@`) to
 * $TMPDIR/hcc-input-<pid>-XXXXXX/input.HC and calls upstream's unchanged main() (main.c is
 * compiled a second time with -Dmain=hcc_main) with that path in its place. Every option and
 * every byte of the input reach hcc as they are; only the file name changes. The private
 * directory is removed at exit. No state is kept between runs: each input is its own process.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int hcc_main(int argc, char **argv);

static char staged_dir[4096];
static char staged_file[4096 + 16];

static void cleanup(void) {
    if (staged_file[0]) unlink(staged_file);
    if (staged_dir[0]) rmdir(staged_dir);
}

static int copy_file(const char *from, const char *to) {
    FILE *in = fopen(from, "rb");
    if (!in) return -1;
    FILE *out = fopen(to, "wb");
    if (!out) {
        fclose(in);
        return -1;
    }
    char buf[65536];
    size_t n;
    int rc = 0;
    while ((n = fread(buf, 1, sizeof buf, in)) > 0) {
        if (fwrite(buf, 1, n, out) != n) {
            rc = -1;
            break;
        }
    }
    if (ferror(in)) rc = -1;
    fclose(in);
    if (fclose(out) != 0) rc = -1;
    return rc;
}

int main(int argc, char **argv) {
    if (argc < 2) return hcc_main(argc, argv);

    const char *tmp = getenv("TMPDIR");
    if (!tmp || !*tmp) tmp = "/tmp";
    snprintf(staged_dir, sizeof staged_dir, "%s/hcc-input-%d-XXXXXX", tmp, (int)getpid());
    if (!mkdtemp(staged_dir)) {
        perror("hcc_input_main: mkdtemp");
        return 2;
    }
    snprintf(staged_file, sizeof staged_file, "%s/input.HC", staged_dir);
    atexit(cleanup);
    if (copy_file(argv[argc - 1], staged_file) != 0) {
        perror("hcc_input_main: staging the input");
        return 2;
    }
    argv[argc - 1] = staged_file;
    return hcc_main(argc, argv);
}
