<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<html>
    <head>
        <title>Bookshop</title>
        <link rel="stylesheet" href="styles.css"/>
        <link rel="stylesheet" href="books.css"/>
    </head>
    <body>
        <header>
            <h2>Shop Name(still pencore decided)</h2>
            <nav>
                <a href="index.html">Home</a>
                <a href="books.xml">Books</a>
            </nav>
        </header>
        <h1>Discover our books</h1>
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
        <footer>
            <p>Address . Phone . Email</p>
        </footer>
    </body>
</html>
</xsl:template>
</xsl:stylesheet>