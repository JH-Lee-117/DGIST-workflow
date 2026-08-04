```javascript
//4 SOX9 SOX2 segmentation Macro
// Get the current image path and name
dir = getDirectory("image");
origTitle = getTitle();
dot = lastIndexOf(origTitle, ".");
baseName = substring(origTitle, 0, dot);
print(">>> Macro started. dir=" + dir + " baseName=" + baseName);

// -------------------- Step 11: Hilus SOX2 --------------------
open(dir + "SOX2.tif (blue).tif");
roiManager("Reset");
roiManager("Open", dir + "Hilus.roi");
roiManager("Select", 0);
run("Clear Outside");   // Keep only Hilus
saveAs("Tiff", dir + "Hilus_SOX2.tif");
run("Close All");
print("✅ Hilus_SOX2.tif saved");

// -------------------- Step 2: SGZ SOX2 --------------------
open(dir + "SOX2.tif (blue).tif");
roiManager("Reset");
roiManager("Open", dir + "Hilus.roi");
roiManager("Select", 0);
run("Clear");   // Remove Hilus
roiManager("Open", dir + "20px.roi");
roiManager("Select", 1);
run("Clear Outside");   // Keep only SGZ
saveAs("Tiff", dir + "SGZ_SOX2.tif");
run("Close All");
print("✅ SGZ_SOX2.tif saved");

// -------------------- Step 3: GCL SOX2 --------------------
open(dir + "SOX2.tif (blue).tif");
roiManager("Reset");
roiManager("Open", dir + "20px.roi");
roiManager("Select", 0);
run("Clear");   // Remove SGZ
roiManager("Open", dir + "GCL.roi");
roiManager("Select", 1);
run("Clear Outside");   // Keep only GCL
saveAs("Tiff", dir + "GCL_SOX2.tif");
run("Close All");
print("✅ GCL_SOX2.tif saved");

// -------------------- Step 1: Hilus SOX9 --------------------
open(dir + "SOX9.tif (red).tif");
roiManager("Reset");
roiManager("Open", dir + "Hilus.roi");
roiManager("Select", 0);
run("Clear Outside");   // Keep only Hilus
saveAs("Tiff", dir + "Hilus_SOX9.tif");
run("Close All");
print("✅ Hilus_SOX9.tif saved");

// -------------------- Step 2: SGZ SOX9 --------------------
open(dir + "SOX9.tif (red).tif");
roiManager("Reset");
roiManager("Open", dir + "Hilus.roi");
roiManager("Select", 0);
run("Clear");   // Remove Hilus
roiManager("Open", dir + "20px.roi");
roiManager("Select", 1);
run("Clear Outside");   // Keep only SGZ
saveAs("Tiff", dir + "SGZ_SOX9.tif");
run("Close All");
print("✅ SGZ_SOX9.tif saved");

// -------------------- Step 3: GCL SOX9 --------------------
open(dir + "SOX9.tif (red).tif");
roiManager("Reset");
roiManager("Open", dir + "20px.roi");
roiManager("Select", 0);
run("Clear");   // Remove SGZ
roiManager("Open", dir + "GCL.roi");
roiManager("Select", 1);
run("Clear Outside");   // Keep only GCL
saveAs("Tiff", dir + "GCL_SOX9.tif");
run("Close All");
print("✅ GCL_SOX9.tif saved");

// -------------------- Final Step: Finish --------------------
roiManager("Reset");
if (isOpen("Results")) close("Results");
print("🎉 All region ROI segments saved");
```
