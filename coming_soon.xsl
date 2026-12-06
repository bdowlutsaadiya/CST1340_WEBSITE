<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE xsl:stylesheet [<!ENTITY copy "&#169;"><!ENTITY nbsp "&#160;">]>   <!--DTD declaration of custom entity to get copyright symbol in the footer-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" doctype-system="about:legacy-compat"/>
<xsl:template match="/">
<html>
    <head>
        <title>Books Coming Soon</title>
        <link rel="stylesheet" href="styles.css"/>
        <link rel="stylesheet" href="books.css?v=2"/>
        <link rel="icon" type="image/png" sizes="512x512" href="images/icon-512x512.png"/>
        <style type="text/css">
            .books_display .link, .link_new a {
                color: white;
                font-size: 20px;
                font-weight: bold;
                text-decoration:none;
            }

            .books_display .link{
                color:#A67C32;
                font-style:italic;
                text-shadow:none;
                letter-spacing:1px;
            }
            .books_display p{
                font-size: 15px;
                color:#A67C32;
                font-style:italic;
                text-shadow:none;
                letter-spacing:1px;
            }
            .genre-section a:hover{
                box-shadow:10px 5px 18px 0 rgba(255,255,255,0.877);
            }
            <!-- to align the books eventho the titles take up 2 lines -->
            .link{
                display : block;
                min-height: calc(220px + 2.6em);
            }
            .caption table tr td{
                color:white;
            }
            
            .background3 table {
                margin-bottom: 0;
                border-spacing: 0;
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

                    <!--MAYBE ADD CODE FOR LOGO HERE LATER, then align centre , code is in trial file-->

                    <td align="right" width="25%">
                        <a href="about_us.html">About Us</a> 
                        &nbsp;&nbsp;&nbsp;  <!-- adding space between links -->
                        <a href="cart.html">Cart</a> <!-- link to cart.html -->
                    </td>
                </tr>
            </table>
        </header>

        <!-- NAVIGATION BAR TO BE MADE PRETTY AFTER WITH CSS.. -->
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
            <div class="caption" style="font-size:25px">
                <h2>Coming Soon!</h2>
                <h5>~Check out our fresh stories arriving at DASI~</h5>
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
        <div class="background3">
            

            <div  style="text-align: center;margin: 0px auto;" class="caption">

                <h2 class="new_arrivals" id="fantasy">Fantasy</h2>
                <table class="books_display">
                    <xsl:for-each select="comingsoon/upcoming_book[genre='Fantasy'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::upcoming_book[genre='Fantasy'][position() &lt; 4]">
                                <td>
                                    <div class="book_link">
                                        <a href="#{generate-id()}" class="link">
                                            <img src="{image}"/><br/>
                                            <xsl:value-of select="title"/>
                                            <br/>
                                        </a>
                                        <p><b>Releasing on: </b><xsl:value-of select="releaseDate"/></p>
                                        <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                        <a href="#{generate-id()}" class="link_button">View Details</a>
                                    </div>
                                    <p><b>By: </b><xsl:value-of select="author"/></p>
                                </td>
                            </xsl:for-each>
                        </tr>
                    </xsl:for-each>
                </table>

                <h2 class="new_arrivals" id="thriller">Thriller</h2>
                <table class="books_display">
                    <xsl:for-each select="comingsoon/upcoming_book[genre='Thriller'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::upcoming_book[genre='Thriller'][position() &lt; 4]">
                                <td>
                                    <div class="book_link">
                                        <a href="#{generate-id()}" class="link">
                                            <img src="{image}"/><br/>
                                            <xsl:value-of select="title"/>
                                            <br/>
                                        </a>
                                        <p><b>Releasing on: </b><xsl:value-of select="releaseDate"/></p>
                                        <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                        <a href="#{generate-id()}" class="link_button">View Details</a>
                                    </div>
                                    <p><b>By: </b><xsl:value-of select="author"/></p>
                                </td>
                            </xsl:for-each>
                        </tr>
                    </xsl:for-each>
                </table>


                <h2 class="new_arrivals" id="romance">Romance</h2>
                <table class="books_display">
                    <xsl:for-each select="comingsoon/upcoming_book[genre='Romance'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::upcoming_book[genre='Romance'][position() &lt; 4]">
                                <td>
                                    <div class="book_link">
                                        <a href="#{generate-id()}" class="link">
                                            <img src="{image}"/><br/>
                                            <xsl:value-of select="title"/>
                                            <br/>
                                        </a>
                                        <p><b>Releasing on: </b><xsl:value-of select="releaseDate"/></p>
                                        <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                        <a href="#{generate-id()}" class="link_button">View Details</a>
                                    </div>
                                    <p><b>By: </b><xsl:value-of select="author"/></p>
                                </td>
                            </xsl:for-each>
                        </tr>
                    </xsl:for-each>
                </table>
            </div>
            <div >
                <h1 style="background-color: #4A1925; color:white; margin-top: 30px;" id="newsection" class="genre_type">New Section Unlocked: Manga!</h1>
            </div>
        </div>

        <div class="background2">
            
            <div  style="text-align: center;margin: 0px auto;" class="caption">
                <h2 class="new_arrivals" >✧ ACTION ✧</h2>
                <table class="books_display">
                    <xsl:for-each select="comingsoon/upcoming_book[genre='Action'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::upcoming_book[genre='Action'][position() &lt; 4]">
                                <td>
                                    <div class="book_link">
                                        <a href="#{generate-id()}" class="link">
                                            <img src="{image}"/><br/>
                                            <xsl:value-of select="title"/>
                                            <br/>
                                        </a>
                                        <p><b>Releasing on: </b><xsl:value-of select="releaseDate"/></p>
                                        <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                        <a href="#{generate-id()}" class="link_button">View Details</a>
                                    </div>
                                    <p><b>By: </b><xsl:value-of select="author"/></p>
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

            <p class="footer-divider" align="center">
                <xsl:text>©</xsl:text> 2026 DASI - Your Favourite Bookshop <!-- adds little copyright symbol -->
            </p>
        </footer>
        </div>
        

    <xsl:for-each select="comingsoon/upcoming_book">
        <div class="popup" id="{generate-id()}">
            <div class="card">
                <a href="#" class="close">✕</a>

                <img src="{image}"/>
                <div>
                    <h2><xsl:value-of select="title"/></h2>
                    <p><b>Author: </b><xsl:value-of select="author"/></p>
                    <p><b>Genre: </b><xsl:value-of select="genre"/></p>
                    <p><b>Description: </b><xsl:value-of select="description"/></p>
                    <p><b>Releasing on: </b><xsl:value-of select="releaseDate"/></p>
                </div>
            </div>
        </div>
    </xsl:for-each>    
    </body>
    
</html>
</xsl:template>
</xsl:stylesheet>