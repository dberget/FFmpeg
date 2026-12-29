/* Some loops of the video filters, written in Ouro and kept as machine code (NAME.S), and some in C with NEON.
 * On arm64 Macs, and on x86-64 Linux in the files that say OURO_X86: there they were tested. Elsewhere, and with --extra-cflags=-DNO_OURO_LOOPS, the lines of FFmpeg are compiled as they were. */
#ifndef AVFILTER_OURO_OURO_H
#define AVFILTER_OURO_OURO_H

#include "config.h"

#if ARCH_AARCH64 && defined(__APPLE__) && !defined(NO_OURO_LOOPS)
#define OURO_LOOPS 1
#elif ARCH_X86_64 && defined(__linux__) && defined(OURO_X86) && !defined(NO_OURO_LOOPS)
#define OURO_LOOPS 1
#endif

#endif /* AVFILTER_OURO_OURO_H */
