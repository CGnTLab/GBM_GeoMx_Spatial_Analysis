# Data 🔒

All study data are in one locked file, [`GBM_GeoMx_data.7z`](GBM_GeoMx_data.7z) (7.6 MB, 46 data files, 7z with AES-256 encryption). The file names and values cannot be read without the password. This page describes every file in the archive so that you can see what is available before you request access.

- [How to request access](#how-to-request-access)
- [Samples](#samples)
- [ROI expression data](#roi-expression-data)
- [Processed results](#processed-results)

## How to request access

We are happy to share the data for academic research.

1. Email the lead contact, Saran Kumar (ksaran@iitd.ac.in), with the subject "GBM GeoMx data request".
2. In the email, please give your name, position and institution, a short description of how you plan to use the data, and the files or folders you need (or "all").
3. Because the data come from patient tissue, access is given subject to institutional ethics approval and a data use agreement. We may ask for a copy of your ethics approval.
4. Once the request is approved, we will send you the password by email.
5. Open the archive with `7z x GBM_GeoMx_data.7z` (7-Zip on Windows, `p7zip` on Linux and macOS) and enter the password.

When you use the data, please do not share them or the password with others, and please cite the paper (reference to be added on publication). The raw GeoMx DCC files are not in the archive and can also be requested from the lead contact.

## Samples

GeoMx DSP Human Whole Transcriptome Atlas, 24 ROIs from two patients (Pt1, Pt2), each with a primary (pGBM) and a recurrent (rGBM) tumour. 23 ROIs passed QC. Each tissue core has ROIs from both niches: GLUT1+ (labelled `Glut+` in the files) and GLUT1− (labelled `panCK+`).

| Core | Patient | Tumour | GLUT1+ ROIs | GLUT1− ROIs |
|---|---|---|---|---|
| 3 | Pt1 | Primary | 4 | 3 (+1 removed in QC) |
| 4 | Pt1 | Recurrent | 3 | 3 |
| 4_2 | Pt1 | Recurrent | 1 | 1 |
| 5 | Pt2 | Primary | 2 | 2 |
| 6 | Pt2 | Recurrent | 2 | 2 |
| **Total (after QC)** | | | **12** | **11** |

Sample IDs are GeoMx ROI IDs (for example `DSP-1001660038140-A-C06`). The files contain no patient names or other identifiers.

## ROI expression data

Folder `roi_expression_data/`: gene expression per ROI from the GeoMx DSP data analysis. Genes are in rows and ROIs in columns.

| File | Rows x columns | Contents |
|---|---|---|
| `raw_counts_all_ROIs.xlsx` | 18,677 genes x 24 ROIs | Raw counts for all ROIs, before QC |
| `Q3_normalised.xlsx` | 10,236 genes x 23 ROIs | Q3-normalised expression for the ROIs that passed QC |
| `log2_Q3_normalised.xlsx` | 10,236 genes x 23 ROIs | log2 of the Q3-normalised expression |
| `roi_annotation.xlsx` | 24 ROIs | Sample_ID, Patient_ID (tissue core), Biological_Group (`One_Surg` = primary, `Two_Surg` = recurrent), Niche, ROI_Number |

## Processed results

Folder `processed_results/`: the output of analysis steps 01-08 in this repository. Three comparisons are used. Fold changes and score differences are always test minus reference.

| ID | Question | Test (n) | Reference (n) |
|---|---|---|---|
| C1 | Recurrent vs primary, all ROIs | rGBM (12) | pGBM (11) |
| C2 | GLUT1+ vs GLUT1− in primary tumours | GLUT1+ (6) | GLUT1− (5) |
| C3 | GLUT1+ vs GLUT1− in recurrent tumours | GLUT1+ (6) | GLUT1− (6) |

### `qc/` (step 1)

| File | Rows x columns | Contents |
|---|---|---|
| `filtered_counts.xlsx` | 5,925 genes x 23 ROIs | Counts after ROI and gene QC |
| `log2_q3_expression.xlsx` | 5,925 genes x 23 ROIs | log2 Q3-normalised expression used in the analysis |
| `samples.csv` | 23 ROIs | SampleID, Block (core), Condition, Niche |
| `segment_qc_flags.csv` | 24 ROIs | QC flags per ROI (reads, trimming, stitching, alignment, saturation, negatives) and whether it was removed |
| `gene_detection.csv` | 18,676 genes | Fraction of ROIs in which each gene is detected and whether it was kept |
| `loq.csv` | 23 ROIs | Limit of quantification and genes above it |
| `negative_background.csv` | 23 ROIs | Geometric mean of the negative probes |

### `differential_expression/` (step 2)

| File | Rows | Contents |
|---|---|---|
| `C1_DEG.csv`, `C2_DEG.csv`, `C3_DEG.csv` | 5,501-5,923 genes each | limma-voom results for every tested gene: logFC, AveExpr, t, P.Value, adj.P.Val (BH), B, Significant, Direction |
| `deg_summary.csv` | 3 | Genes tested and significant genes per comparison |
| `gsea/<ID>_Hallmark.csv`, `_KEGG.csv`, `_Oncogenic.csv` | 49-182 gene sets each | Pre-ranked GSEA (fgsea): pval, padj, ES, NES, size, leading-edge genes |

### `deconvolution/` (steps 3-6)

| File | Rows x columns | Contents |
|---|---|---|
| `safetme_proportions.csv` | 23 ROIs x 14 cell types | SafeTME cell proportions |
| `safetme_granular_proportions.csv` | 23 ROIs x 18 cell types | SafeTME proportions at finer cell-type level |
| `single_cell_proportions.csv` | 23 ROIs x 9 cell types | Proportions from the GBM single-cell reference (GEO GSE229779), including the NPC, OPC, AC and MES states |
| `single_cell_profile_matrix.csv` | 22,248 genes x 9 cell types | Cell-type profile matrix built from the single-cell reference |
| `cibersort_lm22_fractions.csv` | 23 ROIs x 22 immune cell types | CIBERSORT LM22 fractions (plus fit statistics) |
| `estimate_scores.csv` | 23 ROIs | ESTIMATE stromal, immune and ESTIMATE scores and tumour purity |
| `*_group_tests.csv` | one row per comparison and feature | Group means, difference, Wilcoxon P value and BH FDR for each method |

### `progeny/` (step 7)

| File | Rows x columns | Contents |
|---|---|---|
| `progeny_scores.csv` | 23 ROIs x 14 pathways | PROGENy pathway activity scores |
| `progeny_group_tests.csv` | 42 | Group means, difference, Wilcoxon P value and BH FDR per comparison and pathway |

### `bulksignalr/` (step 8)

| File | Rows | Contents |
|---|---|---|
| `maxp_0.05/`, `maxp_0.1/`, `maxp_0.2/` `<ID>_pairs.csv` | 0-340 each | Ligand-receptor pairs at three P-value cutoffs: ligand, receptor, pathway, P and Q values, ligand and receptor logFC, correlation, score and the group in which the pair is up |
| `summary.csv` | 9 | Number of pairs per comparison and cutoff |
