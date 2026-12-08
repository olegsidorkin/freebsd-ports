--- package/contents/ui/main.qml.orig	2019-10-13 13:33:31 UTC
+++ package/contents/ui/main.qml
@@ -18,17 +18,14 @@
 
 */
 
-import QtQuick 2.1
-import org.kde.plasma.core 2.0 as PlasmaCore
-import org.kde.plasma.plasmoid 2.0
-import QtQuick.Layouts 1.2 as QtLayouts
-import QtQuick.Controls 1.2 as QtControls
-import org.kde.plasma.components 2.0 as PlasmaComponents
+import QtQuick
+import org.kde.plasma.plasmoid
+import QtQuick.Layouts as QtLayouts
 
 import "../code/phases.js" as Phases
 import "../code/lunacalc.js" as LunaCalc
 
-Item {
+PlasmoidItem {
     id: main
     property int minimumWidth
     property int minimumHeight
@@ -50,13 +47,13 @@ Item {
     property int lunarImageTweak: 0
 
     Plasmoid.backgroundHints: showBackground ? "DefaultBackground" : "NoBackground"
-    Plasmoid.preferredRepresentation: Plasmoid.compactRepresentation
-
     Plasmoid.icon: ""
-    Plasmoid.toolTipMainText: currentPhase.text
-    Plasmoid.toolTipSubText: currentPhase.subText
 
-    Plasmoid.compactRepresentation: Item {
+    preferredRepresentation: compactRepresentation
+    toolTipMainText: currentPhase.text
+    toolTipSubText: currentPhase.subText
+
+    compactRepresentation: Item {
         id: compact
 
         property int latitude: main.latitude
@@ -104,13 +101,13 @@ Item {
 
             MouseArea {
                 anchors.fill: parent
-                onClicked: plasmoid.expanded = !plasmoid.expanded
+                onClicked: main.expanded = !main.expanded
             }
         }
 
     }
 
-    Plasmoid.fullRepresentation: Item {
+    fullRepresentation: Item {
         id: full
 
         QtLayouts.Layout.preferredWidth: lunaWidget.QtLayouts.Layout.minimumWidth
