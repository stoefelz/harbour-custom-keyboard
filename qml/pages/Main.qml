import QtQuick 2.0
import Sailfish.Silica 1.0
import Nemo.Configuration 1.0
import Nemo.DBus 2.0

Page {
    id: page

    ConfigurationGroup {
        id: keyboardConfig
        path: "/apps/harbour-custom-keyboard"

        property string layoutJson: "{}"
    }

    ConfigurationGroup {
        id: languageConfig
        path: "/apps/harbour-custom-keyboard/language"

        property string languageCode: "EN"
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
        id: savedConfigs
        path: "/apps/harbour-custom-keyboard/configs"

        property string configsJson: "{}"
        property string currentConfig: ""
    }

    DBusInterface {
        id: maliitService

        bus: DBus.SessionBus
        service: "org.freedesktop.systemd1"
        path: "/org/freedesktop/systemd1/unit/maliit_2dserver_2eservice"
        iface: "org.freedesktop.systemd1.Unit"
    }

    property string selectedKey: "q"
    property var layoutData: ({})
    property bool loading: true
    property bool editorUpdating: false
    property bool layoutSettingsUpdating: false
    property bool keyboardChanged: false
    property var configsModel: []

    DefaultValues {
        id: defaultValues
    }

    /*
     * Helpers
     */

    function languageIndex(code) {
        for (var i = 0; i < defaultValues.languages.length; ++i) {
            if (defaultValues.languages[i].code === code)
                return i
        }
        return 0
    }

    function loadConfig() {
        var data = JSON.parse(JSON.stringify(defaultValues.defaultKeys))

        try {
            var saved = JSON.parse(keyboardConfig.layoutJson)

            for (var key in saved) {
                if (!data[key])
                    continue
                for (var field in saved[key])
                    data[key][field] = saved[key][field]
            }
        } catch (e) {
            console.log("Custom keyboard configuration could not be parsed:", e)
        }

        layoutData = data
        loading = false
        updateEditor()
    }


    function value(key, field) {
        if (!layoutData || !layoutData[key])
            return ""

        return layoutData[key][field] !== undefined ? layoutData[key][field] : ""
    }

    function keyActive(key) {
        if (!layoutData || !layoutData[key])
            return true

        return layoutData[key].active !== undefined ? layoutData[key].active : true
    }

    function setValue(key, field, newValue) {
        if (loading || editorUpdating || !layoutData || !layoutData[key])
            return

        if (layoutData[key][field] === newValue)
            return

        var data = JSON.parse(JSON.stringify(layoutData))
        data[key][field] = newValue
        layoutData = data
        keyboardChanged = true

        if (!loading) {
            keyboardConfig.layoutJson = JSON.stringify(layoutData)
        }
    }


    function updateEditor() {
        if (!layoutData || !layoutData[selectedKey])
            return

        editorUpdating = true
        activeSwitch.checked = keyActive(selectedKey)
        shiftedField.text = value(selectedKey, "captionShifted")
        captionField.text = value(selectedKey, "caption")
        accentsShiftedField.text = value(selectedKey, "accentsShifted")
        accentsField.text = value(selectedKey, "accents")
        symField.text = value(selectedKey, "symView")
        sym2Field.text = value(selectedKey, "symView2")
        editorUpdating = false
    }

    function resetLayout() {
        loading = true
        layoutSettingsUpdating = true
        layoutData = JSON.parse(JSON.stringify(defaultValues.defaultKeys))
        keyboardConfig.layoutJson = "{}"
        languageConfig.languageCode = "EN"
        layoutSettings.extraRowEnabled = false
        additionalRow.checked =false
        layoutSettings.swipeSpaceEnabled = false
        swipeSpace.checked = false
        layoutSettings.pressBackSpaceEnabled = false
        holdBack.checked = false
        layoutSettings.heightScale = 1.0
        layoutSettings.bottomOffset = 0.0
        bottomOffsetSlider.value = 0.0
        savedConfigs.currentConfig = ""
        layoutSettingsUpdating = false
        loading = false
        keyboardChanged = true
        updateEditor()
    }

    function previewCaption(key) {
        if (!keyActive(key))
            return "+"

        var caption = value(key, "caption")
        return caption === "" ? "…" : caption
    }


    /*
     * Saved configs
     */
    function getConfigs() {
        try {
            var configs = JSON.parse(savedConfigs.configsJson)
            return configs ? configs : ({})
        } catch (e) {
            return ({})
        }
    }

    function configNames() {
        var configs = getConfigs()
        var names = []
        for (var name in configs)
            names.push(name)

        names.sort()
        return names
    }

    function saveCurrentConfig(name) {
        name = name.trim()
        if (!name)
            return

        var configs = getConfigs()
        configs[name] = {
            "layoutJson": JSON.stringify(layoutData),
            "languageCode": languageConfig.languageCode,
            "extraRowEnabled": layoutSettings.extraRowEnabled,
            "swipeSpaceEnabled": layoutSettings.swipeSpaceEnabled,
            "pressBackSpaceEnabled": layoutSettings.pressBackSpaceEnabled,
            "heightScale": layoutSettings.heightScale,
            "heightScale": layoutSettings.heightScale,
            "bottomOffset": layoutSettings.bottomOffset
        }
        savedConfigs.configsJson = JSON.stringify(configs)
        savedConfigs.currentConfig = name
        configsModel = configNames()
    }

    function loadConfigByName(name) {
        var configs = getConfigs()
        var config = configs[name]
        if (!config)
            return

        loading = true
        layoutSettingsUpdating = true

        try {
            layoutData = JSON.parse(config.layoutJson)
            keyboardConfig.layoutJson = config.layoutJson
        } catch (e) {
            loading = false
            layoutSettingsUpdating = false
            return
        }

        languageConfig.languageCode = config.languageCode || "EN"
        layoutSettings.extraRowEnabled = config.extraRowEnabled === true
        additionalRow.checked = config.extraRowEnabled === true
        layoutSettings.swipeSpaceEnabled =
                config.swipeSpaceEnabled !== undefined
                ? config.swipeSpaceEnabled
                : true

        layoutSettings.pressBackSpaceEnabled =
                config.pressBackSpaceEnabled !== undefined
                ? config.pressBackSpaceEnabled
                : true
        layoutSettings.heightScale = config.heightScale !== undefined ? config.heightScale : 1.0
        heightSlider.value = layoutSettings.heightScale
        layoutSettings.bottomOffset = config.bottomOffset !== undefined ? config.bottomOffset : 0.0
        bottomOffsetSlider.value = layoutSettings.bottomOffset
        savedConfigs.currentConfig = name
        layoutSettingsUpdating = false
        loading = false
        keyboardChanged = true
        updateEditor()
    }

    function deleteCurrentConfig() {
        var name = savedConfigs.currentConfig

        if (!name)
            return

        var configs = getConfigs()
        delete configs[name]
        savedConfigs.configsJson = JSON.stringify(configs)
        configsModel = configNames()

        if (configsModel.length > 0) {
            loadConfigByName(configsModel[0])
            configBox.currentIndex = 0
        } else {
            resetLayout()
            configBox.currentIndex = -1
        }
    }


    /*
     * Maliit reload
     */
    function restartKeyboard() {
        maliitService.call("Restart", ["replace"], function () {
            console.log("Keyboard restarted")
        }, function (error) {
            console.log("Keyboard restart failed:", error)
        })
    }


    SilicaFlickable {
        anchors.fill: parent
        contentHeight: contentColumn.height + Theme.paddingLarge

        VerticalScrollDecorator {}

        PullDownMenu {
            MenuItem {
                text: qsTr("Reset to English defaults")
                onClicked: page.resetLayout()
            }
            MenuItem {
                text: qsTr("Reload keyboard")
                onClicked: page.restartKeyboard()
            }
        }

        Column {
            id: contentColumn
            width: parent.width
            spacing: Theme.paddingMedium

            PageHeader {
                title: "Custom keyboard"
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * Theme.horizontalPageMargin
                text: qsTr("To display changes correctly, the keyboard must be restarted. You can restart it from the Pulldown Menu.")
                color: Theme.secondaryColor
                wrapMode: Text.Wrap
            }




            SectionHeader {
                id: keyboardHeader
                text: qsTr("Keyboard")
            }

            TextSwitch {
                id: additionalRow
                text: qsTr("Additional row")
                description: qsTr("Add an extra configurable row above the keyboard.")
                checked: layoutSettings.extraRowEnabled

                onCheckedChanged: {
                    if (layoutSettingsUpdating)
                        return
                    if (layoutSettings.extraRowEnabled !== checked) {
                        layoutSettings.extraRowEnabled = checked
                        keyboardChanged = true
                    }
                }
            }

            TextSwitch {
                id: swipeSpace
                text: qsTr("Swipe space")
                description: qsTr("Hold and swipe the spacebar to move the cursor.")
                checked: layoutSettings.swipeSpaceEnabled

                onCheckedChanged: {
                    if (layoutSettingsUpdating)
                        return

                    if (layoutSettings.swipeSpaceEnabled !== checked) {
                        layoutSettings.swipeSpaceEnabled = checked
                        keyboardChanged = true
                    }
                }
            }

            TextSwitch {
                id: holdBack
                text: qsTr("Hold backspace")
                description: qsTr("Hold backspace to delete words faster.")
                checked: layoutSettings.pressBackSpaceEnabled

                onCheckedChanged: {
                    if (layoutSettingsUpdating)
                        return

                    if (layoutSettings.pressBackSpaceEnabled !== checked) {
                        layoutSettings.pressBackSpaceEnabled = checked
                        keyboardChanged = true
                    }
                }
            }


            UiKeyboard {}

            TextSwitch {
                id: activeSwitch
                width: parent.width
                text: qsTr("Enable key")
                description: qsTr("Disabled keys are removed from the keyboard.")
                onCheckedChanged: {
                    if (!page.editorUpdating) {
                        setValue(selectedKey, "active", checked)
                    }
                }
            }

            SectionHeader {
                text: qsTr("Normal Press")

            }

            Row {
                width: parent.width
                spacing: Theme.paddingMedium

                TextField {
                    id: shiftedField
                    width: parent.width/3
                    label: qsTr("Uppercase")
                    onTextChanged: page.setValue(page.selectedKey,
                                                 "captionShifted", text)
                    EnterKey.onClicked: captionField.forceActiveFocus()
                }

                TextField {
                    id: captionField
                    width: parent.width/3
                    label: qsTr("Lowercase")
                    onTextChanged: page.setValue(page.selectedKey, "caption", text)
                    EnterKey.onClicked: accentsShiftedField.forceActiveFocus()
                }

                TextField {
                    id: symField
                    width: parent.width/3
                    label: qsTr("Symbols")
                    onTextChanged: page.setValue(page.selectedKey, "symView", text)
                    EnterKey.onClicked: sym2Field.forceActiveFocus()
                }
            }


            SectionHeader {
                text: qsTr("Long Press")
            }

            Row {
                width: parent.width
                spacing: Theme.paddingMedium

                TextField {
                    id: accentsShiftedField
                    width: parent.width/3
                    label: qsTr("Uppercase")
                    onTextChanged: page.setValue(page.selectedKey,
                                                 "accentsShifted", text)
                    EnterKey.onClicked: accentsField.forceActiveFocus()
                }

                TextField {
                    id: accentsField
                    width: parent.width/3
                    label: qsTr("Lowercase")
                    onTextChanged: page.setValue(page.selectedKey, "accents", text)
                    EnterKey.onClicked: symField.forceActiveFocus()
                }

                TextField {
                    id: sym2Field
                    width: parent.width/3
                    label: qsTr("Symbols")
                    onTextChanged: page.setValue(page.selectedKey, "symView2", text)
                    EnterKey.onClicked: focus = false
                }
            }


            /*
             * Layout settings
             */
            SectionHeader {
                text: qsTr("Layout")
            }

            Slider {
                id: heightSlider
                width: parent.width
                label: qsTr("Keyboard height")
                minimumValue: 0.70
                maximumValue: 1.30
                stepSize: 0.05
                value: layoutSettings.heightScale
                valueText: Math.round(value * 100) + " %"

                onValueChanged: {
                    if (layoutSettingsUpdating)
                        return
                    if (Math.abs(layoutSettings.heightScale - value) > 0.001) {
                        layoutSettings.heightScale = value
                        keyboardChanged = true
                    }
                }
            }

            Slider {
                id: bottomOffsetSlider
                width: parent.width
                label: qsTr("Bottom offset")
                minimumValue: -0.5
                maximumValue: 2.5
                stepSize: 0.25
                value: layoutSettings.bottomOffset
                valueText: value.toFixed(2)

                onValueChanged: {
                    if (layoutSettingsUpdating)
                        return

                    if (Math.abs(layoutSettings.bottomOffset - value) > 0.001) {
                        layoutSettings.bottomOffset = value
                        keyboardChanged = true
                    }
                }
            }


            /*
             * Autocorrection
             */
            SectionHeader {
                text: qsTr("Autocorrection")
            }

            ComboBox {
                id: languageCodeBox
                width: parent.width
                label: qsTr("Language")
                currentIndex: page.languageIndex(languageConfig.languageCode)

                menu: ContextMenu {
                    Repeater {
                        model: defaultValues.languages
                        MenuItem {
                            text: modelData.name + " — " + modelData.code

                            onClicked: {
                                if (languageConfig.languageCode !== modelData.code) {

                                    languageConfig.languageCode = modelData.code

                                    page.keyboardChanged = true
                                }

                                languageCodeBox.currentIndex = index
                            }
                        }
                    }
                }
            }


            /*
             * Configs
             */
            SectionHeader {
                text: qsTr("Save current Config")
            }

            Item {
                id: saveConfigRow
                width: parent.width
                height: configNameField.height

                TextField {
                    id: configNameField
                    anchors {
                        left: parent.left
                        right: saveButton.left
                    }
                    label: qsTr("Config name")
                    EnterKey.iconSource: "image://theme/icon-m-enter-accept"
                    EnterKey.enabled: text.trim().length > 0
                    EnterKey.onClicked: {
                        if (text.trim().length > 0) {
                            page.saveCurrentConfig(text)
                            text = ""
                            focus = false
                        }
                    }
                }

                IconButton {
                    id: saveButton
                    anchors.right: parent.right
                    y: -Theme.paddingMedium
                    icon.source: "image://theme/icon-m-enter-accept"
                    enabled: configNameField.text.trim().length > 0

                    onClicked: {
                        page.saveCurrentConfig(configNameField.text)
                        configNameField.text = ""
                        configNameField.focus = false
                    }
                }
            }

            Item {
                id: savedConfigRow
                width: parent.width
                visible: page.configsModel.length > 0
                height: visible ? configBox.height : 0

                ComboBox {
                    id: configBox
                    anchors {
                        left: parent.left
                        right: deleteButton.left
                        rightMargin: Theme.paddingSmall
                        top: parent.top
                    }

                    label: qsTr("Load config")
                    menu: ContextMenu {
                        Repeater {
                            model: page.configsModel
                            MenuItem {
                                text: modelData
                                onClicked: {
                                    page.loadConfigByName(modelData)

                                    configBox.currentIndex = index
                                }
                            }
                        }
                    }
                }

                IconButton {
                    id: deleteButton
                    anchors.right: parent.right
                    y: Theme.paddingSmall
                    icon.source: "image://theme/icon-m-delete"
                    enabled: savedConfigs.currentConfig.length > 0

                    onClicked: {
                        deleteRemorse.execute(
                                    configBox,
                                    "Delete " + savedConfigs.currentConfig,
                                    function () {
                                        page.deleteCurrentConfig()
                                    })
                    }
                }

                RemorseItem {
                    id: deleteRemorse
                }
            }
        }
    }

    Component.onCompleted: {
        loadConfig()
        configsModel = configNames()
        configBox.currentIndex = configsModel.indexOf(savedConfigs.currentConfig)
    }

}
