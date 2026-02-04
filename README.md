# Metadata Copier (Batch Script)

This is a simple Windows Batch script designed to copy metadata (including timestamps, EXIF data, and other embedded information) from a set of source files to corresponding destination files within a `converted` subdirectory. It leverages the powerful [ExifTool](https://exiftool.org/) for metadata handling.

**WARNING: This script overwrites the metadata of destination files. Please use with caution and consider backing up your files before running.**

## Features

*   Copies all available metadata tags (timestamps, EXIF, etc.) from source to destination files.
*   Automatically creates the `converted` directory if it doesn't exist.
*   Checks for ExifTool availability and provides instructions if not found.
*   Asks for user confirmation before proceeding with the metadata transfer.
*   Provides detailed error reporting for individual file failures using ExifTool's output.
*   Offers a summary of processed, skipped, and failed files.

## Prerequisites

1.  **Windows Operating System:** This is a Windows Batch script (`.bat`) and is intended for use on Windows.
2.  **ExifTool:** You must have ExifTool installed and accessible in your system's PATH.
    *   Download ExifTool from its official website: [https://exiftool.org/](https://exiftool.org/)
    *   For Windows, download the standalone `exiftool(-k).exe`.
    *   Rename `exiftool(-k).exe` to `exiftool.exe`.
    *   Place `exiftool.exe` in the same directory as the `Metadata Copier.bat` script, or add its location to your system's PATH environment variable.

## How to Use

1.  **Download the script:** Get the `Metadata Copier.bat` file.
2.  **Prepare your files:**
    *   Place your original source files in the same directory as `Metadata Copier.bat`.
    *   Create a subdirectory named `converted` in the same location.
    *   Place the files you want to update (which should have the same names as your source files) into the `converted` subdirectory. These are your destination files.
    *   **Example Structure:**
        ```
        YourProjectFolder/
        ├── Metadata Copier.bat
        ├── image1.jpg        (Source file)
        ├── video2.mp4        (Source file)
        └── converted/
            ├── image1.jpg    (Destination file - metadata will be overwritten here)
            └── video2.mp4    (Destination file - metadata will be overwritten here)
        ```
3.  **Run the script:** Double-click `Metadata Copier.bat`.
4.  **Follow the prompts:** The script will guide you through confirming the operation.
5.  **Review the summary:** After completion, the script will display a summary of its actions.

## Script Logic

The script performs the following steps:

1.  **Initialization:** Sets up environment variables and console color.
2.  **ExifTool Check:** Verifies if `exiftool.exe` is found in the PATH. If not, it instructs the user on installation.
3.  **Destination Directory:** Checks for and creates the `converted` subdirectory if it doesn't exist.
4.  **Source Files Check:** Robustly checks for actual processable files (excluding directories and the script itself) in the current directory to ensure there's metadata to copy.
5.  **User Confirmation:** Prompts the user to confirm before starting the metadata transfer, highlighting that destination file metadata will be overwritten.
6.  **Metadata Transfer Loop:**
    *   Iterates through each file in the current directory (excluding itself).
    *   For each source file, it checks if a corresponding file exists in the `converted` directory.
    *   If a match is found, it uses `exiftool -tagsfromfile "source.ext" -all:all -overwrite_original "converted\destination.ext"` to copy all metadata.
    *   If ExifTool reports an error, its output is captured and displayed for better diagnostics.
    *   If no corresponding file is found in `converted`, the source file is skipped, and a message is displayed.
7.  **Summary:** Provides a final report on how many files were successfully processed, skipped, or failed.

## Customization

The script is designed for simplicity. For advanced customization (e.g., specifying different source/destination directories, selecting specific metadata tags), you would need to edit the `.bat` file directly or consider a more robust solution in a scripting language like Python.

## Contributing

Feel free to open issues or pull requests on GitHub if you have suggestions for improvement or bug fixes.

## License

This project is licensed under the MIT License - see the `LICENSE` file for details.
