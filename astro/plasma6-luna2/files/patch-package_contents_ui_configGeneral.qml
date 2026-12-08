--- package/contents/ui/configGeneral.qml.orig	2019-10-13 13:33:31 UTC
+++ package/contents/ui/configGeneral.qml
@@ -15,13 +15,13 @@
     along with this program; if not, see <http://www.gnu.org/licenses/>.
 */
 
-import QtQuick 2.1
-import QtQuick.Controls 1.2 as QtControls
-import QtQuick.Layouts 1.2 as QtLayouts
-import QtQuick.Dialogs 1.0 as QtDialogs
+import QtQuick
+import QtQuick.Controls as QtControls
+import QtQuick.Layouts as QtLayouts
+import QtQuick.Dialogs as QtDialogs
 
-import org.kde.plasma.components 2.0 as PlasmaComponents
-import org.kde.plasma.core 2.0 as PlasmaCore
+import org.kde.plasma.components as PlasmaComponents
+import org.kde.plasma.plasma5support as P5Support
 
 
 Item {
@@ -61,7 +61,7 @@ Item {
         id: imageChoices
     }
 
-    PlasmaCore.DataSource {
+    P5Support.DataSource {
         id: geoSource
         engine: "geolocation"
         connectedSources: ["location"]
@@ -94,7 +94,7 @@ Item {
 
             PlasmaComponents.ToolButton {
                 id: previousButton
-                iconSource: "go-previous"
+                icon.name: "go-previous"
                 enabled: cfg_lunarIndex > 0
                 onClicked: {
                     cfg_lunarIndex -= 1
@@ -118,7 +118,7 @@ Item {
 
             PlasmaComponents.ToolButton {
                 id: nextButton
-                iconSource: "go-next"
+                icon.name: "go-next"
                 enabled: cfg_lunarIndex < imageChoices.count-1
                 onClicked: {
                     cfg_lunarIndex += 1
@@ -184,10 +184,9 @@ Item {
             QtControls.Slider {
                 id: latitude
                 QtLayouts.Layout.fillWidth: true
-                minimumValue: -90.0
-                maximumValue: 90.0
+                from: -90.0
+                to: 90.0
                 stepSize: 5.0
-                tickmarksEnabled: true
                 enabled: !cfg_latitudeAuto
             }
         }
