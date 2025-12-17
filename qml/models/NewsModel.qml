pragma Singleton
import QtQuick 2.0
import Nemo.Configuration 1.0

import "../js/steamapi.js" as SteamAPI
import "../js/storage.js" as Storage

ListModel {
    id: newsModel

    function compareFunc(a, b) {
        return b.date - a.date
    }

    function insertSorted(item, options) {
        listModelInsertSorted(newsModel, compareFunc, item, options);
    }

    function listModelInsertSorted(listModel, compareFunc, item, options) {
        if (listModel.count === 0) {
            listModel.append(item);
            return;
        }
        var index = listModelIndexOf(listModel, 0, listModel.count - 1, item, compareFunc);
        if (index >= listModel.count) {
            listModel.append(item);
            return;
        }
        listModel.insert(index, item);
    }

    function listModelIndexOf(listModel, startIndex, endIndex, item, compareFunc) {
        if (startIndex > endIndex) return startIndex;
        var startItem = listModel.get(startIndex);
        var startCmp = compareFunc(item, startItem);
        if (startCmp <= 0) return startIndex;
        if (endIndex <= startIndex) return startIndex + 1;
        var endItem = listModel.get(endIndex);
        var endCmp = compareFunc(item, endItem);
        if (endCmp === 0) return endIndex;
        if (endCmp > 0) return endIndex + 1;
        while (endIndex > startIndex + 1) {
            var midIndex = (startIndex + endIndex) >> 1;
            var midItem = listModel.get(midIndex);
            var midCmp = compareFunc(item, midItem);
            if (midCmp === 0) return midIndex;
            if (midCmp > 0)
                startIndex = midIndex;
            else
                endIndex = midIndex;
        }
        return endIndex;
    }

    function refresh() {
        clear();
        var games = Storage.getAllGames();
        games.forEach(function(game) {
            SteamAPI.loadNewsForApp(game.appid, function (news) {
                insertSorted({
                    "title": news.title,
                    "url": news.url,
                    "contents": news.contents,
                    "date": news.date,
                    "feedlabel": news.feedlabel,
                    "appid": news.appid,
                    "gameName": game.name,
                    "thumbnailImageUrl": game.capsuleImageUrl,
                    "headerImageUrl": game.headerImageUrl
                })
            })
        });
    }
}
