import QtQuick 2.0
import QtQuick.Window 2.14


Window {
    id: window
    visible: true
    width: 1317
    height: 933
    // 设置程序无窗口
    flags: Qt.FramelessWindowHint | Qt.Window | Qt.WindowSystemMenuHint |
           Qt.WindowMaximizeButtonHint | Qt.WindowMinimizeButtonHint

    // 给窗口设置拖动功能
    MouseArea{
        // 全窗口可拖动
        anchors.fill: parent
        // 获取鼠标位置
        property point clickPosition: Qt.point(0, 0)
        onPressed: function(mouse){
            clickPosition = Qt.point(mouse.x, mouse.y)
            console.log(clickPosition)
        }

        // 根据鼠标移动距离来实现拖拽
        onPositionChanged: function(mouse){
            let delta = Qt.point(mouse.x - clickPosition.x, mouse.y - clickPosition.y)
            window.x += delta.x
            window.y += delta.y
        }
    }
}
