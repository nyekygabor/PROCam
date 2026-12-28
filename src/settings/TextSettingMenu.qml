// SPDX-License-Identifier: BSD-3-Clause

import QtQuick 2.0
import Sailfish.Silica 1.0

SettingsMenu {
    id: menu

    property string property
    property QtObject settings
    property var valueLabel
    readonly property real compactItemHeight: Math.min(
                                                width,
                                                Math.max(Theme.itemSizeExtraSmall,
                                                         (Screen.width - Theme.itemSizeSmall
                                                          - Theme.paddingSmall * model.length)
                                                         / Math.max(1, model.length)))

    delegate: SettingsMenuItemBase {
        settings: menu.settings
        property: menu.property
        value: modelData
        itemHeight: menu.compactItemHeight
        hideWhenOffscreen: false

        Label {
            anchors.centerIn: parent
            width: parent.width - Theme.paddingSmall
            horizontalAlignment: Text.AlignHCenter
            truncationMode: TruncationMode.Fade
            color: Theme.lightPrimaryColor
            // Size the label to the button it lives in: bold glyphs run
            // ~0.58 * pixelSize wide on average, so pick the largest size
            // that fits the label width, capped at fontSizeExtraSmall.
            // "Balanced" (9 chars) in a ~76 px column needs ~12 px.
            readonly property string labelText: menu.valueLabel
                                                ? menu.valueLabel(modelData)
                                                : modelData
            font.pixelSize: Math.min(Theme.fontSizeExtraSmall,
                                     Math.max(9, width / Math.max(1, labelText.length * 0.58)))
            font.bold: true
            text: labelText
        }
    }
}
