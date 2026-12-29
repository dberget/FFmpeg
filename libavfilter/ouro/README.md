# Faster loops for the video filters

FFmpeg 9.0.2 with the hot loops of about 101 source files of video filters written again: 216 loops in Ouro, a small language for finding fast programs, the others in C with NEON. Same pictures, less time.

**On arm64 Macs, and 155 of the loops on x86-64 Linux.** Everywhere else, and with `--extra-cflags=-DNO_OURO_LOOPS`, FFmpeg's own lines are compiled as they were. No line of FFmpeg was taken out: every change stands between `#ifdef OURO_LOOPS`, which [ouro.h](ouro.h) sets.

- `NAME.S` is the machine code for arm64 that Ouro made of a loop, `NAME.h` how it is called and what it counts on.
- `x86/` has each loop twice, made by clang out of what Ouro wrote: for AVX2 and for any x86-64. [x86/pick.c](x86/pick.c) asks which the chip can run.
- Most loops take pictures with 8 bits a value. Other depths, and modes that a loop does not know, go through FFmpeg's code.

## Build

As ever: `./configure && make`. Nothing else is needed, the machine code lies here.

## Checked

- 427 settings of the filters on 7 kinds of input, against FFmpeg 9.0.2: the same pictures and messages in all 2,966 cases that FFmpeg accepts; the other 23 it refuses itself.
- FFmpeg's own tests, those that need no samples and five for yadif: 2,860 on an arm64 Mac, none failed, with the loops and with `NO_OURO_LOOPS`. On x86-64 Linux with gcc: 2,854, none failed, with AVX2 and with `CPUFLAGS=0`, which takes the code for any chip. The 2,966 comparisons were made there both ways, too.
- `colorlevels` of FFmpeg 9.0.2 with many threads sometimes gives another picture for the same input (once in 120 runs on a busy Linux machine); this version gave the usual one each time.
- Pictures of 9 to 14 bits whose samples are above what the format allows can come out differently in `chromakey` and `chromahold`: there FFmpeg's own sums go over 32 bits.
- Each of the loops, on both chips, was run on arrays that stand between two closed pages of memory, for every width up to 1,200 or with a check of its own: none touches anything outside.
- `palettegen` and `paletteuse` keep tables of up to some 130 MB while they run, and take their new way from 40,000 opaque pixels on, `paletteuse` with the dithers none, bayer, floyd_steinberg and sierra2_4a. 12,800 more settings of the GIF filters, `overlay`, `fade`, `colorkey`, `colorhold`, `despill` and `deshake` gave the same pictures as FFmpeg.
- Left to FFmpeg's own lines: `overlay` onto packed RGB and `despill` on x86-64 without AVX2, `hsvkey`, `hsvhold` and the blend modes above 8 bits, `chromahold` with a soft edge, on arm64 the blend modes burn, dodge, freeze, geometric, glow, hardlight, heat, overlay and reflect, and `selectivecolor` on x86-64 without AVX2.
- One of these tests, `fate-source`, lists the source files without FFmpeg's text at their top. The files of this folder are on its list now (`tests/ref/fate/source`).
- The loops in Ouro ran on rows that end right before a closed page, for every length up to 1200, or blocks of many sizes: none touches anything outside of what its caller hands it.
- Not checked: long runs, other Macs than an M3 Pro, other x86-64 chips than an AMD Ryzen 7 5700X.

## Times

### arm64 Mac

Whole runs of `ffmpeg -i clip.mpg -vf FILTER -f null -` on ten seconds of 1080i, Apple M3 Pro, medians of 7 or 15 in turns with FFmpeg 9.0.2 built the same way. Reading the clip is in all of them: with no filter a run takes 110 ms, here 108. The computer did other work at the same time, so take them as about right.

