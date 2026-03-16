<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <!-- Keys for Muenchian grouping -->
    <!-- Group by city -->
    <xsl:key name="cities" match="item" use="@city"/>
    <!-- Group by org within city (city|org makes ООО Светлана in Moscow and Petersburg distinct) -->
    <xsl:key name="orgs" match="item" use="concat(@city, '|', @org)"/>

    <xsl:template match="/">
        <html>
            <head>
                <title>Города</title>
            </head>
            <body>
                <!-- GROUPING 1: Companies by cities -->
                <h1>Города и компании</h1>
                <ul>
                    <!-- For each unique city (Muenchian method) -->
                    <xsl:for-each select="//item[generate-id() = generate-id(key('cities', @city)[1])]">
                        <xsl:variable name="city" select="@city"/>
                        <li>
                            <h3><xsl:value-of select="$city"/></h3>
                            <p>Всего товаров: <xsl:value-of select="count(key('cities', $city))"/></p>
                            <!-- For each unique org in this city -->
                            <xsl:for-each select="key('cities', $city)[generate-id() = generate-id(key('orgs', concat(@city, '|', @org))[1])]">
                                <xsl:variable name="org" select="@org"/>
                                <xsl:variable name="orgKey" select="concat($city, '|', $org)"/>
                                <ul><li>
                                    <h4><xsl:value-of select="$org"/></h4>
                                    <p>Всего товаров: <xsl:value-of select="count(key('orgs', $orgKey))"/></p>
                                    <ul>
                                        <xsl:for-each select="key('orgs', $orgKey)">
                                            <xsl:sort select="@title"/>
                                            <li><xsl:value-of select="@title"/></li>
                                        </xsl:for-each>
                                    </ul>
                                </li></ul>
                            </xsl:for-each>
                        </li>
                    </xsl:for-each>
                </ul>

            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
