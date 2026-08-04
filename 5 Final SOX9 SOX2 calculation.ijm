//5 SOX2 counting Macro
// ===== New Macro Workflow with SOX2 in filenames =====

// Step 0: Get the current directory and filename
dir = getDirectory("image");
origTitle = getTitle();
print(">>> Macro started. dir=" + dir + " , file=" + origTitle);

// -----------------------------------------------------------
// Step 1: Duplicate
run("Duplicate...", "title=Step1_duplicate SOX2");
saveAs("Tiff", dir + "Step1_duplicate SOX2.tif");

// -----------------------------------------------------------
// Step 2: Gaussian Blur (sigma=10)
run("Gaussian Blur...", "sigma=10");
saveAs("Tiff", dir + "Step2_GB10 SOX2.tif");

// -----------------------------------------------------------
// Step 3: Image Calculator (Subtract)  // Step1 - Step2
open(dir + "Step1_duplicate SOX2.tif");
title1 = getTitle();
open(dir + "Step2_GB10 SOX2.tif");
title2 = getTitle();
imageCalculator("Subtract create", title1, title2);
selectWindow("Result of " + title1);
rename("Step3_subtract SOX2");
saveAs("Tiff", dir + "Step3_subtract SOX2.tif");
close();

// -----------------------------------------------------------
// Step 4: Subtract Background (rolling=1, sliding paraboloid applied)
open(dir + "Step3_subtract SOX2.tif");
run("Subtract Background...", "rolling=1 sliding");
saveAs("Tiff", dir + "Step4_subtractBG SOX2.tif");
close();

// -----------------------------------------------------------
// Step 5: Threshold (Default, 49–255)
open(dir + "Step4_subtractBG SOX2.tif");
// Convert to 8-bit
run("8-bit");
// Apply Threshold
setOption("BlackBackground", true);
setAutoThreshold("Default");
setThreshold(49, 255);
run("Convert to Mask");
saveAs("Tiff", dir + "Step5_Threshold 49,255 SOX2.tif");
close();

// -----------------------------------------------------------
// Step 6: AND with DAPI (use Step5 result)
open(dir + "DAPI Threshold.tif");
dapiTitle = getTitle();
open(dir + "Step5_Threshold 49,255 SOX2.tif");
thrTitle = getTitle();

imageCalculator("AND create", thrTitle, dapiTitle);
selectWindow("Result of " + thrTitle);
run("Make Binary");
rename("Step6_AND SOX2");
saveAs("Tiff", dir + "Step6_AND SOX2.tif");
close();

// -----------------------------------------------------------
// Step 7: Morphological filtering + Watershed
open(dir + "Step6_AND SOX2.tif");
run("Make Binary");

// Remove debris & separate (adjust radius if needed)
run("Morphological Filters", "operation=Opening element=Disk radius=1");
run("Morphological Filters", "operation=Opening element=Disk radius=1");
run("Morphological Filters", "operation=Dilation element=Disk radius=1"); 
//run("Morphological Filters", "operation=Dilation element=Disk radius=1");
run("Watershed");

// Save Mask file
saveAs("Tiff", dir + "Step7_Mask SOX2.tif");

// -----------------------------------------------------------
// Step 8: Analyze Particles
run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 summarize add");
roiManager("Save", dir + "Roiset SOX2.zip");
saveAs("Results", dir + "Summary SOX2.csv");
run("Close All");


//5 SOX9 counting Macro
// ===== New Macro Workflow with SOX9 in filenames =====

// -----------------------------------------------------------
// Step 1: Duplicate

// Find file automatically
file1 = dir + "Hilus_SOX9.tif";
file2 = dir + "SGZ_SOX9.tif";
file3 = dir + "GCL_SOX9.tif";

if (File.exists(file1)) open(file1);
else if (File.exists(file2)) open(file2);
else if (File.exists(file3)) open(file3);
else exit("❌ No SOX9 image file found.");

// Same steps below
run("Duplicate...", "title=Step1_duplicate SOX9");
saveAs("Tiff", dir + "Step1_duplicate SOX9.tif");

run("Duplicate...", "title=Step1_duplicate SOX9");
saveAs("Tiff", dir + "Step1_duplicate SOX9.tif");

// -----------------------------------------------------------
// Step 2: Gaussian Blur (sigma=10)
run("Gaussian Blur...", "sigma=10");
saveAs("Tiff", dir + "Step2_GB10 SOX9.tif");

// -----------------------------------------------------------
// Step 3: Image Calculator (Subtract)  // Step1 - Step2
open(dir + "Step1_duplicate SOX9.tif");
title1 = getTitle();
open(dir + "Step2_GB10 SOX9.tif");
title2 = getTitle();
imageCalculator("Subtract create", title1, title2);
selectWindow("Result of " + title1);
rename("Step3_subtract SOX9");
saveAs("Tiff", dir + "Step3_subtract SOX9.tif");
close();

