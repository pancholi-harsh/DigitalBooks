# DigitalBooks

A lightweight digital library application for organizing,
browsing, searching, and reading PDF books through a web-based
interface.

Developed and maintained by Harsh Sanjaykumar Pancholi.

## Live Application

- Website: https://pancholi-harsh.github.io/DigitalBooks/
- Repository: https://github.com/pancholi-harsh/DigitalBooks

## 1. Project Overview

DigitalBooks provides a centralized interface for accessing
a collection of digital books without requiring a traditional
database or a dedicated backend application server.

The application uses a JSON-based book catalogue, a JavaScript
frontend, and Python automation scripts to manage PDF files
and generate book cover images.

The project demonstrates frontend development, file handling,
process automation, JSON data management, and static website
deployment.

## 2. Features

- Web-based digital book library.
- Alphabetical sorting of books.
- Real-time book title search.
- PDF reading through the web browser.
- Automatic generation of book cover images.
- JSON-based catalogue management.
- Light and dark mode.
- Persistent theme preferences using localStorage.
- PDF folder modification monitoring.
- Static website deployment through GitHub Pages.

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| HTML5 | Web page structure |
| CSS3 | Styling and visual presentation |
| JavaScript | Search, sorting and dynamic content |
| JSON | Book catalogue and metadata storage |
| Python | File management and automation |
| Requests | HTTP requests |
| pdf2image | PDF-to-image conversion |
| Poppler | PDF rendering |
| Watchdog | Filesystem event monitoring |
| Git | Version control |
| GitHub Pages | Static website hosting |

## 3.1 System Dependencies

DigitalBooks requires the following software for full
development and PDF catalogue maintenance:

| Dependency | Verification Command |
|---|---|
| Python 3 | python --version |
| Git | git --version |
| Poppler | pdftoppm -v |
| Poppler PDF utilities | pdfinfo -v |

Poppler is an external system dependency and is not
installed through pip.

### 3.2 Windows Setup

    winget search poppler
    winget install --id oschwartz10612.Poppler -e

Restart the terminal after installation.

Run the environment setup script:

    .\setup.ps1

Start the application:

    .\start.ps1

Open http://localhost:8000 in your browser.

### 3.3 Environment Portability

Do not hardcode machine-specific paths in source code.
Install external dependencies and configure the system PATH.

Python dependencies are managed through requirements.txt.
The virtual environment is generated locally and is not
committed to Git.

## 4. Project Structure

    DigitalBooks/
    |
    |-- pdfs/
    |   |-- example.pdf
    |   |-- example.jpg
    |
    |-- index.html
    |-- BookNames.html
    |-- style.css
    |-- script.js
    |-- books.json
    |-- update_books.py
    |-- watch_folder.py
    |-- information.md
    |-- README.md

### File Responsibilities

| File | Description |
|---|---|
| index.html | Main application page |
| BookNames.html | Additional book-related HTML page |
| style.css | Application styling |
| script.js | Catalogue loading, search and theme logic |
| books.json | Generated book metadata |
| update_books.py | Catalogue and cover generation |
| watch_folder.py | PDF modification monitoring |
| pdfs/ | PDF documents and generated covers |
| README.md | Project documentation |

## 5. Application Architecture

The application consists of three main components:

### Presentation Layer

HTML, CSS and JavaScript provide the user interface,
display book covers, support searching, and allow users
to open PDF documents.

### Data Layer

The books.json file stores book titles, PDF file paths,
and cover image paths.

Example:

    [
        {
            "name": "Example Book",
            "file": "./pdfs/Example Book.pdf",
            "cover": "./pdfs/Example Book.jpg"
        }
    ]

### Automation Layer

Python scripts scan the PDF directory, generate missing
cover images, and rebuild the JSON catalogue.

## 6. Prerequisites

For viewing the existing library:

- A modern web browser.
- Python 3 or VS Code Live Server.

For development and catalogue maintenance:

- Git.
- Python 3.
- Visual Studio Code.
- Poppler installed and configured.
- Required Python packages.

## 7. Installation

### Step 1: Clone the repository

    git clone https://github.com/pancholi-harsh/DigitalBooks.git

### Step 2: Navigate to the project

    cd DigitalBooks

### Step 3: Open the project in VS Code

    code .

### Step 4: Verify Python installation

    python --version

## 8. Running the Application

### Method 1: Python HTTP Server

Open the VS Code terminal and execute:

    python -m http.server 8000

Alternatively, on Windows:

    py -m http.server 8000

Open the following URL in your browser:

    http://localhost:8000/

To stop the server, press Ctrl + C.

### Method 2: VS Code Live Server

1. Open the VS Code Extensions panel.
2. Install Live Server by Ritwick Dey.
3. Open index.html.
4. Right-click inside the editor.
5. Select Open with Live Server.

