import QtQuick 2.14

import "./Src/commonUi"
import "./Src/leftPage"
import "./Src/rightPage"
import "./Src/playMusic"

ZYYWindow{
    id: window
    width: 1317
    height: 933
    // 左边展示栏
    LeftPage{
        id: leftRect
        width: 255
        color: "#1a1a21"
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.bottom: bottomRect.top
    }

    // 右边展示栏
    RightPage{
        id: rightRect
        color:  "#13131a"
        anchors.top: parent.top
        anchors.bottom: bottomRect.top
        anchors.left: leftRect.right
        anchors.right: parent.right
    }

    // 播放显示栏
    PlayMusic{
        id:bottomRect
        color: "#2d2d37"
        height: 100
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
    }


}
