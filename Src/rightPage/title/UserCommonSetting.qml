import QtQuick 2.14
import QtGraphicalEffects 1.0
import QtQuick.Controls 2.0

Row{
//    Item{
//        height: 30
//        width: 140
//        anchors.verticalCenter: parent.verticalCenter
//    }
    // vip
    Row{
        anchors.verticalCenter: parent.verticalCenter
        spacing: 8
        // 登录头像
        Rectangle{
            id: userIconRect
            width: 25
            height: width
            radius: width / 2
            color: "#2d2d37"
            Image{
                anchors.centerIn: parent
                source: "/img/Resources/user.png"
            }
        }

        // 登录文本
        Text{
            id: logInStatus
            text: "未登录"
            color: "#75777f"
            font.pixelSize: 14
            font.family: "微软雅黑 Light"
            anchors.verticalCenter: parent.verticalCenter
            // 设置放入变色
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: {
                    logInStatus.color = "white"
                }
                onExited: {
                    logInStatus.color = "#75777f"
                }
            }
        }

        // 会员标识
        Item{
            height: userIconRect.height
            width: logInStatus.implicitWidth * 1.2
            anchors.verticalCenter: parent.verticalCenter
            Rectangle{
                id: vipRect
                width: parent.width
                height: 12
                color:  "#dadada"
                radius: height / 2
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                Label{
                    text: "开通VIP"
                    anchors.left: parent.left
                    anchors.margins: parent.radius* 2 + 5
                    anchors.verticalCenter: parent.verticalCenter
                    color: "#f8f9f9"
                    font.pixelSize: parent.height / 2 + 2
                    font.family: "微软雅黑 Light"
                }
                Rectangle{
                    id: bgBordRect
                    height: parent.height + 4
                    width: height
                    radius: width / 2
                    color: "white"
                    border.color: "black"
                    border.width: 1
                    anchors.verticalCenter: parent.verticalCenter


                }


            }
        }
    }

    // 登录下拉
    Image{
        id: pullDown
        anchors.verticalCenter: parent.verticalCenter
        source: "/img/Resources/pull_down.png"
        layer.enabled: false
        layer.effect: ColorOverlay{
            source: pullDown
            color: "white"
        }
        MouseArea{
            anchors.fill : parent
            hoverEnabled: true
            onEntered: {
                parent.layer.enabled = true
            }
            onExited: {
                parent.layer.enabled = false
            }
        }
    }
    // 消息中心
    Image{
        id: messageCenter
        anchors.verticalCenter: parent.verticalCenter
        source: "/img/Resources/messageCenter.png"
        layer.enabled: false
        layer.effect: ColorOverlay{
            source: messageCenter
            color: "white"
        }
        MouseArea{
            anchors.fill : parent
            hoverEnabled: true
            onEntered: {
                parent.layer.enabled = true
            }
            onExited: {
                parent.layer.enabled = false
            }
        }
    }
    // 设置
    Image{
        id: setting
        anchors.verticalCenter: parent.verticalCenter
        source: "/img/Resources/setting.png"
        layer.enabled: false
        layer.effect: ColorOverlay{
            source: setting
            color: "white"
        }
        MouseArea{
            anchors.fill : parent
            hoverEnabled: true
            onEntered: {
                parent.layer.enabled = true
            }
            onExited: {
                parent.layer.enabled = false
            }
        }
    }
    // 皮肤
    Image{
        id: skin
        anchors.verticalCenter: parent.verticalCenter
        source: "/img/Resources/skin.png"
        layer.enabled: false
        layer.effect: ColorOverlay{
            source: skin
            color: "white"
        }
        MouseArea{
            anchors.fill : parent
            hoverEnabled: true
            onEntered: {
                parent.layer.enabled = true
            }
            onExited: {
                parent.layer.enabled = false
            }
        }
    }
    // 分割线
    Rectangle{
        height: 24
        width: 1
        color: "#2d2d37"
        anchors.verticalCenter: parent.verticalCenter
    }
}

