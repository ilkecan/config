{
  fetchpatch2,
  mesa,
}:

mesa.overrideAttrs (
  _final: prev: {
    patches = prev.patches ++ [
      # Without it, CCS buffers on Arrow Lake can be smaller than the
      # linux-dmabuf protocol allows, so niri disconnects the client.
      # https://gitlab.freedesktop.org/mesa/mesa/-/issues/16984
      (fetchpatch2 {
        name = "keep-tile-padding-on-display-surfaces.patch";
        url = "https://gitlab.freedesktop.org/mesa/mesa/-/commit/0d6029ef5d88c74a04dd537acdb095134402bbbf.diff";
        hash = "sha256-VqZuTH+6yhCkFoepiFD0vXZZBUbUPaxJWTGy3ozRh8o=";
      })
    ];
  }
)
