<?xml version="1.0" encoding="UTF-8"?> <!--declared that this file is xml and uses the UTF-8 character set-->
<!--DTD declaration of custom entity to get copyright symbol in the footer (XML knows only a few built-in entites)-->
<!DOCTYPE xsl:stylesheet [<!ENTITY copy "&#169;"><!ENTITY nbsp "&#160;">]>   
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:b="http://www.dasibookstore.com/books">
    <xsl:output method="html" doctype-system="about:legacy-compat"/>

    <!-- A template that matches the root of the xml document.
    Everything inside it is what gets built when the browser reads books.xml -->
    <xsl:template match="/">

        <html>
            <head>
                <title>Bookshop</title>

                <!-- Loads the shared stylesheets -->
                <link rel="stylesheet" href="styles.css"/>
                <!-- ?v=2 makes the browser treat the stylesheet as a new file so it skips its cached copy -->
                <link rel="stylesheet" href="books.css?v=2"/>
                <link rel="icon" type="image/png" sizes="512x512" href="images/icon-512x512.png"/>
                <!-- loads cart.js, defer waits until the page has loaded. defer='defer' is included as XML needs every attribute to have a value -->
                <script src="cart.js" defer="defer"></script>
                <style>
            
                    .navigation {
                        <!-- to remove the bullet points of the unordered list in the nav bar -->
                        list-style: none;
                    }
                    
                    <!--removes the gaps between cells-->
                    .navigation table {
                        border-collapse: collapse;   
                        border-spacing: 0;           
                    }

                    <!-- give the price a golden pill appearance to bring it out to the customer -->
                    .price{
                        background:#d4af37;
                        color:white;
                        padding:5px 10px;
                        border-radius:20px;
                    }

                    <!-- ensure the price and add to cart button are aligned horizontally in the popup-->
                    .buy-row {
                        display:flex;
                        align-items:center;
                        gap:15px;
                    }

                    <!-- styles the add to cart button  -->
                    .add-btn{
                        background:#7A2E2E;
                        color:white;
                        border:none;
                        padding: 5px 10px;
                        border-radius:20px;
                        font:inherit;
                        font-weight:bold;
                        cursor:pointer;
                    }
                    .add-btn:hover{
                        background:#5E2222
                    }
                    
                </style>
            </head>
            
            <body >
                <header class="header"> <!-- using "header" CSS class -->
                <!-- header tag used here to hold the identity and top-level bar of bookshop-->

                    <table width="100%"> <!-- takes whole page -->
                        <tr> <!-- first & only row in header table -->
                            <td width="25%"></td>
                            <td align="center" width="50%">
                                <h1>DASI BOOKSHOP</h1> <!-- main heading with  bookshop name -->
                                <p>Your next chapter starts here.</p> <!-- tagline -->
                            </td>

                            <td align="right" width="25%">
                                <a href="about_us.html">About Us</a> 
                                &nbsp;&nbsp;&nbsp; 
                                <a href="cart.html">Cart</a> <!-- link to cart.html -->
                            </td>
                        </tr>
                    </table>
                </header>


                
                <nav class="navigation"> <!-- styled with the "navigation" CSS class / holds menu bar -->
                    <!-- used <nav> because this block is specifically the main navigation menu to key pages// allows moving around the site -->

                    <table width="100%">
                        <tr> <!-- 1 row with all navigations -->
                            <td align="center">
                                <a href="index.html">Home</a>
                            </td>

                            <td align="center">
                                <a href="staffpicks.html">Staff Picks</a>
                            </td>

                            <!-- books with dropdown menu -->
                            <td align="center">
                                <li class="dropdown">
                                    <a href="books.xml">Books ▾</a>
                                    <ol class="dropdown_content">
                                        <!-- the # allows the browser to jump to a specific part of the page locally -->
                                        <li><a href="#books">All books</a></li>
                                        <li><a href="#fantasy">Fantasy</a></li>
                                        <li><a href="#scifi">Science Fiction</a></li>
                                        <li><a href="#thriller">Thriller</a></li>
                                        <li><a href="#romance">Romance</a></li>
                                        <li><a href="#parenting">Parenting and Relationships</a></li>
                                        <li><a href="#business">Business &amp; Money</a></li>
                                        <li><a href="#history">History</a></li>
                                        <li><a href="#religion">Religion and Spirituality</a></li>
                                    </ol>
                                </li>
                            </td>

                            <td align="center">
                                <a href="index.html#newsletter">Newsletter</a>
                            </td>

                            <td align="center">
                                <a href="events.html">Events</a>
                            </td>

                            <td align="center">
                                <a href="merchandise.html">Merchandise</a>
                            </td>

                            <td align="center">
                                <a href="coming_soon.xml">Coming Soon</a>
                            </td>
                        </tr>
                    </table>
                </nav>       
                
                <div class="background3" >
                    
                    <!-- style centers the glass-effect box with no top and bottom margin and 180px on each side -->
                    <div style="text-align: center;margin: 0px auto;" class="caption">
                        <h2 class="new_arrivals">CHECK OUT OUR NEWEST ARRIVAL</h2>

                        <!-- starts the grid to display the books -->
                        <table class="books_display">
                            <!-- looping through all the books where the attribute new is yes and keeping only the 1st, 5th, 9th and so on, on each row -->
                            <xsl:for-each select="bookshop/b:book[@new='yes'][position() mod 4 = 1]">
                                <tr>
                                    <!-- INNER LOOP -->
                                    <!-- displaying the current book and the next 3 book on the same level are are new -->
                                    <xsl:for-each select=". | following-sibling::b:book[@new='yes'][position() &lt; 4]">
                                        <td>
                                            <div class="book_link">
                                                <!-- creates a unique id for the current book being clicked -->
                                                <a href="#{generate-id()}" class="link">
                                                    <img src="{b:image}"/><br/>
                                                    <xsl:value-of select="b:title"/>
                                                </a>

                                                <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                                <a href="#{generate-id()}" class="link_button">View Details</a>
                                            </div>
                                            <p><b>By: </b><xsl:value-of select="b:author"/></p>
                                            <p><b>Price: </b><xsl:value-of select="b:price"/></p>
                                        </td>
                                    </xsl:for-each>
                                </tr>
                            </xsl:for-each>
                        </table>
                    </div>

                    <!-- Banner for next set of book with margin 30px 0px so it takes the whole width of the screen 
                    and leaves 30px space between the banner and the table of books -->
                    <div>
                        <h1 id="books" class="genre_type" style="margin: 30px 0px;">Discover our books</h1>
                    </div>

                    <!-- DISPLAYING ALL BOOKS AVAILABLE IN BOOKSHOP -->
                
                    <div style="text-align: center;margin: 0px auto;" class="caption">
                        <table class="books_display">
                            <xsl:for-each select="bookshop/b:book[position() mod 4 = 1]">
                                <tr>
                                    <xsl:for-each select=". | following-sibling::b:book[position() &lt; 4]">
                                        <td>
                                            <!-- the image of the book and title will be assigned a link -->
                                            <div class="book_link">
                                                <a href="#{generate-id()}" class="link">
                                                    <img src="{b:image}"/><br/>
                                                    <xsl:value-of select="b:title"/>
                                                </a>

                                                <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                                <a href="#{generate-id()}" class="link_button">View Details</a>
                                            </div>
                                            
                                            <!-- From the attributes of the book, respective author and price are selected -->
                                            <p><b>By: </b><xsl:value-of select="b:author"/></p>
                                            <p><b>Price: </b><xsl:value-of select="b:price"/></p>
                                        </td>
                                    </xsl:for-each>
                                </tr>
                            </xsl:for-each>
                        </table>
                    </div>

                    <!-- Banner for next set of book with margin 30px 0px so it takes the whole width of the screen 
                    and leaves 30px space between the banner and the table of books -->
                    <div>
                        <h1 class="genre_type" style="margin: 30px 0px;">Fiction</h1>
                    </div>

                    <!-- DISPLAYING BOOKS BY GENRE -->
                    <!-- Each block of code selects a different genre which will be displayed with its respective banner -->
                
                    <!-- FICTION -->
                    <div style="text-align: center;margin: 0px auto;" class="caption">
                        <h2 class="genre" id="fantasy">Fantasy</h2>
                        <table class="books_display">
                            <xsl:for-each select="bookshop/b:book[b:genre='Fantasy'][position() mod 4 = 1]">
                                <tr>
                                    <xsl:for-each select=". | following-sibling::b:book[b:genre='Fantasy'][position() &lt; 4]">
                                        <td>
                                            <!-- the image of the book and title will be assigned a link -->
                                            <div class="book_link">
                                                <a href="#{generate-id()}" class="link">
                                                    <img src="{b:image}"/><br/>
                                                    <xsl:value-of select="b:title"/>
                                                </a>

                                                <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                                <a href="#{generate-id()}" class="link_button">View Details</a>
                                            </div>
                                            
                                            <p><b>By: </b><xsl:value-of select="b:author"/></p>
                                            <p><b>Price: </b><xsl:value-of select="b:price"/></p>
                                        </td>
                                    </xsl:for-each>
                                </tr>
                            </xsl:for-each>
                        </table>
                    
                        <h2 class="genre" id="scifi">Science Fiction</h2>
                        <table class="books_display">
                            <xsl:for-each select="bookshop/b:book[b:genre='Science Fiction'][position() mod 4 = 1]">
                                <tr>
                                    <xsl:for-each select=". | following-sibling::b:book[b:genre='Science Fiction'][position() &lt; 4]">
                                        <td>
                                            
                                            <div class="book_link">
                                                <a href="#{generate-id()}" class="link">
                                                    <img src="{b:image}"/><br/>
                                                    <xsl:value-of select="b:title"/>
                                                </a>
                                                <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                                <a href="#{generate-id()}" class="link_button">View Details</a>
                                            </div>
                                            
                                            <p><b>By: </b><xsl:value-of select="b:author"/></p>
                                            <p><b>Price: </b><xsl:value-of select="b:price"/></p>

                                        </td>
                                    </xsl:for-each>
                                </tr>
                            </xsl:for-each>
                        </table>

                        <h2 class="genre" id="thriller">Thriller</h2>
                        <table class="books_display">
                            <xsl:for-each select="bookshop/b:book[b:genre='Thriller'][position() mod 4 = 1]">
                                <tr>
                                    <xsl:for-each select=". | following-sibling::b:book[b:genre='Thriller'][position() &lt; 4]">
                                        <td>
                                            <div class="book_link">
                                                <a href="#{generate-id()}" class="link">
                                                    <img src="{b:image}"/><br/>
                                                    <xsl:value-of select="b:title"/>
                                                    
                                                </a>

                                                <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                                <a href="#{generate-id()}" class="link_button">View Details</a>
                                            </div>
                                        
                                            <p><b>By: </b><xsl:value-of select="b:author"/></p>
                                            <p><b>Price: </b><xsl:value-of select="b:price"/></p>
                                        </td>
                                    </xsl:for-each>
                                </tr>
                            </xsl:for-each>
                        </table>

                        <h2 class="genre" id="romance">Romance</h2>
                        <table class="books_display">
                            <xsl:for-each select="bookshop/b:book[b:genre='Romance'][position() mod 4 = 1]">
                                <tr>
                                    <xsl:for-each select=". | following-sibling::b:book[b:genre='Romance'][position() &lt; 4]">
                                        <td>
                                        <div class="book_link">
                                                <a href="#{generate-id()}" class="link">
                                                    <img src="{b:image}"/><br/>
                                                    <xsl:value-of select="b:title"/>
                                                </a>

                                                <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                                <a href="#{generate-id()}" class="link_button">View Details</a>
                                            </div>
                                            <p><b>By: </b><xsl:value-of select="b:author"/></p>
                                            <p><b>Price: </b><xsl:value-of select="b:price"/></p>
                                        </td>
                                    </xsl:for-each>
                                </tr>
                            </xsl:for-each>
                        </table>
                    </div>

                    <!-- Banner for next set of book with margin 30px 0px so it takes the whole width of the screen 
                    and leaves 30px space between the banner and the table of books -->
                    <div>
                        <h1 class="genre_type" style="margin: 30px 0px;">Non Fiction</h1>
                    </div>

                    <!-- NON-FICTION -->
                    <div style="text-align: center;margin: 0px auto;" class="caption">
                        <h2 class="genre" id="parenting">Parenting and Relationships</h2>
                        <table class="books_display">
                            <xsl:for-each select="bookshop/b:book[b:genre='Parenting and Relationships'][position() mod 4 = 1]">
                                <tr>
                                    <xsl:for-each select=". | following-sibling::b:book[b:genre='Parenting and Relationships'][position() &lt; 4]">
                                        <td>
                                            <div class="book_link">
                                                <a href="#{generate-id()}" class="link">
                                                    <img src="{b:image}"/><br/>
                                                    <xsl:value-of select="b:title"/>
                                                </a>

                                                <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                                <a href="#{generate-id()}" class="link_button">View Details</a>
                                            </div>
                                            <p><b>By: </b><xsl:value-of select="b:author"/></p>
                                            <p><b>Price: </b><xsl:value-of select="b:price"/></p>
                                        </td>
                                    </xsl:for-each>
                                </tr>
                            </xsl:for-each>
                        </table>
                    
                        <h2 class="genre" id="business">Business &amp; Money</h2>
                        <table class="books_display">
                            <xsl:for-each select="bookshop/b:book[b:genre='Business &amp; Money'][position() mod 4 = 1]">
                                <tr>
                                    <xsl:for-each select=". | following-sibling::b:book[b:genre='Business &amp; Money'][position() &lt; 4]">
                                        <td>
                                            <div class="book_link">
                                                <a href="#{generate-id()}" class="link">
                                                    <img src="{b:image}"/><br/>
                                                    <xsl:value-of select="b:title"/>
                                                </a>

                                                <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                                <a href="#{generate-id()}" class="link_button">View Details</a>
                                            </div>
                                            <p><b>By: </b><xsl:value-of select="b:author"/></p>
                                            <p><b>Price: </b><xsl:value-of select="b:price"/></p>
                                        </td>
                                    </xsl:for-each>
                                </tr>
                            </xsl:for-each>
                        </table>


                        <h2 class="genre" id="history">History</h2>
                        <table class="books_display">
                            <xsl:for-each select="bookshop/b:book[b:genre='History'][position() mod 4 = 1]">
                                <tr>
                                    <xsl:for-each select=". | following-sibling::b:book[b:genre='History'][position() &lt; 4]">
                                        <td>
                                            <div class="book_link">
                                                <a href="#{generate-id()}" class="link">
                                                    <img src="{b:image}"/><br/>
                                                    <xsl:value-of select="b:title"/>
                                                </a>

                                                <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                                <a href="#{generate-id()}" class="link_button">View Details</a>
                                            </div>
                                            <p><b>By: </b><xsl:value-of select="b:author"/></p>
                                            <p><b>Price: </b><xsl:value-of select="b:price"/></p>
                                        </td>
                                    </xsl:for-each>
                                </tr>
                            </xsl:for-each>
                        </table>

                    
                        <h2 class="genre" id="religion">Religion and Spirituality</h2>
                        <table class="books_display">
                            <xsl:for-each select="bookshop/b:book[b:genre='Religion and Spirituality'][position() mod 4 = 1]">
                                <tr>
                                    <xsl:for-each select=". | following-sibling::b:book[b:genre='Religion and Spirituality'][position() &lt; 4]">
                                        <td>
                                            <div class="book_link">
                                                <a href="#{generate-id()}" class="link">
                                                    <img src="{b:image}"/><br/>
                                                    <xsl:value-of select="b:title"/>
                                                </a>

                                                <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                                <a href="#{generate-id()}" class="link_button">View Details</a>
                                            </div>
                                            <p><b>By: </b><xsl:value-of select="b:author"/></p>
                                            <p><b>Price: </b><xsl:value-of select="b:price"/></p>
                                        </td>
                                    </xsl:for-each>
                                </tr>
                            </xsl:for-each>
                        </table>
                    </div>

                    <!-- return to top of page and return to home page buttons -->
                    <p align="center">
                        <a href="books.xml" class="return_button">Return to Top</a>
                        &nbsp;&nbsp;&nbsp; <!-- Adding spaces between buttons so they are not flush together -->
                        <a href="index.html" class="return_button">Return to Home</a>
                    </p>

                    <!-- footer element styled with the "footer" class and ensures it is spaced 30 px from the content on top -->
                    <footer class="footer" style="margin-top: 30px;"> 
                        <p class="Thank-you">Thank you for visiting DASI Bookshop!</p>

                        <!-- CONTACT INFORMATION -->
                        <table width="100%">
                            <tr>
                                <!--Find us-->
                                <td width="33%" align="center">
                                    <h3>Find Us</h3>
                                    <p>DASI Book Company</p>
                                    <p>7 Avenue des Lilies</p>
                                    <p>Oceana, USA</p>
                                </td>

                                <!--Contact us-->
                                <td width="33%" align="center">
                                    <h3>Contact Us</h3>
                                    <p>777-345-8971</p>
                                    <p>orders@dasibookstore.com</p>
                                </td>

                                <!--Follow us-->
                                <td width="33%" align="center">
                                    <h3>Follow Us</h3>
                                    <a href="https://www.instagram.com/">Instagram</a>
                                    <br/>
                                    <a href="https://www.facebook.com/">Facebook</a>
                                    <br/>
                                    <a href="https://www.tiktok.com/">TikTok</a>
                                </td>
                            </tr>
                        </table>

                        <p class="footer-divider" align="center"><!-- Adds divider to the bottom footer-->
                            &copy; 2026 DASI - Your Favourite Bookshop <!-- adds little copyright symbol -->
                        </p>
                    </footer>
                </div>
                
                <!-- loops over every book once and creates one popup for each -->
                <xsl:for-each select="bookshop/b:book">

                    <!-- id is the same as the value generate-id() given to the links when selecting the books -->
                    <!-- So clicking 'View Details' makes this popup the target and the css from books.css will display it -->
                    <div class="popup" id="{generate-id()}">
                        <!-- white box inside the popup -->
                        <div class="card">
                            <!-- close button clear the target and return user to the top -->
                            <a href="#" class="close">✕</a>

                            <!-- shows the cover page and respective author, genre, description, price according to id -->
                            <img src="{b:image}"/>

                            <div>

                                <h2><xsl:value-of select="b:title"/></h2>
                                <xsl:if test="@new='yes'"><span style="color:gold;">★ New Arrival</span><br/></xsl:if>
                                <p><b>Author: </b><xsl:value-of select="b:author"/></p>
                                <p><b>Genre: </b><xsl:value-of select="b:genre"/></p>
                                <p><b>Description: </b><xsl:value-of select="b:description"/></p>

                                <!-- adding to cart button next to price-->
                                <div class="buy-row">
                                    <span class="price"><b>Price: </b><xsl:value-of select="b:price"/></span>
                                    <button class="add-btn" data-title="{b:title}" data-price="{substring-after(b:price, '$')}">
                                        add to cart
                                    </button>
                                </div>

                            </div>

                        </div>
                    </div>

                </xsl:for-each>        
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>