pragma Singleton
import QtQuick 2.0

import "../js/storage.js" as Storage

ListModel {
    id: gamesModel

    function reloadGames() {
        var games = Storage.getAllGames();
        clear();
        games.forEach(function(game) {
            append(game)
        });
    }
}
