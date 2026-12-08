--- package/contents/ui/LunaWidget.qml.orig	2019-10-13 13:33:31 UTC
+++ package/contents/ui/LunaWidget.qml
@@ -19,10 +19,10 @@
 
 */
 
-import QtQuick 2.7
-import QtQuick.Layouts 1.2 as QtLayouts
-import org.kde.plasma.components 2.0 as PlasmaComponents
-import org.kde.plasma.plasmoid 2.0
+import QtQuick
+import QtQuick.Layouts as QtLayouts
+import org.kde.plasma.components as PlasmaComponents
+import org.kde.plasma.plasmoid
 
 import "../code/phases.js" as Phases
 import "../code/lunacalc.js" as LunaCalc
@@ -152,17 +152,17 @@ Item {
             anchors.horizontalCenter: parent.horizontalCenter
             PlasmaComponents.ToolButton {
                 id: previousButton
-                iconSource: "go-previous"
+                icon.name: "go-previous"
                 onClicked: showPreviousPhases();
             }
             PlasmaComponents.ToolButton {
                 id: todayButton
-                iconSource: "go-jump-today"
+                icon.name: "go-jump-today"
                 onClicked: showTodayPhases();
             }
             PlasmaComponents.ToolButton {
                 id: nextButton
-                iconSource: "go-next"
+                icon.name: "go-next"
                 onClicked: showNextPhases();
             }
         }
