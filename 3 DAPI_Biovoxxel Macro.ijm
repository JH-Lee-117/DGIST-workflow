// 3 DAPI_Biovoxxel Macro
// Step 0: Get the current working directory
dir = getDirectory("image");

// Step 1: Morphological Opening
//open(dir + "DAPI.TIF");
run("Morphological Filters", "operation=Opening element=Disk radius=2");
saveAs("Tiff", dir + "Step1_morphological_opening2.tif");
close();

// Step 2: Label Splitter (Apply Recorder syntax as is)
open(dir + "Step1_morphological_opening2.tif");
run("Label Splitter (2D/3D)", "separation=Eroded_Maxima spot_sigma=1 detection_radius=1 stack_slices=1");
saveAs("Tiff", dir + "Step2_Label_splitter.tif");
close();

// Step 3: Separate Label
open(dir + "Step2_Label_splitter.tif");
run("Separate Labels (2D/3D)");
saveAs("Tiff", dir + "Step3_Separated_label.tif");
close();

// Step 4: Threshold
open(dir + "Step3_Separated_label.tif");
run("8-bit");
setThreshold(1, 255);
setOption("BlackBackground", true);
run("Convert to Mask");
saveAs("Tiff", dir + "Step4_Threshold.tif");
close();

// Step 5: Analyze Particles
open(dir + "Step4_Threshold.tif");
run("Analyze Particles...", "size=0-Infinity circularity=0.00-1.00 summarize add");
roiManager("Save", dir + "Roiset.zip");
saveAs("Results", dir + "Summary.csv");

// Step 6: Close all windows
run("Close All");
