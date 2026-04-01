import QtQuick 2.14
import QtGraphicalEffects 1.0
import QtQuick.Controls 2.0
import "./title"

Rectangle{
    id:rightRect
    // 搜索框
    Row{
        id: searchRow
        anchors.left: parent.left
        anchors.leftMargin: 36
        spacing: 10
        anchors.verticalCenter: userCommonSetting.verticalCenter
        // 返回键
        Rectangle{
            id: returnKeyBorder
            width: 30
            height: 30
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
        TextField{
            id: searchTextFiled
            height: returnKeyBorder.height
            width: 240
            placeholderText: "晴天"
            leftPadding: 35
            color: "white"
            font.pixelSize: 14
            font.family: "微软雅黑"
            // 嵌套矩形，实现边框和内部都渐变的效果
            background: Rectangle{
                anchors.fill: parent
                radius: 8
                gradient: Gradient{
                    orientation: Gradient.Horizontal
                    GradientStop{color: "#21283d"; position: 0}
                    GradientStop{color: "#382635"; position: 1}
                }
                // 内部矩形
                Rectangle{
                    anchors.fill: parent
                    radius: 8
                    anchors.margins: 1
                    gradient: Gradient{
                        orientation: Gradient.Horizontal
                        GradientStop{color: "#1a1d29"; position: 0}
                        GradientStop{color: "#241c26"; position: 1}
                    }
                }
                // 搜索图标
                Image{
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.margins: 10
                    source: "/img/Resources/search.png"
                }
            }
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

    // 用户基础控件
    UserCommonSetting{
        id: userCommonSetting
        anchors.verticalCenter: minMax.verticalCenter
        anchors.right: minMax.left
        anchors.rightMargin: 8
        spacing: 15
    }

    // 上层导航栏
    MaxAndMin{
        id:minMax
        anchors.top: parent.top
        height: 60
        width: 150
        anchors.right: parent.right
    }
}
