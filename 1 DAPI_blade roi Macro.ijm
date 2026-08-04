// ===== 1 DAPI_blade roi Macro =====
// Run on the currently open image

dir = getDirectory("image");
origTitle = getTitle();   // Example: DAPI.tif
dot = lastIndexOf(origTitle, ".");
baseName = substring(origTitle, 0, dot);

// 1. Gaussian Blur 75
run("Duplicate...", "title=Blur75");
run("Gaussian Blur...", "sigma=75");
saveAs("Tiff", dir + "Step2_Blur75.tif");

// 2. Subtract (Original - Blur75)
imageCalculator("Subtract create", origTitle, "Step2_Blur75.tif");
saveAs("Tiff", dir + "Step3_Subtract.tif");

// 3. Enhance Contrast
run("Enhance Contrast...", "saturated=0.35 normalize equalize");
saveAs("Tiff", dir + "Step4_EnhanceContrast.tif");

// 4. Split Channels and save only the Blue channel
run("Split Channels");
n = nImages();   // Number of open windows
selectImage(n);  // Last window (usually Blue)
rename("Step5_Blue");
saveAs("Tiff", dir + "Step5_Blue.tif");

// 5. Threshold (Default + min=70)
setAutoThreshold("Default");
setThreshold(70, 65535);
run("Convert to Mask");
saveAs("Tiff", dir + "Step6_Threshold70.tif");

// 6. Close all windows
run("Close All");

// Reopen the Step6 result
open(dir + "Step6_Threshold70.tif");

// Set scale to pixels
run("Set Scale...", "distance=0 known=0 pixel=1 unit=pixel");

// Find particles larger than 5000 px^2 and add them to ROI Manager
run("Analyze Particles...", "size=7000-Infinity show=Nothing add");

// Check ROI count
roiCount = roiManager("count");

if (roiCount > 0) {
    maxArea = 0;
    maxIndex = -1;

    // Check areas in the Results table
    for (i = 0; i < roiCount; i++) {
        area = getResult("Area", i);
        if (area > maxArea) {
            maxArea = area;
            maxIndex = i;
        }
    }

    // Run only if an ROI exists
    if (maxIndex >= 0) {
        roiManager("Select", maxIndex);
        roiManager("Deselect");
        roiManager("Delete");      // Delete all ROIs
        roiManager("Add");         // Add only the largest ROI
        print("✅ Kept only the largest ROI (area=" + maxArea + ").");
    }
} else {
    print("⚠️ No ROI was created. Check the condition (size >= 5000 px^2).");
}

// Close the Results window
if (isOpen("Results")) {
    close("Results");
}

// Save ROI
      roiManager("Save", dir + "blade.roi");

// Show ROI Manager
roiManager("Show All");

// 6. Close all windows
run("Close All");
