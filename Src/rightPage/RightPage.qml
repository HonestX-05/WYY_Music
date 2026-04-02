import QtQuick 2.14
import QtGraphicalEffects 1.0
import QtQuick.Controls 2.0
import "./title"

Rectangle{
    id:rightRect
    // 搜索框
    SearchComponent{
        id: searchRow
        anchors.left: parent.left
        anchors.leftMargin: 36
        spacing: 10
        anchors.verticalCenter: userCommonSetting.verticalCenter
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
