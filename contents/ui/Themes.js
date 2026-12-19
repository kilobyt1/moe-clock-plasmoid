.pragma library

var themes = [
    {
        "id": "3d-num",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "ai-1",
        "ext": "png",
        "hasColon": false
    },
    {
        "id": "asoul",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-ffsr",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-helltaker",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-huggboo",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-jaypee",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-koe",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-lewd",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-lisu",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-mjg",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-mof",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-nandroid",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-qualityhentais",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-r6gdrawfriends",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-rfck",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-smtg",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-snyde",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-the-collection",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-touhoulat",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-townofgravityfalls",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-twifanartsfw",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-ve",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-vivi",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-vp",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "booru-yuyuyui",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "bully",
        "ext": "png",
        "hasColon": false
    },
    {
        "id": "capoo-1",
        "ext": "png",
        "hasColon": false
    },
    {
        "id": "capoo-2",
        "ext": "png",
        "hasColon": false
    },
    {
        "id": "cat-girls-yay",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "e621",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "eva",
        "ext": "png",
        "hasColon": false
    },
    {
        "id": "food",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "gelbooru",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "gelbooru-h",
        "ext": "png",
        "hasColon": false
    },
    {
        "id": "green",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "kasuterura-1",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "kasuterura-2",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "kasuterura-3",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "kasuterura-4",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "kyun",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "love-and-deepspace",
        "ext": "png",
        "hasColon": false
    },
    {
        "id": "miku",
        "ext": "png",
        "hasColon": false
    },
    {
        "id": "minecraft",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "moebooru",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "moebooru-h",
        "ext": "png",
        "hasColon": false
    },
    {
        "id": "morden-num",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "nixietube-1",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "nixietube-2",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "normal-1",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "normal-2",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "original-new",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "original-old",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "rule34",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "shimeji",
        "ext": "png",
        "hasColon": false
    },
    {
        "id": "shimmie2",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "sketch-1",
        "ext": "png",
        "hasColon": false
    },
    {
        "id": "sketch-2",
        "ext": "png",
        "hasColon": false
    },
    {
        "id": "yousa-ling",
        "ext": "gif",
        "hasColon": false
    },
    {
        "id": "yuki-catboy",
        "ext": "png",
        "hasColon": false
    }
];

function findTheme(id) {
    for (var i = 0; i < themes.length; i++) {
        if (themes[i].id === id) {
            return themes[i];
        }
    }
    return themes[0];
}

function getExt(id) {
    return findTheme(id).ext;
}

function hasColon(id) {
    return findTheme(id).hasColon;
}

function getIds() {
    var ids = [];
    for (var i = 0; i < themes.length; i++) {
        ids.push(themes[i].id);
    }
    return ids;
}
