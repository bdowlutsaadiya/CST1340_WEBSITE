<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<html>
    <head>
        <title>Bookshop</title>
        <link rel="stylesheet" href="styles.css"/>
        <link rel="stylesheet" href="books.css?v=2"/>

        
        <style>
            a, .link{
                color: white;
                font-size: 20px;
                font-weight: bold;
            }

            .price{
                background:#d4af37;
                color:white;
                padding:5px 10px;
                border-radius:20px;
            }

        <!-- NAVIGATION STYLING -->
            <!-- removes all styling of an unordered list -->
            ul {
            list-style-type: none;
            margin: 0;
            padding: 0;
            overflow: hidden;
            background-color: #333333;
            }

            <!-- makes all option align left horizontally instead of vertically -->
            ul li {
            float: left;
            }

            <!-- styles the navigation bar and content of list -->
            ul li a {
            display: block;
            color: white;
            text-align: center;
            padding: 14px 16px;
            text-decoration: none;
            }

            ul li a:hover {
            background-color: #111111;
            }
        </style>
    </head>
            
    <body>
        
        <header class="background1"> 
            <div >
                <div style="text-align: center; padding: 20px;background-color:grey;color:white">
                    <h1 style="font-size: 40px;">DASI - Dont Ask, Just Implement</h1>
                </div>
            </div>
            <ul>
                <li><a href="index.html">Homepage</a></li>
                <li><a href="#news">News</a></li>
                <li><a href="#contact">Contact</a></li>
                <li><a href="#about">About</a></li>
            </ul>

           
            
            <div style="text-align: center;margin: 0px 180px;" class="caption">
                <h2 class="new_arrivals">CHECK OUT OUR NEWEST ARRIVAL</h2>
                <table>
                    <xsl:for-each select="bookshop/book[@new='yes'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[@new='yes'][position() &lt; 4]">
                                <td>
                                    <div class="book_link">
                                        <a href="#{generate-id()}" class="link">
                                            <img src="{image}"/><br/>
                                            <xsl:value-of select="title"/>
                                            <br/>
                                        </a>

                                        <!-- When cursor will hover, a box with 'View Details' will appear and clicking on it will open the pop up -->
                                        <a href="#{generate-id()}" class="link_button">View Details</a>
                                    </div>
                                    <br/>
                                    <p><b>By: </b><xsl:value-of select="author"/></p>
                                    <xsl:value-of select="price"/><br/>
                                </td>
                            </xsl:for-each>
                        </tr>
                    </xsl:for-each>
                </table>
            </div>
        </header>
                
        <div class="background2">
            <div class="caption">
                <h1>Discover our books</h1>
            </div>
            
            
            <div style="text-align: center;margin: 180px;" class="caption">

                <!-- Displaying books by genre -->
                <h2 class="genre">Fantasy</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='Fantasy'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='Fantasy'][position() &lt; 4]">
                                <td>
                                    <a href="#{generate-id()}" class="link">
                                        <img src="{image}"/><br/>
                                        <xsl:value-of select="title"/>
                                        <br/>
                                    </a>
                                    <br/>
                                    <p><b>By: </b><xsl:value-of select="author"/></p>
                                    <xsl:value-of select="price"/><br/>
                                </td>
                            </xsl:for-each>
                        </tr>
                    </xsl:for-each>
                </table>

               
                <h2 class="genre">Science Fiction</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='Science Fiction'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='Science Fiction'][position() &lt; 4]">
                                <td>
                                    <a href="#{generate-id()}" class="link">
                                        <img src="{image}"/><br/>
                                        <xsl:value-of select="title"/>
                                        <br/>
                                    </a>
                                    <br/>
                                    <p><b>By: </b><xsl:value-of select="author"/></p>
                                    <xsl:value-of select="price"/><br/>
                                </td>
                            </xsl:for-each>
                        </tr>
                    </xsl:for-each>
                </table>


                <h2 class="genre">Thriller</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='Thriller'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='Thriller'][position() &lt; 4]">
                                <td>
                                    <a href="#{generate-id()}" class="link">
                                        <img src="{image}"/><br/>
                                        <xsl:value-of select="title"/>
                                        <br/>
                                    </a>
                                    <br/>
                                    <p><b>By: </b><xsl:value-of select="author"/></p>
                                    <xsl:value-of select="price"/><br/>
                                </td>
                            </xsl:for-each>
                        </tr>
                    </xsl:for-each>
                </table>

               
                <h2 class="genre">Romance</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='Romance'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='Romance'][position() &lt; 4]">
                                <td>
                                    <a href="#{generate-id()}" class="link">
                                        <img src="{image}"/><br/>
                                        <xsl:value-of select="title"/>
                                        <br/>
                                    </a>
                                    <br/>
                                    <p><b>By: </b><xsl:value-of select="author"/></p>
                                    <xsl:value-of select="price"/><br/>
                                </td>
                            </xsl:for-each>
                        </tr>
                    </xsl:for-each>
                </table>



                <h2 class="genre">Parenting and Relationships</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='Parenting and Relationships'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='Parenting and Relationships'][position() &lt; 4]">
                                <td>
                                    <a href="#{generate-id()}" class="link">
                                        <img src="{image}"/><br/>
                                        <xsl:value-of select="title"/>
                                        <br/>
                                    </a>
                                    <br/>
                                    <p><b>By: </b><xsl:value-of select="author"/></p>
                                    <xsl:value-of select="price"/><br/>
                                </td>
                            </xsl:for-each>
                        </tr>
                    </xsl:for-each>
                </table>

               
                <h2 class="genre">Business &amp; Money</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='Business &amp; Money'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='Business &amp; Money'][position() &lt; 4]">
                                <td>
                                    <a href="#{generate-id()}" class="link">
                                        <img src="{image}"/><br/>
                                        <xsl:value-of select="title"/>
                                        <br/>
                                    </a>
                                    <br/>
                                    <p><b>By: </b><xsl:value-of select="author"/></p>
                                    <xsl:value-of select="price"/><br/>
                                </td>
                            </xsl:for-each>
                        </tr>
                    </xsl:for-each>
                </table>


                <h2 class="genre">History</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='History'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='History'][position() &lt; 4]">
                                <td>
                                    <a href="#{generate-id()}" class="link">
                                        <img src="{image}"/><br/>
                                        <xsl:value-of select="title"/>
                                        <br/>
                                    </a>
                                    <br/>
                                    <p><b>By: </b><xsl:value-of select="author"/></p>
                                    <xsl:value-of select="price"/><br/>
                                </td>
                            </xsl:for-each>
                        </tr>
                    </xsl:for-each>
                </table>

               
                <h2 class="genre">Religion and Spirituality</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='Religion and Spirituality'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='Religion and Spirituality'][position() &lt; 4]">
                                <td>
                                    <a href="#{generate-id()}" class="link">
                                        <img src="{image}"/><br/>
                                        <xsl:value-of select="title"/>
                                        <br/>
                                    </a>
                                    <br/>
                                    <p><b>By: </b><xsl:value-of select="author"/></p>
                                    <xsl:value-of select="price"/><br/>
                                </td>
                            </xsl:for-each>
                        </tr>
                    </xsl:for-each>
                </table>

                <!-- ila's og idea -->
                <!-- <table>
                    <xsl:for-each select="bookshop/book[position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[position() &lt; 4]">
                                <td>
                                    <a href="#{generate-id()}" class="link">
                                        <img src="{image}"/><br/>
                                        <xsl:value-of select="title"/>
                                        <br/>
                                    </a>
                                    <br/>
                                    <xsl:value-of select="author"/><br/>
                                    <xsl:value-of select="price"/><br/>
                                </td>
                            </xsl:for-each>
                        </tr>
                    </xsl:for-each>
                </table> -->


            
            </div>
            
            <xsl:for-each select="bookshop/book">
                <div class="popup" id="{generate-id()}">
                    <div class="card">
                        <a href="#" class="close">✕</a>

                        <img src="{image}"/>
                        <div>
                            <h2><xsl:value-of select="title"/></h2>
                            <xsl:if test="@new='yes'"><span style="color:gold;">★ New Arrival</span><br/></xsl:if>
                            <p><b>Author: </b><xsl:value-of select="author"/></p>
                            <p><b>Genre: </b><xsl:value-of select="genre"/></p>
                            <p><b>Description: </b><xsl:value-of select="description"/></p>
                            <span class="price"><b>Price: </b><xsl:value-of select="price"/></span>
                        </div>
                    </div>
                </div>
            </xsl:for-each>


            <footer style="background-color:beige;height:100px;padding:40px 40px;">
                <table style="font-size:20px;width:100%;">
                    <th>Address</th>
                    <th>Phone</th>
                    <th>Email</th>

                    <tr>
                        <td>Royal Road, Mars</td>
                        <td>+906 67894 8972</td>
                        <td>quantumPhysics@gmail.com</td>
                    </tr>

                </table>
            </footer>
        </div>
           
    </body>
</html>
</xsl:template>
</xsl:stylesheet>