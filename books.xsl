<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">

<html>
    <head>
        <title>Bookshop</title>
        <link rel="stylesheet" href="styles.css"/>
        <link rel="stylesheet" href="books.css?v=2"/>
        <script src="cart.js" defer="defer"></script>

        
        <style>
            a, .link{
                color: white;
                font-size: 20px;
                font-weight: bold;
            }

            /* to align the books eventho the titles take up 2 lines */
            .link{
                display : block;
                min-height: calc(180px + 2.6em);
            }
            
            td{
                vertical-align: top;
            }

            .price{
                background:#d4af37;
                color:white;
                padding:5px 10px;
                border-radius:20px;
            }

            /*--adding to cart button*/
            .buy-row {
                display:flex;
                align-items:center;
                gap:15px;
            }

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

            .cart {
                margin-left:auto;
                position:relative;
            }

            .cart-summary {
                display: none;
                position: absolute;
                right: 0;
                top: 100 %;
                background: #7A2E2E;
                color:white;
                padding: 10px;
                border-radius: 10px;
                white-space: nowrap;
            }

            .cart:hover .cart-summary {
                display: block;
            }

            .bill-card {
                min-width:500px;
            }
            .bill-card > div {
                flex: 1;
            }

            .bill-table {
                width:100px;
                table-layout: auto;
            }

            .bill-table th,
            .bill-table td {
                padding: 8px;
                text-align: left;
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
    
    <body style="margin:auto">
        <header class="background1"> 
            <div >
                <div style="text-align: center; padding: 20px;background-color:beige;color:black">
                    <h1 style="font-size: 40px;font-family: Courier New,Brush Script MT,Tahoma, Verdana, sans-serif;">DASI - Dont Ask, Just Implement</h1>
                </div>
            </div>


            <ul class="navigation" >
                <li><a href="index.html">Homepage</a></li>

                <li class="dropdown">
                    <a href="#">Genres ▾</a>
                    <ul class="dropdown_content">
                        <li><a href="#books">All books</a></li>
                        <li><a href="#fantasy">Fantasy</a></li>
                        <li><a href="#scifi">Science Fiction</a></li>
                        <li><a href="#thriller">Thriller</a></li>
                        <li><a href="#romance">Romance</a></li>
                        <li><a href="#parenting">Parenting and Relationships</a></li>
                        <li><a href="#business">Business &amp; Money</a></li>
                        <li><a href="#history">History</a></li>
                        <li><a href="#religion">Religion and Spirituality</a></li>
                    </ul>
                </li>

                <li><a href="#news">News</a></li>
                <li><a href="#contact">Contact</a></li>
                <li><a href="#about">About this page</a></li>
                <li class="cart"><a href="#bill">Cart 🛒</a>
                    <div class="cart-summary">
                        <span id="cart-count">0</span> books . $<span id="cart-total">0</span>
                    </div>
                </li>
            </ul>

            <!-- book list displayed in table format -->
             <!-- <div class="book_list">
                <h2>Full Book List</h2>
                <table class="book_table">
                    <thead>
                        <th>Title</th>
                        <th>Genre</th>
                    </thead>
                    <tbody>
                        <xsl:for-each select="bookshop/book">
                        <tr>
                            <td ><xsl:value-of select="title"/></td>
                            <td ><xsl:value-of select="genre"/></td>
                        </tr>
                        </xsl:for-each>
                    </tbody>
                </table>
            </div> -->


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
            
            <div >
                <h1 id="books" class="genre_type">Discover our books</h1>
            </div>
        </header>
                
        <div class="background2">
            <div style="text-align: center;margin: 0px 180px;" class="caption">
                
                <!-- ila's og idea -->
                <table>
                    <xsl:for-each select="bookshop/book[position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[position() &lt; 4]">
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
                                    <xsl:value-of select="author"/><br/>
                                    <xsl:value-of select="price"/><br/>
                                </td>
                            </xsl:for-each>
                        </tr>
                    </xsl:for-each>
                </table>
            </div>

            <div>
                <h1 class="genre_type">Fiction</h1>
            </div>
        </div>

        <div class="background3">
            <div style="text-align: center;margin: 0px 180px;" class="caption">
                <!-- Displaying books by genre -->
                <h2 class="genre" id="fantasy">Fantasy</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='Fantasy'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='Fantasy'][position() &lt; 4]">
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
            
                <h2 class="genre" id="scifi">Science Fiction</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='Science Fiction'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='Science Fiction'][position() &lt; 4]">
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


                <h2 class="genre" id="thriller">Thriller</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='Thriller'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='Thriller'][position() &lt; 4]">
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

            
                <h2 class="genre" id="romance">Romance</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='Romance'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='Romance'][position() &lt; 4]">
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
            <div>
                <h1 class="genre_type">Non Fiction</h1>
            </div>
        </div>

        <div class="background1">
            <div style="text-align: center;margin: 0px 180px;" class="caption">
                <h2 class="genre" id="parenting">Parenting and Relationships</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='Parenting and Relationships'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='Parenting and Relationships'][position() &lt; 4]">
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
               
                <h2 class="genre" id="business">Business &amp; Money</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='Business &amp; Money'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='Business &amp; Money'][position() &lt; 4]">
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


                <h2 class="genre" id="history">History</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='History'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='History'][position() &lt; 4]">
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

               
                <h2 class="genre" id="religion">Religion and Spirituality</h2>
                <table>
                    <xsl:for-each select="bookshop/book[genre='Religion and Spirituality'][position() mod 4 = 1]">
                        <tr>
                            <xsl:for-each select=". | following-sibling::book[genre='Religion and Spirituality'][position() &lt; 4]">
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

            <footer style="background-color:beige;height:120px;padding:20px 40px;">
            <h3 style="text-align:center;font-family: Verdana, sans-serif;">Didn't find what you were looking for? Contact or Find us:</h3>
            <table id="contact" style="font-size:20px;width:100%;">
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
                        <!-- adding to cart button next to price-->
                        <div class="buy-row">
                            <span class="price"><b>Price: </b><xsl:value-of select="price"/></span>
                            <button class="add-btn" 
                                data-title="{title}" 
                                data-price="{substring-after(price, '$')}">
                                add to cart
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </xsl:for-each>           
        <div class="popup" id="bill">
            <div class="card bill-card">
                <a href="#" class="close">✕</a>
                <div>
                    <h2>Your bill</h2>
                    <table class="bill-table">
                        <thead>
                            <tr>
                                <th>Book</th><th>QTY</th><th>Price</th><th></th>
                            </tr>
                        </thead>
                        <tbody id="bill-list">
                            <tr><td colspan="4">Your cart is empty</td></tr>
                        </tbody>
                    </table>
                    <p><b>Total: </b>$<span id="bill-total">0</span></p>
                </div>
            </div>
        </div>
        
    </body>
</html>
</xsl:template>
</xsl:stylesheet>