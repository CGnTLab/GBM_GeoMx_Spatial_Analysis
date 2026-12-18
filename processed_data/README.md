# Data (password protected)

`GBM_GeoMx_data.7z` holds the study data:

- `roi_expression_data/`: gene expression per ROI from the GeoMx DSP export (raw counts for 24 ROIs, Q3-normalised and log2 Q3-normalised expression for the 23 ROIs that passed QC) and the ROI annotation.
- `processed_results/`: outputs of analysis steps 01-08 for comparisons C1-C3 (QC, differential expression, GSEA, cell-type deconvolution, PROGENy scores, BulkSignalR ligand-receptor pairs).

The archive's README lists every file.

The archive is encrypted (7z, AES-256). The password is shared by the lead contact (Saran Kumar, ksaran@iitd.ac.in) on reasonable request, subject to institutional ethics approval and a data use agreement. Please state your name, institution and the purpose of use.

To open it: `7z x GBM_GeoMx_data.7z` (7-Zip on Windows, `p7zip` on Linux and macOS), then enter the password.
