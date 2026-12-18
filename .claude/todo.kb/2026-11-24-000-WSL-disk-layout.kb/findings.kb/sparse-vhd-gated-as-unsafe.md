# Sparse VHD is gated as unsafe

Sourced 2026-11-24 from the web. Not tested here.

- Since WSL 2.5.6, `wsl --manage <distro> --set-sparse true` refuses with
  "Sparse VHD support is currently disabled due to potential data
  corruption". It only runs with `--allow-unsafe`.
  [microsoft/WSL#13075](https://github.com/microsoft/WSL/issues/13075)
- A sparse VHD can't be compacted: both `Optimize-VHD` and `diskpart` reject
  sparse files.
  [VRAM Lab](https://vramlab.com/posts/wsl2-sparse-vhd-cannot-compact/)
- Even before the gate, users reported that sparse mode often didn't shrink
  the file.
  [microsoft/WSL#12103](https://github.com/microsoft/WSL/issues/12103)

Alpine's VHDX is not sparse today (`fsutil sparse queryflag`). Its root
filesystem is already mounted with `discard`.
