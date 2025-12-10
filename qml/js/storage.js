.pragma library
.import QtQuick.LocalStorage 2.0 as QQLS

var initialized = false

function getDB() {
    var db = QQLS.LocalStorage.openDatabaseSync("harbour-dampffisch", "0.1", "Dampffisch Cache", 1048576);

    if (!initialized) {
        initialized = true;
        init(db);
    }

    return db;
}

function init(db) {
    db.transaction(function(tx) {
        tx.executeSql('CREATE TABLE IF NOT EXISTS game(appid TEXT NOT NULL PRIMARY KEY, name TEXT NOT NULL, capsuleImageUrl TEXT, headerImageUrl TEXT)');
        tx.executeSql('CREATE TABLE IF NOT EXISTS profile(steamid TEXT NOT NULL PRIMARY KEY, name TEXT NOT NULL, avatarUrl TEXT)');
    });
}

function rowToGame(row) {
    return {
        "appid": row.appid,
        "name": row.name,
        "capsuleImageUrl": row.capsuleImageUrl,
        "headerImageUrl": row.headerImageUrl
    };
}

function getAllGames() {
    var db = getDB();
    var res = [];
    db.transaction(function(tx) {
        var rs = tx.executeSql('SELECT * FROM game ORDER BY name;');
        if (rs.rows.length > 0) {
            for (var i = 0; i < rs.rows.length; i++) {
                var row = rs.rows.item(i);
                res.push(rowToGame(row));
            }
        }
    });
    return res;
}

function getGame(appid) {
    var db = getDB();
    var res = 0;
    db.transaction(function(tx) {
        var rs = tx.executeSql('SELECT * FROM game WHERE appid=?;', [appid]);
        if (rs.rows.length > 0) {
            res = rowToGame(rs.rows.item(0));
        } else {
            res = 0;
        }
    });
    return res;
}

function saveGame(game) {
    var db = getDB();
    db.transaction(function(tx) {
        tx.executeSql('INSERT INTO game(appid, name, capsuleImageUrl, headerImageUrl) VALUES (?, ?, ?, ?) ON CONFLICT(appid) DO UPDATE SET name=excluded.name, capsuleImageUrl=excluded.capsuleImageUrl, headerImageUrl=excluded.headerImageUrl;',
                      [game.appid, game.name, game.capsuleImageUrl, game.headerImageUrl]);
    });
}

function removeGame(appid) {
    var db = getDB();
    db.transaction(function(tx) {
        tx.executeSql('DELETE FROM game WHERE appid=?;', [appid]);
    });
}

function gameExists(appid) {
    var db = getDB();
    db.transaction(function(tx) {
        var rs = tx.executeSql('SELECT appid FROM game WHERE appid=?;', [appid]);
        return rs.rows.length > 0
    });
}

function rowToProfile(row) {
    return {
        "steamid": row.steamid,
        "name": row.name,
        "avatarUrl": row.avatarUrl
    };
}

function getProfile() {
    var db = getDB();
    var res = 0;
    db.transaction(function(tx) {
        var rs = tx.executeSql('SELECT * FROM profile;');
        if (rs.rows.length > 0) {
            res = rowToProfile(rs.rows.item(0));
        } else {
            res = 0;
        }
    });
    return res;
}

function saveProfile(profile) {
    var db = getDB();
    db.transaction(function(tx) {
        tx.executeSql('INSERT INTO profile(steamid, name, avatarUrl) VALUES (?, ?, ?) ON CONFLICT(steamid) DO UPDATE SET name=excluded.name, avatarUrl=excluded.avatarUrl;',
                      [profile.steamid, profile.name, profile.avatarUrl]);
    });
}

function removeProfile() {
    var db = getDB();
    db.transaction(function(tx) {
        tx.executeSql('DELETE FROM profile;');
    });
}
