# PolyCycle♻️SEE — Polyester's Hidden Identity

## **Know Your Fabric. Rethink Your Waste.**

> ### You recycle plastic bottles. But what about the plastic you're wearing?

**Project creator and developer:** Nichelle Graf  

**Course:** ITAI 1378 — Computer Vision AI | Houston City College | Fall 2026

**Instructor:** Professor Patricia McManus

**Tier:** 2 — Transfer learning and custom classification  

**Status:** Completed and evaluated proof of concept. Development notebooks, experimental results, final presentation slides, and a recorded system demonstration with on-screen explanations are available.

---

[![Open final notebook in Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/Nichelleg/PolyCycleSEE/blob/main/notebooks/04_PolyCycleSEE_Multimodal_Fusion.ipynb)

## 1. The problem

Polyester is a plastic-based textile fiber, yet discarded clothing is not as readily recognized as plastic waste as bottles and packaging. Textile recycling facilities and sorting operators need reliable information about fiber composition because visually similar fabrics may contain very different materials. Incorrect sorting can contaminate material streams, increase manual inspection and reprocessing, and reduce the suitability of textiles for particular recycling processes.

PolyCycleSEE investigates whether computer vision and near-infrared (NIR) spectroscopy can support textile composition identification. Its longer-term vision is to help both recycling operators and consumers make better-informed decisions about textile waste.

## 2. What was built

The final proof of concept compares three binary classifiers using RGB photographs, short-wave infrared (SWIR) spectral reflectance measurements, and feature-level fusion of both modalities. An interactive Google Colab demonstration allows users to select a reserved textile sample, view its photograph and spectral signature, and generate live predictions from all three trained models.

The classification categories are:

| Class | Reported polyester content |
|---|---|
| 0 — Lower polyester | Less than 50% |
| 1 — Higher polyester | At least 50% |

The 50% boundary is an experimental classification threshold, not an established recycling acceptance standard. The models predict categories, not exact fiber percentages. The demonstration uses previously acquired sensor measurements rather than live spectroscopy hardware.

**Key finding:** NIR alone achieved the strongest performance in this experiment. Adding visual features did not improve performance beyond the selected NIR-only model.

## 3. Demo and project materials

- [Final interactive notebook](notebooks/04_PolyCycleSEE_Multimodal_Fusion.ipynb) — cumulative implementation, evaluation, interactive demo (Section 9), and timing benchmark (Section 10).
- [Recorded PolyCycleSEE Demo Video](https://drive.google.com/file/d/1wt6RQWeMULCahXM78v3OezJI94MJlD9Q/view?usp=drive_link) — Screen-recorded interactive demonstration with written explanations, including successful classifications and failure cases.
- [Final Presentation Slides (PDF)](docs/FP_Graf_Nichelle_ITAI1378.pdf) — 11-slide presentation covering the system architecture, experimental results, failure analysis, and lessons learned.
- [Original Midterm Blueprint](docs/MD_Graf_Nichelle_ITAI1378.pdf)
- [AI usage log](docs/AI_usage_log.md)

Suggested demonstration samples:

| Sample | Reported polyester | RGB | NIR | Fusion |
|---|---:|---|---|---|
| `sample_2-1` | 65% | Correct | Correct | Correct |
| `sample_47-1` | 0% | Incorrect | Correct | Correct |
| `sample_30-1` | 49% | Incorrect | Incorrect | Incorrect |
| `sample_40-1` | 50% | Correct | Correct | Incorrect |

These are examples from the evaluated test set, not new external validation samples.

## 4. Technical approach

Tier 2 was selected because the system reuses a pretrained neural network for visual feature extraction and trains custom classifiers on labeled textile data rather than training a deep neural network from scratch.

### System architecture

```text
RGB photograph                         NIR spectrum
       |                                     |
Resize + MobileNetV2 preprocessing     288 reflectance values
       |                                     |
Frozen MobileNetV2                           |
       |                                     |
1,280 visual features                        |
       |                                     |
       +---- RGB-only classifier             +---- NIR-only classifier
       |     StandardScaler / PCA / SVM      |     StandardScaler / PCA / SVM
       |                                     |
       +----------- Feature-level fusion ----+
                             |
             Separate scaling + PCA whitening
                 + modality feature weighting
                             |
                   Concatenated components
                             |
                         Linear SVM
                             |
               Lower / higher polyester class
```

### Selected model configurations

| Component | RGB only | NIR only | Multimodal fusion |
|---|---|---|---|
| Original features | 1,280 | 288 | 1,568 |
| StandardScaler | Yes | Yes | Independent branches |
| PCA components | 15 | 10 | 5 RGB + 10 NIR |
| PCA whitening | No | No | Yes |
| Feature weights | — | — | RGB: 0.25; NIR: 1.0 |
| SVM kernel | Linear | Linear | Linear |
| SVM C | 0.01 | 10.0 | 0.1 |
| Class weights | Balanced | Balanced | Balanced |

MobileNetV2 uses frozen ImageNet-pretrained weights with its original classification head removed and global average pooling. Photographs are resized to 224 × 224 pixels and normalized using MobileNetV2 preprocessing. Only the downstream scikit-learn classifiers and fitted preprocessing transformations are trained on the textile data.

The fusion architecture uses a `ColumnTransformer` to process the two feature groups independently before concatenation. The RGB weight scales transformed features; it is not a percentage of the final classification decision.

**Tools:** Python, Google Colab, TensorFlow/Keras, scikit-learn, NumPy, Pandas, Pillow, Matplotlib, Seaborn, ipywidgets, joblib, GitHub, and Google Drive.

## 5. Dataset and data preparation

**Source:** [OpenTextile-NIR (2026), Zenodo record 18269172](https://zenodo.org/records/18269172).  
**Associated data paper:** [DOI: 10.1016/j.dib.2026.112559](https://doi.org/10.1016/j.dib.2026.112559).

The source includes RGB photographs, spectral measurements, and supplier-reported fiber composition percentages. The mean spectral CSV provides 288 wavelength measurements from 953.04 to 2547.64 nm. Using these precomputed spectra avoided downloading and processing the 10.8 GB raw hyperspectral archive.

| Preparation step | Remaining records |
|---|---:|
| Original dataset | 71 |
| Exclude 11 source-flagged outliers and 3 unknown compositions | 57 |
| Exclude one unmatched RGB/metadata identifier | 56 |
| Final common RGB/NIR dataset | **56** |

Data preparation included delimiter correction, composition-total validation, missing-value treatment, identifier uniqueness checks, and one-to-one joins. Five blank polyester values were interpreted as zero only after confirming that other reported fiber percentages totaled 100% for those unflagged records.

The photograph identifier `sample_45-1-2` did not match the metadata identifier `sample_45-2-1`. The unmatched records were excluded rather than assuming they referred to the same textile. All 56 remaining RGB records had matching spectral measurements. No missing or infinite spectral values were found.

### Experimental design

| Partition | Lower polyester | Higher polyester | Total |
|---|---:|---:|---:|
| Training (75%) | 15 | 27 | 42 |
| Test (25%) | 5 | 9 | 14 |
| Total | 20 | 36 | 56 |

- All three models use the same sample assignments and classification targets.
- Stratified splitting and five-fold cross-validation use random seed 42.
- No full sample identifier appears in both training and test partitions. Related specimen variants, if present, would warrant an additional group-level leakage audit.
- Scaling, PCA, and classifier fitting occur within scikit-learn pipelines during cross-validation.
- GridSearchCV selects hyperparameters using training-set macro F1 (20 configurations each for RGB and NIR; 36 for fusion).
- A majority-class Dummy Classifier provides a reference baseline.
- Test results were inspected sequentially for descriptive analysis but were not used for hyperparameter selection.

## 6. Results versus Blueprint targets

### Classification performance

| Metric | Dummy | RGB | NIR | Fusion |
|---|---:|---:|---:|---:|
| Initial cross-validation macro F1 | 0.3908 | 0.4667 | 0.8728 | 0.8378 |
| Optimized cross-validation macro F1 | — | 0.5760 | **0.9432** | 0.8932 |
| Held-out macro F1 | 0.3913 | 0.4750 | **0.7143** | 0.6500 |
| Test accuracy | 64.29% | 57.14% | **78.57%** | 71.43% |
| Balanced accuracy | 50.00% | 48.89% | **70.00%** | 64.44% |
| Correct test predictions | 9/14 | 8/14 | **11/14** | 10/14 |

Macro F1 gives equal importance to both classes by averaging their individual F1 scores. This is useful because the higher-polyester class is more common in the dataset.

### Software inference performance

| Architecture | Mean (sec/sample) | Maximum (sec/sample) | All samples within 2 sec? |
|---|---:|---:|---|
| RGB | 0.1783 | 0.1917 | Yes |
| NIR | 0.0017 | 0.0019 | Yes |
| Fusion | 0.1804 | 0.1939 | Yes |

Measured on the 14 reserved test samples in a warmed-up Colab runtime. RGB includes image loading, preprocessing, CNN feature extraction and classifier prediction. Fusion combines the measured RGB extraction and spectral retrieval times with its own concatenation and classification time. Model initialization, physical sensor acquisition and visualization rendering are excluded.

| Blueprint objective | Outcome |
|---|---|
| Macro F1 ≥ 0.70 | **Achieved by NIR (0.7143)**; RGB and fusion fell short |
| Inference ≤ 2 seconds per sample | **Achieved by all three** for the measured software workflow |
| Compare RGB, NIR and fusion using consistent partitions | Achieved |
| Report precision, recall, F1 and confusion matrices | Achieved in the notebooks |
| Working notebook proof of concept | Achieved |
| Fusion improves over individual modalities | Not supported by the current results |

## 7. Error analysis and findings

RGB misclassified six test samples. NIR corrected three of those errors, including a blue textile containing 0% reported polyester (`sample_47-1`). The same sample was correctly classified by fusion.

The remaining three NIR errors involved fabrics containing 45%, 47% and 49% polyester. Fusion did not correct any of these errors and introduced one additional error on a fabric containing exactly 50% polyester.

All NIR and fusion errors occurred within five percentage points of the experimental threshold. NIR achieved 100% recall for the higher-polyester class but only 40% recall for the lower-polyester class. These findings highlight the risk of misrouting textiles even when aggregate model performance meets a preliminary target.

Although both spectral architectures outperformed RGB on macro F1, NIR alone delivered the strongest overall performance and the shortest measured software inference time. The difference between NIR and fusion is only one correctly classified sample, so it does not establish universal superiority. With only 14 test samples, a change of one correct prediction shifts accuracy by 7.14 percentage points, and two shift it by 14.29 percentage points. Macro F1 can also change substantially depending on the affected class. The results favor NIR as the primary classification modality for this particular proof of concept.

## 8. Changes from the Blueprint and engineering judgment

| Blueprint / development issue | Implemented decision |
|---|---|
| Small dataset and class imbalance | Use a binary ≥50% target, balanced class weights, frozen CNN features, PCA and macro F1. |
| Large raw hyperspectral archive | Use the source's precomputed mean spectral measurements. |
| Dark fabrics difficult to distinguish visually | Explore contrast enhancement; document the visual limitation rather than treating it as proof of composition. |
| RGB overfitting and weak generalization | Apply training-only hyperparameter optimization and preserve the initial baseline for comparison. |
| Unequal modality dimensions | Use separate PCA branches, whitening and feature weighting in the fusion model. |
| Multimodal performance expectation | Retain and report the actual outcome: NIR alone performed better in this experiment. |
| Risk of fusion integration delays | Complete and evaluate the RGB fallback first, then implement NIR and fusion successfully. |

The final system retains the three architectures proposed in the Blueprint. The implementation choices above were made to control scope, maintain reproducibility, and honestly evaluate the evidence rather than force a preferred result.

## 9. How to run the project

### Environment

The notebooks were developed in Google Colab with Python and TensorFlow/Keras (TensorFlow 2.21.0 was reported during development). Colab provides the primary dependencies; consult the repository's [requirements.txt](requirements.txt) for the dependency list.

1. Download `RGB.zip`, `ground_truth_final.csv` and `swir_mean_spectra.csv` from the [OpenTextile-NIR dataset](https://zenodo.org/records/18269172). The optional `example_file_reading.py` provides source reference code. The large `SWIR-HSI.zip` archive is not required.
2. In Google Drive, create `MyDrive/PolyCycleSEE/data/raw/` and place the three required files there using their original filenames (remove any duplicate-download suffix such as `(1)`).
3. Open the [final cumulative notebook in Colab](https://colab.research.google.com/github/Nichelleg/PolyCycleSEE/blob/main/notebooks/04_PolyCycleSEE_Multimodal_Fusion.ipynb).
4. Mount Google Drive when prompted. If your storage location differs, update `RAW_DATA` in the notebook.
5. Select **Runtime → Run all** to reproduce the data preparation, training, evaluation and saved outputs. Internet access is required to obtain MobileNetV2 pretrained weights if they are not cached.
6. Navigate to **Section 9 — Interactive Proof of Concept** and select a textile from the dropdown. Section 10 contains inference benchmarking.

The interactive widget requires a live notebook runtime; GitHub's static notebook preview does not execute the application. The notebook saves fitted scikit-learn pipelines and results to persistent Google Drive storage. Treat joblib model files as trusted-only artifacts when loading them.

## 10. Repository organization

### Development notebooks

| Notebook | Milestone |
|---|---|
| [01 — First Working Demo](notebooks/01_PolyCycleSEE_First_Working_Demo.ipynb) | Pretrained visual feature extraction demonstrated |
| [02 — RGB Classification](notebooks/02_PolyCycleSEE_RGB_Classification.ipynb) | Validated dataset, trained and evaluated RGB classifier |
| [03 — NIR Classification](notebooks/03_PolyCycleSEE_NIR_Classification.ipynb) | Spectral classifier and comparative error analysis |
| [04 — Multimodal Fusion](notebooks/04_PolyCycleSEE_Multimodal_Fusion.ipynb) | Complete cumulative proof of concept, evaluation, demo and benchmarking |

### Documentation and outputs

- `data/README.md` — dataset information.
- [`docs/`](docs/) — Original Blueprint, project proposal, AI usage log, and final presentation slides.
- [results/](results/) — exported metric tables, sample predictions, sample partitions and visualizations from the original experiment.
- [requirements.txt](requirements.txt) — Python dependency list.

The exported results include [final comparative metrics](results/final_comparative_metrics.csv), [individual test predictions](results/final_comparative_predictions.csv), [sample partitions](results/sample_partitions.csv), [inference timing summary](results/inference_timing_summary.csv), [comparative confusion matrices](results/comparative_confusion_matrices.png), and [RGB/NIR failure comparison](results/rgb_nir_failure_comparison.png).

## 11. Milestone status

| Blueprint phase | Actual outcome | Status |
|---|---|---|
| Blueprint | Research, technical plan and GitHub setup | Complete |
| First Working Demo | Frozen MobileNetV2 feature extraction | Complete |
| Make It Yours | Data validation, RGB and NIR models, multimodal integration | Complete |
| Improve & Measure | Hyperparameter optimization, comparative evaluation, error analysis and benchmarking | Complete |
| Package & Present | Interactive demo, README, AI log, exported results, final presentation slides and recorded system demonstration | Complete without narration |

## 12. Limitations and future directions

This is an educational proof of concept, not a production-ready textile sorting system. The dataset contains only 56 eligible records, including 14 held-out test records. Fiber compositions are supplier-reported rather than independently laboratory-verified. The 50% classification boundary is experimental, the test set has been examined sequentially, and differences in preprocessing architectures limit causal conclusions about modality contribution. Physical sensor acquisition and industrial operating conditions were not tested.

Future research could expand the dataset with independently verified fiber compositions, evaluate higher-resolution textile texture representations, investigate alternative fusion and spectral preprocessing methods, and validate against new physical samples. Uncertainty-aware classification and human review could help handle ambiguous compositions, subject to independent calibration and evaluation. RGB may also be useful for related tasks such as textile condition or defect assessment even if it does not improve polyester classification in this experiment.

## 13. AI assistance and acknowledgments

ChatGPT assisted with planning, code development, debugging, conceptual explanations, experimental design and documentation. Microsoft Bing AI Mode also supported the initial research. The development process, decisions, observed results and learning reflections are documented in the [AI usage log](docs/AI_usage_log.md). The developer executed the notebooks, inspected the results and participated in the design and evaluation decisions.

Acknowledgment: OpenTextile-NIR dataset researchers, the open-source software communities, and the ITAI 1378 Computer Vision course at Houston City College.

**PolyCycleSEE — Know Your Fabric. Rethink Your Waste.**
