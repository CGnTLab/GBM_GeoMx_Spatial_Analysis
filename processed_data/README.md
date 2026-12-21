# Processed data 🔒

**Paper:** Spatial transcriptomics of matched primary and recurrent glioblastoma from Indian patients reveals myeloid-inflammatory remodeling and a hypoxic lipid-associated macrophage niche

**Paper DOI:** the link will be given after publication.

The processed gene expression data are in one locked file, [`GBM_GeoMx_gene_expression.7z`](GBM_GeoMx_gene_expression.7z) (1.6 MB, 2 data files, 7z with AES-256 encryption). The file names and values cannot be read without the password. This page describes both files so that you can see what is available before you request access.

- [How to request access](#how-to-request-access)
- [Samples](#samples)
- [Files](#files)

## How to request access

We are happy to share the data for academic research.

1. Email the data access contact, Subashani Singh (bt23resch11018@iith.ac.in), with the subject "GBM GeoMx data request".
2. In the email, please give your name, position and institution, and a short description of how you plan to use the data.
3. Because the data come from patient tissue, access is given subject to institutional ethics approval and a data use agreement. We may ask for a copy of your ethics approval.
4. Once the request is approved, we will send you the password by email.
5. Open the archive with `7z x GBM_GeoMx_gene_expression.7z` (7-Zip on Windows, `p7zip` on Linux and macOS) and enter the password.

When you use the data, please do not share them or the password with others, and please cite the paper (the DOI link will be given after publication). The raw GeoMx data (DCC files) can also be requested from the data access contact.

## Samples

GeoMx DSP Human Whole Transcriptome Atlas, 24 ROIs from two patients (Pt1, Pt2), each with a primary (pGBM) and a recurrent (rGBM) tumour. 23 ROIs passed QC. Each tissue core has ROIs from both niches: GLUT1+ and GLUT1−.

| Core | Patient | Tumour | GLUT1+ ROIs | GLUT1− ROIs |
|---|---|---|---|---|
| 3 | Pt1 | Primary | 4 | 3 (+1 removed in QC) |
| 4 | Pt1 | Recurrent | 3 | 3 |
| 4_2 | Pt1 | Recurrent | 1 | 1 |
| 5 | Pt2 | Primary | 2 | 2 |
| 6 | Pt2 | Recurrent | 2 | 2 |
| **Total (after QC)** | | | **12** | **11** |

Columns are GeoMx ROI IDs (for example `DSP-1001660038140-A-C06`). The files contain no patient names or other identifiers.

## Files

| File | Genes x ROIs | Contents |
|---|---|---|
| `filtered_counts.xlsx` | 5,925 x 23 | Gene counts after ROI and gene QC |
| `log2_q3_expression.xlsx` | 5,925 x 23 | log2 Q3-normalised expression, used in the analysis |
