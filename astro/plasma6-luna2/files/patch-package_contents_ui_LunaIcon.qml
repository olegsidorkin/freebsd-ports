--- package/contents/ui/LunaIcon.qml.orig	2019-10-13 13:33:31 UTC
+++ package/contents/ui/LunaIcon.qml
@@ -18,10 +18,10 @@
 
 */
 
-import QtQuick 2.1
-import QtGraphicalEffects 1.12
-import org.kde.plasma.core 2.0 as PlasmaCore
-import org.kde.plasma.plasmoid 2.0
+import QtQuick
+import Qt5Compat.GraphicalEffects as GE
+import org.kde.ksvg as KSvg
+import org.kde.plasma.plasmoid
 
 import "../code/shadowcalcs.js" as ShadowCalcs
 
@@ -44,25 +44,21 @@ Item {
     // Degrees. 0= new moon, 90= first quarter, 180= full moon, 270= third quarter
     property int theta: 45
 
-    PlasmaCore.Svg {
-        id: lunaSvg
-        imagePath: lunarImage === '' ? '' : plasmoid.file("data", lunarImage)
-    }
-
-    PlasmaCore.SvgItem {
+    KSvg.SvgItem {
         id: lunaSvgItem
-        visible: false 
+        visible: false
 
         anchors.centerIn: parent
         width: Math.min(parent.width, parent.height)
         height: Math.min(parent.width, parent.height)
 
-        svg: lunaSvg
+        // TODO: KF6. How to find and load the svg images??
+        imagePath: Qt.resolvedUrl(`../data/${lunarImage}`)
 
         // Rotation to compensate the moon's image basic position to a north pole view
         // FIXME: Somehow it does not work when applied to OpacityMask or Blend
         transformOrigin: Item.Center
-        rotation: -lunarImageTweak  
+        rotation: -lunarImageTweak
     }
 
     Canvas {
@@ -101,11 +97,18 @@ Item {
             context.globalAlpha = 0.9
             context.fillStyle = '#000000'
 
+            //console.log("Angle: " + theta.toString())
+
+            var ct = Math.cos(theta/180*Math.PI)
+            var radius = ShadowCalcs.setup(Math.floor(shadow.height/2))
+
+            //console.log("radius: " + radius.toString())
+
             function radians(deg) {
                 return deg / 180.0 * Math.PI;
             }
 
-            function marker(latitude,longitude) {
+            function marker(latitude, longitude) {
               var dy = radius * Math.sin(radians(latitude))
               var dx = radius * Math.cos(radians(latitude)) * Math.sin(radians(longitude))
               //console.log("dx: " + dx.toString())
@@ -142,13 +145,6 @@ Item {
               context.stroke()
             }
 
-            //console.log("Angle: " + theta.toString())
-
-            var ct = Math.cos(theta/180*Math.PI)
-            var radius = ShadowCalcs.setup(Math.floor(shadow.height/2))
-
-            //console.log("radius: " + radius.toString())
-
             context.translate(radius,radius)
 
             // These two determine which side of the centre meridan to draw
@@ -196,7 +192,7 @@ Item {
     }
 
     // Shadow acts as a transparecy mask
-    OpacityMask {
+    GE.OpacityMask {
         anchors.fill: lunaSvgItem
         source: lunaSvgItem
         maskSource: shadow
@@ -206,7 +202,7 @@ Item {
     }
 
     // Shadow is printed on top of the moon image
-    Blend {
+    GE.Blend {
         anchors.fill: lunaSvgItem
         source: lunaSvgItem
         foregroundSource: shadow
