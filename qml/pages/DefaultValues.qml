import QtQuick 2.0

Item {
    /*
     * XT9 languages
     */

    property var languages: [
        { "name": "English", "code": "EN" },
        { "name": "Dansk", "code": "DA" },
        { "name": "Deutsch", "code": "DE" },
        { "name": "Español", "code": "ES" },
        { "name": "Suomi", "code": "FI" },
        { "name": "Français", "code": "FR" },
        { "name": "Italiano", "code": "IT" },
        { "name": "Nederlands", "code": "NL" },
        { "name": "Norsk", "code": "NO" },
        { "name": "Polski", "code": "PL" },
        { "name": "Português", "code": "PT" },
        { "name": "Svenska", "code": "SV" },
        { "name": "Türkçe", "code": "TR" },
        { "name": "Русский", "code": "RU" }
    ]


    property var firstRowKeys: [
        "firstRowkey1",
        "firstRowkey2",
        "firstRowkey3",
        "firstRowkey4",
        "firstRowkey5",
        "firstRowkey6",
        "firstRowkey7",
        "firstRowkey8",
        "firstRowkey9",
        "firstRowkey10"
    ]


    property var secondRowKeys: [
        "q", "w", "e", "r", "t", "y",
        "u", "i", "o", "p",
        "secondRowextra1", "secondRowextra2"
    ]


    property var thirdRowKeys: [
        "a", "s", "d", "f", "g",
        "h", "j", "k", "l",
        "thirdRowextra1", "thirdRowextra2"
    ]


    property var fourthRowKeys: [
        "z", "x", "c", "v", "b",
        "n", "m",
        "fourthRowextra1", "fourthRowextra2"
    ]

    /*
     * English defaults
     */

    property var defaultKeys: ({
       "firstRowkey1": { "active": true, "caption": "1", "captionShifted": "!", "symView": "1", "symView2": "¹", "accents": "", "accentsShifted": "" },
       "firstRowkey2": { "active": true, "caption": "2", "captionShifted": "\"", "symView": "2", "symView2": "²", "accents": "", "accentsShifted": "" },
       "firstRowkey3": { "active": true, "caption": "3", "captionShifted": "§", "symView": "3", "symView2": "³", "accents": "", "accentsShifted": "" },
       "firstRowkey4": { "active": true, "caption": "4", "captionShifted": "$", "symView": "4", "symView2": "€", "accents": "", "accentsShifted": "" },
       "firstRowkey5": { "active": true, "caption": "5", "captionShifted": "%", "symView": "5", "symView2": "‰", "accents": "", "accentsShifted": "" },
       "firstRowkey6": { "active": true, "caption": "6", "captionShifted": "&", "symView": "6", "symView2": "¥", "accents": "", "accentsShifted": "" },
       "firstRowkey7": { "active": true, "caption": "7", "captionShifted": "/", "symView": "7", "symView2": "{", "accents": "", "accentsShifted": "" },
       "firstRowkey8": { "active": true, "caption": "8", "captionShifted": "(", "symView": "8", "symView2": "[", "accents": "", "accentsShifted": "" },
       "firstRowkey9": { "active": true, "caption": "9", "captionShifted": ")", "symView": "9", "symView2": "]", "accents": "", "accentsShifted": "" },
       "firstRowkey10": { "active": true, "caption": "0", "captionShifted": "=", "symView": "0", "symView2": "}", "accents": "", "accentsShifted": "" },


        "q": { "active": true, "caption": "q", "captionShifted": "Q", "symView": "1", "symView2": "€", "accents": "", "accentsShifted": "" },
        "w": { "active": true, "caption": "w", "captionShifted": "W", "symView": "2", "symView2": "£", "accents": "", "accentsShifted": "" },
        "e": { "active": true, "caption": "e", "captionShifted": "E", "symView": "3", "symView2": "$", "accents": "èeéêë€", "accentsShifted": "ÈEÉÊË€" },
        "r": { "active": true, "caption": "r", "captionShifted": "R", "symView": "4", "symView2": "¥", "accents": "", "accentsShifted": "" },
        "t": { "active": true, "caption": "t", "captionShifted": "T", "symView": "5", "symView2": "₹", "accents": "tþ", "accentsShifted": "TÞ" },
        "y": { "active": true, "caption": "y", "captionShifted": "Y", "symView": "6", "symView2": "%", "accents": "ýy¥", "accentsShifted": "ÝY¥" },
        "u": { "active": true, "caption": "u", "captionShifted": "U", "symView": "7", "symView2": "<", "accents": "űûùuúü", "accentsShifted": "ŰÛÙUÚÜ" },
        "i": { "active": true, "caption": "i", "captionShifted": "I", "symView": "8", "symView2": ">", "accents": "îïìií", "accentsShifted": "ÎÏÌIÍ" },
        "o": { "active": true, "caption": "o", "captionShifted": "O", "symView": "9", "symView2": "[", "accents": "őøöôòoó", "accentsShifted": "ŐØÖÔÒOÓ" },
        "p": { "active": true, "caption": "p", "captionShifted": "P", "symView": "0", "symView2": "]", "accents": "", "accentsShifted": "" },
        "secondRowextra1": { "active": false, "caption": "", "captionShifted": "", "symView": "", "symView2": "", "accents": "", "accentsShifted": "" },
        "secondRowextra2": { "active": false, "caption": "", "captionShifted": "", "symView": "", "symView2": "", "accents": "", "accentsShifted": "" },

        "a": { "active": true, "caption": "a", "captionShifted": "A", "symView": "*", "symView2": "`", "accents": "aäàâáãå", "accentsShifted": "AÄÀÂÁÃÅ" },
        "s": { "active": true, "caption": "s", "captionShifted": "S", "symView": "#", "symView2": "^", "accents": "sß$", "accentsShifted": "Sẞ$" },
        "d": { "active": true, "caption": "d", "captionShifted": "D", "symView": "+", "symView2": "|", "accents": "dð", "accentsShifted": "DÐ" },
        "f": { "active": true, "caption": "f", "captionShifted": "F", "symView": "-", "symView2": "_", "accents": "", "accentsShifted": "" },
        "g": { "active": true, "caption": "g", "captionShifted": "G", "symView": "=", "symView2": "§", "accents": "", "accentsShifted": "" },
        "h": { "active": true, "caption": "h", "captionShifted": "H", "symView": "(", "symView2": "{", "accents": "", "accentsShifted": "" },
        "j": { "active": true, "caption": "j", "captionShifted": "J", "symView": ")", "symView2": "}", "accents": "", "accentsShifted": "" },
        "k": { "active": true, "caption": "k", "captionShifted": "K", "symView": "!", "symView2": "¡", "accents": "", "accentsShifted": "" },
        "l": { "active": true, "caption": "l", "captionShifted": "L", "symView": "?", "symView2": "¿", "accents": "", "accentsShifted": "" },
        "thirdRowextra1": { "active": false, "caption": "", "captionShifted": "", "symView": "", "symView2": "", "accents": "", "accentsShifted": "" },
        "thirdRowextra2": { "active": false, "caption": "", "captionShifted": "", "symView": "", "symView2": "", "accents": "", "accentsShifted": "" },

        "z": { "active": true, "caption": "z", "captionShifted": "Z", "symView": "@", "symView2": "«", "accents": "", "accentsShifted": "" },
        "x": { "active": true, "caption": "x", "captionShifted": "X", "symView": "&", "symView2": "»", "accents": "", "accentsShifted": "" },
        "c": { "active": true, "caption": "c", "captionShifted": "C", "symView": "/", "symView2": "\"", "accents": "cç", "accentsShifted": "CÇ" },
        "v": { "active": true, "caption": "v", "captionShifted": "V", "symView": "\\", "symView2": "“", "accents": "", "accentsShifted": "" },
        "b": { "active": true, "caption": "b", "captionShifted": "B", "symView": "'", "symView2": "”", "accents": "", "accentsShifted": "" },
        "n": { "active": true, "caption": "n", "captionShifted": "N", "symView": ";", "symView2": "„", "accents": "nñ", "accentsShifted": "NÑ" },
        "m": { "active": true, "caption": "m", "captionShifted": "M", "symView": ":", "symView2": "~", "accents": "", "accentsShifted": "" },
        "fourthRowextra1": { "active": false, "caption": "", "captionShifted": "", "symView": "", "symView2": "", "accents": "", "accentsShifted": "" },
        "fourthRowextra2": { "active": false, "caption": "", "captionShifted": "", "symView": "", "symView2": "", "accents": "", "accentsShifted": "" },

        "punctExtra": { "active": false, "caption": "-", "captionShifted": "-", "symView": "-", "symView2": "-", "accents": "", "accentsShifted": "" },
        "comma": { "active": true, "caption": ",", "captionShifted": ",", "symView": ",", "symView2": ",", "accents": "", "accentsShifted": "" },
        "period": { "active": true, "caption": ".", "captionShifted": ".", "symView": ".", "symView2": ".", "accents": "", "accentsShifted": "" }
    })

}
