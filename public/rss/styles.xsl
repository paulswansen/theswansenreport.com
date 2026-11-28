<?xml version="1.0" encoding="UTF-8"?>
<!--
  Makes /rss.xml readable when someone opens it in a browser.
  Feed readers ignore this file and read the RSS as usual.
-->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes" doctype-system="about:legacy-compat"/>

  <xsl:template match="/">
    <html lang="en">
      <head>
        <meta charset="utf-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <meta name="robots" content="noindex"/>
        <title>RSS feed · <xsl:value-of select="/rss/channel/title"/></title>
        <style>
          :root { --ink:#1a1a1a; --muted:#5c5c5c; --rule:#d8d4cc; --paper:#fbfaf7; --accent:#8b1e1e;
                  --serif:Georgia,'Times New Roman',serif; --sans:system-ui,-apple-system,'Segoe UI',sans-serif; }
          * { box-sizing:border-box; }
          body { margin:0; background:var(--paper); color:var(--ink); font-family:var(--serif); line-height:1.6; }
          .wrap { max-width:760px; margin:0 auto; padding:0 24px 48px; }
          header { border-bottom:3px double var(--ink); padding:28px 0 14px; text-align:center; }
          .masthead { font-size:clamp(2rem,6vw,3.4rem); font-weight:700; line-height:1.15; text-decoration:none; color:inherit; }
          .tagline { font-style:italic; color:var(--muted); margin:4px 0 0; }
          .notice { font-family:var(--sans); background:#fff; border:1px solid var(--rule); border-left:4px solid var(--accent);
                    padding:16px 20px; margin:28px 0; font-size:.95rem; }
          .notice h1 { font-size:1.1rem; margin:0 0 6px; }
          .notice p { margin:6px 0; }
          .feed-url { display:flex; gap:8px; margin-top:10px; flex-wrap:wrap; }
          .feed-url input { flex:1; min-width:220px; font:inherit; padding:6px 8px; border:1px solid var(--rule); background:var(--paper); }
          .feed-url button { font:inherit; padding:6px 14px; border:1px solid var(--ink); background:var(--ink); color:#fff; cursor:pointer; }
          .section-head { font-family:var(--sans); font-size:.78rem; font-weight:700; letter-spacing:.1em; text-transform:uppercase;
                          border-bottom:2px solid var(--ink); padding-bottom:6px; margin:32px 0 4px; }
          article { border-bottom:1px solid var(--rule); padding:16px 0; }
          article h2 { font-size:1.25rem; margin:0 0 4px; line-height:1.25; }
          article h2 a { text-decoration:none; color:inherit; }
          article h2 a:hover { color:var(--accent); }
          article p { margin:4px 0 0; }
          .meta { font-family:var(--sans); font-size:.8rem; color:var(--muted); }
          footer { font-family:var(--sans); font-size:.85rem; color:var(--muted); margin-top:28px; text-align:center; }
          footer a { color:inherit; }
        </style>
      </head>
      <body>
        <div class="wrap">
          <header>
            <a class="masthead" href="{/rss/channel/link}"><xsl:value-of select="/rss/channel/title"/></a>
            <p class="tagline"><xsl:value-of select="/rss/channel/description"/></p>
          </header>

          <div class="notice">
            <h1>This is the RSS feed for <xsl:value-of select="/rss/channel/title"/></h1>
            <p>Copy the address below into a feed reader (Feedly, Inoreader, NetNewsWire, Apple News and others)
               to get new stories as soon as they're published.</p>
            <div class="feed-url">
              <input id="feed" type="text" readonly="readonly" value="https://theswansenreport.com/rss.xml" onclick="this.select()"/>
              <button type="button" onclick="var f=document.getElementById('feed');f.select();if(navigator.clipboard){{navigator.clipboard.writeText(f.value);}}this.textContent='Copied';">Copy</button>
            </div>
          </div>

          <h2 class="section-head">Latest stories</h2>
          <xsl:for-each select="/rss/channel/item">
            <article>
              <h2><a href="{link}"><xsl:value-of select="title"/></a></h2>
              <div class="meta"><xsl:value-of select="substring(pubDate, 1, 16)"/></div>
              <p><xsl:value-of select="description"/></p>
            </article>
          </xsl:for-each>

          <footer>
            <a href="{/rss/channel/link}">Back to <xsl:value-of select="/rss/channel/title"/></a>
          </footer>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
