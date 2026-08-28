import QtQuick 2.6
import Sailfish.Silica 1.0
import com.jolla.keyboard 1.0
import com.meego.maliitquick 1.0
import ".." as JollaKeyboard

JollaKeyboard.SpacebarKey {
    id: spaceKey

    property real lastSwipeX: 0
    property bool longPressActive: false

    property real cursorSwipeStep: Theme.itemSizeSmall / 8
    property int cursorHoldDelay: 250

    MouseArea {
        id: swipeArea
        anchors.fill: parent
        preventStealing: true

        onPressed: {
            spaceKey.lastSwipeX = mouse.x
            spaceKey.longPressActive = false
            spaceKey.pressed = true
            buttonPressEffect.play()
            keyboard.inputHandler._handleKeyPress(spaceKey)
            holdTimer.restart()
        }

        onPositionChanged: {
            if (!spaceKey.longPressActive)
                return

            var delta = mouse.x - spaceKey.lastSwipeX

            if (delta >= spaceKey.cursorSwipeStep) {
                MInputMethodQuick.sendKey(
                            Qt.Key_Right, 0, "", Maliit.KeyClick)

                spaceKey.lastSwipeX = mouse.x

            } else if (delta <= -spaceKey.cursorSwipeStep) {
                MInputMethodQuick.sendKey(
                            Qt.Key_Left, 0, "", Maliit.KeyClick)

                spaceKey.lastSwipeX = mouse.x
            }
        }

        onReleased: {
            holdTimer.stop()

            if (!spaceKey.longPressActive)
                keyboard.triggerKey(spaceKey)
            else
                spaceKey.pressed = false

            spaceKey.longPressActive = false
        }

        onCanceled: {
            holdTimer.stop()
            spaceKey.pressed = false
            spaceKey.longPressActive = false
        }

        Timer {
            id: holdTimer
            interval: spaceKey.cursorHoldDelay
            repeat: false

            onTriggered: {
                spaceKey.longPressActive = true

                if (keyboard.inputHandler.preedit !== "")
                    keyboard.inputHandler.commit(keyboard.inputHandler.preedit)

                keyboard.inputHandler.reset()
                spaceKey.lastSwipeX = swipeArea.mouseX
            }
        }
    }
}