The application should open in your browser.

### Method 3: GitHub Pages

Visit:

https://pancholi-harsh.github.io/DigitalBooks/

No local installation is required to access the
published application.

## 9. Python Automation Setup

Create a virtual environment:

    python -m venv .venv

Activate it on Windows PowerShell:

    .\.venv\Scripts\Activate.ps1

Install the required packages:

    python -m pip install requests pdf2image watchdog

Install Poppler separately and ensure its bin directory
is available through the system PATH.

Verify Poppler:

    pdftoppm -v
    pdfinfo -v

The original update_books.py contains a machine-specific
Poppler path. Review this configuration before running
the script on another computer.

## 10. Adding New Books

1. Place a PDF document inside the pdfs/ directory.
2. Open a terminal in the project root.
3. Execute:

       python update_books.py

4. Verify that a JPG cover has been generated.
5. Verify that books.json contains the new book.
6. Refresh the website.

The script uses PDF filenames as book titles and generates
cover images from the first page of each document.

## 11. Automatic Folder Monitoring

To monitor PDF modifications, execute:

    python watch_folder.py

Keep this script running in a separate terminal.

When a PDF modification is detected, the script calls
the catalogue update function.

The current watcher handles modification events.
New file creation, deletion and rename events may require
a manual catalogue update.

To stop monitoring, press Ctrl + C.

## 12. Recommended Development Workflow

Terminal 1 - Web server:

    python -m http.server 8000

Terminal 2 - Optional PDF monitoring:

    python watch_folder.py

Browser:

    http://localhost:8000/

After modifying the PDF collection, run:

    python update_books.py

## 13. Deployment

The application is designed for static hosting through
GitHub Pages.

To configure deployment:

1. Open the GitHub repository.
2. Navigate to Settings.
3. Select Pages.
4. Choose Deploy from a branch.
5. Select the main branch.
6. Select the root directory.
7. Save the configuration.

Python automation scripts must run locally or through
a separately configured automation workflow.

GitHub Pages does not execute Python scripts.

## 14. Publishing Changes

Review modified files:

    git status

Stage the intended files:

    git add README.md

Review staged changes:

    git diff --cached

Commit:

    git commit -m "Update project documentation"

Push:

    git push origin main

For application changes, stage the relevant source files,
PDFs, generated covers and books.json as appropriate.

Only publish documents you have permission to distribute.

## 15. Troubleshooting

### Python command not recognized

Install Python or try the Windows py launcher.

### Port 8000 already in use

Use another port:

    python -m http.server 8080

Then visit:

    http://localhost:8080/

### Books are not displaying

- Confirm books.json exists.
- Check the browser developer console.
- Confirm the application is served over HTTP.
- Validate the JSON file.
- Check PDF and cover image paths.

### ModuleNotFoundError

Install the required Python packages:

    python -m pip install requests pdf2image watchdog

### PDF cover generation fails

- Confirm Poppler is installed.
- Verify the Poppler executable path.
- Check that the PDF is valid and accessible.

### New books are missing

Run:

    python update_books.py

Then refresh the browser.

### GitHub Pages is not updated

- Confirm changes have been pushed.
- Check GitHub Actions and Pages deployment status.
- Verify the publishing branch and directory.

## 16. Known Limitations

- No traditional backend database.
- No user authentication or access control.
- Catalogue generation depends on local Python execution.
- The original Poppler configuration is machine-specific.
- The PDF download helper contains a legacy repository URL.
- The folder watcher does not explicitly handle all event types.
- GitHub Pages cannot execute Python scripts.

## 17. Security

- Never commit API keys, passwords or access tokens.
- Store private credentials outside the source code.
- Use .gitignore to exclude sensitive local files.
- Revoke any accidentally exposed credentials immediately.
- Do not embed private API keys in frontend JavaScript.
- Review staged changes before pushing to GitHub.

## 18. Future Improvements

- Portable Poppler configuration.
- Automated catalogue generation using GitHub Actions.
- Improved filesystem event handling.
- Book categories and filtering.
- Author and publication metadata.
- Improved accessibility.
- Automated testing.
- Dependency management using requirements.txt.
- Improved error handling.

## 19. Learning Outcomes

This project demonstrates practical experience with:

- Frontend web development.
- Asynchronous JavaScript.
- JSON data processing.
- Python scripting and automation.
- Filesystem monitoring.
- PDF processing.
- Git and GitHub version control.
- Static website deployment.
- Application troubleshooting.
- Technical documentation.

## 20. Copyright and Licensing

Only upload and distribute PDF documents that you own
or have permission to distribute.

Source code licensing has not yet been specified.

## 21. Author

Harsh Sanjaykumar Pancholi

GitHub: https://github.com/pancholi-harsh
