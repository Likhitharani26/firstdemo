<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">
<html>
<head>
    <title>Books Table</title>
    <style>
        table { border-collapse: collapse; width: 50%; text-align: center; }
        th, td { border: 1px solid black; padding: 8px; }
        .green { background-color: lightgreen; }
        .blue { background-color: lightblue; }
        .red { background-color: lightcoral; }
    </style>
</head>
<body>
    <h2>Books Information</h2>
    <table>
        <tr>
            <th>Title</th>
            <th>Year</th>
            <th>Publisher</th>
        </tr>

        <xsl:for-each select="books/*">
            <xsl:choose>

                <xsl:when test="year='2025'">
                    <tr class="green">
                        <td><xsl:value-of select="title"/></td>
                        <td><xsl:value-of select="year"/></td>
                        <td><xsl:value-of select="publisher"/></td>
                    </tr>
                </xsl:when>

                <xsl:when test="year='2024'">
                    <tr class="blue">
                        <td><xsl:value-of select="title"/></td>
                        <td><xsl:value-of select="year"/></td>
                        <td><xsl:value-of select="publisher"/></td>
                    </tr>
                </xsl:when>

                <xsl:when test="year='2023'">
                    <tr class="red">
                        <td><xsl:value-of select="title"/></td>
                        <td><xsl:value-of select="year"/></td>
                        <td><xsl:value-of select="publisher"/></td>
                    </tr>
                </xsl:when>
                <xsl:when test="year='2022'">
                    <tr class="pink">
                        <td><xsl:value-of select="title"/></td>
                        <td><xsl:value-of select="year"/></td>
                        <td><xsl:value-of select="publisher"/></td>
                    </tr>
                </xsl:when>

            </xsl:choose>
        </xsl:for-each>

    </table>
</body>
</html>
</xsl:template>
</xsl:stylesheet>