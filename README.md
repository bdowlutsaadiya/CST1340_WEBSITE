# CST1340_WEBSITE

A 2-page website developed for our group coursework case study. It features a main informational page built with HTML and CSS, linked to a structured catalog/program page built with XML, validated with a DTD schema, and transformed into an HTML table using XSL.

## Team Members & Responsibilities
- **Dowlut Saadiya** (`@bdowlutsaadiya`) and **Dabeea Gounnishi** (`@AnshiDabeea20`) – Main HTML Page + CSS
- **Foogooa Tahnee Ila** (`@ifoogooa-coder`) and **Bissonauth Divyanshi** (`@ledisha03-stack`) – XML, DTD and XSL
- **[ Teammates ]** (`@github-username-4`) – [e.g., Testing, validation & Group Report]

## Project Structure
- `index.html` – Main page (organisation overview, genres list, opening hours table, address/contact details, and link to `books.xml`)
- `style.css` – External stylesheet for formatting and layout across the website
- `books.xml` – Program/catalog page storing book records and linking back to `index.html`
- `books.dtd` – Document Type Definition (DTD) defining and validating the XML structure
- `books.xsl` – XSL stylesheet transforming the XML data into a formatted HTML table
- `images/` – Local images and icons used on the site (if applicable)

## Coursework Requirements Checklist
- [x] **Main Page (`index.html`):** Includes at least one paragraph, one list (genres), one table (opening times), contact/address details, and a link to the XML page.
- [x] **CSS Styling (`styles.css`):** Custom formatting and layout applied to HTML and transformed XML output.
- [x] **Program Page (`books.xml`):** Structured XML records with a working `<a>` navigation link back to `index.html`.
- [x] **DTD Validation (`books.dtd`):** Enforces valid element hierarchy and attributes for `books.xml`.
- [x] **XSL Transformation (`books.xsl`):** Renders the XML data cleanly in a table format when opened.

## How to Preview Locally
Modern browsers block local XSL transformations if opened directly via `file://`. To view `books.xml` properly during development and demonstration:
1. Open the project folder in **VS Code**, install the **Live Server** extension, right-click `index.html`, and click **Open with Live Server**.
2. Or run `python -m http.server 8000` in the project folder terminal and visit `http://localhost:8000` with `/` and the file name at the end.

## Git Workflow for Group Members
1. Run `git pull origin main` before editing any files.
2. Coordinate before modifying shared files (`style.css` or `books.xml`) to prevent merge conflicts.
3. Commit with descriptive messages (e.g., `Add opening hours table to index.html`).
