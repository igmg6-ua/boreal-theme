import QtQuick
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "nacho.boreal-tools"
  implicitWidth: actions.implicitWidth
  implicitHeight: root.barSize
  Row {
    id: actions
    anchors.centerIn: parent
    WidgetButton {
      bar:root.bar; width:40; height:root.barSize
      text:"󰅍"; tooltipText:"Portapapeles · recuperar lo que copiaste"
      onPressed: if(root.bar)root.bar.run("omarchy-shell shell toggle omarchy.clipboard '{}'")
    }
    WidgetButton {
      bar:root.bar; width:40; height:root.barSize
      text:"󰃭"; tooltipText:"Recordatorio · anotar algo para después"
      onPressed: if(root.bar)root.bar.run("omarchy reminder -i")
    }
  }
}
