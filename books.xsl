<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<html>
    <head>
        <title>Bookshop</title>
        <link rel="stylesheet" href="styles.css"/>
        <link rel="stylesheet" href="books.css"/>
    </head>
            
    <body style="margin: 0; background-color: #f5f0ef;">
        <header style="margin: 0;">
            <div class="background1">
                <div class="caption">
                    <h1>Shop Name(still pencore decided)</h1>
                </div>>
            </div>>

            <div  class="caption">
                <a href="index.html">Home</a>
                <!-- adds a break -->
                <br/>
                <a href="books.xml">Books</a>
            </div>>
           
        </header>
                
        <div class="background2">
            <div class="caption">
                <h1>Discover our books</h1>
            </div>>
                
            <table>
                <xsl:for-each select="bookshop/book[position() mod 4 = 1]">
                    <tr>
                        <xsl:for-each select=". | following-sibling::book[position() &lt; 4]">
                            <td>
                            <img src="{image}" width="120"/><br/>
                            <xsl:value-of select="title"/><br/>
                            <xsl:value-of select="author"/><br/>
                            <xsl:value-of select="price"/><br/>
                            </td>
                        </xsl:for-each>
                    </tr>
                </xsl:for-each>
            </table>
        </div>>
        <footer>
            <p>Address . Phone . Email</p>
        </footer>
    </body>
</html>
</xsl:template>
</xsl:stylesheet>