// -----------------------------------------------------------
// Step 4: Subtract Background (rolling=1, sliding paraboloid applied)
open(dir + "Step3_subtract SOX9.tif");
run("Subtract Background...", "rolling=1 sliding");
saveAs("Tiff", dir + "Step4_subtractBG SOX9.tif");
close();

// -----------------------------------------------------------
// Step 5: Threshold (Default, 49–255)
open(dir + "Step4_subtractBG SOX9.tif");
// Convert to 8-bit
run("8-bit");
// Apply Threshold
setOption("BlackBackground", true);
setAutoThreshold("Default");
setThreshold(49, 255);
run("Convert to Mask");
saveAs("Tiff", dir + "Step5_Threshold 49,255 SOX9.tif");
close();

// -----------------------------------------------------------
// Step 6: AND with DAPI (use Step5 result)
open(dir + "DAPI Threshold.tif");
dapiTitle = getTitle();
open(dir + "Step5_Threshold 49,255 SOX9.tif");
thrTitle = getTitle();

imageCalculator("AND create", thrTitle, dapiTitle);
selectWindow("Result of " + thrTitle);
rename("Step6_AND SOX9");
saveAs("Tiff", dir + "Step6_AND SOX9.tif");
close();

// -----------------------------------------------------------
// Step 7: Morphological filtering + Watershed
open(dir + "Step6_AND SOX9.tif");
run("Make Binary");

// Remove debris & separate (adjust radius if needed)
run("Morphological Filters", "operation=Opening element=Disk radius=1");
run("Morphological Filters", "operation=Opening element=Disk radius=1");
run("Morphological Filters", "operation=Dilation element=Disk radius=1"); 
//run("Morphological Filters", "operation=Dilation element=Disk radius=1");
run("Watershed");

// Save Mask file
saveAs("Tiff", dir + "Step7_Mask SOX9.tif");

// -----------------------------------------------------------
// Step 8: Analyze Particles
run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 summarize add");
roiManager("Save", dir + "Roiset SOX9.zip");
saveAs("Results", dir + "Summary SOX9.csv");
run("Close All");


//7. SOX2 SOX9 calculation.ijm
// ===== SOX2 / SOX9 combination Workflow =====
//dir = getDirectory("image");
//origTitle = getTitle();
//print(">>> SOX2 / SOX9 combination analysis macro started. dir=" + dir);
// -----------------------------------------------------------
// SOX2+ SOX9+ (AND)
// -----------------------------------------------------------
print(">>> SOX2+ SOX9+ analysis started");
// Open original files
open(dir + "Step7_Mask SOX2.tif"); title1 = getTitle();
open(dir + "Step7_Mask SOX9.tif"); title2 = getTitle();

// SOX2 → Morphological Dilation (r=1)
selectWindow(title1);
//run("Morphological Filters", "operation=Dilation element=Disk radius=1");
saveAs("Tiff", dir + "SOX2 AND mask dilation1.tif");
close();
// SOX9 → Morphological Dilation (r=1)
selectWindow(title2);
//run("Morphological Filters", "operation=Dilation element=Disk radius=1");
saveAs("Tiff", dir + "SOX9 AND mask dilation1.tif");
close();
// Reopen dilation1 files
open(dir + "SOX2 AND mask dilation1.tif"); title1 = getTitle();
open(dir + "SOX9 AND mask dilation1.tif"); title2 = getTitle();

// AND operation
imageCalculator("AND create", title1, title2);
selectWindow("Result of " + title1);
rename("SOX2+ SOX9+");

// Remove debris
run("Make Binary"); 
run("Morphological Filters", "operation=Opening element=Disk radius=1");
run("Watershed");

saveAs("Tiff", dir + "SOX2+ SOX9+.tif");

// ROI analysis
if (!isOpen("ROI Manager")) run("ROI Manager...");
roiManager("Reset");
run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 summarize add");
roiManager("Save", dir + "roiset SOX2+ SOX9+.zip");
saveAs("Results", dir + "Summary SOX2+ SOX9+.csv");

// Dilate AND result → save
run("Morphological Filters", "operation=Dilation element=Disk radius=1");
saveAs("Tiff", dir + "SOX2+ SOX9+ dilation1.tif");

