<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:atom="http://www.w3.org/2005/Atom">
  <xsl:output method="html" version="5.0" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <html lang="en">
      <head>
        <meta charset="utf-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <title><xsl:value-of select="/rss/channel/title"/> — RSS Feed</title>
        <style>
          :root { color-scheme: dark; }
          * { box-sizing: border-box; }
          body {
            margin: 0;
            background: #1a1b18;
            color: #e5e1cc;
            font-family: "Helvetica Neue", Helvetica, ui-sans-serif, system-ui, sans-serif;
            font-size: 0.96rem;
            line-height: 1.62;
          }
          .shell {
            max-width: 638px;
            margin: 0 auto;
            padding: 2.5rem 1.25rem 3rem;
          }
          .head {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 0.75rem;
            padding-bottom: 1.15rem;
            margin-bottom: 1.75rem;
            border-bottom: 1px solid #2e302a;
            font-family: ui-monospace, Menlo, Consolas, monospace;
          }
          .site { font-size: 0.92rem; color: #e5e1cc; text-decoration: none; }
          .btn {
            display: inline-block;
            padding: 0.28rem 0.62rem;
            border: 1px solid #45473e;
            background: #21231e;
            color: #8d8f82;
            font-size: 0.78rem;
            text-decoration: none;
          }
          .btn:hover { border-color: #e5e1cc; color: #e5e1cc; }
          .notice {
            margin-bottom: 2rem;
            padding: 0.9rem 1.1rem;
            border: 1px solid #45473e;
            background: #21231e;
            font-family: ui-monospace, Menlo, Consolas, monospace;
            font-size: 0.8rem;
            color: #8d8f82;
          }
          .notice strong { color: #c8ad7a; font-weight: 600; }
          h1 {
            margin: 0 0 1rem;
            font-family: ui-monospace, Menlo, Consolas, monospace;
            font-size: 0.76rem;
            font-weight: 600;
            letter-spacing: 0.08em;
            text-transform: uppercase;
            color: #5c5e54;
          }
          .items { list-style: none; margin: 0; padding: 0; }
          .items li {
            padding: 1rem 0;
            border-top: 1px dashed #2e302a;
          }
          .items li:last-child { border-bottom: 1px dashed #2e302a; }
          .item-top {
            display: flex;
            justify-content: space-between;
            align-items: baseline;
            flex-wrap: wrap;
            gap: 0.35rem 1rem;
          }
          .item-title {
            font-size: 1.05rem;
            font-weight: 500;
            color: #e5e1cc;
            text-decoration: none;
          }
          .item-title:hover { color: #9aa88a; }
          .item-date {
            font-family: ui-monospace, Menlo, Consolas, monospace;
            font-size: 0.78rem;
            color: #8d8f82;
          }
          .item-desc {
            margin: 0.35rem 0 0;
            font-size: 0.9rem;
            color: #8d8f82;
          }
          .empty {
            font-family: ui-monospace, Menlo, Consolas, monospace;
            font-size: 0.86rem;
            color: #8d8f82;
          }
        </style>
      </head>
      <body>
        <div class="shell">
          <header class="head">
            <a class="site" href="{/rss/channel/link}">
              <xsl:value-of select="/rss/channel/title"/> / rss
            </a>
            <a class="btn" href="{/rss/channel/link}">&#x2190; back to site</a>
          </header>

          <div class="notice">
            <strong>RSS Feed</strong> — copy this page's URL into your feed reader (Newsboat, NetNewsWire, Miniflux, etc.) to subscribe.
          </div>

          <h1>entries (<xsl:value-of select="count(/rss/channel/item)"/>)</h1>

          <xsl:choose>
            <xsl:when test="count(/rss/channel/item) &gt; 0">
              <ul class="items">
                <xsl:for-each select="/rss/channel/item">
                  <li>
                    <div class="item-top">
                      <a class="item-title" href="{link}">
                        <xsl:value-of select="title"/>
                      </a>
                      <span class="item-date">
                        <xsl:value-of select="pubDate"/>
                      </span>
                    </div>
                    <xsl:if test="string-length(description) &gt; 0">
                      <p class="item-desc">
                        <xsl:value-of select="description" disable-output-escaping="yes"/>
                      </p>
                    </xsl:if>
                  </li>
                </xsl:for-each>
              </ul>
            </xsl:when>
            <xsl:otherwise>
              <p class="empty">no entries yet.</p>
            </xsl:otherwise>
          </xsl:choose>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
