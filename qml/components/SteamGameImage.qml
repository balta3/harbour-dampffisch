import QtQuick 2.0
import Sailfish.Silica 1.0

Item {
    id: steamGameImage
    property int fillMode: Image.PreserveAspectCrop
    property string placeholderUrl: Qt.resolvedUrl("../images/default-thumbnail.png")
    property int appid
    property string variant
    property string imageUrl
    readonly property QtObject variants: variants

    QtObject {
        id: variants

        readonly property string capsule: "Capsule"
        readonly property string header: "Header"
    }

    width: parent.width
    height: steamImage.status === Image.Ready ?
                (width / steamImage.sourceSize.width * steamImage.sourceSize.height) :
                (width / placeholderImage.sourceSize.width * placeholderImage.sourceSize.height)

    function getImageUrl(appid) {
        if (imageUrl) {
            return imageUrl
        }

        if (appid > 0) {
            var variantSuffix;
            switch (steamGameImage.variant) {
            case variants.capsule: {variantSuffix = "/capsule_616x353.jpg"; break;}
            case variants.header: {variantSuffix = "/header.jpg"; break;}
            default: console.warn("unknown image variant: " + steamGameImage.variant)
            }
            if (typeof variantSuffix != "undefined")
                return "https://cdn.cloudflare.steamstatic.com/steam/apps/" + appid + variantSuffix
            else
                console.warn("variantSuffix is undefined")
        } else {
            console.warn("app id is undefined")
        }

        return ""
    }

    Image {
        visible: parent.status !== Image.Ready
        id: placeholderImage

        anchors.fill: parent
        fillMode: parent.fillMode

        source: placeholderUrl

        BusyIndicator {
            size: BusyIndicatorSize.Medium
            anchors.centerIn: parent
            running: steamImage.status === Image.Loading
        }
    }

    Image {
        id: steamImage

        anchors.fill: parent

        fillMode: parent.fillMode

        asynchronous: true
        cache: true
        smooth: true
        source: getImageUrl(steamGameImage.appid)

        sourceSize {
            width: width
            height: height
        }
    }
}