| filter | FFmpeg 9.0.2 | here | times as fast |
|---|---:|---:|---:|
| removegrain=2 | 3830 ms | 113 ms | 33.9 |
| median (3x3) | 3196 ms | 118 ms | 27.1 |
| guided | 14076 ms | 664 ms | 21.2 |
| median=2 (5x5) | 3126 ms | 173 ms | 18.1 |
| minterpolate, 40 frames | 4408 ms | 325 ms | 13.6 |
| vaguedenoiser | 12696 ms | 1015 ms | 12.5 |
| minterpolate=me_mode=bidir, 40 frames | 7598 ms | 616 ms | 12.3 |
| palettegen | 8915 ms | 730 ms | 12.2 |
| palettegen, then paletteuse=dither=bayer | 20623 ms | 1991 ms | 10.4 |
| minterpolate=mi_mode=blend | 1956 ms | 191 ms | 10.2 |
| palettegen, then paletteuse | 94215 ms | 9426 ms | 10.0 |
| median=3 (7x7) | 3085 ms | 320 ms | 9.6 |
| palettegen, then paletteuse=dither=none | 15413 ms | 1680 ms | 9.2 |
| palettegen=stats_mode=diff | 5687 ms | 650 ms | 8.7 |
| palettegen=stats_mode=single | 12564 ms | 1458 ms | 8.6 |
| nlmeans, 40 frames | 23700 ms | 2942 ms | 8.1 |
| chromakey | 1308 ms | 161 ms | 8.1 |
| chromakey=green:.2:.3 | 1527 ms | 189 ms | 8.1 |
| chromanr | 4968 ms | 661 ms | 7.5 |
| vmafmotion | 1686 ms | 226 ms | 7.5 |
| edgedetect=mode=colormix | 11033 ms | 1659 ms | 6.7 |
| tmedian | 797 ms | 129 ms | 6.2 |
| palettegen, then paletteuse=dither=floyd_steinberg | 78782 ms | 12838 ms | 6.1 |
| removegrain=8 | 755 ms | 128 ms | 5.9 |
| edgedetect | 3670 ms | 619 ms | 5.9 |
| nlmeans=s=3, 40 frames | 23749 ms | 4108 ms | 5.8 |
| amplify | 727 ms | 130 ms | 5.6 |
| tblend=all_mode=interpolate | 787 ms | 140 ms | 5.6 |
| fieldmatch | 2027 ms | 376 ms | 5.4 |
| hsvkey=30:.4:.4 | 894 ms | 166 ms | 5.4 |
| drawgrid=w=40:h=40 | 841 ms | 158 ms | 5.3 |
| hsvkey=30:.4:.4:.2:.3 | 1018 ms | 191 ms | 5.3 |
| bitplanenoise | 628 ms | 121 ms | 5.2 |
| dilation | 682 ms | 133 ms | 5.1 |
| erosion | 701 ms | 138 ms | 5.1 |
| hqx=2 | 3635 ms | 747 ms | 4.9 |
| shear | 546 ms | 119 ms | 4.6 |
| hqx=3 | 4560 ms | 1006 ms | 4.5 |
| atadenoise | 777 ms | 185 ms | 4.2 |
| gblur=10:steps=3 | 1489 ms | 373 ms | 4.0 |
| cas=.5 | 731 ms | 186 ms | 3.9 |
| guided=mode=fast | 658 ms | 170 ms | 3.9 |
| xfade=fadefast | 1826 ms | 471 ms | 3.9 |
| w3fdif | 982 ms | 258 ms | 3.8 |
| hqx=4 | 6413 ms | 1672 ms | 3.8 |
| xfade=fadeslow | 1792 ms | 474 ms | 3.8 |
| xbr=2 | 4452 ms | 1210 ms | 3.7 |
| avgblur | 517 ms | 152 ms | 3.4 |
| blurdetect | 4367 ms | 1274 ms | 3.4 |
| yadif | 682 ms | 205 ms | 3.3 |
| cas=.5, yuv420p10 | 798 ms | 243 ms | 3.3 |
| gradfun | 1162 ms | 360 ms | 3.2 |
| dctdnoiz=s=5, rgb24, 40 frames | 6376 ms | 1998 ms | 3.2 |
| kerndeint | 576 ms | 184 ms | 3.1 |
| colortemperature=5000, rgb24 | 440 ms | 143 ms | 3.1 |
| telecine,fieldmatch,decimate | 2368 ms | 756 ms | 3.1 |
| xbr=3 | 4828 ms | 1636 ms | 3.0 |
| huesaturation | 736 ms | 262 ms | 2.8 |
| gblur | 737 ms | 268 ms | 2.8 |
| monochrome | 495 ms | 177 ms | 2.8 |
| selectivecolor=reds=.3 | 643 ms | 240 ms | 2.7 |
| colorchannelmixer | 342 ms | 134 ms | 2.6 |
| xfade=dissolve | 866 ms | 327 ms | 2.6 |
| hsvhold=30:.4:.4:.2:.3 | 357 ms | 139 ms | 2.6 |
| tmidequalizer | 1332 ms | 533 ms | 2.5 |
| unsharp | 393 ms | 158 ms | 2.5 |
| colorbalance=.3, rgb24 | 724 ms | 298 ms | 2.4 |
| deshake | 5631 ms | 2344 ms | 2.4 |
| normalize | 1756 ms | 759 ms | 2.3 |
| thistogram | 751 ms | 327 ms | 2.3 |
| deflate | 257 ms | 113 ms | 2.3 |
| xfade=distance | 893 ms | 394 ms | 2.3 |
| inflate | 283 ms | 129 ms | 2.2 |
| xbr=4 | 4627 ms | 2083 ms | 2.2 |
| entropy | 655 ms | 306 ms | 2.1 |
| lut3d (17x17x17), rgb24 | 1133 ms | 529 ms | 2.1 |
| xfade=radial | 788 ms | 367 ms | 2.1 |
| tblend=all_mode=softdifference | 290 ms | 139 ms | 2.1 |
| estdif | 8022 ms | 4039 ms | 2.0 |
| rotate=.3 | 770 ms | 390 ms | 2.0 |
| colorhold=0x40a030:0.3:0.2 | 560 ms | 277 ms | 2.0 |
| photosensitivity | 529 ms | 279 ms | 1.9 |
| hqdn3d | 1229 ms | 639 ms | 1.9 |
| histeq, rgb24 | 1960 ms | 1048 ms | 1.9 |
| mestimate, 40 frames | 6249 ms | 3329 ms | 1.9 |
| xfade=hlslice | 583 ms | 300 ms | 1.9 |
| xfade=fadegrays | 713 ms | 372 ms | 1.9 |
| selectivecolor with five ranges | 1265 ms | 666 ms | 1.9 |
| fade, rgb24 | 273 ms | 142 ms | 1.9 |
| colorkey=0x40a030:0.3:0.2 | 400 ms | 210 ms | 1.9 |
| kirsch | 291 ms | 160 ms | 1.8 |
| tinterlace | 312 ms | 174 ms | 1.8 |
| xfade=circleopen | 652 ms | 363 ms | 1.8 |
| xfade=smoothleft | 589 ms | 335 ms | 1.8 |
| fade to a color, rgb24 | 331 ms | 187 ms | 1.8 |
| dedot | 382 ms | 221 ms | 1.7 |
| roberts | 240 ms | 142 ms | 1.7 |
| lenscorrection | 202 ms | 121 ms | 1.7 |
| xfade=circlecrop | 547 ms | 313 ms | 1.7 |
| xfade=smoothup | 574 ms | 332 ms | 1.7 |
| tblend=all_mode=softlight | 233 ms | 140 ms | 1.7 |
| tblend=all_mode=hardoverlay | 233 ms | 141 ms | 1.7 |
| overlay, yuv420p | 291 ms | 168 ms | 1.7 |
| despill | 488 ms | 283 ms | 1.7 |
| histogram | 930 ms | 580 ms | 1.6 |
| signalstats | 801 ms | 492 ms | 1.6 |
| vibrance=.3, rgb24 | 372 ms | 235 ms | 1.6 |
| lut3d, gbrp10 | 1650 ms | 1033 ms | 1.6 |
| tonemap=mobius, with the way to float and back | 1250 ms | 773 ms | 1.6 |
| xfade=diagtl | 582 ms | 371 ms | 1.6 |
| tblend=all_mode=vividlight | 221 ms | 140 ms | 1.6 |
| colortemperature=5000 | 202 ms | 129 ms | 1.6 |
| backgroundkey | 200 ms | 131 ms | 1.5 |
| tmix | 211 ms | 138 ms | 1.5 |
| siti | 4481 ms | 3022 ms | 1.5 |
| deflicker | 404 ms | 274 ms | 1.5 |
| colorlevels=rimin=.1, rgb24 | 213 ms | 142 ms | 1.5 |
| tblend=all_mode=harmonic | 209 ms | 139 ms | 1.5 |
| overlay, yuv444p | 647 ms | 459 ms | 1.4 |
| tlut2 | 167 ms | 117 ms | 1.4 |
| rgbashift | 205 ms | 146 ms | 1.4 |
| lutrgb | 183 ms | 130 ms | 1.4 |
| deband | 792 ms | 563 ms | 1.4 |
| bilateral=planes=15 | 1437 ms | 1016 ms | 1.4 |
| fade, yuv420p | 184 ms | 140 ms | 1.3 |
| curves | 217 ms | 163 ms | 1.3 |
| prewitt | 170 ms | 135 ms | 1.3 |
| sobel | 198 ms | 157 ms | 1.3 |
| pullup | 188 ms | 150 ms | 1.3 |
| colormatrix | 166 ms | 128 ms | 1.3 |
| drawbox=20:20:600:400:red@.5 | 173 ms | 131 ms | 1.3 |
| bilateral | 969 ms | 743 ms | 1.3 |
| convolution | 175 ms | 142 ms | 1.2 |
| chromahold | 146 ms | 118 ms | 1.2 |
| scharr | 177 ms | 144 ms | 1.2 |
| lumakey | 156 ms | 130 ms | 1.2 |
| negate | 138 ms | 116 ms | 1.2 |
| oscilloscope | 142 ms | 121 ms | 1.2 |
| limiter | 144 ms | 123 ms | 1.2 |
| transpose | 162 ms | 138 ms | 1.2 |
| perspective | 495 ms | 415 ms | 1.2 |
| tonemap=hable:desat=0, with the way to float and back | 853 ms | 740 ms | 1.2 |
| lutyuv | 140 ms | 123 ms | 1.1 |
| pixelize | 154 ms | 136 ms | 1.1 |
| epx | 476 ms | 419 ms | 1.1 |
| eq | 164 ms | 145 ms | 1.1 |
| lut | 140 ms | 126 ms | 1.1 |

