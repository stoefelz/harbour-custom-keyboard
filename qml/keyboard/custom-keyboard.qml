

/*
 * Custom Keyboard
 *
 * Based on the Sailfish OS keyboard layouts.
 */
import QtQuick 2.0
import Nemo.Configuration 1.0
import ".."

KeyboardLayout {
    id: customLayout

    splitSupported: true

    ConfigurationGroup {
        id: keyboardConfig
        path: "/apps/harbour-custom-keyboard"
        property string layoutJson: "{}"
    }

    ConfigurationGroup {
        id: layoutSettings
        path: "/apps/harbour-custom-keyboard/layout"
        property bool extraRowEnabled: false
        property real heightScale: 1.0
        property real bottomOffset: 0
        property bool swipeSpaceEnabled: false
        property bool pressBackSpaceEnabled: false
    }

    ConfigurationGroup {
        id: languageConfig
        path: "/apps/harbour-custom-keyboard/language"
        property string languageCode: "EN"
    }


    languageCode: languageConfig.languageCode
    property string configJson: keyboardConfig.layoutJson

    property var layoutData: {
        try {
            return JSON.parse(configJson)
        } catch (e) {
            console.log("CUSTOM JSON parse error:", e)

            return ({})
        }
    }

    property var fourthRowKeys: ["z", "x", "c", "v", "b", "n", "m", "fourthRowextra1", "fourthRowextra2"]

    function keyValue(key, field, fallback) {
        if (layoutData && layoutData[key]
                && layoutData[key][field] !== undefined) {
            return layoutData[key][field]
        }

        return fallback
    }

    function keyActive(key, fallback) {
        if (layoutData && layoutData[key]
                && layoutData[key]["active"] !== undefined) {
            return layoutData[key]["active"]
        }

        return fallback
    }

    function defaultActive(key) {
        return key !== "secondRowextra1" && key !== "secondRowextra2" && key
                !== "thirdRowextra1" && key !== "thirdRowextra2" && key
                !== "fourthRowextra1" && key !== "fourthRowextra2" && key !== "punctExtra"
    }

    function activeCount(keys) {
        var count = 0

        for (var i = 0; i < keys.length; ++i) {
            if (keyActive(keys[i], defaultActive(keys[i]))) {
                ++count
            }
        }

        return count
    }

    readonly property int fourthRowActiveCount: activeCount(fourthRowKeys)

    readonly property int fourthRowSplitIndex: Math.max(
                                              1, Math.floor(
                                                  (fourthRowActiveCount + 3) / 2))


    /*
     * Additional configurable row
     *
     * Default:
     * 1 2 3 4 5 6 7 8 9 0
     */
    KeyboardRow {
        visible: layoutSettings.extraRowEnabled

        followRowHeight: false

        height: visible ? customLayout.keyHeight * layoutSettings.heightScale : 0

        splitIndex: 5

        CharacterKey {
            active: customLayout.keyActive("firstRowkey1", true)

            caption: customLayout.keyValue("firstRowkey1", "caption", "1")
            captionShifted: customLayout.keyValue("firstRowkey1",
                                                  "captionShifted", "!")
            symView: customLayout.keyValue("firstRowkey1", "symView", "1")
            symView2: customLayout.keyValue("firstRowkey1", "symView2", "¹")
            accents: customLayout.keyValue("firstRowkey1", "accents", "")
            accentsShifted: customLayout.keyValue("firstRowkey1",
                                                  "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("firstRowkey2", true)

            caption: customLayout.keyValue("firstRowkey2", "caption", "2")
            captionShifted: customLayout.keyValue("firstRowkey2",
                                                  "captionShifted", "\"")
            symView: customLayout.keyValue("firstRowkey2", "symView", "2")
            symView2: customLayout.keyValue("firstRowkey2", "symView2", "²")
            accents: customLayout.keyValue("firstRowkey2", "accents", "")
            accentsShifted: customLayout.keyValue("firstRowkey2",
                                                  "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("firstRowkey3", true)

            caption: customLayout.keyValue("firstRowkey3", "caption", "3")
            captionShifted: customLayout.keyValue("firstRowkey3",
                                                  "captionShifted", "§")
            symView: customLayout.keyValue("firstRowkey3", "symView", "3")
            symView2: customLayout.keyValue("firstRowkey3", "symView2", "³")
            accents: customLayout.keyValue("firstRowkey3", "accents", "")
            accentsShifted: customLayout.keyValue("firstRowkey3",
                                                  "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("firstRowkey4", true)

            caption: customLayout.keyValue("firstRowkey4", "caption", "4")
            captionShifted: customLayout.keyValue("firstRowkey4",
                                                  "captionShifted", "$")
            symView: customLayout.keyValue("firstRowkey4", "symView", "4")
            symView2: customLayout.keyValue("firstRowkey4", "symView2", "€")
            accents: customLayout.keyValue("firstRowkey4", "accents", "")
            accentsShifted: customLayout.keyValue("firstRowkey4",
                                                  "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("firstRowkey5", true)

            caption: customLayout.keyValue("firstRowkey5", "caption", "5")
            captionShifted: customLayout.keyValue("firstRowkey5",
                                                  "captionShifted", "%")
            symView: customLayout.keyValue("firstRowkey5", "symView", "5")
            symView2: customLayout.keyValue("firstRowkey5", "symView2", "‰")
            accents: customLayout.keyValue("firstRowkey5", "accents", "")
            accentsShifted: customLayout.keyValue("firstRowkey5",
                                                  "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("firstRowkey6", true)

            caption: customLayout.keyValue("firstRowkey6", "caption", "6")
            captionShifted: customLayout.keyValue("firstRowkey6",
                                                  "captionShifted", "&")
            symView: customLayout.keyValue("firstRowkey6", "symView", "6")
            symView2: customLayout.keyValue("firstRowkey6", "symView2", "¥")
            accents: customLayout.keyValue("firstRowkey6", "accents", "")
            accentsShifted: customLayout.keyValue("firstRowkey6",
                                                  "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("firstRowkey7", true)

            caption: customLayout.keyValue("firstRowkey7", "caption", "7")
            captionShifted: customLayout.keyValue("firstRowkey7",
                                                  "captionShifted", "/")
            symView: customLayout.keyValue("firstRowkey7", "symView", "7")
            symView2: customLayout.keyValue("firstRowkey7", "symView2", "{")
            accents: customLayout.keyValue("firstRowkey7", "accents", "")
            accentsShifted: customLayout.keyValue("firstRowkey7",
                                                  "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("firstRowkey8", true)

            caption: customLayout.keyValue("firstRowkey8", "caption", "8")
            captionShifted: customLayout.keyValue("firstRowkey8",
                                                  "captionShifted", "(")
            symView: customLayout.keyValue("firstRowkey8", "symView", "8")
            symView2: customLayout.keyValue("firstRowkey8", "symView2", "[")
            accents: customLayout.keyValue("firstRowkey8", "accents", "")
            accentsShifted: customLayout.keyValue("firstRowkey8",
                                                  "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("firstRowkey9", true)

            caption: customLayout.keyValue("firstRowkey9", "caption", "9")
            captionShifted: customLayout.keyValue("firstRowkey9",
                                                  "captionShifted", ")")
            symView: customLayout.keyValue("firstRowkey9", "symView", "9")
            symView2: customLayout.keyValue("firstRowkey9", "symView2", "]")
            accents: customLayout.keyValue("firstRowkey9", "accents", "")
            accentsShifted: customLayout.keyValue("firstRowkey9",
                                                  "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("firstRowkey10", true)

            caption: customLayout.keyValue("firstRowkey10", "caption", "0")
            captionShifted: customLayout.keyValue("firstRowkey10",
                                                  "captionShifted", "=")
            symView: customLayout.keyValue("firstRowkey10", "symView", "0")
            symView2: customLayout.keyValue("firstRowkey10", "symView2", "}")
            accents: customLayout.keyValue("firstRowkey10", "accents", "")
            accentsShifted: customLayout.keyValue("firstRowkey10",
                                                  "accentsShifted", "")
        }
    }


    /*
     * Row 1
     */
    KeyboardRow {
        followRowHeight: false

        height: customLayout.keyHeight * layoutSettings.heightScale

        CharacterKey {
            active: customLayout.keyActive("q", true)
            caption: customLayout.keyValue("q", "caption", "q")
            captionShifted: customLayout.keyValue("q", "captionShifted", "Q")
            symView: customLayout.keyValue("q", "symView", "1")
            symView2: customLayout.keyValue("q", "symView2", "€")
            accents: customLayout.keyValue("q", "accents", "")
            accentsShifted: customLayout.keyValue("q", "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("w", true)
            caption: customLayout.keyValue("w", "caption", "w")
            captionShifted: customLayout.keyValue("w", "captionShifted", "W")
            symView: customLayout.keyValue("w", "symView", "2")
            symView2: customLayout.keyValue("w", "symView2", "£")
            accents: customLayout.keyValue("w", "accents", "")
            accentsShifted: customLayout.keyValue("w", "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("e", true)
            caption: customLayout.keyValue("e", "caption", "e")
            captionShifted: customLayout.keyValue("e", "captionShifted", "E")
            symView: customLayout.keyValue("e", "symView", "3")
            symView2: customLayout.keyValue("e", "symView2", "$")
            accents: customLayout.keyValue("e", "accents", "èeéêë€")
            accentsShifted: customLayout.keyValue("e",
                                                  "accentsShifted", "ÈEÉÊË€")
        }

        CharacterKey {
            active: customLayout.keyActive("r", true)
            caption: customLayout.keyValue("r", "caption", "r")
            captionShifted: customLayout.keyValue("r", "captionShifted", "R")
            symView: customLayout.keyValue("r", "symView", "4")
            symView2: customLayout.keyValue("r", "symView2", "¥")
            accents: customLayout.keyValue("r", "accents", "")
            accentsShifted: customLayout.keyValue("r", "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("t", true)
            caption: customLayout.keyValue("t", "caption", "t")
            captionShifted: customLayout.keyValue("t", "captionShifted", "T")
            symView: customLayout.keyValue("t", "symView", "5")
            symView2: customLayout.keyValue("t", "symView2", "₹")
            accents: customLayout.keyValue("t", "accents", "tþ")
            accentsShifted: customLayout.keyValue("t", "accentsShifted", "TÞ")
        }

        CharacterKey {
            active: customLayout.keyActive("y", true)
            caption: customLayout.keyValue("y", "caption", "y")
            captionShifted: customLayout.keyValue("y", "captionShifted", "Y")
            symView: customLayout.keyValue("y", "symView", "6")
            symView2: customLayout.keyValue("y", "symView2", "%")
            accents: customLayout.keyValue("y", "accents", "ýy¥")
            accentsShifted: customLayout.keyValue("y", "accentsShifted", "ÝY¥")
        }

        CharacterKey {
            active: customLayout.keyActive("u", true)
            caption: customLayout.keyValue("u", "caption", "u")
            captionShifted: customLayout.keyValue("u", "captionShifted", "U")
            symView: customLayout.keyValue("u", "symView", "7")
            symView2: customLayout.keyValue("u", "symView2", "<")
            accents: customLayout.keyValue("u", "accents", "űûùuúü")
            accentsShifted: customLayout.keyValue("u",
                                                  "accentsShifted", "ŰÛÙUÚÜ")
        }

        CharacterKey {
            active: customLayout.keyActive("i", true)
            caption: customLayout.keyValue("i", "caption", "i")
            captionShifted: customLayout.keyValue("i", "captionShifted", "I")
            symView: customLayout.keyValue("i", "symView", "8")
            symView2: customLayout.keyValue("i", "symView2", ">")
            accents: customLayout.keyValue("i", "accents", "îïìií")
            accentsShifted: customLayout.keyValue("i",
                                                  "accentsShifted", "ÎÏÌIÍ")
        }

        CharacterKey {
            active: customLayout.keyActive("o", true)
            caption: customLayout.keyValue("o", "caption", "o")
            captionShifted: customLayout.keyValue("o", "captionShifted", "O")
            symView: customLayout.keyValue("o", "symView", "9")
            symView2: customLayout.keyValue("o", "symView2", "[")
            accents: customLayout.keyValue("o", "accents", "őøöôòoó")
            accentsShifted: customLayout.keyValue("o", "accentsShifted",
                                                  "ŐØÖÔÒOÓ")
        }

        CharacterKey {
            active: customLayout.keyActive("p", true)
            caption: customLayout.keyValue("p", "caption", "p")
            captionShifted: customLayout.keyValue("p", "captionShifted", "P")
            symView: customLayout.keyValue("p", "symView", "0")
            symView2: customLayout.keyValue("p", "symView2", "]")
            accents: customLayout.keyValue("p", "accents", "")
            accentsShifted: customLayout.keyValue("p", "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("secondRowextra1", false)
            caption: customLayout.keyValue("secondRowextra1", "caption", "")
            captionShifted: customLayout.keyValue("secondRowextra1",
                                                  "captionShifted", "")
            symView: customLayout.keyValue("secondRowextra1", "symView", "")
            symView2: customLayout.keyValue("secondRowextra1", "symView2", "")
            accents: customLayout.keyValue("secondRowextra1", "accents", "")
            accentsShifted: customLayout.keyValue("secondRowextra1",
                                                  "accentsShifted", "")
        }

        FittedCharacterKey {
            active: customLayout.keyActive("secondRowextra2", false)
            caption: customLayout.keyValue("secondRowextra2", "caption", "")
            captionShifted: customLayout.keyValue("secondRowextra2",
                                                  "captionShifted", "")
            symView: customLayout.keyValue("secondRowextra2", "symView", "")
            symView2: customLayout.keyValue("secondRowextra2", "symView2", "")
            accents: customLayout.keyValue("secondRowextra2", "accents", "")
            accentsShifted: customLayout.keyValue("secondRowextra2",
                                                  "accentsShifted", "")
        }
    }


    /*
     * Row 2
     */
    KeyboardRow {
        splitIndex: 5

        followRowHeight: false

        height: customLayout.keyHeight * layoutSettings.heightScale

        CharacterKey {
            active: customLayout.keyActive("a", true)
            caption: customLayout.keyValue("a", "caption", "a")
            captionShifted: customLayout.keyValue("a", "captionShifted", "A")
            symView: customLayout.keyValue("a", "symView", "*")
            symView2: customLayout.keyValue("a", "symView2", "`")
            accents: customLayout.keyValue("a", "accents", "aäàâáãå")
            accentsShifted: customLayout.keyValue("a", "accentsShifted",
                                                  "AÄÀÂÁÃÅ")
        }

        CharacterKey {
            active: customLayout.keyActive("s", true)
            caption: customLayout.keyValue("s", "caption", "s")
            captionShifted: customLayout.keyValue("s", "captionShifted", "S")
            symView: customLayout.keyValue("s", "symView", "#")
            symView2: customLayout.keyValue("s", "symView2", "^")
            accents: customLayout.keyValue("s", "accents", "sß$")
            accentsShifted: customLayout.keyValue("s", "accentsShifted", "Sẞ$")
        }

        CharacterKey {
            active: customLayout.keyActive("d", true)
            caption: customLayout.keyValue("d", "caption", "d")
            captionShifted: customLayout.keyValue("d", "captionShifted", "D")
            symView: customLayout.keyValue("d", "symView", "+")
            symView2: customLayout.keyValue("d", "symView2", "|")
            accents: customLayout.keyValue("d", "accents", "dð")
            accentsShifted: customLayout.keyValue("d", "accentsShifted", "DÐ")
        }

        CharacterKey {
            active: customLayout.keyActive("f", true)
            caption: customLayout.keyValue("f", "caption", "f")
            captionShifted: customLayout.keyValue("f", "captionShifted", "F")
            symView: customLayout.keyValue("f", "symView", "-")
            symView2: customLayout.keyValue("f", "symView2", "_")
            accents: customLayout.keyValue("f", "accents", "")
            accentsShifted: customLayout.keyValue("f", "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("g", true)
            caption: customLayout.keyValue("g", "caption", "g")
            captionShifted: customLayout.keyValue("g", "captionShifted", "G")
            symView: customLayout.keyValue("g", "symView", "=")
            symView2: customLayout.keyValue("g", "symView2", "§")
            accents: customLayout.keyValue("g", "accents", "")
            accentsShifted: customLayout.keyValue("g", "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("h", true)
            caption: customLayout.keyValue("h", "caption", "h")
            captionShifted: customLayout.keyValue("h", "captionShifted", "H")
            symView: customLayout.keyValue("h", "symView", "(")
            symView2: customLayout.keyValue("h", "symView2", "{")
            accents: customLayout.keyValue("h", "accents", "")
            accentsShifted: customLayout.keyValue("h", "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("j", true)
            caption: customLayout.keyValue("j", "caption", "j")
            captionShifted: customLayout.keyValue("j", "captionShifted", "J")
            symView: customLayout.keyValue("j", "symView", ")")
            symView2: customLayout.keyValue("j", "symView2", "}")
            accents: customLayout.keyValue("j", "accents", "")
            accentsShifted: customLayout.keyValue("j", "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("k", true)
            caption: customLayout.keyValue("k", "caption", "k")
            captionShifted: customLayout.keyValue("k", "captionShifted", "K")
            symView: customLayout.keyValue("k", "symView", "!")
            symView2: customLayout.keyValue("k", "symView2", "¡")
            accents: customLayout.keyValue("k", "accents", "")
            accentsShifted: customLayout.keyValue("k", "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("l", true)
            caption: customLayout.keyValue("l", "caption", "l")
            captionShifted: customLayout.keyValue("l", "captionShifted", "L")
            symView: customLayout.keyValue("l", "symView", "?")
            symView2: customLayout.keyValue("l", "symView2", "¿")
            accents: customLayout.keyValue("l", "accents", "")
            accentsShifted: customLayout.keyValue("l", "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("thirdRowextra1", false)
            caption: customLayout.keyValue("thirdRowextra1", "caption", "")
            captionShifted: customLayout.keyValue("thirdRowextra1",
                                                  "captionShifted", "")
            symView: customLayout.keyValue("thirdRowextra1", "symView", "")
            symView2: customLayout.keyValue("thirdRowextra1", "symView2", "")
            accents: customLayout.keyValue("thirdRowextra1", "accents", "")
            accentsShifted: customLayout.keyValue("thirdRowextra1",
                                                  "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("thirdRowextra2", false)
            caption: customLayout.keyValue("thirdRowextra2", "caption", "")
            captionShifted: customLayout.keyValue("thirdRowextra2",
                                                  "captionShifted", "")
            symView: customLayout.keyValue("thirdRowextra2", "symView", "")
            symView2: customLayout.keyValue("thirdRowextra2", "symView2", "")
            accents: customLayout.keyValue("thirdRowextra2", "accents", "")
            accentsShifted: customLayout.keyValue("thirdRowextra2",
                                                  "accentsShifted", "")
        }
    }


    /*
     * Row 3
     */
    KeyboardRow {
        splitIndex: customLayout.fourthRowSplitIndex

        followRowHeight: false

        height: customLayout.keyHeight * layoutSettings.heightScale

        ShiftKey {
            implicitWidth: customLayout.fourthRowActiveCount > 7 ? shiftKeyWidthNarrow : shiftKeyWidth
        }

        CharacterKey {
            active: customLayout.keyActive("z", true)
            caption: customLayout.keyValue("z", "caption", "z")
            captionShifted: customLayout.keyValue("z", "captionShifted", "Z")
            symView: customLayout.keyValue("z", "symView", "@")
            symView2: customLayout.keyValue("z", "symView2", "«")
            accents: customLayout.keyValue("z", "accents", "")
            accentsShifted: customLayout.keyValue("z", "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("x", true)
            caption: customLayout.keyValue("x", "caption", "x")
            captionShifted: customLayout.keyValue("x", "captionShifted", "X")
            symView: customLayout.keyValue("x", "symView", "&")
            symView2: customLayout.keyValue("x", "symView2", "»")
            accents: customLayout.keyValue("x", "accents", "")
            accentsShifted: customLayout.keyValue("x", "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("c", true)
            caption: customLayout.keyValue("c", "caption", "c")
            captionShifted: customLayout.keyValue("c", "captionShifted", "C")
            symView: customLayout.keyValue("c", "symView", "/")
            symView2: customLayout.keyValue("c", "symView2", "\"")
            accents: customLayout.keyValue("c", "accents", "cç")
            accentsShifted: customLayout.keyValue("c", "accentsShifted", "CÇ")
        }

        CharacterKey {
            active: customLayout.keyActive("v", true)
            caption: customLayout.keyValue("v", "caption", "v")
            captionShifted: customLayout.keyValue("v", "captionShifted", "V")
            symView: customLayout.keyValue("v", "symView", "\\")
            symView2: customLayout.keyValue("v", "symView2", "“")
            accents: customLayout.keyValue("v", "accents", "")
            accentsShifted: customLayout.keyValue("v", "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("b", true)
            caption: customLayout.keyValue("b", "caption", "b")
            captionShifted: customLayout.keyValue("b", "captionShifted", "B")
            symView: customLayout.keyValue("b", "symView", "'")
            symView2: customLayout.keyValue("b", "symView2", "”")
            accents: customLayout.keyValue("b", "accents", "")
            accentsShifted: customLayout.keyValue("b", "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("n", true)
            caption: customLayout.keyValue("n", "caption", "n")
            captionShifted: customLayout.keyValue("n", "captionShifted", "N")
            symView: customLayout.keyValue("n", "symView", ";")
            symView2: customLayout.keyValue("n", "symView2", "„")
            accents: customLayout.keyValue("n", "accents", "nñ")
            accentsShifted: customLayout.keyValue("n", "accentsShifted", "NÑ")
        }

        CharacterKey {
            active: customLayout.keyActive("m", true)
            caption: customLayout.keyValue("m", "caption", "m")
            captionShifted: customLayout.keyValue("m", "captionShifted", "M")
            symView: customLayout.keyValue("m", "symView", ":")
            symView2: customLayout.keyValue("m", "symView2", "~")
            accents: customLayout.keyValue("m", "accents", "")
            accentsShifted: customLayout.keyValue("m", "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("fourthRowextra1", false)
            caption: customLayout.keyValue("fourthRowextra1", "caption", "")
            captionShifted: customLayout.keyValue("fourthRowextra1",
                                                  "captionShifted", "")
            symView: customLayout.keyValue("fourthRowextra1", "symView", "")
            symView2: customLayout.keyValue("fourthRowextra1", "symView2", "")
            accents: customLayout.keyValue("fourthRowextra1", "accents", "")
            accentsShifted: customLayout.keyValue("fourthRowextra1",
                                                  "accentsShifted", "")
        }

        CharacterKey {
            active: customLayout.keyActive("fourthRowextra2", false)
            caption: customLayout.keyValue("fourthRowextra2", "caption", "")
            captionShifted: customLayout.keyValue("fourthRowextra2",
                                                  "captionShifted", "")
            symView: customLayout.keyValue("fourthRowextra2", "symView", "")
            symView2: customLayout.keyValue("fourthRowextra2", "symView2", "")
            accents: customLayout.keyValue("fourthRowextra2", "accents", "")
            accentsShifted: customLayout.keyValue("fourthRowextra2",
                                                  "accentsShifted", "")
        }

        Loader {
            id: backspaceLoader

            property real keyWidth: customLayout.fourthRowActiveCount > 7
                                    ? shiftKeyWidthNarrow
                                    : shiftKeyWidth

            width: keyWidth

            sourceComponent: layoutSettings.pressBackSpaceEnabled
                             ? customBackspaceComponent
                             : normalBackspaceComponent
        }

        Component {
            id: normalBackspaceComponent

            BackspaceKey {
                implicitWidth: backspaceLoader.keyWidth
            }
        }

        Component {
            id: customBackspaceComponent

            FastBackspaceKey {
                implicitWidth: backspaceLoader.keyWidth
            }
        }
    }


    /*
     * Bottom row
     */
    KeyboardRow {
        splitIndex: 4

        followRowHeight: false

        height: customLayout.keyHeight * layoutSettings.heightScale

        SymbolKey {
            symbolCaption: "ABC"
            implicitWidth: symbolKeyWidthNarrow
        }

        CharacterKey {
            active: customLayout.keyActive("punctExtra", false)

            caption: customLayout.keyValue("punctExtra", "caption", "-")

            captionShifted: customLayout.keyValue("punctExtra",
                                                  "captionShifted", "-")

            symView: customLayout.keyValue("punctExtra", "symView", "-")

            symView2: customLayout.keyValue("punctExtra", "symView2", "-")

            accents: customLayout.keyValue("punctExtra", "accents", "")

            accentsShifted: customLayout.keyValue("punctExtra",
                                                  "accentsShifted", "")

            implicitWidth: punctuationKeyWidth

            fixedWidth: !splitActive
        }

        ContextAwareCommaKey {
            active: customLayout.keyActive("comma", true)

            caption: customLayout.keyValue("comma", "caption", ",")

            captionShifted: customLayout.keyValue("comma",
                                                  "captionShifted", ",")

            symView: customLayout.keyValue("comma", "symView", ",")

            symView2: customLayout.keyValue("comma", "symView2", ",")

            accents: customLayout.keyValue("comma", "accents", "")

            accentsShifted: customLayout.keyValue("comma", "accentsShifted", "")

            implicitWidth: punctuationKeyWidth
        }

        Loader {
            id: spaceLoader

            property bool expandingKey: true

            sourceComponent: layoutSettings.swipeSpaceEnabled
                             ? cursorSpaceComponent
                             : normalSpaceComponent

            onLoaded: {
                if (item) {
                    item.width = Qt.binding(function() {
                        return spaceLoader.width
                    })

                    item.height = Qt.binding(function() {
                        return spaceLoader.height
                    })
                }
            }
        }

        Component {
            id: normalSpaceComponent

            SpacebarKey {}
        }

        Component {
            id: cursorSpaceComponent

            CursorSpacebarKey {}
        }

        Loader {
            id: splitSpaceLoader

            active: splitActive
            property bool expandingKey: true

            sourceComponent: layoutSettings.swipeSpaceEnabled
                             ? cursorSplitSpaceComponent
                             : normalSplitSpaceComponent

            onLoaded: {
                if (item) {
                    item.width = Qt.binding(function() {
                        return splitSpaceLoader.width
                    })

                    item.height = Qt.binding(function() {
                        return splitSpaceLoader.height
                    })
                }
            }
        }
        Component {
            id: normalSplitSpaceComponent

            SpacebarKey {
                languageLabel: ""
            }
        }

        Component {
            id: cursorSplitSpaceComponent

            CursorSpacebarKey {
                languageLabel: ""
            }
        }

        PeriodKey {
            active: customLayout.keyActive("period", true)

            caption: customLayout.keyValue("period", "caption", ".")

            captionShifted: customLayout.keyValue("period",
                                                  "captionShifted", ".")

            symView: customLayout.keyValue("period", "symView", ".")

            symView2: customLayout.keyValue("period", "symView2", ".")

            accents: customLayout.keyValue("period", "accents", "")

            accentsShifted: customLayout.keyValue("period",
                                                  "accentsShifted", "")

            implicitWidth: punctuationKeyWidth
        }

        EnterKey {}
    }

    KeyboardRow {
        followRowHeight: false
        height: customLayout.keyHeight * layoutSettings.bottomOffset
    }


}
