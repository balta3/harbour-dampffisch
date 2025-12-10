import QtQuick 2.0
import Sailfish.Share 1.0

ShareAction {
    id: shareAction

    function shareLink(title, newsUrl) {
        shareAction.title = qsTr("Share link")
        shareAction.resources = [{
            "type": "text/x-url",
            "linkTitle": title,
            "status": newsUrl,
        }]
        shareAction.mimeType = "text/x-url"
        shareAction.trigger()
    }
}
