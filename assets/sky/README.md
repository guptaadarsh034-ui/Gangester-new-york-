# Optional city HDRI sky

The scene supports an equirectangular HDR panorama at:

`res://assets/sky/hansaplatz_2k.hdr`

The project falls back to its procedural sky when that file is absent. The referenced Hansaplatz HDRI is available from Poly Haven under CC0:

https://polyhaven.com/a/hansaplatz

For the Android build, use the 2K HDR download to keep memory and APK size manageable. The HDRI has not been bundled in this commit; add the licensed file at the path above to activate it.
