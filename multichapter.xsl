<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="html" indent="yes"/>

<xsl:template match="/">
<html>
<head>
    <title><xsl:value-of select="bibRecord/head/title"/></title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f5f5f5;
        }
        h1 { color: #2c3e50; }
        h2 { color: #34495e; }
        h3 { color: #16a085; }
        table { border-collapse: collapse; width: 80%; margin-bottom: 20px; }
        th, td { border: 1px solid #333; padding: 8px; text-align: left; }
        th { background-color: #2980b9; color: white; }
        tr:nth-child(even) { background-color: #ecf0f1; }
        .unit { margin-bottom: 20px; padding: 10px; border: 1px solid #ccc; background-color: #fff; }
        .paragraph { margin-left: 20px; }
    </style>
</head>
<body>

    <!-- Book Header -->
    <h1><xsl:value-of select="bibRecord/head/title"/></h1>
    <p><strong>Editors:</strong>
        <xsl:for-each select="bibRecord/head/editors/editor">
            <xsl:value-of select="."/>
            <xsl:if test="position() != last()">, </xsl:if>
        </xsl:for-each>
    </p>
    <p><strong>Publisher:</strong> <xsl:value-of select="bibRecord/head/publisher"/></p>
    <p><strong>Year:</strong> <xsl:value-of select="bibRecord/head/year"/></p>
    <p><strong>Language:</strong> <xsl:value-of select="bibRecord/head/language"/></p>
    <p><strong>Book Type:</strong> <xsl:value-of select="bibRecord/head/bookType"/></p>

    <!-- Item Info -->
    <h2>Book Information</h2>
    <table>
        <tr>
            <th>ISBN</th>
            <th>Edition</th>
            <th>Pages</th>
        </tr>
        <tr>
            <td><xsl:value-of select="bibRecord/itemInfo/isbn"/></td>
            <td><xsl:value-of select="bibRecord/itemInfo/edition"/></td>
            <td><xsl:value-of select="bibRecord/itemInfo/pages"/></td>
        </tr>
    </table>

    <!-- Chapters / Units -->
    <h2>Chapters</h2>
    <xsl:for-each select="bibRecord/units/unit">
        <div class="unit">
            <h3>Chapter <xsl:value-of select="@number"/>: 
                <xsl:value-of select="unitInfo/title"/>
            </h3>
            <p><strong>Authors:</strong>
                <xsl:for-each select="unitInfo/authors/author">
                    <xsl:value-of select="."/>
                    <xsl:if test="position() != last()">, </xsl:if>
                </xsl:for-each>
            </p>
            <p><strong>Pages:</strong> <xsl:value-of select="unitInfo/pages"/></p>
            <div class="paragraph">
                <xsl:for-each select="unitContent/paragraph">
                    <p><xsl:value-of select="."/></p>
                </xsl:for-each>
            </div>
        </div>
    </xsl:for-each>

    <!-- References and Acknowledgement -->
    <h2>References</h2>
    <ul>
        <xsl:for-each select="bibRecord/tail/references/reference">
            <li><xsl:value-of select="."/></li>
        </xsl:for-each>
    </ul>

    <h2>Acknowledgement</h2>
    <p><xsl:value-of select="bibRecord/tail/acknowledgement"/></p>

</body>
</html>
</xsl:template>

</xsl:stylesheet>
