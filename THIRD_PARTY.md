# Third-party software

SSBM Phillip Launcher (MIT, see LICENSE) is a front end for other people's work. The installed
app bundles these, unmodified, as separate files in its `_internal` folder:

| Software | Licence | Source |
|---|---|---|
| slippi-ai ("Phillip"), by Vlad Firoiu (vladfi1): the bots, the model downloads | MIT | https://github.com/vladfi1/slippi-ai |
| libmelee, by altf4 and vladfi1: controls Dolphin | LGPL-3.0 | https://github.com/vladfi1/libmelee |
| Qt for Python (PySide6): the window | LGPL-3.0 | https://code.qt.io/cgit/pyside/pyside-setup.git |
| ONNX Runtime: runs the models | MIT | https://github.com/microsoft/onnxruntime |
| NumPy | BSD-3-Clause | https://github.com/numpy/numpy |
| Apache Arrow (pyarrow) | Apache-2.0 | https://github.com/apache/arrow |
| dm-tree, fancyflags, portpicker, absl-py, FlatBuffers | Apache-2.0 | https://github.com/google-deepmind/tree, https://github.com/google-deepmind/fancyflags, https://github.com/google/python_portpicker |
| protobuf, psutil, pyenet, wrapt, attrs, tqdm, pywin32 and other small libraries | BSD, MIT, MPL-2.0, PSF | see the `licenses` folder |
| Python | PSF License | https://www.python.org |
| PyInstaller (the start-up program only) | GPL-2.0 with the bootloader exception | https://github.com/pyinstaller/pyinstaller |

The full licence texts are in the `licenses` folder (next to this file in the installed app). The
LGPL libraries (libmelee, PySide6/shiboken6) are used as separate, replaceable files: you may
replace them with your own builds of the same versions. Their sources are at the links above.

The models themselves are not bundled: the app downloads them from vladfi1's published model
index (https://huggingface.co/vladfi/phillip-models). The bot plays in Slippi Dolphin, which you
install yourself with Slippi Launcher (https://slippi.gg), with your own copy of Melee.

SSBM Phillip Launcher is an unofficial project: it is not made by or affiliated with vladfi1,
Project Slippi or Nintendo.