Under 1.1, so no gain worth the name on this clip: chromashift, hue, freezedetect, lagfun, pixscope, scdet, interlace, boxblur.

### x86-64 Linux

144 raw frames of 1280x720, AMD Ryzen 7 5700X in a virtual machine, gcc, 4 threads for filters, medians of 9 in turns. With no filter a run takes 16 ms. `any chip` is both programs with `-cpuflags 0`.

| filter | FFmpeg 9.0.2 | here | times as fast |
|---|---:|---:|---:|
| median (3x3) | 672 ms | 26 ms | 25.8 |
| median=2 (5x5) | 653 ms | 28 ms | 23.3 |
| tmedian=radius=3 | 717 ms | 32 ms | 22.3 |
| guided | 3123 ms | 177 ms | 17.6 |
| minterpolate | 20944 ms | 1367 ms | 15.3 |
| tmedian=radius=2 | 391 ms | 29 ms | 13.6 |
| minterpolate=me_mode=bidir | 27627 ms | 2455 ms | 11.3 |
| median=3 (7x7) | 648 ms | 62 ms | 10.5 |
| chromakey | 533 ms | 52 ms | 10.2 |
| minterpolate=mi_mode=blend | 361 ms | 39 ms | 9.3 |
| hsvkey=30:.4:.4 | 410 ms | 50 ms | 8.2 |
| drawgrid=w=40:h=40 | 189 ms | 25 ms | 7.6 |
| tblend=all_mode=interpolate | 289 ms | 38 ms | 7.6 |
| tmedian | 194 ms | 26 ms | 7.4 |
| chromakey=green:.2:.3 | 594 ms | 80 ms | 7.4 |
| vmafmotion | 317 ms | 47 ms | 6.7 |
| hsvkey=30:.4:.4:.2:.3 | 450 ms | 69 ms | 6.5 |
| palettegen, then paletteuse | 6751 ms | 1205 ms | 5.6 |
| nlmeans | 21044 ms | 3987 ms | 5.3 |
| palettegen=stats_mode=single | 2617 ms | 507 ms | 5.2 |
| palettegen | 1434 ms | 280 ms | 5.1 |
| palettegen, then paletteuse=dither=bayer | 3090 ms | 647 ms | 4.8 |
| hqx=3 | 1496 ms | 324 ms | 4.6 |
| hqx=4 | 2071 ms | 463 ms | 4.5 |
| palettegen=stats_mode=diff | 1436 ms | 317 ms | 4.5 |
| xfade=fadefast | 548 ms | 126 ms | 4.3 |
| xfade=fadeslow | 542 ms | 127 ms | 4.3 |
| palettegen, then paletteuse=dither=none | 2571 ms | 595 ms | 4.3 |
| huesaturation=20:.3 | 203 ms | 50 ms | 4.1 |
| hqx=2 | 1067 ms | 262 ms | 4.1 |
| dilation | 107 ms | 27 ms | 4.0 |
| erosion | 107 ms | 27 ms | 4.0 |
| colorbalance=.3, rgb24 | 369 ms | 93 ms | 4.0 |
| unsharp=5:5:1:5:5:1 | 139 ms | 37 ms | 3.8 |
| nlmeans=s=3 | 21172 ms | 5519 ms | 3.8 |
| palettegen, then paletteuse=dither=floyd_steinberg | 6642 ms | 1727 ms | 3.8 |
| hsvhold=30:.4:.4:.2:.3 | 142 ms | 39 ms | 3.6 |
| cas=.5 | 232 ms | 67 ms | 3.5 |
| xfade=dissolve | 335 ms | 98 ms | 3.4 |
| colorhold=0x40a030:0.3:0.2 | 139 ms | 45 ms | 3.1 |
| deshake | 1219 ms | 398 ms | 3.1 |
| guided=mode=fast | 206 ms | 68 ms | 3.0 |
| monochrome | 150 ms | 50 ms | 3.0 |
| rotate=.3 | 220 ms | 76 ms | 2.9 |
| signalstats | 195 ms | 67 ms | 2.9 |
| xfade=radial | 365 ms | 124 ms | 2.9 |
| unsharp | 101 ms | 36 ms | 2.8 |
| vaguedenoiser | 1583 ms | 557 ms | 2.8 |
| edgedetect=mode=colormix | 2772 ms | 987 ms | 2.8 |
| colorkey=0x40a030:0.3:0.2 | 119 ms | 43 ms | 2.8 |
| drawbox=20:20:600:400:red@.5 | 48 ms | 18 ms | 2.7 |
| colortemperature=5000, rgb24 | 119 ms | 44 ms | 2.7 |
| cas=.5, yuv420p10 | 231 ms | 86 ms | 2.7 |
| xbr=2 | 1507 ms | 555 ms | 2.7 |
| xbr=3 | 1747 ms | 646 ms | 2.7 |
| edgedetect | 940 ms | 348 ms | 2.7 |
| inflate | 67 ms | 26 ms | 2.6 |
| xfade=circlecrop | 244 ms | 95 ms | 2.6 |
| selectivecolor=reds=.3 | 208 ms | 79 ms | 2.6 |
| deflate | 68 ms | 27 ms | 2.5 |
| histeq, rgb24 | 605 ms | 245 ms | 2.5 |
| lut3d (17x17x17), rgb24 | 330 ms | 134 ms | 2.5 |
| lut3d, gbrp | 315 ms | 126 ms | 2.5 |
| dctdnoiz=s=5 | 8091 ms | 3290 ms | 2.5 |
| unsharp=3:3:1 | 80 ms | 33 ms | 2.4 |
| normalize | 300 ms | 134 ms | 2.3 |
| bitplanenoise | 76 ms | 35 ms | 2.2 |
| xfade=hlslice | 197 ms | 90 ms | 2.2 |
| fieldmatch | 737 ms | 335 ms | 2.2 |
| fade to a color, rgb24 | 71 ms | 34 ms | 2.1 |
| xbr=4 | 1646 ms | 842 ms | 2.0 |
| tonemap=mobius, with the way to float and back | 242 ms | 123 ms | 2.0 |
| xfade=circleopen | 235 ms | 117 ms | 2.0 |
| blurdetect | 1122 ms | 550 ms | 2.0 |
| tblend=all_mode=softdifference | 75 ms | 37 ms | 2.0 |
| fade, rgb24 | 65 ms | 32 ms | 2.0 |
| xfade=vuslice | 151 ms | 78 ms | 1.9 |
| telecine,fieldmatch,decimate | 899 ms | 476 ms | 1.9 |
| tblend=all_mode=hardoverlay | 72 ms | 37 ms | 1.9 |
| tblend=all_mode=vividlight | 68 ms | 36 ms | 1.9 |
| palettegen=stats_mode=single, then paletteuse=new=1 | 10556 ms | 5491 ms | 1.9 |
| rgbashift=rh=5:gv=-3 | 57 ms | 31 ms | 1.8 |
| xfade=distance | 263 ms | 144 ms | 1.8 |
| xfade=fadegrays | 232 ms | 131 ms | 1.8 |
| tblend=all_mode=geometric | 68 ms | 37 ms | 1.8 |
| tblend=all_mode=harmonic | 68 ms | 37 ms | 1.8 |
| tblend=all_mode=burn | 68 ms | 37 ms | 1.8 |
| tblend=all_mode=overlay | 65 ms | 37 ms | 1.8 |
| tblend=all_mode=hardlight | 65 ms | 37 ms | 1.8 |
| tblend=all_mode=heat | 63 ms | 36 ms | 1.8 |
| deband | 128 ms | 77 ms | 1.7 |
| xfade=smoothleft | 184 ms | 106 ms | 1.7 |
| xfade=diagtl | 196 ms | 114 ms | 1.7 |
| tblend=all_mode=glow | 66 ms | 38 ms | 1.7 |
| tblend=all_mode=softlight | 64 ms | 37 ms | 1.7 |
| tblend=all_mode=freeze | 63 ms | 37 ms | 1.7 |
| colortemperature=5000 | 72 ms | 43 ms | 1.7 |
| colormatrix=bt601:bt709 | 39 ms | 24 ms | 1.6 |
| tonemap=hable:desat=0, with the way to float and back | 147 ms | 93 ms | 1.6 |
| xfade=smoothup | 159 ms | 101 ms | 1.6 |
| perspective | 137 ms | 89 ms | 1.5 |
| colorlevels=rimin=.1, rgb24 | 64 ms | 44 ms | 1.5 |
| bilateral | 161 ms | 110 ms | 1.5 |
| bilateral=planes=15 | 232 ms | 155 ms | 1.5 |
| xfade=horzopen | 148 ms | 102 ms | 1.5 |
| selectivecolor with five ranges | 372 ms | 250 ms | 1.5 |
| fade, yuv420p | 37 ms | 25 ms | 1.5 |
| despill | 116 ms | 84 ms | 1.4 |
| chromashift=cbh=5:crv=-3 | 27 ms | 21 ms | 1.3 |
| vibrance=.3, rgb24 | 100 ms | 76 ms | 1.3 |
| chromahold | 31 ms | 24 ms | 1.3 |
| overlay, rgb24 | 188 ms | 162 ms | 1.2 |
| lumakey | 37 ms | 34 ms | 1.1 |
| hqdn3d | 186 ms | 164 ms | 1.1 |
| bitplanenoise=3:1 | 172 ms | 182 ms | 0.9 |

