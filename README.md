# DGIST workflow

DGIST (Dentate Gyrus Image-based Spatial Quantification Tool) is an ImageJ/Fiji-based workflow for spatial quantification of cells in the dentate gyrus.

The workflow was developed to provide a consistent method for defining dentate gyrus subregions, processing DAPI and marker signals, and quantifying single- and double-positive cells according to their anatomical location.

The analysis covers the subgranular zone (SGZ), granule cell layer (GCL), and hilus.

## 1. Workflow

The DGIST workflow consists of the following steps:

1. Definition of the dentate gyrus and its subregions
2. Processing of DAPI signals
3. Processing of marker-positive signals
4. Identification of single- and double-positive cells
5. Assignment of detected cells to the SGZ, GCL, or hilus
6. Export of regional cell counts and measurements

Marker-positive signals are processed by thresholding and converted into binary masks for subsequent cell classification and quantification.

The workflow is intended for multichannel fluorescence images containing DAPI and multiple marker channels.

## 2. Fiji environment

The workflow was developed and tested using ImageJ/Fiji version 2.16.0/1.54r.

Required software and plugins include:

- ImageJ/Fiji version 2.16.0/1.54r
- MorphoLibJ
- BioVoxxel Toolbox

## 3. Analysis workflow documentation

The analysis procedures and corresponding code explanations are organized according to the following workflow steps:

1. DG region definition
2. DAPI signal processing
3. Marker signal processing
4. Single- and double-positive cell classification
5. Regional quantification and output

Detailed descriptions of each analysis step and the corresponding code are provided in separate documentation files within this repository.

## 4. Basic usage

1. Install Fiji and the required plugins.
2. Open the multichannel fluorescence image in Fiji.
3. Confirm that the image dimensions, channel order, and bit depth are appropriate for the analysis.
4. Open the relevant code document in this repository.
5. Copy the code and paste it into the Fiji macro editor.
6. Run the code in the order described above.
7. Visually inspect the generated ROIs, binary masks, and classified cells.
8. Export the measurements for downstream statistical analysis.

The same image acquisition settings and analysis parameters should be maintained across samples within the same experiment.

## 5. Input images

The workflow was developed using confocal fluorescence images acquired with a 20× objective.

The workflow is intended for multichannel fluorescence microscopy images of the dentate gyrus.

The current implementation was developed for quantifying specific cell populations in adult neurogenesis using two nuclear markers and one process-associated marker. However, the workflow can be adapted for other marker combinations, including additional nuclear markers or multiple process-associated markers, depending on the experimental design.

Recommended conditions include:

- consistent magnification and pixel size;
- identical acquisition settings across experimental groups;
- absence of saturated fluorescence signals;
- clear separation of DAPI and marker channels;
- inclusion of the complete dentate gyrus region required for analysis.

Changes in magnification, image resolution, or acquisition conditions may affect segmentation performance and may require adjustment of analysis parameters.

Detailed imaging conditions and parameter settings are described in the associated manuscript.

## 6. Output

Depending on the analysis step, the workflow generates:

- anatomical ROIs for the SGZ, GCL, and hilus;
- processed DAPI masks;
- marker-positive binary masks;
- single-positive and double-positive cell masks;
- regional cell counts;
- ROI area measurements;
- result tables for downstream analysis.

All processed images and classification results should be visually inspected before the final measurements are used.

## 7. Citation

Please cite the associated publication when using or adapting this workflow:

Lee JH et al. *DGIST: A Standardized Image-Based Spatial Quantification Workflow for Neurogenesis in the Dentate Gyrus*

Further methodological details and validation results are described in the associated manuscript.

## 8. Notes

DGIST is intended to improve the consistency of dentate gyrus image analysis but does not replace visual quality control.

Analysis performance may vary depending on tissue quality, staining intensity, background fluorescence, image resolution, and cell density. Parameter changes should be documented and applied consistently across comparable samples.

This repository may be updated to correct errors, improve documentation, or add additional analysis procedures.
