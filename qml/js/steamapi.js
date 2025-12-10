.pragma library

var STEAM_APIKEY = "50689D4AABC0678BB7A7EE23DEEB54D4";

function loadNewsForApp(appid, callback) {
    var xhr = new XMLHttpRequest()
    var url = "https://api.steampowered.com/ISteamNews/GetNewsForApp/v2/"
            + "?appid=" + appid
            + "&count=20"
    xhr.onreadystatechange = function() {
        if (xhr.readyState === XMLHttpRequest.DONE) {
            if (xhr.status === 200) {
                var obj = JSON.parse(xhr.responseText)
                var items = obj.appnews.newsitems
                for (var i = 0; i < items.length; i++) {
                    callback({
                        "title": items[i].title,
                        "url": items[i].url,
                        "contents": items[i].contents,
                        "date": items[i].date,
                        "feedlabel": items[i].feedlabel,
                        "appid": items[i].appid
                    })
                }
            } else {
                console.warn("Error loading news: " + xhr.status)
            }
        }
    }
    xhr.open("GET", url)
    xhr.send()
}

function loadGameDetails(appid, callback, errorCallback) {
    var xhr = new XMLHttpRequest()
    var url = "https://store.steampowered.com/api/appdetails"
            + "?appids=" + appid
            + "&filter=basic"
    xhr.onreadystatechange = function() {
        if (xhr.readyState === XMLHttpRequest.DONE) {
            if (xhr.status === 200) {
                var obj = JSON.parse(xhr.responseText)
                var data = obj[appid]
                if (data.success) {
                    data = data.data
                    callback({
                        "appid": data.steam_appid,
                        "name": data.name,
                        "capsuleImageUrl": data.capsule_image,
                        "headerImageUrl": data.header_image
                    })
                } else {
                    errorCallback("Game with id " + appid + " not found")
                }
            } else {
                errorCallback("Error loading news: " + xhr.status)
            }
        }
    }
    xhr.open("GET", url)
    xhr.send()
}

function loadProfileDetails(steamid, callback, errorCallback) {
    var xhr = new XMLHttpRequest()
    var url = "https://api.steampowered.com/ISteamUser/GetPlayerSummaries/v2/"
            + "?steamids=" + steamid
    xhr.onreadystatechange = function() {
        if (xhr.readyState === XMLHttpRequest.DONE) {
            if (xhr.status === 200) {
                var response = JSON.parse(xhr.responseText).response
                if (response.players.length > 0) {
                    var playerdata = response.players[0];
                    callback({
                        "steamid": playerdata.steamid,
                        "name": playerdata.personaname,
                        "avatarUrl": playerdata.avatarfull
                    })
                } else {
                    errorCallback("No profile found with id " + steamid)
                }
            } else {
                errorCallback("Error loading profile: " + xhr.status)
            }
        }
    }
    xhr.open("GET", url)
    xhr.setRequestHeader("x-webapi-key", STEAM_APIKEY)
    xhr.send()
}

function loadProfileRecentlyPlayed(steamid, callback, errorCallback) {
    var xhr = new XMLHttpRequest()
    var url = "https://api.steampowered.com/IPlayerService/GetRecentlyPlayedGames/v1/"
            + "?steamid=" + steamid
    xhr.onreadystatechange = function() {
        if (xhr.readyState === XMLHttpRequest.DONE) {
            if (xhr.status === 200) {
                var response = JSON.parse(xhr.responseText).response
                if (response.total_count > 0) {
                    var games = response.games;
                    callback(games.map(function(g){
                        return {
                            "appid": g.appid,
                            "name": g.name,
                            "img_icon_url": g.img_icon_url
                        }
                    }))
                } else {
                    callback([])
                }
            } else {
                errorCallback("Error loading recently played games: " + xhr.status)
            }
        }
    }
    xhr.open("GET", url)
    xhr.setRequestHeader("x-webapi-key", STEAM_APIKEY)
    xhr.send()
}
