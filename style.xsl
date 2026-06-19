<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" indent="yes" encoding="UTF-8"/>

  <xsl:key name="cityKey" match="item" use="@city"/> <!-- Ключ для городов -->
  <xsl:key name="orgKey" match="item" use="concat(@city, '|', @org)"/> <!-- Ключ для организаций -->

  <xsl:template match="/orgs">
    <html>
      <head>
        <meta charset="UTF-8"/>
        <title>xml-сортировка</title>
      </head>
      <body> <!-- Так как я не знал нужно делать полностью как в примере или нет, то сделал почти точно под resultat.html файла -->
        <h1>Города и компании</h1>
        <ul>
          <xsl:for-each select="item[generate-id() = generate-id(key('cityKey', @city)[1])]"> 
            <xsl:sort select="@city"/>
            <li>
              <h3><xsl:value-of select="@city"/></h3>
              <p>Всего товаров: <xsl:value-of select="count(key('cityKey', @city))"/></p>
              <ul>
                <xsl:for-each select="key('cityKey', @city)[generate-id() = generate-id(key('orgKey', concat(@city, '|', @org))[1])]">
                  <xsl:sort select="@org"/>
                  <li>
                    <h4><xsl:value-of select="@org"/></h4>
                    <p>Всего товаров: <xsl:value-of select="count(key('orgKey', concat(@city, '|', @org)))"/></p>
                    <ul>
                      <xsl:for-each select="key('orgKey', concat(@city, '|', @org))">
                        <xsl:sort select="@title"/>
                        <li><xsl:value-of select="@title"/></li>
                      </xsl:for-each>
                    </ul>
                  </li>
                </xsl:for-each>
              </ul>
            </li>
          </xsl:for-each>
        </ul>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>