The code for any chip gains as much for tmedian, erosion, dilation, inflate, deflate and bitplanenoise, 1.6 for normalize, 1.4 for rgbashift, 2.7 for unsharp=5:5:1:5:5:1, 3.6 for vmafmotion, 2.1 for huesaturation, 1.5 for colormatrix, and nothing for edgedetect and blurdetect.

Tried there and left out, for it brought nothing or was slower: photosensitivity and dedot. unsharp, vmafmotion, colormatrix, huesaturation and photosensitivity take the loops for 8 bits only, and: unsharp with a matrix of 3x3 or 5x5, colormatrix with yuv420p, huesaturation with all colours, strength 1 and the colours first in a pixel, photosensitivity with skip=1, rotate with 1 byte a pixel, perspective with linear interpolation, deband with blur and without coupling, median with a square window of 3, 5 or 7 and percentile .5, colorbalance without preserving lightness, colorlevels without preserving colour, colortemperature with pl=0, histeq without antibanding, signalstats with 8 bits, vibrance with 8 bits, colours together in a pixel and AVX2. removegrain and gblur are for Macs only: x86-64 has FFmpeg's own assembler for them.

Where clang joins a product and a sum into one step that rounds once, as it does by itself on arm64, the loops for Macs do so in the same places; gcc on x86-64 does not, and neither do the loops there. So each gives what FFmpeg built on that computer gives (cas, gblur, lut3d, nlmeans, dctdnoiz, guided, vaguedenoiser).

