```javascript
// 2 DAPI segmentaton
// Get the current image path and name
dir = getDirectory("image");
origTitle = getTitle();
dot = lastIndexOf(origTitle, ".");
baseName = substring(origTitle, 0, dot);
print(">>> Macro started. dir=" + dir + " baseName=" + baseName);

// -------------------- Step 2: ROI Combine --------------------
// Load blade.roi and hilus line.roi
roiManager("Reset");
roiManager("Open", dir + "blade.roi");
roiManager("Open", dir + "hilus line.roi");
print(">>> blade.roi + hilus line.roi loaded");

// Combine two ROIs (OR)
roiManager("Combine");
roiManager("Add");

// Save the combined ROI (GCL.roi)
n = roiManager("count");
if (n > 0) {
    roiManager("Select", n-1);    // Select the last ROI
    roiManager("Save", dir + "GCL.roi");
    print("✅ GCL.roi saved");
} else {
    print("⚠️ No ROI found. GCL.roi save failed");
}

// -------------------- Step 3: Step6 image load --------------------
open(dir + "Step6_Threshold70.tif");
hilusWin = getTitle();  // Remember the actual window name
print(">>> " + hilusWin + " loaded");

// Reset ROI Manager and load the GCL ROI
roiManager("Reset");
roiManager("Open", dir + "GCL.roi");

// Apply ROI → Clear Outside + Invert
if (roiManager("count") > 0) {
    roiManager("Select", 0);
    run("Clear Outside");
    run("Invert");
    print(">>> GCL ROI applied, Clear Outside + Invert complete");
} else {
    print("⚠️ Failed to apply GCL ROI (no ROI)");
}

// -------------------- Step 4: Hilus ROI extraction --------------------
// Force scale to pixel units
run("Set Scale...", "distance=0 known=0 pixel=1 unit=pixel");

// Run Analyze Particles
roiManager("Reset"); // ROI Manager Reset
selectWindow(hilusWin);
run("Analyze Particles...", "size=5000-Infinity add");
roiManager("Show All");

// Keep only the largest ROI
if (roiManager("count") > 0) {
    roiManager("Measure");
    numResults = nResults();
    maxArea = 0;
    maxIndex = -1;
    for (i = 0; i < numResults; i++) {
        area = getResult("Area", i);
        if (area > maxArea) {
            maxArea = area;
            maxIndex = i;
        }
    }
    if (maxIndex >= 0) {
        nR = roiManager("count");
        if (nR > maxIndex) {
            roiManager("Deselect");
            roiManager("Select", maxIndex);
            roiManager("Save", dir + "Hilus.roi");
            print("✅ Hilus ROI saved: " + dir + "Hilus.roi (area=" + maxArea + ")");
        }
    }
} else {
    print("⚠️ No ROI from Analyze Particles → Cannot save Hilus ROI");
}

// Close the Results window
if (isOpen("Results")) {
    close("Results");
}
print(">>> Step 4 complete. Hilus ROI is available in ROI Manager.");

// ===== Step 5: Hilus ROI mask creation and save =====
if (isOpen(hilusWin)) {
    if (roiManager("count") > 0) {
        roiManager("Select", roiManager("count")-1);
        run("Clear Outside");
        saveAs("Tiff", dir + "Step7_HilusMask.tif");
        print("✅ Step7_HilusMask.tif saved");
    } else {
        print("⚠️ ROI Manager is empty → Cannot save HilusMask");
    }
} else {
    print("⚠️ " + hilusWin + " window is closed → Cannot create HilusMask");
}

print(">>> Macro complete!");// Get the current image path and name
dir = getDirectory("image");
origTitle = getTitle();
dot = lastIndexOf(origTitle, ".");
baseName = substring(origTitle, 0, dot);
print(">>> Macro started. dir=" + dir + " baseName=" + baseName);

// -------------------- Step 2: ROI Combine --------------------
// Load blade.roi and hilus line.roi
roiManager("Reset");
roiManager("Open", dir + "blade.roi");
roiManager("Open", dir + "hilus line.roi");
print(">>> blade.roi + hilus line.roi loaded");

// Combine two ROIs (OR)
roiManager("Combine");
roiManager("Add");

// Save the combined ROI (GCL.roi)
n = roiManager("count");
if (n > 0) {
    roiManager("Select", n-1);    // Select the last ROI
    roiManager("Save", dir + "GCL.roi");
    print("✅ GCL.roi saved");
} else {
    print("⚠️ No ROI found. GCL.roi save failed");
}

// -------------------- Step 3: Step6 image load --------------------
open(dir + "Step6_Threshold70.tif");
hilusWin = getTitle();  // Remember the actual window name
print(">>> " + hilusWin + " loaded");

// Reset ROI Manager and load the GCL ROI
roiManager("Reset");
roiManager("Open", dir + "GCL.roi");

// Apply ROI → Clear Outside + Invert
if (roiManager("count") > 0) {
    roiManager("Select", 0);
    run("Clear Outside");
    run("Invert");
    print(">>> GCL ROI applied, Clear Outside + Invert complete");
} else {
    print("⚠️ Failed to apply GCL ROI (no ROI)");
}

// -------------------- Step 4: Hilus ROI extraction --------------------
// Force scale to pixel units
run("Set Scale...", "distance=0 known=0 pixel=1 unit=pixel");

// Run Analyze Particles
roiManager("Reset"); // ROI Manager Reset
selectWindow(hilusWin);
run("Analyze Particles...", "size=5000-Infinity add");
roiManager("Show All");

// Keep only the largest ROI
if (roiManager("count") > 0) {
    roiManager("Measure");
    numResults = nResults();
    maxArea = 0;
    maxIndex = -1;
    for (i = 0; i < numResults; i++) {
        area = getResult("Area", i);
        if (area > maxArea) {
            maxArea = area;
            maxIndex = i;
        }
    }
    if (maxIndex >= 0) {
        nR = roiManager("count");
        if (nR > maxIndex) {
            roiManager("Deselect");
            roiManager("Select", maxIndex);
            roiManager("Save", dir + "Hilus.roi");
            print("✅ Hilus ROI saved: " + dir + "Hilus.roi (area=" + maxArea + ")");
        }
    }
} else {
    print("⚠️ No ROI from Analyze Particles → Cannot save Hilus ROI");
}

// Close the Results window
if (isOpen("Results")) {
    close("Results");
}
print(">>> Step 4 complete. Hilus ROI is available in ROI Manager.");

// ===== Step 5: Hilus ROI mask creation and save =====
if (isOpen(hilusWin)) {
    if (roiManager("count") > 0) {
        roiManager("Select", roiManager("count")-1);
        run("Clear Outside");
        saveAs("Tiff", dir + "Step7_HilusMask.tif");
        print("✅ Step7_HilusMask.tif saved");
    } else {
        print("⚠️ ROI Manager is empty → Cannot save HilusMask");
    }
} else {
    print("⚠️ " + hilusWin + " window is closed → Cannot create HilusMask");
}

print(">>> First task complete!");




// -------------------- Step 8: Close windows --------------------
//run("Close All");
if (isOpen("Results")) close("Results");
roiManager("Reset");

// -------------------- Step 9: Hilus.roi Load and 20px enlarge --------------------
roiManager("Reset");
roiManager("Open", dir + "Hilus.roi");
roiManager("Select", 0);

// ROI 20px enlarge
run("Enlarge...", "enlarge=20");

// Update the existing ROI (overwrite) or add a new one
roiManager("Update");   // Replace the selected ROI with the enlarged ROI
// To keep it separately from the original Hilus, also run Add below
roiManager("Add");

// Save the 20px ROI
roiManager("Select", roiManager("count")-1);
roiManager("Save", dir + "20px.roi");
print("✅ 20px.roi saved");

// -------------------- Step 10: Load Hilus, 20px, and GCL and save as zip --------------------
roiManager("Reset");
roiManager("Open", dir + "Hilus.roi");
roiManager("Open", dir + "20px.roi");
roiManager("Open", dir + "GCL.roi");
roiManager("Save", dir + "roiset.zip");
print("✅ roiset.zip saved");

// -------------------- Step 11: ROI Manager reset --------------------
roiManager("Reset");

// -------------------- Step 12: Hilus DAPI --------------------
open(dir + "Step5_Blue.tif");
roiManager("Reset");
roiManager("Open", dir + "Hilus.roi");
roiManager("Select", 0);
run("Clear Outside");   // Keep only Hilus
saveAs("Tiff", dir + "Hilus_DAPI.tif");
run("Close All");
print("✅ Hilus_DAPI.tif saved");

// -------------------- Step 13: SGZ DAPI --------------------
open(dir + "Step5_Blue.tif");
roiManager("Reset");
roiManager("Open", dir + "Hilus.roi");
roiManager("Select", 0);
run("Clear");   // Remove Hilus
roiManager("Open", dir + "20px.roi");
roiManager("Select", 1);
run("Clear Outside");   // Keep only SGZ
saveAs("Tiff", dir + "SGZ_DAPI.tif");
run("Close All");
print("✅ SGZ_DAPI.tif saved");

// -------------------- Step 14: GCL DAPI --------------------
open(dir + "Step5_Blue.tif");
roiManager("Reset");
roiManager("Open", dir + "20px.roi");
roiManager("Select", 0);
run("Clear");   // Remove SGZ
roiManager("Open", dir + "GCL.roi");
roiManager("Select", 1);
run("Clear Outside");   // Keep only GCL
saveAs("Tiff", dir + "GCL_DAPI.tif");
run("Close All");
print("✅ GCL_DAPI.tif saved");

// -------------------- Step 15: Finish --------------------
roiManager("Reset");
if (isOpen("Results")) close("Results");
print("🎉 All ROI masks and DAPI segments saved");
```
