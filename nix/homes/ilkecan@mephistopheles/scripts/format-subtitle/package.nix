{
  file,
  lib,
  writers,
}:

writers.writePython3Bin "format_subtitle.py" {
  makeWrapperArgs = [
    "--prefix"
    "PATH"
    ":"
    (lib.makeBinPath [ file ])
  ];
} ./script.py
