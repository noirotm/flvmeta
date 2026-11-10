/* https://github.com/noirotm/flvmeta/issues/34 */
#include "fixture.h"

int write_flv_fixture(FILE * file, int argc, char ** argv) {
    static const unsigned char audio[] = {
        0x2F, /* MP3, 44.1 kHz, 16-bit stereo */
        0     /* Dummy payload; no audio decoding needed */
    };

    (void)argv;
    if (argc != 0) {
        return 1;
    }
    return !(fseek(file, 0, SEEK_SET) == 0 && fixture_header(file, 4)
        && fixture_tag(file, 8, audio, sizeof(audio)));
}
