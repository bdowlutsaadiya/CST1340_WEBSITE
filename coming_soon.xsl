<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE xsl:stylesheet [<!ENTITY copy "&#169;"><!ENTITY nbsp "&#160;">]>   <!--DTD declaration of custom entity to get copyright symbol in the footer-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cs="http://www.dasibookstore.com/comingsoon" exclude-result-prefixes="cs">
    <xsl:output method="html" doctype-system="about:legacy-compat"/>
    <xsl:template match="/">
        <html>
            <head>
                <title>Books Coming Soon</title>
                <link rel="stylesheet" href="styles.css"/>
                <link rel="stylesheet" href="books.css?v=2"/>
                <link rel="icon" type="image/png" sizes="512x512" href="images/icon-512x512.png"/>

                <style>
                    
                    <!-- when hovering over the different genre options, a white like glow will surround the box's border -->
                    .genre-section a:hover{
                        box-shadow:10px 5px 18px 0 rgba(255,255,255,0.877);
                    }
                
                </style>
            </head>

            <body>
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
                                &nbsp;&nbsp;&nbsp;  <!-- adding space between links -->
                                <a href="cart.html">Cart</a> <!-- link to cart.html -->
                            </td>
                        </tr>
                    </table>
                </header>

                <!-- NAVIGATION BAR -->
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

                            <td align="center">
                                <a href="books.xml">Books</a>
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

                <div class="background2 hero">
                    <div class="caption">
                        <h2 style="font-size:35px">Coming Soon!</h2>
                        <h5 style="font-size:20px;color:#968f8f">~ Check out our fresh stories arriving at DASI ~</h5>
                    </div>
                </div>

                <div style="background-color: #4A1925; height:200px;max-height:250px;"><br/>
                    <div class="genre-section">
                        <table width="100%" >
                            <tr>
                                <td align="center">
                                    <a href="#fantasy">Fantasy</a> 
                                </td>

                                <td align="center">
                                    <a href="#thriller">Thriller</a>
                                </td>

                                <td align="center">
                                    <a href="#romance">Romance</a> 
                                </td>

                                <td align="center">
                                    <a href="#newsection">New Section Landing!</a>
                                </td>
                            </tr>
                        </table>
                    </div>
                </div>

                <!-- UPCOMING BOOKS OF EXISTING GENRES AND NEW SECTION -->
                <div class="background3">
                    <div style="text-align: center;margin: 0px auto;" class="caption">

                        <h2 class="new_arrivals" id="fantasy">Fantasy</h2>

                        <!-- starts the grid to display the books -->
                        <table class="books_display">
                            <!-- looping through all the books where the attribute new is yes and keeping only the 1st, 5th, 9th and so on, on each row -->
                            <xsl:for-each select="cs:comingsoon/cs:upcoming_book[cs:genre='Fantasy'][position() mod 4 = 1]">
                                <tr>
                                    <!-- INNER LOOP -->
                                        <!-- displaying the current book and the next 3 book on the same level are are new -->
                                    <xsl:for-each select=". | following-sibling::cs:upcoming_book[cs:genre='Fantasy'][position() &lt; 4]">
                                        <td>
                                            <div class="book_link">
                                                <!-- creates a unique id for the current book being clicked -->
                                                <a href="#{generate-id()}" class="link">
                                                    <img src="{cs:image}"/><br/>
                                                    <xsl:value-of select="cs:title"/>
                                                    <br/>
                                                </a>
                                                
                                                <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                                <a href="#{generate-id()}" class="link_button">View Details</a>
                                            </div>
                                            <p><b>By: </b><xsl:value-of select="cs:author/cs:first_name"/><xsl:text> </xsl:text><xsl:value-of select="cs:author/cs:last_name"/></p>
                                        </td>
                                    </xsl:for-each>
                                </tr>
                            </xsl:for-each>
                        </table>

                        <h2 class="new_arrivals" id="thriller">Thriller</h2>
                        <table class="books_display">
                            <xsl:for-each select="cs:comingsoon/cs:upcoming_book[cs:genre='Thriller'][position() mod 4 = 1]">
                                <tr>
                                    <xsl:for-each select=". | following-sibling::cs:upcoming_book[cs:genre='Thriller'][position() &lt; 4]">
                                        <td>
                                            <div class="book_link">
                                                <a href="#{generate-id()}" class="link">
                                                    <img src="{cs:image}"/><br/>
                                                    <xsl:value-of select="cs:title"/>
                                                    <br/>
                                                </a>
                                                
                                                <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                                <a href="#{generate-id()}" class="link_button">View Details</a>
                                            </div>
                                            <p><b>By: </b><xsl:value-of select="cs:author/cs:first_name"/><xsl:text> </xsl:text><xsl:value-of select="cs:author/cs:last_name"/></p>
                                        </td>
                                    </xsl:for-each>
                                </tr>
                            </xsl:for-each>
                        </table>


                        <h2 class="new_arrivals" id="romance">Romance</h2>
                        <table class="books_display">
                            <xsl:for-each select="cs:comingsoon/cs:upcoming_book[cs:genre='Romance'][position() mod 4 = 1]">
                                <tr>
                                    <xsl:for-each select=". | following-sibling::cs:upcoming_book[cs:genre='Romance'][position() &lt; 4]">
                                        <td>
                                            <div class="book_link">
                                                <a href="#{generate-id()}" class="link">
                                                    <img src="{cs:image}"/><br/>
                                                    <xsl:value-of select="cs:title"/>
                                                    <br/>
                                                </a>
                                                
                                                <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                                <a href="#{generate-id()}" class="link_button">View Details</a>
                                            </div>
                                            <p><b>By: </b><xsl:value-of select="cs:author/cs:first_name"/><xsl:text> </xsl:text><xsl:value-of select="cs:author/cs:last_name"/></p>
                                        </td>
                                    </xsl:for-each>
                                </tr>
                            </xsl:for-each>
                        </table>
                    </div>
                    <div >
                        <h1 style="background-color: #4A1925; color:white; margin: 30px 0px;" id="newsection" class="genre_type">New Section Unlocked: Manga!</h1>
                    </div>
                    
                    <div style="text-align: center;margin: 0px auto;" class="caption">
                        <h2 class="new_arrivals">ACTION</h2>
                        <!-- starts the grid to display the books -->
                        <table class="books_display">
                            <!-- looping through all the books where the attribute new is yes and keeping only the 1st, 5th, 9th and so on, on each row -->
                            <xsl:for-each select="cs:comingsoon/cs:upcoming_book[cs:genre='Action'][position() mod 4 = 1]">
                                <tr>
                                    <!-- INNER LOOP -->
                                        <!-- displaying the current book and the next 3 book on the same level are are new -->
                                    <xsl:for-each select=". | following-sibling::cs:upcoming_book[cs:genre='Action'][position() &lt; 4]">
                                        <td>
                                            <div class="book_link">
                                                <!-- creates a unique id for the current book being clicked -->
                                                <a href="#{generate-id()}" class="link">
                                                    <img src="{cs:image}"/><br/>
                                                    <xsl:value-of select="cs:title"/>
                                                    <br/>
                                                </a>
                                                
                                                <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                                <a href="#{generate-id()}" class="link_button">View Details</a>
                                            </div>
                                            <p><b>By: </b><xsl:value-of select="cs:author/cs:first_name"/><xsl:text> </xsl:text><xsl:value-of select="cs:author/cs:last_name"/></p>
                                        </td>
                                    </xsl:for-each>
                                </tr>
                            </xsl:for-each>
                        </table>
                    </div>
                    <p align="center">
                        <a href="coming_soon.xml" class="return_button">Return to Top</a>
                        &nbsp;&nbsp;&nbsp;
                        <a href="index.html" class="return_button">Return to Home</a>
                    </p>
                    <footer class="footer" style="margin-top: 30px;"> <!-- footer element styled with the "footer" class -->
                        <p class="Thank-you">Thank you for visiting DASI Bookshop!</p>
                        
                        <!-- CONTACT INFORMATION -->
                        <table width="100%">
                            <tr>
                                <!-- FIND US -->
                                <td width="33%" align="center">
                                    <h3>Find Us</h3>
                                    <p>DASI Book Company</p>
                                    <p>7 Avenue des Lilies</p>
                                    <p>Oceana, USA</p>
                                </td>


                                <!-- CONTACT US -->
                                <td width="33%" align="center">
                                    <h3>Contact Us</h3>
                                    <p>777-345-8971</p>
                                    <p>orders@dasibookstore.com</p>
                                </td>

                                <!-- FOLLOW US -->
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

                        <!-- Adds divider to the bottom footer-->
                        <p class="footer-divider" align="center">
                            &copy; 2026 DASI - Your Favourite Bookshop <!-- adds little copyright symbol -->
                        </p>
                    </footer>
                </div>
                
                <!-- loops over every book once and creates one popup for each -->
                <xsl:for-each select="cs:comingsoon/cs:upcoming_book">
                    <!-- id is the same as the value generate-id() given to the links when selecting the books -->
                    <!-- So clicking 'View Details' makes this popup the target and the css from books.css will display it -->
                    <div class="popup" id="{generate-id()}">
                        <!-- white box inside the popup -->
                        <div class="card">
                            <!-- close button clear the target and return user to the top -->
                            <a href="#" class="close">✕</a>

                            <!-- shows the cover page and respective author, genre, description, price according to id -->
                            <img src="{cs:image}"/>

                            <div>
                                <h2><xsl:value-of select="cs:title"/></h2>
                                <p><b>Author: </b><xsl:value-of select="cs:author"/></p>
                                <p><b>Genre: </b><xsl:value-of select="cs:genre"/></p>
                                <p><b>Description: </b><xsl:value-of select="cs:description"/></p>
                                <p><b>Releasing on: </b><xsl:value-of select="cs:releaseDate"/></p>
                            </div>
                            
                        </div>
                    </div>
                </xsl:for-each>    
            </body>
            
        </html>
    </xsl:template>
</xsl:stylesheet>