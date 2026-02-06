# NOTICE:
#
# Application name defined in TARGET has a corresponding QML filename.
# If name defined in TARGET is changed, the following needs to be done
# to match new name:
#   - corresponding QML filename must be changed
#   - desktop icon filename must be changed
#   - desktop filename must be changed
#   - icon definition filename in desktop file must be changed
#   - translation filenames have to be changed

# The name of your application
TARGET = harbour-dampffisch

CONFIG += sailfishapp

SOURCES += src/harbour-dampffisch.cpp

DISTFILES += qml/harbour-dampffisch.qml \
    qml/components/LinkShareAction.qml \
    qml/delegates/GameListItem.qml \
    qml/delegates/RecentlyPlayedGameListItem.qml \
    qml/js/bbcode.js \
    qml/components/SteamGameImage.qml \
    qml/cover/CoverPage.qml \
    qml/delegates/NewsListItem.qml \
    qml/images/default-thumbnail.png \
    qml/images/harbour-dampffisch.png \
    qml/js/license.js \
    qml/js/steamapi.js \
    qml/js/storage.js \
    qml/models/GamesModel.qml \
    qml/models/NewsModel.qml \
    qml/models/ProfileModel.qml \
    qml/models/qmldir \
    qml/pages/AboutPage.qml \
    qml/pages/FindGameDialog.qml \
    qml/pages/FindProfileDialog.qml \
    qml/pages/FirstPage.qml \
    qml/pages/LicensePage.qml \
    qml/pages/NewsDetailPage.qml \
    qml/pages/ProfilePage.qml \
    qml/modules/*/*/*.* \
    rpm/harbour-dampffisch.changes \
    rpm/harbour-dampffisch.changes.in \
    rpm/harbour-dampffisch.changes.run.in \
    rpm/harbour-dampffisch.spec \
    translations/*.ts \
    harbour-dampffisch.desktop

SAILFISHAPP_ICONS = 86x86 108x108 128x128 172x172

# to disable building translations every time, comment out the
# following CONFIG line
CONFIG += sailfishapp_i18n

# German translation is enabled as an example. If you aren't
# planning to localize your app, remember to comment out the
# following TRANSLATIONS line. And also do not forget to
# modify the localized app name in the the .desktop file.
TRANSLATIONS += translations/harbour-dampffisch-de.ts

# Enable Opal modules
include(libs/opal.pri)
