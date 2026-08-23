import QtQuick 2.0
import Sailfish.Silica 1.0


/*
 * Additional row preview
 */
BackgroundItem {
    width: parent.width
    height: keyboardColumn.height + Theme.paddingLarge

    Column {
        id: keyboardColumn
        width: parent.width
        spacing: Theme.paddingMedium

        Row {
            id: firstRow

            visible: layoutSettings.extraRowEnabled
            height: visible ? Theme.itemSizeSmall : 0
            x: Theme.paddingSmall
            width: parent.width - 2 * Theme.paddingSmall
            spacing: Theme.paddingSmall

            Repeater {
                model: defaultValues.firstRowKeys

                BackgroundItem {
                    width: (firstRow.width - (defaultValues.firstRowKeys.length - 1)
                            * firstRow.spacing) / defaultValues.firstRowKeys.length
                    height: firstRow.height
                    highlighted: modelData === page.selectedKey

                    onClicked: {
                        page.selectedKey = modelData
                        page.updateEditor()
                    }

                    Rectangle {
                        anchors.fill: parent
                        radius: Theme.paddingSmall
                        color: parent.highlighted ? Theme.highlightBackgroundColor : Theme.rgba(
                                                        Theme.primaryColor,
                                                        page.keyActive(
                                                            modelData) ? 0.12 : 0.05)
                    }

                    Label {
                        anchors.centerIn: parent
                        text: page.previewCaption(modelData)
                        color: parent.parent.highlighted ? Theme.highlightColor : page.keyActive(
                                                               modelData) ? Theme.primaryColor : Theme.secondaryColor
                    }
                }
            }
        }

        Row {
            id: secondRow

            x: Theme.paddingSmall
            width: parent.width - 2 * Theme.paddingSmall
            height: Theme.itemSizeSmall
            spacing: Theme.paddingSmall

            Repeater {
                model: defaultValues.secondRowKeys
                BackgroundItem {
                    width: (secondRow.width - (defaultValues.secondRowKeys.length - 1)
                            * secondRow.spacing) / defaultValues.secondRowKeys.length
                    height: secondRow.height
                    highlighted: modelData === page.selectedKey

                    onClicked: {
                        page.selectedKey = modelData
                        page.updateEditor()
                    }

                    Rectangle {
                        anchors.fill: parent
                        radius: Theme.paddingSmall
                        color: parent.highlighted ? Theme.highlightBackgroundColor : Theme.rgba(
                                                        Theme.primaryColor,
                                                        page.keyActive(
                                                            modelData) ? 0.12 : 0.05)
                    }

                    Label {
                        anchors.centerIn: parent
                        text: page.previewCaption(modelData)
                        color: parent.parent.highlighted ? Theme.highlightColor : page.keyActive(
                                                               modelData) ? Theme.primaryColor : Theme.secondaryColor
                    }
                }
            }
        }

        Row {
            id: thirdRow

            x: Theme.paddingLarge
            width: parent.width - 2 * Theme.paddingLarge
            height: Theme.itemSizeSmall
            spacing: Theme.paddingSmall

            Repeater {
                model: defaultValues.thirdRowKeys

                BackgroundItem {
                    width: (thirdRow.width - (defaultValues.thirdRowKeys.length - 1)
                            * thirdRow.spacing) / defaultValues.thirdRowKeys.length
                    height: thirdRow.height
                    highlighted: modelData === page.selectedKey

                    onClicked: {
                        page.selectedKey = modelData
                        page.updateEditor()
                    }

                    Rectangle {
                        anchors.fill: parent
                        radius: Theme.paddingSmall
                        color: parent.highlighted ? Theme.highlightBackgroundColor : Theme.rgba(
                                                        Theme.primaryColor,
                                                        page.keyActive(
                                                            modelData) ? 0.12 : 0.05)
                    }

                    Label {
                        anchors.centerIn: parent
                        text: page.previewCaption(modelData)
                        color: parent.parent.highlighted ? Theme.highlightColor : page.keyActive(
                                                               modelData) ? Theme.primaryColor : Theme.secondaryColor
                    }
                }
            }
        }

        Row {
            id: fourthRow

            x: Theme.paddingLarge * 2
            width: parent.width - 4 * Theme.paddingLarge
            height: Theme.itemSizeSmall
            spacing: Theme.paddingSmall

            Repeater {
                model: defaultValues.fourthRowKeys

                BackgroundItem {
                    width: (fourthRow.width - (defaultValues.fourthRowKeys.length - 1)
                            * fourthRow.spacing) / defaultValues.fourthRowKeys.length
                    height: fourthRow.height
                    highlighted: modelData === page.selectedKey
                    onClicked: {
                        page.selectedKey = modelData
                        page.updateEditor()
                    }

                    Rectangle {
                        anchors.fill: parent
                        radius: Theme.paddingSmall
                        color: parent.highlighted ? Theme.highlightBackgroundColor : Theme.rgba(
                                                        Theme.primaryColor,
                                                        page.keyActive(
                                                            modelData) ? 0.12 : 0.05)
                    }

                    Label {
                        anchors.centerIn: parent
                        text: page.previewCaption(modelData)
                        color: parent.parent.highlighted ? Theme.highlightColor : page.keyActive(
                                                               modelData) ? Theme.primaryColor : Theme.secondaryColor
                    }
                }
            }
        }

        Row {
            id: fifthRow

            x: Theme.paddingLarge
            width: parent.width - 2 * Theme.paddingLarge
            height: Theme.itemSizeSmall
            spacing: Theme.paddingSmall
            property real punctuationKeyWidth: Math.floor(
                                                   (width - 3 * spacing) * 0.14)

            BackgroundItem {
                width: fifthRow.punctuationKeyWidth
                height: fifthRow.height
                highlighted: page.selectedKey === "punctExtra"

                onClicked: {
                    page.selectedKey = "punctExtra"
                    page.updateEditor()
                }

                Rectangle {
                    anchors.fill: parent
                    radius: Theme.paddingSmall
                    color: parent.highlighted ? Theme.highlightBackgroundColor : Theme.rgba(
                                                    Theme.primaryColor,
                                                    page.keyActive(
                                                        "punctExtra") ? 0.12 : 0.05)
                }

                Label {
                    anchors.centerIn: parent
                    text: page.keyActive("punctExtra") ? page.value(
                                                             "punctExtra",
                                                             "caption") : "+"
                    color: parent.parent.highlighted ? Theme.highlightColor : Theme.primaryColor
                }
            }

            BackgroundItem {
                width: fifthRow.punctuationKeyWidth
                height: fifthRow.height
                highlighted: page.selectedKey === "comma"

                onClicked: {
                    page.selectedKey = "comma"
                    page.updateEditor()
                }

                Rectangle {
                    anchors.fill: parent
                    radius: Theme.paddingSmall
                    color: parent.highlighted ? Theme.highlightBackgroundColor : Theme.rgba(
                                                    Theme.primaryColor,
                                                    page.keyActive(
                                                        "comma") ? 0.12 : 0.05)
                }

                Label {
                    anchors.centerIn: parent
                    text: page.keyActive("comma") ? page.value("comma", "caption") : "+"
                    color: parent.parent.highlighted ? Theme.highlightColor : Theme.primaryColor
                }
            }

            Item {
                width: fifthRow.width - 3 * fifthRow.punctuationKeyWidth - 3 * fifthRow.spacing
                height: fifthRow.height

                Rectangle {
                    anchors.fill: parent
                    radius: Theme.paddingSmall
                    color: Theme.rgba(Theme.primaryColor, 0.08)
                }

                Rectangle {
                    anchors {
                        horizontalCenter: parent.horizontalCenter
                        bottom: parent.bottom
                        bottomMargin: Theme.paddingMedium
                    }

                    width: parent.width * 0.45
                    height: Math.max(1, Theme.paddingSmall / 3)
                    color: Theme.secondaryColor
                }
            }

            BackgroundItem {
                width: fifthRow.punctuationKeyWidth
                height: fifthRow.height
                highlighted: page.selectedKey === "period"

                onClicked: {
                    page.selectedKey = "period"
                    page.updateEditor()
                }

                Rectangle {
                    anchors.fill: parent
                    radius: Theme.paddingSmall
                    color: parent.highlighted ? Theme.highlightBackgroundColor : Theme.rgba(
                                                    Theme.primaryColor,
                                                    page.keyActive(
                                                        "period") ? 0.12 : 0.05)
                }

                Label {
                    anchors.centerIn: parent
                    text: page.keyActive("period") ? page.value("period", "caption") : "+"
                    color: parent.parent.highlighted ? Theme.highlightColor : Theme.primaryColor
                }
            }
        }
    }
}
