# Manga PDF Merger

A Windows utility that sorts chapter PDFs, removes credit pages matching supplied reference images, and merges the remaining pages into a single PDF. It is part of the CER3ERUS TECH DAD (Drag and Drop) series.

## Features

- Accepts multiple PDF files through drag and drop onto `run.bat` or a Windows shortcut.
- Sorts files by chapter numbers found in their names and inserts separator pages.
- Compares pages with reference images stored in `credit_images`, including its subfolders.
- Validates the merged output before moving the original PDFs to the Recycle Bin.
- Keeps the original PDFs if processing or output validation fails.

Credit-page detection is based on image comparison. The program does not use OCR or AI and may not recognize pages that differ substantially from the supplied references.

## How to use

1. Download or clone the complete program folder. Keep `merge_manga.py`, `run.bat`, `requirements.txt`, and `credit_images` together.
2. Install Python 3.10 or later with the Python Launcher, and install Poppler for Windows. Add Poppler's `Library\bin` directory to `PATH`, or set the `POPPLER_PATH` environment variable to that directory.
3. Drag the chapter PDFs onto `run.bat`. A Windows shortcut to `run.bat` can also be used as a drop target. Include chapter numbers in the filenames, such as `Series Chapter 1.pdf`.
4. The merged PDF is saved beside the first input file. After successful validation, the source PDFs are moved to the Recycle Bin. Review the output and restore originals from the Recycle Bin if needed.

The program installs missing Python packages from `requirements.txt` on first launch. An internet connection is required for this setup.

## Reference images

The repository includes the `credit_images` folder, but does not include reference images. To identify a credit page, save a representative image as PNG, JPG, JPEG, or WEBP and place it in that folder or one of its subfolders. Add only images that you have permission to use and publish. Matching is not guaranteed for pages that have been cropped, rearranged, or substantially changed.

## Technical notes

- Pages are rendered with Poppler and compared with the supplied reference images.
- The output is first written to a temporary file. The program checks that it can be opened, that its page count matches the expected count, and that its size is within the configured tolerance before selecting the final output path.
- Existing files are not overwritten; a new name is selected when necessary.
- If processing or validation fails, the original PDFs are retained.
- After successful validation, `send2trash` moves the input PDFs to the Recycle Bin.

## Requirements

- Windows
- Python 3.10 or later and the `py -3` launcher
- Poppler for Windows
- Python packages listed in `requirements.txt`; missing packages are installed automatically on first launch

## Tests

Run the existing test suite from the program folder:

```powershell
py -3 -m unittest discover -s tests -v
```

## Project files

```text
Cer3erusPDFmerge/
├── credit_images/
│   └── README.md
├── tests/
│   └── test_credit_page_filter.py
├── resources/
│   └── support-qr.png
├── merge_manga.py
├── run.bat
├── requirements.txt
├── LICENSE
├── README.md
└── อ่านฉัน.md
```

`run.bat` accepts PDF files dropped onto it. A Windows shortcut created from `run.bat` can also be used as a drop target.

## License and contact

See [LICENSE](./LICENSE) for the terms that apply to CER3ERUS TECH materials. Reference images are not included in this repository; their owners' terms remain applicable.

For project questions, contact [cer3eruspav@gmail.com](mailto:cer3eruspav@gmail.com).

## Developer and support

- **Developer:** CER3ERUS TECH
- **GitHub:** [cer3eruspav](https://github.com/cer3eruspav)
- **Project:** DAD (Drag and Drop) series

Support is optional and does not change the project's usage terms.

**USDT (TRON / TRC-20)**

```text
TQSPCZAYQGe5pabMMToDpS2yQMWvXuQW
```

![USDT on TRON support QR code](./resources/support-qr.png)

> **TRC-20 network only.** Sending on the wrong network may result in permanent loss.
