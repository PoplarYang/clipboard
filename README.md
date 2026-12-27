# clipboard
A simple command line tool to Paste PNG into files, much like pbpaste does for text.

![](https://github.com/PoplarYang/clipboard/workflows/.github/workflows/build.yaml/badge.svg)

## Save clipboard to local
If the clipboard contains PNG data, save it to a local file.
The default output path is `./clipboard.png`; use `-o/--out` to choose another location.
If the clipboard does not contain PNG data, the program prints a message and exits with a non-zero status.
Only supports macOS 10.13+

## Build
```shell
$ swift build -c release
```
The binary is produced at `.build/release/clipboard`.

## Usage
```shell
$ clipboard [ -o /path/to/image.png ]

$ clipboard -h
Usage: clipboard [options]
  -o, --out:
      File path you want to save PNG to, default: ./clipboard.png
  -h, --help:
      Prints a help message.
```

## Test
```shell
$ swift test
```

## TODO
- [x] Judge clipboard content (only PNG is accepted; other types exit with an error)
- [X] support command line argvs, such as save-dir,  output-name
