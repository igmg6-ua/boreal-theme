import QtQuick
import Quickshell
import Quickshell.Hyprland
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "OrbitModel.js" as OrbitModel

BarWidget {
  id: root
  moduleName: "nacho.boreal-wheel"
  property real radius: expanded ? 126 : 70
  readonly property real crescentWidth: radius*2
  readonly property real crescentHeight: radius
  readonly property bool expanded: hover.hovered || activity.running
  implicitWidth: crescentWidth
  implicitHeight: crescentHeight
  clip:true
  Behavior on radius { NumberAnimation {duration:Style.duration(180);easing.type:Easing.OutCubic} }
  HoverHandler {id:hover}
  Timer {id:activity;interval:1000}
  function reveal(){activity.restart()}
  readonly property var monitor: QsWindow.window && QsWindow.window.screen ? Hyprland.monitorFor(QsWindow.window.screen) : null
  readonly property int activeId: monitor && monitor.activeWorkspace ? monitor.activeWorkspace.id : (Hyprland.focusedWorkspace ? Hyprland.focusedWorkspace.id : 1)
  readonly property string workspaceKey: {
    var ids=[1,2,3,4,5], spaces=Hyprland.workspaces.values
    for(var i=0;i<spaces.length;i++) {
      var id=Number(spaces[i].id)
      if(id>0 && id<10000 && ids.indexOf(id)===-1)ids.push(id)
    }
    return ids.sort(function(a,b){return a-b}).slice(0,20).join(",")
  }
  readonly property var workspaceIds:workspaceKey.split(",").map(function(id){return Number(id)})
  readonly property int divisions:workspaceIds.length*2
  readonly property real stepAngle:360/divisions
  property real dialAngle:90
  property int lastIndex:-1
  property bool ready:false
  Behavior on dialAngle {enabled:root.ready;NumberAnimation{duration:Style.duration(260);easing.type:Easing.Bezier;easing.bezierCurve:[.23,1,.32,1,1,1]}}
  function syncDial(){
    var index=workspaceIds.indexOf(activeId)
    if(index<0)return
    dialAngle=OrbitModel.nextAngle(dialAngle,lastIndex,index,workspaceIds.length,stepAngle,90)
    lastIndex=index
  }
  function choose(id){
    id=Number(id)
    if(!Number.isInteger(id)||id<=0||id>10000)return
    reveal()
    Hyprland.dispatch('hl.dsp.focus({workspace="'+id+'"})')
  }
  function step(direction){var i=workspaceIds.indexOf(activeId);choose(workspaceIds[(i+direction+workspaceIds.length)%workspaceIds.length])}
  onActiveIdChanged:{if(ready){syncDial();reveal()}}
  onWorkspaceIdsChanged:{lastIndex=-1;if(ready)syncDial()}
  Component.onCompleted:{lastIndex=-1;syncDial();ready=true}
  ShellIpc {
    target:"nacho.boreal-wheel"
    function state():string{return JSON.stringify({active:root.activeId,workspaces:root.workspaceIds,angle:root.dialAngle,halfCircle:true,width:root.crescentWidth,height:root.crescentHeight,expanded:root.expanded})}
    function select(id:int):void{root.choose(id)}
    function preview():void{root.reveal()}
  }
  Connections {
    target:Hyprland
    function onRawEvent(event){if(event&&["workspacev2","createworkspacev2","destroyworkspacev2","focusedmon"].indexOf(String(event.name))!==-1)Hyprland.refreshWorkspaces()}
  }
  // A true circle centred on the top edge; clipping exposes its lower half.
  Rectangle {
    x:0;y:-root.radius;width:root.radius*2;height:root.radius*2;radius:root.radius
    border.width:1;border.color:"#638C96"
    gradient:Gradient {
      GradientStop {position:0;color:"#365467"}
      GradientStop {position:1;color:"#263849"}
    }
  }
  Rectangle {
    x:5;y:-(root.radius-5);width:(root.radius-5)*2;height:width;radius:width/2
    color:"transparent";border.width:1;border.color:Qt.alpha(Commons.Color.accent,.5)
  }
  Rectangle {
    x:root.radius*.43;y:-root.radius*.57;width:root.radius*1.14;height:width;radius:width/2
    color:"transparent";border.width:1;border.color:Qt.alpha("#87D9DD",.22)
  }
  Rectangle {
    x:root.radius*.61;y:-root.radius*.39;width:root.radius*.78;height:width;radius:width/2
    color:"#233444";border.width:1;border.color:"#426878"
  }
  Repeater {
    model:root.divisions*3
    Rectangle {
      required property int index
      readonly property real theta:(index*root.stepAngle/3+root.dialAngle)*Math.PI/180
      readonly property real s:Math.sin(theta)
      width:index%3===0?1.5:1;height:index%3===0?5:3
      x:root.radius+(root.radius-10)*Math.cos(theta)-width/2
      y:(root.radius-10)*s-height/2
      rotation:index*root.stepAngle/3+root.dialAngle+90
      visible:s>.05
      opacity:.6
      color:index%3===0?"#87D9DD":"#638C96"
    }
  }
  Repeater {
    model:root.divisions
    Rectangle {
      id:number
      required property int index
      readonly property int workspaceId:root.workspaceIds[index%root.workspaceIds.length]
      readonly property bool selected:workspaceId===root.activeId
      readonly property real theta:(index*root.stepAngle+root.dialAngle)*Math.PI/180
      readonly property real s:Math.sin(theta)
      width:root.expanded?(selected?38:32):(selected?29:24)
      height:root.expanded?31:(selected?27:24)
      radius:root.expanded?11:9
      x:root.radius+root.radius*.73*Math.cos(theta)-width/2
      y:root.radius*.73*s-height/2
      visible:s>.12
      opacity:Math.min(1,Math.max(0,(s-.05)/.2))
      color:selected?Commons.Color.accent:button.containsMouse?"#426878":"#2D4556"
      border.width:1;border.color:selected?"#B4F5D9":"#587785"
      Text {anchors.centerIn:parent;text:String(number.workspaceId);textFormat:Text.PlainText;color:number.selected?"#233444":Commons.Color.foreground;font.pixelSize:root.expanded?16:12;font.weight:number.selected?Font.DemiBold:Font.Normal}
      MouseArea {id:button;anchors.fill:parent;hoverEnabled:true;cursorShape:Qt.PointingHandCursor;onClicked:root.choose(number.workspaceId);onWheel:function(w){root.step(w.angleDelta.y<0?1:-1);w.accepted=true}}
    }
  }
  Text {anchors.horizontalCenter:parent.horizontalCenter;y:root.expanded?10:5;text:"ÓRBITA";textFormat:Text.PlainText;color:"#A5BBC5";font.pixelSize:root.expanded?10:8;font.letterSpacing:root.expanded?2:1}
  Rectangle {x:root.radius-2;y:root.radius-7;width:4;height:4;rotation:45;color:"#C4B2EB"}
  MouseArea {anchors.fill:parent;acceptedButtons:Qt.NoButton;onWheel:function(w){root.step(w.angleDelta.y<0?1:-1);w.accepted=true}}
}
