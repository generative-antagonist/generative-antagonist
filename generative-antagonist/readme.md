Image Cropper & Text Cleaner - Local Clipboard Utilities

Two minimal browser utilities providing local clipboard operations for text normalization and image cropping.
Both run entirely on the user's computer, using a lightweight Python HTTP server as the local execution environment.
No data transmission, no analytics, no storage.


Development Philosophy - Generative Antagonistic Programming (GAP)
These tools were built using a human-guided AI framework called Generative Antagonistic Programming - or GAP.
GAP merges creative generation with adversarial critique among multiple AI systems, always under direct human command.
The outcome is compact, transparent, and auditable code forged through constructive tension.
(Additional design notes are available in read-me-1.html.)


Image Cropper
Accepts image data directly from the clipboard via Ctrl+V or the "Paste" button.
Provides quick visual cropping through HTML5 Canvas.
Cropped output can be copied back to the clipboard or saved as JPEG.
Zoom toggle between fit-to-window and 100% actual size by clicking the image itself.
Designed for lightweight, everyday tasks - screenshots, memes, and quick edits - not precision work.
Adapts automatically to dark/light mode and high-DPI displays.


Text Cleaner
Accepts text via Ctrl+V or the "Paste" button.
Processing steps include:
Normalizing all newlines to LF (\n) for consistent line endings.
Removing invisible Unicode characters (zero-width marks and BOM).
Replacing non-breaking, narrow, and figure spaces with regular spaces.
Replacing curly quotes, apostrophes, and dashes/arrows with plain ASCII equivalents.
Trimming trailing spaces and overall whitespace.
Optionally removing emojis and pictographic symbols.
Optionally restricting output to printable ASCII characters.
Normalizing Unicode composition (NFC) for consistent representation.
The cleaned text is written directly back to the system clipboard.


Privacy and Execution Model
Execution is fully local inside the browser sandbox.
The HTTP server binds only to 127.0.0.1.
No network requests, persistent storage, or telemetry exist.
No registry or background processes are created.


Running Locally
Ensure Python 3.8 or newer is installed and in PATH.
Download all files together into the same folder before running the server.
Double-click run_silent_server.vbs to start the local Python HTTP server on port 8000.
python -m http.server 8000 -b 127.0.0.1 --directory "<this folder>"
If port 8000 is occupied, edit the number in the script.
To stop the server, close the Python process manually.
Once running, open your browser and go to http://127.0.0.1:8000
Click image-cropper.html or text-cleaner.html to launch either tool.
Read read-me-1.html in the same folder for details and notes.

License
Released into the public domain under CC0 1.0 Universal.
No rights reserved. Use, modify, or distribute freely.