minterpolate and vaguedenoiser use several threads now, which FFmpeg's own lines for them do not; the frames are the same with any number of them. minterpolate with mc_mode=aobmc takes the loops only if its blocks fill the picture (640x480 or 1280x720, not 720x486): elsewhere FFmpeg asks for blocks that are not there, and its own lines go on doing that.

xfade was measured with the clip against itself upside down, the whole time in the transition. fade, fadeblack and fadewhite stay FFmpeg's own, as compilers do them just as well; wipes and slides were quick before. Without AVX2 smoothleft, smoothup, horzopen, diagtl and distance gain nothing on x86-64. fadegrays goes FFmpeg's way where the rows of the two pictures differ in length, since 9.0.2 reads the second picture by the row length of the first there.

The rows on the Mac that say so are of the first 40 frames of the clip, as those filters are so slow without the loops. Without AVX2 nlmeans is 2.7 to 4.2 times as fast, and dctdnoiz 2.1 times.

lut3d and haldclut take the loops for tetrahedral interpolation, which is what they do if nothing else is asked: 8 bits everywhere, planes of 9 to 12 bits on Macs. Without AVX2 they are 1.3 times as fast.

The medians are networks of least and largest. Each was asked with every case of 0 and 1 that sorted columns allow (2,097,152 for 7x7), which by the 0-1 principle is a proof for all numbers.

One difference is on purpose. When colorlevels cannot change a picture where it lies, as in `split[a][b];[a]colorlevels..`, FFmpeg 9.0.2 with several threads puts rows in the wrong place (it finds the first row of a slice of the output by the line size of the input). In one of about 80 runs under load that happens without a split, too. Here, with 8 bits and without preserving colour, each row goes where it belongs, as FFmpeg does it with one thread.

rotate, perspective and deband take their pixels from places that come out of numbers: their guard hands them 150,000 pictures of random size whose last pixel is the last byte that may be read. drawgrid and drawbox are C alone: they draw the lines and no longer ask each pixel whether it is on one.
