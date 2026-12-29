# FFmpeg README

> **This is a fork of FFmpeg 9.0.2 with faster video filters on arm64 Macs.** Same pictures, less time: see
> [libavfilter/ouro](libavfilter/ouro/README.md) for what was changed, checked and measured.
> It is not made or supported by the FFmpeg project.

| filter | FFmpeg 9.0.2 | this fork | times as fast |
|---|---:|---:|---:|
| chromanr | 4968 ms | 661 ms | 7.5 |
| tmedian | 797 ms | 129 ms | 6.2 |
| amplify | 727 ms | 130 ms | 5.6 |
| edgedetect | 4952 ms | 1244 ms | 4.0 |
| yadif | 682 ms | 205 ms | 3.3 |

Whole runs on ten seconds of 1080i, Apple M3 Pro. Of 62 filters timed, 23 are at least twice as fast, 31 gain
1.1 to 2 times, and 8 show no real gain: [all of them](libavfilter/ouro/README.md#times).

FFmpeg is a collection of libraries and tools to process multimedia content
such as audio, video, subtitles and related metadata.

## Libraries

* `libavcodec` provides implementation of a wider range of codecs.
* `libavformat` implements streaming protocols, container formats and basic I/O access.
* `libavutil` includes hashers, decompressors and miscellaneous utility functions.
* `libavfilter` provides means to alter decoded audio and video through a directed graph of connected filters.
* `libavdevice` provides an abstraction to access capture and playback devices.
* `libswresample` implements audio mixing and resampling routines.
* `libswscale` implements color conversion and scaling routines.

## Tools

* [ffmpeg](https://ffmpeg.org/ffmpeg.html) is a command line toolbox to
  manipulate, convert and stream multimedia content.
* [ffplay](https://ffmpeg.org/ffplay.html) is a minimalistic multimedia player.
* [ffprobe](https://ffmpeg.org/ffprobe.html) is a simple analysis tool to inspect
  multimedia content.
* Additional small tools such as `aviocat`, `ismindex` and `qt-faststart`.

## Documentation

The offline documentation is available in the **doc/** directory.

The online documentation is available in the main [website](https://ffmpeg.org)
and in the [wiki](https://trac.ffmpeg.org).

### Examples

Coding examples are available in the **doc/examples** directory.

## License

FFmpeg codebase is mainly LGPL-licensed with optional components licensed under
GPL. Please refer to the LICENSE file for detailed information.

## Contributing

Patches should be submitted to the ffmpeg-devel mailing list using
`git format-patch` or `git send-email`. Github pull requests should be
avoided because they are not part of our review process and will be ignored.
