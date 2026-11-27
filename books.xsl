<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<html>
    <head>
        <title>Bookshop</title>
        <link rel="stylesheet" href="styles.css"/>
        <link rel="stylesheet" href="books.css?v=2"/>

        <style>
            .link{
                color: white;
                font-size: 15px;
                font-weight: bold;
            }
        </style>
    </head>
            
    <body style="margin: 0; background-color: #f5f0ef;">
        <header style="margin: 0;">
            <div class="background1">
                <div class="caption">
                    <h1>Shop Name(still pencore decided)</h1>
                </div>
            </div>

            <div  class="caption">
                <a href="index.html">Home</a>
                <!-- adds a break -->
                <br/>
                <a href="books.xml">Books</a>
            </div>
           
        </header>
                
        <div class="background2">
            <div class="caption">
                <h1>Discover our books</h1>
            </div>
            
            <div style="text-align: center;margin: 180px;" class="caption">
                <table>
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
                                    <xsl:value-of select="price"/><br/><br/>
                                </td>
                            </xsl:for-each>
                        </tr>
                    </xsl:for-each>
                </table>
            </div>
            
        </div>
            <xsl:for-each select="bookshop/book">
                <div class="popup" id="{generate-id()}">
                    <div class="card">
                        <a href="#" class="close">✕</a>
                        <img src="{image}"/>
                        <div>
                            <h2><xsl:value-of select="title"/></h2>
                            <p><xsl:value-of select="author"/></p>
                            <p><xsl:value-of select="description"/></p>
                            <p><xsl:value-of select="price"/></p>
                        </div>
                    </div>
                </div>
            </xsl:for-each>
        <footer>
            <p>Address . Phone . Email</p>
        </footer>
    </body>
</html>
</xsl:template>
</xsl:stylesheet>