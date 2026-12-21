# Processed data 🔒

**Paper:** Spatial transcriptomics of matched primary and recurrent glioblastoma from Indian patients reveals myeloid-inflammatory remodeling and a hypoxic lipid-associated macrophage niche

**Paper DOI:** the link will be given after publication.

**The data are available on request.** Because the data come from patient tissue, they are shared by the data access contact. [`dummy_gene_expression.csv`](dummy_gene_expression.csv) in this folder shows the file layout with placeholder gene and ROI names and values.

- [How to request access](#how-to-request-access)
- [Samples](#samples)
- [Files](#files)

## How to request access

We are happy to share the data for academic research.

1. Email the data access contact, Subashani Singh (bt23resch11018@iith.ac.in), with the subject "GBM GeoMx data request".
2. In the email, please give your name, position and institution, and a short description of how you plan to use the data.
3. Because the data come from patient tissue, access is given subject to institutional ethics approval and a data use agreement. We may ask for a copy of your ethics approval.
4. Once the request is approved, the data access contact will send you the data.

When you use the data, please do not share them with others, and please cite the paper (the DOI link will be given after publication). The raw GeoMx data (DCC files) can also be requested from the data access contact.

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

| File | Contents |
|---|---|
| `filtered_counts.xlsx` | Gene counts after ROI and gene QC (genes x 23 ROIs) |
| `log2_q3_expression.xlsx` | log2 Q3-normalised expression, used in the analysis (genes x 23 ROIs) |
| `dummy_gene_expression.csv` (in this folder) | Dummy file only: placeholder names, no real values |
