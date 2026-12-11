# CST1340_WEBSITE

A 2-page website developed for our group coursework case study. It features a main informational page built with HTML and CSS, linked to a structured catalog/program page built with XML, validated with a DTD schema, and transformed into an HTML table using XSL.

**Repository:** https://github.com/bdowlutsaadiya/CST1340_WEBSITE

## Team Members & Responsibilities
Group 5

- **Dowlut Saadiya** (`@bdowlutsaadiya`, student number: M01132787) and **Dabeea Gounnishi** (`@AnshiDabeea20`, student number: M01126790) – Main HTML Page + CSS
- **Foogooa Tahnee Ila** (`@ifoogooa-coder`, student number: M01125516) and **Bissonauth Divyanshi** (`@ledisha03-stack`, student number: M01126212) – XML, DTD and XSL
- **Dowlut Saadiya, Dabeea Gounnishi, Foogooa Tahnee Ila & Bissonauth Divyanshi** – Testing, validation & Group Report

## Project Structure
- `index.html` : Main page (organisation overview, genres list, opening hours table, address/contact details, and link to `books.xml` in the navigation bar as well as all other pages)
- `styles.css` : External stylesheet for formatting and layout across the website
- `books.xml` : Program/cataloge page storing book records 
- `books.dtd` : Document Type Definition (DTD) defining and validating the XML structure
- `books.xsl` : XSL stylesheet transforming the XML data into a formatted HTML table and links `books.xml` back to `index.html` and across all pages
- `coming_soon.xml` : Coming soon page storing upcoming book records 
- `coming_soon.dtd` : Document Type Definition (DTD) defining and validating the XML structure for `coming_soon.xml`
- `coming_soon.xsl` : XSL stylesheet transforming the XML data into a formatted HTML table and links `coming_soon.xml` back to `index.html` and across all pages
- `about_us.html` : An about us page displaying details about the bookshop and its staff
- `cart.html` : A cart page where items can be viewed or removed after adding them from the program page
- `events.html` : Events page showcasing different events organised by the bookshop in a table format
- `merchandise.html` : Marchandise page displays all non-book items available to purchase from the bookshop in a table format
- `staffpicks.html` : Staff Picks page displays staff recommendations and what genres they are most qualified to recommend
- `books.css` : Styles the display of books from `books.xml`and upcoming books from `coming_xml` as well as font and banners
- `cart.js` : JavaScript that handles the shopping cart: adds books to the cart, saves them in the browser's localStorage and updates the total when books are added, and lets users remove books on `cart.html`
- `images/` : Local images and icons used on the site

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
