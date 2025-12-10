pragma Singleton
import QtQuick 2.0

import "../js/steamapi.js" as SteamAPI
import "../js/storage.js" as Storage

Item {
    id: profileModel
    property bool available: false
    property string name
    property string avatarUrl
    property ListModel recentlyPlayedGames: ListModel {
        id: recentlyPlayedGamesModel
    }

    function reloadProfile() {
        recentlyPlayedGamesModel.clear();
        var profile = Storage.getProfile();
        if (profile) {
            available = true;
            name = profile.name;
            avatarUrl = profile.avatarUrl;
            SteamAPI.loadProfileRecentlyPlayed(profile.steamid,
                                               function(list) {list.forEach(function(g) {recentlyPlayedGamesModel.append(g)})},
                                               function(error) {notify.show(error)});
        } else {
            available = false;
            name = "";
            avatarUrl = "";
        }
    }
}
