import QtQuick 2.14
import QtGraphicalEffects 1.0
import QtQuick.Controls 2.0
import "../../commonUi"

Row{

    // 返回键
    Rectangle{
        id: returnKeyBorder
        width: 35
        height: 35
        color: "transparent"
        border.color: "#2b2b31"
        border.width: 1
        radius: 5
        Image{
            source: "/img/Resources/pull_down.png"
            anchors.centerIn: parent
            rotation: 90
        }
    }
    // 搜索框
    SearchBox{
        id: searchTextFiled
        height: returnKeyBorder.height
        width: 240
        placeholderText: "晴天"
        leftPadding: 35
        font.pixelSize: 14
        font.family: "微软雅黑"
    }


    // 语音搜索歌曲
    Rectangle{
        id: soundHoundRect
        height: returnKeyBorder.height
        width: height
        color: "#241c26"
        border.color: "#36262f"
        border.width: 1
        radius: 7
        Image {
            anchors.centerIn: parent
            source: "/img/Resources/recode.png"
        }
        MouseArea{
            anchors.fill: parent
            hoverEnabled: true
            onEntered: {
                soundHoundRect.color = "white"
            }
            onExited: {
                soundHoundRect.color = "#241c26"
            }
        }
    }
}

