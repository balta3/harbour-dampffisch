.pragma library

var STEAM_CLAN_IMAGE = "https://cdn.cloudflare.steamstatic.com/steamcommunity/public/images/clans/";

function bbcodeToHtml(input, width, linkColor) {
    var s = input

    s = s.replace(/{STEAM_CLAN_IMAGE}/gi, STEAM_CLAN_IMAGE);

    // Zeilenumbrüche
    s = s.replace(/\r\n/g, "\n")
    s = s.replace(/\n/g, "<br/>")

    // Basis-Formatierungen
    s = s.replace(/\[b\](.*?)\[\/b\]/gi, "<b>$1</b>")
    s = s.replace(/\[i\](.*?)\[\/i\]/gi, "<i>$1</i>")
    s = s.replace(/\[u\](.*?)\[\/u\]/gi, "<u>$1</u>")
    s = s.replace(/\[p\](.*?)\[\/p\]/gi, "<p>$1</p>")
    s = s.replace(/\[p align="(.*?)"\](.*?)\[\/p\]/gi, "<p align='$1'>$2</p>")
    s = s.replace(/\[h1\](.*?)\[\/h1\]/gi, "<h1>$1</h1>")
    s = s.replace(/\[h2\](.*?)\[\/h2\]/gi, "<h2>$1</h2>")
    s = s.replace(/\[h3\](.*?)\[\/h3\]/gi, "<h3>$1</h3>")
    s = s.replace(/\[hr\](.*?)\[\/hr\]/gi, "<hr>$1</hr>")

    // URL mit Text: [url=...]"Text"[/url] – erlaubt auch [url="..."]Text[/url]
    s = s.replace(
        /\[url=(?:"|')?(https?:\/\/[^\]"']+)(?:"|')?(\s+style=".*?")?(\s+buttoncolor=".*?")?\](.*?)\[\/url\]/gi,
        '<a href="$1">$4</a>'
    )

    // URL: [url]https://…[/url]
    s = s.replace(
        /\[url\](https?:\/\/[^\[]+)\[\/url\]/gi,
        '<a href="$1">$1</a>'
    )

    // Dynamiclink: [dynamiclink href="URL"]Text[/dynamiclink]
    s = s.replace(
        /\[dynamiclink\s+href=(?:"|')([^"' \]]+)(?:"|')\](.*?)\[\/dynamiclink\]/gi,
        '<a href="$1">$2</a>'
    );

    // Falls kein Text im Tag steht → Linktext = URL
    s = s.replace(
        /\[dynamiclink\s+href=(?:"|')([^"' \]]+)(?:"|')\]\s*\[\/dynamiclink\]/gi,
        '<a href="$1">$1</a>'
    );

    // [img src="..."][/img] – mit oder ohne Anführungszeichen
    s = s.replace(
        /\[img\s+src=(?:"|')?([^"' \]]+)(?:"|')?\s*\]\s*\[\/img\]/gi,
        '<p style=\"text-align:center\"><img width="' + width + '" src="$1"/></p>'
    );

    // klassische Variante: [img]URL[/img]
    s = s.replace(
        /\[img\](https?:\/\/[^\[]+)\[\/img\]/gi,
        '<p style=\"text-align:center\"><img width="' + width + '" src="$1"/></p>'
    );

    // LISTEN VERARBEITEN (Steam-Stil: [*]... [/*])
    // komplette Form mit End-Tag zuerst ersetzen
    s = s.replace(/\[\*\](.*?)\[\/\*\]/gi, "<li>$1</li>");

    // Falls es doch Listenpunkte ohne [/ * ] gibt – Fallback!
    s = s.replace(/\[\*\](.*?)(?=(\[\*\]|\[\/list\]))/gi, "<li>$1</li>");

    // list-Tags ersetzen
    s = s.replace(/\[list\]/gi, "<ul>");
    s = s.replace(/\[\/list\]/gi, "</ul>");

    // YouTube Preview: [previewyoutube="VIDEOID;..."]
    s = s.replace(
        /\[previewyoutube="?([^";]+)(?:;[^"]*)?"?\]\[\/previewyoutube\]/gi,
        function(_, videoId) {
            var thumb = "https://img.youtube.com/vi/" + videoId + "/hqdefault.jpg";
            var link = "https://youtu.be/" + videoId;
            return '<div style="margin:10px 0;">'
                 + '<a href="' + link + '">'
                 + '<img width="' + width + '" src="' + thumb + '" style="max-width:100%;border-radius:6px;"/>'
                 + '</a><br/>'
                 + '<a href="' + link + '">▶ Video öffnen</a>'
                 + '</div>';
        }
    );

    s = "<style>a {color: " + linkColor + "}</style>" + s;

    return s
}
