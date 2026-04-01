import QtQuick 2.14
import QtGraphicalEffects 1.0

Item{

    // 导航横向排列
    Row{
        id: rLayout
        anchors.verticalCenter: parent.verticalCenter
        anchors.right: parent.right
        anchors.rightMargin: 0.02 * window.width
        spacing: 15 /* 设置间距 */
        // 精简键
        Image{
            id:simplification
            anchors.verticalCenter: parent.verticalCenter
            source: "/img/Resources/simplification.png"
            layer.enabled: false
            layer.effect: ColorOverlay{
                source: simplification
                color: "white"
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true /* 支持悬停事件 */
                onEntered: {
                    simplification.layer.enabled = true
                }
                onExited: {
                    simplification.layer.enabled = false
                }
                // 现在实现不了
                onClicked: {

                }
            }
        }
        // 最小化
        Rectangle{
            id:minimize
            width: 18
            height: 2
            anchors.verticalCenter: parent.verticalCenter
            color: "#75777f"
            // 鼠标悬停时变亮
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true /* 支持悬停事件 */
                onEntered: {
                    minimize.color = "white"
                }
                onExited: {
                    minimize.color = "#75777f"
                }
                onClicked: {
                    window.showMinimized()
                }
            }
        }
        // 最大化
        Rectangle{
            id:maximize
            width: 18
            height: 18
            anchors.verticalCenter: parent.verticalCenter
            color: "transparent"
            border.width: 1
            border.color: "#75777f"
            radius: 3
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true /* 支持悬停事件 */
                onEntered: {
                    maximize.border.color = "white"
                }
                onExited: {
                    maximize.border.color = "#75777f"
                }
                property bool isMax: false
                onClicked: {
                    if(!isMax){
                        window.showMaximized()
                        isMax = true
                    }else{
                        window.showNormal()
                        isMax = false
                    }

                }
            }
        }
        // 关闭键
        Image{
            id:close
            anchors.verticalCenter: parent.verticalCenter
            source: "/img/Resources/close.png"
            layer.enabled: false
            layer.effect: ColorOverlay{
                source: close
                color: "white"
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true /* 支持悬停事件 */

                onEntered: {
                    close.layer.enabled = true
                }

                onExited: {
                    close.layer.enabled = false
                }

                onClicked: {
                    // window.close()
                    Qt.quit()
                }
            }
        }
    }
}

