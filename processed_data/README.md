# Data (locked) 🔒

`GBM_GeoMx_data.7z` holds the study data:

- `roi_expression_data/`: gene expression per ROI from the GeoMx DSP export (raw counts for 24 ROIs, Q3-normalised and log2 Q3-normalised expression for the 23 ROIs that passed QC) and the ROI annotation.
- `processed_results/`: outputs of analysis steps 01-08 for comparisons C1-C3 (QC, differential expression, GSEA, cell-type deconvolution, PROGENy scores, BulkSignalR ligand-receptor pairs).

The archive's README lists every file.

The archive is encrypted (7z, AES-256). We are happy to share the data for academic research. To request access, please email the lead contact, Saran Kumar (ksaran@iitd.ac.in), with your name, institution and a short note on how you plan to use the data. Because the data come from patient tissue, access is given subject to institutional ethics approval and a data use agreement. Once the request is approved, we will send you the password.

To open it: `7z x GBM_GeoMx_data.7z` (7-Zip on Windows, `p7zip` on Linux and macOS), then enter the password.