// Clean up
run("Close All");
if (isOpen("Results")) close("Results");
if (isOpen("ROI Manager")) roiManager("Reset");
// -----------------------------------------------------------
// SOX2+ SOX9- (SOX2 only)
// -----------------------------------------------------------
print(">>> SOX2+ SOX9- analysis started");
// Open files
open(dir + "Step7_Mask SOX2.tif"); title1 = getTitle(); // SOX2 original
open(dir + "SOX2+ SOX9+ dilation1.tif"); title2 = getTitle(); // Double dilated
// Subtract (SOX2 - Double_dilated)
imageCalculator("Subtract create", title1, title2);
selectWindow("Result of " + title1);
rename("SOX2+ SOX9-");
// Remove debris
run("Morphological Filters", "operation=Opening element=Disk radius=1");
run("Watershed");
// Save
saveAs("Tiff", dir + "SOX2+ SOX9-.tif");
// ROI analysis
if (!isOpen("ROI Manager")) run("ROI Manager...");
roiManager("Reset");
run("Analyze Particles...", "size=0-Infinity circularity=0.60-1.00 summarize add");
roiManager("Save", dir + "roiset SOX2+ SOX9-.zip");
saveAs("Results", dir + "Summary SOX2+ SOX9-.csv");
// Clean up
run("Close All");
if (isOpen("Results")) close("Results");
if (isOpen("ROI Manager")) roiManager("Reset");
// -----------------------------------------------------------
// SOX2- SOX9+ (SOX9 only)
// -----------------------------------------------------------
print(">>> SOX2- SOX9+ analysis started");
// Open files
open(dir + "Step7_Mask SOX9.tif"); title1 = getTitle(); // SOX9 original
open(dir + "SOX2+ SOX9+ dilation1.tif"); title2 = getTitle(); // Double dilated
// Subtract (SOX9 - Double_dilated)
imageCalculator("Subtract create", title1, title2);
selectWindow("Result of " + title1);
rename("SOX2- SOX9+");
// Remove debris
run("Morphological Filters", "operation=Opening element=Disk radius=1");
run("Watershed");
// Save
saveAs("Tiff", dir + "SOX2- SOX9+.tif");
// ROI analysis
if (!isOpen("ROI Manager")) run("ROI Manager...");
roiManager("Reset");
run("Analyze Particles...", "size=0-Infinity circularity=0.60-1.00 summarize add");
roiManager("Save", dir + "roiset SOX2- SOX9+.zip");
saveAs("Results", dir + "Summary SOX2- SOX9+.csv");
// Clean up
run("Close All");
if (isOpen("Results")) close("Results");
if (isOpen("ROI Manager")) roiManager("Reset");
print("🎉 SOX2 / SOX9 combination analysis macro complete!");


// ===== AFTER: BOTH outline-based regression correction & counting =====
print(">>> BOTH(=SOX2∧SOX9) OUTLINE creation and correction started");

// -----------------------------------------------------------
// 1) Create BOTH OUTLINE (filename: BOTH_OUTLINE.tif)
open(dir + "SOX2+ SOX9+.tif");
run("Make Binary");
run("Outline");
// To thicken the boundary if needed: uncomment → run("Dilate");
saveAs("Tiff", dir + "BOTH_OUTLINE.tif");
close();

// -----------------------------------------------------------
// 2) SOX9 correction: S9 − OUTLINE → Opening(r=1) → count
print(">>> SOX9 correction/counting");
open(dir + "Step7_Mask SOX9.tif");
open(dir + "BOTH_OUTLINE.tif");

// Remove only OUTLINE from S9 (cut)
imageCalculator("Subtract create", "Step7_Mask SOX9.tif", "BOTH_OUTLINE.tif");
selectWindow("Result of Step7_Mask SOX9.tif");
saveAs("Tiff", dir + "Corrected Mask_SOX9.tif");

// Ensure Binary + remove debris (r=1 once)
run("Make Binary");
run("Morphological Filters", "operation=Opening element=Disk radius=1");
saveAs("Tiff", dir + "Corrected Mask2_SOX9.tif");

// Count & save ROI
if (!isOpen("ROI Manager")) run("ROI Manager...");
roiManager("Reset");
run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 summarize add");
roiManager("Save", dir + "roiset corrected SOX9.zip");
saveAs("Results", dir + "Summary corrected SOX9.csv");

// Clean up
run("Close All");
if (isOpen("Results")) close("Results");
if (isOpen("ROI Manager")) roiManager("Reset");

// -----------------------------------------------------------
// 3) SOX2 correction: S2 − OUTLINE → Opening(r=1) → count
print(">>> SOX2 correction/counting");
open(dir + "Step7_Mask SOX2.tif");
open(dir + "BOTH_OUTLINE.tif");

// Remove only OUTLINE from S2 (cut)
imageCalculator("Subtract create", "Step7_Mask SOX2.tif", "BOTH_OUTLINE.tif");
selectWindow("Result of Step7_Mask SOX2.tif");
saveAs("Tiff", dir + "Corrected Mask_SOX2.tif");

// Ensure Binary + remove debris (r=1 once)
run("Make Binary");
run("Morphological Filters", "operation=Opening element=Disk radius=1");
saveAs("Tiff", dir + "Corrected Mask2_SOX2.tif");

// Count & save ROI
if (!isOpen("ROI Manager")) run("ROI Manager...");
roiManager("Reset");
run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 summarize add");
roiManager("Save", dir + "roiset corrected SOX2.zip");
saveAs("Results", dir + "Summary corrected SOX2.csv");

// Clean up
run("Close All");
if (isOpen("Results")) close("Results");
if (isOpen("ROI Manager")) roiManager("Reset");

print("Regression correction complete: Corrected Mask2_SOX9/SOX2, Summary/ROI saved");
