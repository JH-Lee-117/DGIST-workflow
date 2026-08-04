```javascript
// ===============================================
//  GFAP+ SOX2+ SOX9+ Triple-positive Subregion Macro
//  Save all files in the directory (dir) of the current image
// ===============================================

// Current working directory (based on any open image)
dir = getDirectory("image");
print("Working directory: " + dir);

open(dir + "Cell_Mask.tif");
run("Find Maxima...", "prominence=10 output=[Single Points]");
//run("Make Binary");
saveAs("Tiff", dir + "Point_Cell_Mask.tif");
run("Close All");

// -----------------------------------------------------------
// PART 1. Code to separate Cell_Mask.tif into Hilus / SGZ / GCL
// -----------------------------------------------------------

// ---- 1-1. Cell_Mask_Hilus.tif ----
open(dir + "Point_Cell_Mask.tif");
rename("Cell_Mask_original");
roiManager("Reset");
roiManager("Open", dir + "Hilus.roi");
roiManager("Select", 0);
run("Clear Outside");   // Keep only Hilus
saveAs("Tiff", dir + "Cell_Mask_Hilus.tif");
run("Close All");
roiManager("Reset");
print("✅ Cell_Mask_Hilus.tif saved");

// ---- 1-2. Cell_Mask_SGZ.tif ----
open(dir + "Point_Cell_Mask.tif");
rename("Cell_Mask_original");
roiManager("Reset");
roiManager("Open", dir + "Hilus.roi");
roiManager("Select", 0);
run("Clear");           // Remove Hilus

roiManager("Open", dir + "20px.roi");
roiManager("Select", 1);  // (0=Hilus, 1=20px)
run("Clear Outside");   // Keep only SGZ
saveAs("Tiff", dir + "Cell_Mask_SGZ.tif");
run("Close All");
roiManager("Reset");
print("✅ Cell_Mask_SGZ.tif saved");

// ---- 1-3. Cell_Mask_GCL.tif ----
open(dir + "Point_Cell_Mask.tif");
rename("Cell_Mask_original");
roiManager("Reset");
roiManager("Open", dir + "20px.roi");
roiManager("Select", 0);
run("Clear");           // Remove SGZ

roiManager("Open", dir + "GCL.roi");
roiManager("Select", 1);  // (0=20px, 1=GCL)
run("Clear Outside");   // Keep only GCL
saveAs("Tiff", dir + "Cell_Mask_GCL.tif");
run("Close All");
roiManager("Reset");
print("✅ Cell_Mask_GCL.tif saved");

// -----------------------------------------------------------
// PART X. Quantification for comparing the entire Cell_Mask + subregions (Hilus/SGZ/GCL)
//   - Results CSV + ROI ZIP for each image
//   - Four images are accumulated in the Summary table
// -----------------------------------------------------------

// 0) Clear previous Results / Summary
if (isOpen("Results")) {
    selectWindow("Results");
    run("Close");
}
if (isOpen("Summary")) {
    selectWindow("Summary");
    run("Close");
}
run("Clear Results");  // Delete any remaining rows

// ---------- X-1. Entire Cell_Mask.tif ----------
// (Results: Cell_Mask_Results.csv, ROI: Cell_Mask_ROI.zip)
open(dir + "Cell_Mask.tif");
roiManager("Reset");

// Force Display + Summarize (show=Nothing keeps the mask image unchanged)
run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 show=Nothing display summarize add");

// Save entire mask ROI (skip zip if count is 0)
if (roiManager("count") > 0) {
    roiManager("Save", dir + "Cell_Mask_ROI.zip");
} else {
    print("ℹ Cell_Mask: 0 particles → Cell_Mask_ROI.zip save skipped");
}

// Save only the Results for this image as a separate CSV
if (isOpen("Results")) {
    selectWindow("Results");
    saveAs("Results", dir + "Cell_Mask_Results.csv");
    run("Clear Results");  // Clear for the next image
}

run("Close");
roiManager("Reset");
print("✅ Cell_Mask.tif Analyze Particles + Cell_Mask_ROI.zip + Cell_Mask_Results.csv saved");


// ---------- X-2. Cell_Mask_Hilus.tif ----------
// (Results: Cell_Mask_Hilus_Results.csv, ROI: Cell_Mask_Hilus_ROI.zip)
open(dir + "Cell_Mask_Hilus.tif");
roiManager("Reset");

run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 show=Nothing display summarize add");

// Hilus Save ROI (skip if count is 0)
if (roiManager("count") > 0) {
    roiManager("Save", dir + "Cell_Mask_Hilus_ROI.zip");
} else {
    print("ℹ Cell_Mask_Hilus: 0 particles → ROI zip save skipped");
}

// Hilus-only Results CSV
if (isOpen("Results")) {
    selectWindow("Results");
    saveAs("Results", dir + "Cell_Mask_Hilus_Results.csv");
    run("Clear Results");
}

run("Close");
roiManager("Reset");
print("✅ Cell_Mask_Hilus.tif Analyze Particles + Cell_Mask_Hilus_ROI.zip + Cell_Mask_Hilus_Results.csv saved");


// ---------- X-3. Cell_Mask_SGZ.tif ----------
// (Results: Cell_Mask_SGZ_Results.csv, ROI: Cell_Mask_SGZ_ROI.zip)
open(dir + "Cell_Mask_SGZ.tif");
roiManager("Reset");

run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 show=Nothing display summarize add");

// SGZ Save ROI (skip if count is 0)
if (roiManager("count") > 0) {
    roiManager("Save", dir + "Cell_Mask_SGZ_ROI.zip");
} else {
    print("ℹ Cell_Mask_SGZ: 0 particles → ROI zip save skipped");
}

// SGZ-only Results CSV
if (isOpen("Results")) {
    selectWindow("Results");
    saveAs("Results", dir + "Cell_Mask_SGZ_Results.csv");
    run("Clear Results");
}

run("Close");
roiManager("Reset");
print("✅ Cell_Mask_SGZ.tif Analyze Particles + Cell_Mask_SGZ_ROI.zip + Cell_Mask_SGZ_Results.csv saved");


// ---------- X-4. Cell_Mask_GCL.tif ----------
// (Results: Cell_Mask_GCL_Results.csv, ROI: Cell_Mask_GCL_ROI.zip)
open(dir + "Cell_Mask_GCL.tif");
roiManager("Reset");

run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 show=Nothing display summarize add");

// GCL Save ROI (skip if count is 0)
if (roiManager("count") > 0) {
    roiManager("Save", dir + "Cell_Mask_GCL_ROI.zip");
} else {
    print("ℹ Cell_Mask_GCL: 0 particles → ROI zip save skipped");
}

// GCL-only Results CSV
if (isOpen("Results")) {
    selectWindow("Results");
    saveAs("Results", dir + "Cell_Mask_GCL_Results.csv");
    run("Clear Results");
}

run("Close");
roiManager("Reset");
print("✅ Cell_Mask_GCL.tif Analyze Particles + Cell_Mask_GCL_ROI.zip + Cell_Mask_GCL_Results.csv saved");


// ---------- X-5. Save combined Summary table ----------

summaryTitle = "";
titles = getList("window.titles");
for (i = 0; i < titles.length; i++) {
    if (indexOf(titles[i], "Summary") != -1) {
        summaryTitle = titles[i];
    }
}

if (summaryTitle != "") {
    selectWindow(summaryTitle);
    saveAs("Text", dir + "Cell_Mask_AllRegions_Summary.csv");
    print("✅ Summary table saved as Cell_Mask_AllRegions_Summary.csv");
} else {
    print("⚠️ Summary window not found. Summary CSV save skipped.");
}

print("✅ Entire Cell_Mask + subregion comparison Results/ROI/Summary saved");


// -----------------------------------------------------------
// PART 2. Separate Step12_Opening3.tif (GFAP-) into Hilus / SGZ / GCL
// -----------------------------------------------------------

// ---- 2-1. GFAP-_Hilus.tif ----
open(dir + "Step12_Opening3.tif");
rename("GFAPneg_original");
roiManager("Reset");
roiManager("Open", dir + "Hilus.roi");
roiManager("Select", 0);
run("Clear Outside");
run("Remove Outliers...", "radius=2 threshold=50 which=Bright");
saveAs("Tiff", dir + "GFAP-_Hilus.tif");
run("Close All");
roiManager("Reset");
print("✅ GFAP-_Hilus.tif saved");

// ---- 2-2. GFAP-_SGZ.tif ----
open(dir + "Step12_Opening3.tif");
rename("GFAPneg_original");
roiManager("Reset");
roiManager("Open", dir + "Hilus.roi");
roiManager("Select", 0);
run("Clear");           // Remove Hilus

roiManager("Open", dir + "20px.roi");
roiManager("Select", 1);
run("Clear Outside");   // Keep only SGZ
run("Remove Outliers...", "radius=2 threshold=50 which=Bright");
saveAs("Tiff", dir + "GFAP-_SGZ.tif");
run("Close All");
roiManager("Reset");
print("✅ GFAP-_SGZ.tif saved");

// ---- 2-3. GFAP-_GCL.tif ----
open(dir + "Step12_Opening3.tif");
rename("GFAPneg_original");
roiManager("Reset");
roiManager("Open", dir + "20px.roi");
roiManager("Select", 0);
run("Clear");           // Remove SGZ

roiManager("Open", dir + "GCL.roi");
roiManager("Select", 1);
run("Clear Outside");   // Keep only GCL
run("Remove Outliers...", "radius=2 threshold=50 which=Bright");
saveAs("Tiff", dir + "GFAP-_GCL.tif");
run("Close All");
roiManager("Reset");
print("✅ GFAP-_GCL.tif saved");

// -----------------------------------------------------------
// PART 2-B. GFAP- subregion quantification
// -----------------------------------------------------------

// 0) Clear previous Results / Summary
if (isOpen("Results")) {
    selectWindow("Results");
    run("Close");
}
if (isOpen("Summary")) {
    selectWindow("Summary");
    run("Close");
}
run("Clear Results");

// ---------- G-1. GFAP-_Hilus.tif ----------
open(dir + "GFAP-_Hilus.tif");
roiManager("Reset");
run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 show=Nothing display summarize add");

// Save ROI (skip if count is 0)
if (roiManager("count") > 0) {
    roiManager("Save", dir + "GFAP-_Hilus_ROI.zip");
} else {
    print("ℹ GFAP-_Hilus: 0 particles → ROI zip save skipped");
}

// Save Results
if (isOpen("Results")) {
    selectWindow("Results");
    saveAs("Results", dir + "GFAP-_Hilus_Results.csv");
    run("Clear Results");
}
run("Close");
roiManager("Reset");
print("✅ GFAP-_Hilus Analyze Particles + ROI + Save Results complete");


// ---------- G-2. GFAP-_SGZ.tif ----------
open(dir + "GFAP-_SGZ.tif");
roiManager("Reset");
run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 show=Nothing display summarize add");

// Save ROI (skip if count is 0)
if (roiManager("count") > 0) {
    roiManager("Save", dir + "GFAP-_SGZ_ROI.zip");
} else {
    print("ℹ GFAP-_SGZ: 0 particles → ROI zip save skipped");
}

// Save Results
if (isOpen("Results")) {
    selectWindow("Results");
    saveAs("Results", dir + "GFAP-_SGZ_Results.csv");
    run("Clear Results");
}
run("Close");
roiManager("Reset");
print("✅ GFAP-_SGZ Analyze Particles + ROI + Save Results complete");


// ---------- G-3. GFAP-_GCL.tif ----------
open(dir + "GFAP-_GCL.tif");
roiManager("Reset");
run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 show=Nothing display summarize add");

// Save ROI (skip if count is 0)
if (roiManager("count") > 0) {
    roiManager("Save", dir + "GFAP-_GCL_ROI.zip");
} else {
    print("ℹ GFAP-_GCL: 0 particles → ROI zip save skipped");
}

// Save Results
if (isOpen("Results")) {
    selectWindow("Results");
    saveAs("Results", dir + "GFAP-_GCL_Results.csv");
    run("Clear Results");
}
run("Close");
roiManager("Reset");
print("✅ GFAP-_GCL Analyze Particles + ROI + Save Results complete");


// ---------- G-4. GFAP- Save Summary ----------
summaryTitle = "";
titles = getList("window.titles");
for (i = 0; i < titles.length; i++) {
    if (indexOf(titles[i], "Summary") != -1) {
        summaryTitle = titles[i];
    }
}
if (summaryTitle != "") {
    selectWindow(summaryTitle);
    saveAs("Text", dir + "GFAP-_AllRegions_Summary.csv");
    print("✅ GFAP- Summary saved as GFAP-_AllRegions_Summary.csv");
} else {
    print("⚠️ GFAP- Summary window not found. Summary CSV save skipped.");
}
print("🎉 GFAP- subregion quantification (Hilus/SGZ/GCL) complete!");

// -----------------------------------------------------------
// PART 2-B. GFAP- subregion quantification
// -----------------------------------------------------------
// ---------- G-4. GFAP- Save Summary ----------
// ...


// -----------------------------------------------------------
// PART 3. Cell_Mask_* → Point + Dilation2
// -----------------------------------------------------------

// ---- 3-1. Hilus ----
open(dir + "Cell_Mask_Hilus.tif");
run("Find Maxima...", "prominence=10 output=[Single Points]");
//run("Make Binary");
rename("Cell_Mask_Hilus_Point");
saveAs("Tiff", dir + "Cell_Mask_Hilus_Point.tif");
run("Close All");

open(dir + "Cell_Mask_Hilus_Point.tif");
run("Morphological Filters", "operation=Dilation element=disk radius=2");
run("Watershed");
rename("Point_Dilation2_Cell_Mask_Hilus");
saveAs("Tiff", dir + "Point_Dilation2_Cell_Mask_Hilus.tif");
run("Close All");
print("✅ Cell_Mask_Hilus Point + Dilation2 complete");

// ---- 3-2. SGZ ----
open(dir + "Cell_Mask_SGZ.tif");
run("Find Maxima...", "prominence=10 output=[Single Points]");
//run("Make Binary");
rename("Cell_Mask_SGZ_Point");
saveAs("Tiff", dir + "Cell_Mask_SGZ_Point.tif");
run("Close All");

open(dir + "Cell_Mask_SGZ_Point.tif");
run("Morphological Filters", "operation=Dilation element=disk radius=2");
run("Watershed");
rename("Point_Dilation2_Cell_Mask_SGZ");
saveAs("Tiff", dir + "Point_Dilation2_Cell_Mask_SGZ.tif");
run("Close All");
print("✅ Cell_Mask_SGZ Point + Dilation2 complete");

// ---- 3-3. GCL ----
open(dir + "Cell_Mask_GCL.tif");
run("Find Maxima...", "prominence=10 output=[Single Points]");
//run("Make Binary");
rename("Cell_Mask_GCL_Point");
saveAs("Tiff", dir + "Cell_Mask_GCL_Point.tif");
run("Close All");

open(dir + "Cell_Mask_GCL_Point.tif");
run("Morphological Filters", "operation=Dilation element=disk radius=2");
run("Watershed");
rename("Point_Dilation2_Cell_Mask_GCL");
saveAs("Tiff", dir + "Point_Dilation2_Cell_Mask_GCL.tif");
run("Close All");
print("✅ Cell_Mask_GCL Point + Dilation2 complete");


// -----------------------------------------------------------
// PART 4. GFAP-_Region → Point + Dilation4
// -----------------------------------------------------------

// ---- 4-1. Hilus ----
open(dir + "GFAP-_Hilus.tif");
run("Find Maxima...", "prominence=10 output=[Single Points]");
//run("Make Binary");
rename("GFAP-_Hilus_Point");
saveAs("Tiff", dir + "GFAP-_Hilus_Point.tif");
run("Close All");

open(dir + "GFAP-_Hilus_Point.tif");
run("Morphological Filters", "operation=Dilation element=disk radius=4");
rename("Point_Dilation4_GFAP-_Hilus");
saveAs("Tiff", dir + "Point_Dilation4_GFAP-_Hilus.tif");
run("Close All");
print("✅ GFAP-_Hilus Point + Dilation4 complete");

// ---- 4-2. SGZ ----
open(dir + "GFAP-_SGZ.tif");
run("Find Maxima...", "prominence=10 output=[Single Points]");
//run("Make Binary");
rename("GFAP-_SGZ_Point");
saveAs("Tiff", dir + "GFAP-_SGZ_Point.tif");
run("Close All");

open(dir + "GFAP-_SGZ_Point.tif");
run("Morphological Filters", "operation=Dilation element=disk radius=4");
rename("Point_Dilation4_GFAP-_SGZ");
saveAs("Tiff", dir + "Point_Dilation4_GFAP-_SGZ.tif");
run("Close All");
print("✅ GFAP-_SGZ Point + Dilation4 complete");

// ---- 4-3. GCL ----
open(dir + "GFAP-_GCL.tif");
run("Find Maxima...", "prominence=10 output=[Single Points]");
//run("Make Binary");
rename("GFAP-_GCL_Point");
saveAs("Tiff", dir + "GFAP-_GCL_Point.tif");
run("Close All");

open(dir + "GFAP-_GCL_Point.tif");
run("Morphological Filters", "operation=Dilation element=disk radius=4");
rename("Point_Dilation4_GFAP-_GCL");
saveAs("Tiff", dir + "Point_Dilation4_GFAP-_GCL.tif");
run("Close All");
print("✅ GFAP-_GCL Point + Dilation4 complete");


// -----------------------------------------------------------
// PART 5. GFAP+ calculation + quantification
// -----------------------------------------------------------

// Clear previous GFAP+ Results/Summary
if (isOpen("Results")) {
    selectWindow("Results");
    run("Close");
}
if (isOpen("Summary")) {
    selectWindow("Summary");
    run("Close");
}
run("Clear Results");

// ---- 5-1. Hilus ----
open(dir + "Point_Dilation2_Cell_Mask_Hilus.tif");
open(dir + "Point_Dilation4_GFAP-_Hilus.tif");

run("Image Calculator...", "image1=[Point_Dilation2_Cell_Mask_Hilus.tif] operation=Subtract image2=[Point_Dilation4_GFAP-_Hilus.tif] create");
rename("GFAP+_Hilus_Subtract");
saveAs("Tiff", dir + "GFAP+_Hilus_Subtract.tif");

run("Close All");
open(dir + "GFAP+_Hilus_Subtract.tif");

run("Morphological Filters", "operation=Opening element=disk radius=1");
rename("GFAP+_Hilus");
saveAs("Tiff", dir + "GFAP+_Hilus.tif");

run("Clear Results");
roiManager("Reset");
run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 show=Nothing display summarize add");

// Save Results
if (isOpen("Results")) {
    selectWindow("Results");
    saveAs("Results", dir + "GFAP+_Hilus_Results.csv");
    run("Clear Results");
}

// Save ROI (skip if count is 0)
if (roiManager("count") > 0) {
    roiManager("Save", dir + "GFAP+_Hilus_ROI.zip");
} else {
    print("ℹ GFAP+_Hilus: 0 particles → ROI zip save skipped");
}
roiManager("Reset");
run("Close All");
print("✅ GFAP+_Hilus quantification complete");

// ---- 5-2. SGZ ----
open(dir + "Point_Dilation2_Cell_Mask_SGZ.tif");
open(dir + "Point_Dilation4_GFAP-_SGZ.tif");

run("Image Calculator...", "image1=[Point_Dilation2_Cell_Mask_SGZ.tif] operation=Subtract image2=[Point_Dilation4_GFAP-_SGZ.tif] create");
rename("GFAP+_SGZ_Subtract");
saveAs("Tiff", dir + "GFAP+_SGZ_Subtract.tif");

run("Close All");
open(dir + "GFAP+_SGZ_Subtract.tif");

run("Morphological Filters", "operation=Opening element=disk radius=1");
rename("GFAP+_SGZ");
saveAs("Tiff", dir + "GFAP+_SGZ.tif");

run("Clear Results");
roiManager("Reset");
run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 show=Nothing display summarize add");

// Save Results
if (isOpen("Results")) {
    selectWindow("Results");
    saveAs("Results", dir + "GFAP+_SGZ_Results.csv");
    run("Clear Results");
}

// Save ROI (skip if count is 0)
if (roiManager("count") > 0) {
    roiManager("Save", dir + "GFAP+_SGZ_ROI.zip");
} else {
    print("ℹ GFAP+_SGZ: 0 particles → ROI zip save skipped");
}
roiManager("Reset");
run("Close All");
print("✅ GFAP+_SGZ quantification complete");

// ---- 5-3. GCL ----
open(dir + "Point_Dilation2_Cell_Mask_GCL.tif");
open(dir + "Point_Dilation4_GFAP-_GCL.tif");

run("Image Calculator...", "image1=[Point_Dilation2_Cell_Mask_GCL.tif] operation=Subtract image2=[Point_Dilation4_GFAP-_GCL.tif] create");
rename("GFAP+_GCL_Subtract");
saveAs("Tiff", dir + "GFAP+_GCL_Subtract.tif");

run("Close All");
open(dir + "GFAP+_GCL_Subtract.tif");

run("Morphological Filters", "operation=Opening element=disk radius=1");
rename("GFAP+_GCL");
saveAs("Tiff", dir + "GFAP+_GCL.tif");

run("Clear Results");
roiManager("Reset");
run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 show=Nothing display summarize add");

// Save Results
if (isOpen("Results")) {
    selectWindow("Results");
    saveAs("Results", dir + "GFAP+_GCL_Results.csv");
    run("Clear Results");
}

// Save ROI (skip if count is 0)
if (roiManager("count") > 0) {
    roiManager("Save", dir + "GFAP+_GCL_ROI.zip");
} else {
    print("ℹ GFAP+_GCL: 0 particles → ROI zip save skipped");
}
roiManager("Reset");
run("Close All");
print("✅ GFAP+_GCL quantification complete");


// ---- 5-4. GFAP+ Save Summary ----
summaryTitle = "";
titles = getList("window.titles");
for (i = 0; i < titles.length; i++) {
    if (indexOf(titles[i], "Summary") != -1) {
        summaryTitle = titles[i];
    }
}

if (summaryTitle != "") {
    selectWindow(summaryTitle);
    saveAs("Text", dir + "GFAP+_AllRegions_Summary.csv");
    print("✅ GFAP+ Summary saved as GFAP+_AllRegions_Summary.csv");
} else {
    print("⚠️ GFAP+ Summary window not found. Summary CSV save skipped.");
}

print("🎉 All processes complete!");
```
