// =============================
//  SOX2/SOX9 TOTAL CELL MASK +
//  GFAP CO-LOC PIPELINE MACRO
// =============================

// ---- Select base folder ----
dir = getDirectory("image");
origTitle = getTitle();
dot = lastIndexOf(origTitle, ".");
baseName = substring(origTitle, 0, dot);

// =======================================================
// PART 1. Create Total Cell Mask from 3 currently open masks
// =======================================================

names = getList("image.titles");
if (names.length != 3) exit("Need exactly 3 open images for total cell mask.");

// Rename 3 windows to A1, A2, A3
selectWindow(names[0]); rename("A1");
selectWindow(names[1]); rename("A2");
selectWindow(names[2]); rename("A3");

// A1 + A2 → A12
run("Image Calculator...", "image1=A1 operation=Add image2=A2 create");
rename("A12");

// A12 + A3 → Cell_Mask
run("Image Calculator...", "image1=A12 operation=Add image2=A3 create");
rename("Cell_Mask");

// Save total cell mask

// (1) Resize to 2856 x 1038 (apply only to 3 BY 1 montage images) Menu: Image ▸ Adjust ▸ Size...
// (2) Set the pixel size to match GFAP Menu: Analyze ▸ Set Scale...
// pixel width = pixel height = 0.0033333 inch
//run("Size...", "width=2856 height=1038 depth=1 interpolation=None");
//run("Set Scale...", "distance=0 known=0 pixel=0.0033333 unit=inch");
run("Make Binary");
saveAs("Tiff", dir + "Cell_Mask.tif");

// Close intermediate images if desired (optional)
close("A1");
close("A2");
close("A3");
close("A12");

// =======================================================
// PART 2. GFAP pipeline
// Step1~Step13
// =======================================================

// ---------- Step1: GFAP Subtract Background ----------
open(dir + "GFAP.tif");
rename("GFAP_raw");

selectWindow("GFAP_raw");
// radius=5, sliding paraboloid
run("Subtract Background...", "rolling=5 sliding");
// Adjust by removing/adding the stack option if needed
saveAs("Tiff", dir + "Step1_GFAP_sub.tif");

// ---------- Step2: Split Channels & use only the Green channel ----------
run("Split Channels");
// Close the original composite because it is no longer needed (if open)
if (isOpen("GFAP_raw")) close("GFAP_raw");

// Find the window containing "green" in the channel list
titles = getList("image.titles");
greenTitle = "";
for (i = 0; i < titles.length; i++) {
    if (indexOf(titles[i], "green") != -1 || indexOf(titles[i], "Green") != -1) {
        greenTitle = titles[i];
    }
}
// Show an error if not found
if (greenTitle == "") exit("Cannot find GFAP green channel. Check channel names.");

// Rename the Green channel to Step2_GFAP_grey
selectWindow(greenTitle);
rename("Step2_GFAP_grey");
saveAs("Tiff", dir + "Step2_GFAP_grey.tif");

// ---------- Step3: Threshold → Binary Mask ----------
//selectWindow("Step2_GFAP_grey");
// Example: 30~255, dark background
setThreshold(30, 255);
// The 15-bit histogram option is a GUI option, so it is omitted here. Add it with Recorder if needed
run("Convert to Mask");
rename("Step3_GFAP_Threshold");
saveAs("Tiff", dir + "Step3_GFAP_Threshold.tif");

// ---------- Step4: Directional Filtering (MorphoLibJ) ----------
//selectWindow("Step3_GFAP_Threshold");
// MorphoLibJ > Directional Filtering
// (Check the exact string with Recorder and modify if needed)
run("Directional Filtering", "operation=Max filter=Opening radius=10 directions=32");
rename("Step4_GFAP_D_filter");
saveAs("Tiff", dir + "Step4_GFAP_D_filter.tif");

// ---------- Step5: Skeletonize ----------
//selectWindow("Step4_GFAP_D_filter");
run("Skeletonize (2D/3D)");
rename("Step5_GFAP_Skeleton");
saveAs("Tiff", dir + "Step5_GFAP_Skeleton.tif");

// ---------- Step6-1: Dilation radius=1 ----------
//selectWindow("Step5_GFAP_Skeleton");
run("Morphological Filters", "operation=Dilation element=Diamond radius=1");
rename("Step6_GFAP_Dilation1");
saveAs("Tiff", dir + "Step6_GFAP_Dilation1.tif");

