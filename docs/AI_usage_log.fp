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
