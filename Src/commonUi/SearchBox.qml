import QtQuick 2.14
import QtQuick.Controls 2.0
import QtGraphicalEffects 1.0

TextField{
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
            id: innerRect
            anchors.fill: parent
            radius: 8
            anchors.margins: 1
            property real gradientStopPos: 1
            gradient: Gradient{
                orientation: Gradient.Horizontal
                GradientStop{color: "#1a1d29"; position: 0}
                GradientStop{color: "#241c26"; position: innerRect.gradientStopPos}
            }
        }
        // 搜索图标
        Image{
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            anchors.margins: 10
            source: "/img/Resources/search.png"
        }

        MouseArea{
            anchors.fill: parent
            onClicked: {
                innerRect.gradientStopPos = 0
                searchPop.open()
            }
        }
    }

    // 点击搜索框的弹出窗口
    Popup{
      id: searchPop
      width: parent.width + 90
      height: 800
      y: parent.height + 10
      x: -45
      background: Rectangle{
          anchors.fill: parent
          radius: 10
          color: "#2d2d37"
          // 搜索历史标题
          Item {
              id: searchHistory
              anchors.top: parent.top
              anchors.left: parent.left
              anchors.right: parent.right
              anchors.topMargin: 30
              anchors.leftMargin: 30
              anchors.rightMargin: 30
              // 搜索历史标签
              Label{
                  color: "#7f7f85"
                  text: "搜索历史"
                  font.pixelSize: 18
                  font.family: "微软雅黑"
                  anchors.verticalCenter: parent.verticalCenter
              }
              // 垃圾桶
              Image {
                  id: removeAllHistory
                  scale: 1.2
                  anchors.right: parent.right
                  anchors.rightMargin: 10
                  source: "/img/Resources/trashBucket.png"
                  anchors.verticalCenter: parent.verticalCenter
              }
          }
          // 历史记录
          Flow{
              id: historyRecode
              anchors.left: parent.left
              anchors.right: parent.right
              anchors.leftMargin: 30
              anchors.rightMargin: 30
              y: 60
              spacing: 10
              ListModel{
                  id: historyRecodeModel
                  ListElement{singName: "浮夸"}
                  ListElement{singName: "葡萄成熟时"}
                  ListElement{singName: "十面埋伏"}
                  ListElement{singName: "LonelyChristmas"}
                  ListElement{singName: "粤语残片"}
                  ListElement{singName: "K歌之王"}
                  ListElement{singName: "苦瓜"}
              }
              Repeater{
                  id: historyItem
                  anchors.fill: parent
                  model: historyRecodeModel
                  delegate: Rectangle{
                      width: dataLabel.implicitWidth + 20
                      height: 40
                      border.width: 1
                      border.color: "#45454e"
                      color: "#2d2d37"
                      radius: 15
                      Label{
                          id: dataLabel
                          text: singName
                          color: "#ddd"
                          font.pixelSize: 15
                          font.family: "微软雅黑"
                          anchors.centerIn: parent
                          height: 25
                      }
                      MouseArea{
                          anchors.fill: parent
                          hoverEnabled: true
                          onEntered: {
                              parent.color = "#393943"
                              cursorShape = Qt.PointingHandCursor
                          }
                          onExited: {
                              parent.color = "#2d2d37"
                              cursorShape = Qt.ArrowCursor
                          }
                      }
                  }
              }
          }
      }
    }
}