// ---------- Step6-2: Dilation radius=5 ----------
//selectWindow("Step5_GFAP_Skeleton");
// Start again from the skeleton (reopen if needed)
if (!isOpen("Step5_GFAP_Skeleton")) {
    open(dir + "Step5_GFAP_Skeleton.tif");
    rename("Step5_GFAP_Skeleton");
}
run("Morphological Filters", "operation=Dilation element=Diamond radius=5");
rename("Step6_GFAP_Dilation3");
saveAs("Tiff", dir + "Step6_GFAP_Dilation5.tif");
run("Close All");

// ---------- Step7: Apply Green LUT ----------
//selectWindow("Step6_GFAP_Dilation1");
open(dir + "Step6_GFAP_Dilation1.tif");
run("Green");
rename("Step6_GFAP_Dilation1_Green");
saveAs("Tiff", dir + "Step6_GFAP_Dilation1_Green.tif");
run("Close All");

open(dir + "Step6_GFAP_Dilation5.tif");
run("Green");
rename("Step6_GFAP_Dilation3_Green");
saveAs("Tiff", dir + "Step6_GFAP_Dilation5_Green.tif");
run("Close All");

// ---------- Step8: Cell Mask Magenta LUT ----------
open(dir + "Cell_Mask.tif");
rename("Cell_Mask");
run("Magenta");
rename("Step8_CellMask_Magenta");
saveAs("Tiff", dir + "Step8_CellMask_Magenta.tif");
run("Close All");

// ---------- Step9: Overlay (GFAP_Dilation1_Green + CellMask_Magenta) ----------
open(dir + "Step6_GFAP_Dilation1_Green.tif");
rename("Step6_GFAP_Dilation1_Green");

open(dir + "Step8_CellMask_Magenta.tif");
rename("Step8_CellMask_Magenta");

// OVerlay (with "Step6_GFAP_Dilation1_Green" as the background)
selectWindow("Step6_GFAP_Dilation1_Green");
run("Add Image...", "image=Step8_CellMask_Magenta x=0 y=0 opacity=100 zero");
Overlay.flatten;
rename("Step9_Overlay");
saveAs("Tiff", dir + "Step9_Overlay.tif");
run("Close All");

// ---------- Step10: Total Mask (GFAP_Dilation1 + Cell_Mask) ----------
open(dir + "Step6_GFAP_Dilation1.tif");
rename("Step6_GFAP_Dilation1");
open(dir + "Cell_Mask.tif");
rename("Cell_Mask");

// Add operation
run("Image Calculator...", "image1=Step6_GFAP_Dilation1 operation=Add image2=Cell_Mask create");
rename("Step10_Total_Mask");
saveAs("Tiff", dir + "Step10_Total_Mask.tif");
run("Close All");

// ---------- Step11: Step10_Total_Mask - GFAP_Dilation3 ----------
open(dir + "Step10_Total_Mask.tif");
rename("Step10_Total_Mask");
open(dir + "Step6_GFAP_Dilation5.tif");
rename("Step6_GFAP_Dilation5");

// Subtract operation
run("Image Calculator...", "image1=Step10_Total_Mask operation=Subtract image2=Step6_GFAP_Dilation5 create");
rename("Step11_Subtract");
saveAs("Tiff", dir + "Step11_Subtract.tif");

// ---------- Step12: Opening (disk, radius=3) ----------
//selectWindow("Step11_Subtract");
run("Morphological Filters", "operation=Opening element=disk radius=3");
rename("Step12_Opening3");
saveAs("Tiff", dir + "Step12_Opening3.tif");
run("Close All");

// ---------- Counting cell which is outside of GFAP area: Analyze Particles ----------
open(dir + "Step12_Opening3.tif");

// Set measurement options if needed (modify if desired)
//run("Set Measurements...", "area mean centroid redirect=None decimal=3");

// Reset ROI Manager
roiManager("Reset");

// Analyze Particles (adjust size / circularity as needed)
run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 summarize add");

// Save ROI and summary
roiManager("Save", dir + "GFAP_roiset.zip");
saveAs("Results", dir + "GFAP_summary.csv");

// ----------Validation: GFAP with cell outside of GFAP
open(dir + "Step6_GFAP_Dilation1_Green.tif");
rename("Step6_GFAP_Dilation1_Green");

open(dir + "Step12_Opening3.tif");
rename("Step12_Opening3");

// Overlay (with "Step6_GFAP_Dilation1_Green" as the background)
selectWindow("Step6_GFAP_Dilation1_Green");
run("Add Image...", "image=Step12_Opening3 x=0 y=0 opacity=100 zero");
Overlay.flatten;
rename("Step13_Validation");
saveAs("Tiff", dir + "Step13_Validation");
run("Close All");

// End
print("Macro finished.");
