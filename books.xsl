<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<html>
    <head>
        <title>Bookshop</title>
        <link rel="stylesheet" href="style.css"/>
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
            <tr>
                <th>Cover</th>
                <th>Title</th>
                <th>Author</th>
                <th>Genre</th>
                <th>Description</th>
                <th>Price</th>
            </tr>

            <xsl:for-each select="bookshop/book">
                <tr>
                    <td><img src="{image}" width="60"/></td>
                    <td><xsl:value-of select="title"/></td>
                    <td><xsl:value-of select="author"/></td>
                    <td><xsl:value-of select="genre"/></td>
                    <td><xsl:value-of select="description"/></td>
                    <td><xsl:value-of select="price"/></td>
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