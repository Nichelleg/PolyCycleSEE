### December 3, 2026 — Project Implementation and Dataset Acquisition

**AI Tool:** ChatGPT

**Purpose:** Develop a manageable implementation strategy for
transitioning PolyCycleSEE from the Midterm Blueprint to a
working proof of concept.

**AI Recommendation:** Build the RGB classification pipeline
first, followed by independent NIR classification and
multimodal fusion. Use the researchers' precomputed mean
spectra rather than downloading and processing the entire
10.8 GB hyperspectral image archive.

**What I Learned:** A multimodal system can be developed
incrementally by establishing independent functional components
before integrating them. Using precomputed spectral measurements
allows me to retain authentic spectroscopy data while
substantially reducing storage and computational requirements.

**Application:** Downloaded the required dataset files,
established persistent storage in Google Drive, connected
Google Colab, extracted the RGB archive programmatically,
and confirmed the presence of 71 textile photographs.

---
### December 3, 2026 — Visual Data Inspection and Contrast Enhancement

**AI Tool:** ChatGPT

**Purpose:** Investigate why two of the six displayed textile
photographs appeared to contain no visible fabric samples.

**AI Recommendation:** Apply automatic contrast enhancement
using Pillow's ImageOps.autocontrast() to investigate whether
additional textile texture and surface details could be revealed.

**What I Learned:** My initial impression was that only four
of the six textile photographs had displayed correctly.
However, the remaining two contained black fabrics photographed
against a black background. Contrast enhancement revealed
significant differences in their surface textures that were
not readily apparent in the original photographs.

This experiment also demonstrated that image enhancement can
amplify unwanted background features along with useful textile
characteristics. Improved visual appearance does not necessarily
translate into improved classification performance.

**Application:** Generated side-by-side comparisons of the
original and contrast-enhanced photographs for samples 6-1
and 9-1. Preserved the original source images and identified
contrast enhancement and background removal as potential
preprocessing experiments requiring further evaluation.
---
### December 3, 2026 — Transfer Learning and Feature Extraction

**AI Tool:** ChatGPT

**Purpose:** Develop a working computer vision pipeline using
pretrained MobileNetV2 to extract visual features from textile
photographs.

**AI Recommendation:** Remove the original ImageNet classification
layer, freeze the pretrained weights, and use global average
pooling to generate 1,280-dimensional feature vectors.
Standardize image preprocessing and create a reusable feature
extraction function.

**What I Learned:** A pretrained neural network can be repurposed
as a feature extractor rather than used for its original
classification task. Freezing the model avoids training more
than two million parameters on a dataset containing only
71 physical textile samples.

I also learned how numerical image representations change
through resizing, normalization, batch dimensions, convolutional
processing, and global average pooling.

**Application:** Successfully implemented and tested the
MobileNetV2 feature extraction pipeline on six textile
photographs. All six produced valid feature vectors, with
an average processing time of 0.3325 seconds per image.
---
### December 3, 2026 — Multimodal Fusion and Information Weighting

**AI Tool:** ChatGPT

**Purpose:** Implement and evaluate a multimodal classification
architecture combining RGB visual features and NIR spectral
reflectance measurements.

**AI Recommendation:** Use feature-level fusion with independent
preprocessing branches implemented through scikit-learn's
ColumnTransformer. Apply PCA whitening and investigate
different numerical weights for the RGB modality.

Use training-set cross-validation to optimize RGB dimensionality,
modality weighting, and SVM regularization.

**What I Learned:** Multimodal AI does not necessarily improve
predictive performance simply by incorporating additional
sources of information.

I learned how nested pipelines, ColumnTransformer, PCA whitening,
and modality weighting can be used to integrate fundamentally
different feature representations.

I also learned that statistical outliers in experimental results
are not necessarily erroneous observations and should not be
removed simply because they represent poor model performance.

**Application:** Developed a feature-level fusion classifier
and evaluated 36 hyperparameter configurations.

The selected configuration retained five RGB components and
ten NIR components, with an RGB feature weight of 0.25 and
an SVM C value of 0.1.

Optimization improved validation macro F1 from 0.8378 to
0.8932. The final held-out macro F1 was 0.6500, compared
with 0.7143 for NIR alone.

Fusion preserved the three improvements made by NIR over
RGB but introduced one additional classification error.

The experiment challenged my initial expectation that
multimodal classification would necessarily outperform
either individual modality.

These findings demonstrated the importance of empirical
evaluation when making AI architecture and system design
decisions.
---
### December 3, 2026 — Interactive Demonstration and Benchmarking

**AI Tool:** ChatGPT

**Purpose:** Integrate the trained classifiers into an
interactive proof of concept and evaluate inference speed.

**AI Recommendation:** Use ipywidgets to create an interactive
sample selector in Colab, reuse trained classification
pipelines, and benchmark warmed-up software inference.

**What I Learned:** Trained models can be integrated into
a user-facing application without repeating model training.
I also learned the importance of distinguishing software
inference performance from complete physical system performance.

**Application:** Successfully implemented an interactive
demonstration displaying textile photographs, spectral
signatures, and live predictions from all three classifiers.

All three architectures achieved inference times below
the Blueprint target of two seconds per sample.
