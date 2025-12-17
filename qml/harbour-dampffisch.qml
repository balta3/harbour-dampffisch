import QtQuick 2.0
import Sailfish.Silica 1.0
import Nemo.Notifications 1.0
import Nemo.Configuration 1.0

import "pages"
import "models"

ApplicationWindow {
    id: app
    initialPage: Component { FirstPage { } }
    cover: Qt.resolvedUrl("cover/CoverPage.qml")
    allowedOrientations: defaultAllowedOrientations

    Notification {
        id: notify
        appName: qsTr("Dampffisch")

        function show(message) {
            replacesId = 0
            previewSummary = ""
            previewBody = message
            icon = "/usr/share/icons/hicolor/86x86/apps/harbour-" + Qt.application.name + ".png"
            publish()
        }
    }

    ConfigurationGroup {
        id: isNewStatusConfig
        path: "/apps/harbour-dampffisch/status/is-new/"

        function itemPath(appid, url) {
            return path + appid + "/" + Qt.md5(url)
        }

        function markAllRead() {
            var count = NewsModel.count;
            console.log("marking all %1 entries as read...".arg(count))

            for (var i = 0; i < count; ++i) {
                var item = NewsModel.get(i)
                setValue(itemPath(item.appid, item.url), false)
            }
        }
    }
}
