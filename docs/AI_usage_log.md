# PolyCycleSEE — AI Usage Log
## **Project:** Midterm Blueprint & Final Proof of Concept Development

#### **Developer:** Nichelle Graf

#### ITAI 1378 — Computer Vision |  Fall 2026

#### Professor Patricia McManus

---

## Part I — Midterm: Research and Blueprint Development
October 14, 2026

**AI Tools:** Microsoft Bing AI Mode and ChatGPT

### Purpose
Investigate emerging technologies for addressing polyester
textile waste and explore their potential integration into
a consumer-facing recycling awareness application.

### Research and Questions
- Researched Carbios, a French biotechnology company developing
  enzymatic recycling technology that breaks down PET plastics
  and polyester textiles into reusable molecular components.
  Explored how this technology could reduce textile waste
  in landfills and support a circular economy.
- Investigated the environmental impact of polyester
  clothing entering landfills.
- Explored smartphone sensors and their potential
  applications in textile identification.
- Investigated near-infrared (NIR) spectroscopy and
  its relationship to computer vision.
- Reviewed Fraunhofer IPMS research on miniature
  spectrometers and AI-assisted textile identification.
  

### AI Assistance
- Collaborated with ChatGPT to research emerging technologies and refine my original PETCycle concept. I directed the  research, challenged technical assumptions, evaluated potential applications, and made decisions about the project's purpose and direction.
- Explained differences between RGB imaging,
  thermal imaging, and NIR spectroscopy.
- Helped distinguish spectroscopy from computer vision
  and identify opportunities for sensor fusion.
- Assisted in researching Fraunhofer developments.
- Suggested publicly available textile imaging and
  spectroscopy datasets.
- Helped interpret the Computer Vision project
  requirements and develop the PETCycle concept to align with my .

### What I Learned
Computer vision can operate alongside specialized sensing
technologies to identify material properties that cannot
be reliably determined from conventional RGB images alone.

NIR spectroscopy provides information about textile fiber
composition, while computer vision can identify and analyze
regions of interest within images.

### How I Applied It
Selected PETCycle for application name.

Identified OpenTextile-NIR as a potential research dataset.

Established the initial project structure in Google Colab
and GitHub.

### Verification and Next Steps
Independently review the original research publications
and dataset documentation.

Confirm dataset suitability and develop a realistic
computer vision proof of concept.

___
### Entry 2: October 15, 2026 — Project Branding & Blueprint Development
**AI Tool:** ChatGPT (OpenAI)

**Purpose:** Collaborate on project naming, technical planning,
and Midterm Blueprint presentation development.

**My Contributions:**
- Developed the name PolyCycleSEE to communicate the
  connection between polymers, recycling, and computer vision.
- Established the environmental-awareness message and
  investigative presentation theme.
- Directed revisions to the technical workflow and
  presentation content.

**NOTE:**  Project naming update 10/15/2026: The project was originally developed under the working name PETCycle. After discovering existing commercial uses of that name, I developed and selected PolyCycleSEE to better represent the integration of polymer identification, circularity, and computer vision. AI assisted with brainstorming and preliminary name research.

**How AI Assisted:**
- Researched potential naming conflicts.
- Helped organize technical explanations and diagrams.
- Assisted with slide development and wording.

**What I Learned / Applied:**
- How to communicate a multimodal computer vision
  architecture to a nontechnical audience.
- How to distinguish the proposed consumer application
  from the semester's proof of concept.

---
---
## Part II — Final Project: Proof of Concept Development

### December 3, 2026

**AI Tool:** ChatGPT

### Entry #1 — Project Implementation and Dataset Acquisition

**Purpose:** Develop a manageable implementation strategy for transitioning PolyCycleSEE from the Midterm Blueprint to a working proof of concept.

**AI Recommendation:** Build the RGB classification pipeline first, followed by independent NIR classification and multimodal fusion. Use the researchers' precomputed mean spectra rather than downloading and processing the entire 10.8 GB hyperspectral image archive.

**What I Learned:** A multimodal system can be developed incrementally by establishing independent functional components before integrating them. Using precomputed spectral measurements allows me to retain authentic spectroscopy data while substantially reducing storage and computational requirements.

**Application:** Downloaded the required OpenTextile-NIR dataset files, organized them in Google Drive, mounted Drive in Colab, and verified access to the original data. Retained the existing PolyCycleSEE GitHub repository rather than creating a separate final project repository.

### Entry #2 — Visual Data Inspection and Contrast Enhancement

**Purpose:** Explore the RGB textile photographs and investigate whether useful visual information is difficult to distinguish in dark samples.

**AI Recommendation:** Inspect representative images before model development and compare the original dark photographs with contrast-enhanced versions.

**What I Learned:** Initially, I could distinguish only four of the six displayed textile samples. The contrast-enhanced images revealed the outlines and surface textures of the two dark fabrics. This connected the image enhancement techniques from our earlier Computer Vision labs to an actual data quality and feature representation challenge.

**Application:** Extracted the RGB archive, verified the presence of 71 photographs, and generated side-by-side comparisons of the original and enhanced versions of samples 6-1 and 9-1. Retained the comparison as exploratory analysis rather than assuming that enhanced images would automatically improve classification. The RGB experiment continued using the original photographs with MobileNetV2 preprocessing.

### Entry #3 — Transfer Learning and Feature Extraction

**Purpose:** Establish a functioning RGB feature extraction pipeline using a pretrained convolutional neural network.

**AI Recommendation:** Use MobileNetV2 with pretrained weights, remove its original classification head, freeze its weights, and apply global average pooling. Resize images to 224 × 224 pixels and use the model's required input preprocessing.

**What I Learned:** Transfer learning allows an existing neural network to provide useful numerical representations for a new task without training millions of parameters from scratch. I examined how an RGB photograph becomes a normalized input tensor and then a 1,280-dimensional feature vector. This connected concepts from Deep Learning and Computer Vision.

**Application:** Loaded the frozen MobileNetV2 model and verified its input and output dimensions. Successfully extracted features from a single textile photograph and subsequently from six representative photographs, producing a feature matrix of shape (6, 1280). Retained the reusable feature extraction function for later classification and inference.

### Entry #4 — Data Validation and Classification Target Selection

**Purpose:** Inspect the reported fiber compositions, identify data quality problems, and establish a defensible binary classification target.

**AI Recommendation:** Examine the metadata before assigning labels, exclude records flagged as unknown or outliers, verify that reported fiber percentages sum to 100%, and compare alternative polyester classification thresholds.

**What I Learned:** Missing values do not always represent missing information. For five unflagged samples, the reported percentages of other fibers totaled 100%, supporting the interpretation of blank polyester values as zero. I also learned how the definition of a classification target affects class imbalance and the usefulness of evaluation metrics.

**Application:** Resolved a CSV parsing error by inspecting the original file and identifying its semicolon delimiter. Excluded 11 flagged outliers and three unknown compositions, leaving 57 unflagged records. Compared polyester presence, at least 50% polyester, and pure polyester as possible targets. Selected an experimental threshold of 50%, producing 37 higher-polyester and 20 lower-polyester records before matching the photographs. Subsequently excluded one unmatched image/metadata identifier instead of assuming a filename correction, leaving 56 matched samples. The threshold is an experimental design decision, not an established industrial sorting standard.

### Entry #5 — RGB Classification and Model Evaluation

**Purpose:** Develop, optimize, and evaluate a textile classification model using visual features extracted by MobileNetV2.

**AI Recommendation:** Combine StandardScaler, PCA, and a linear SVM within a scikit-learn Pipeline. Use stratified five-fold cross-validation, a majority-class baseline, and GridSearchCV to evaluate model configurations without introducing data leakage from the reserved test dataset.

**What I Learned:** A high training score does not necessarily indicate that a model will generalize to unseen data. Dimensionality reduction and regularization can interact in ways that make hyperparameter optimization more complex than simply increasing or decreasing model complexity.

I also developed a better understanding of macro F1, balanced accuracy, confusion matrices, and the importance of comparing model performance against a simple baseline.

**Application:** Evaluated 20 combinations of PCA dimensionality and SVM regularization. Improved validation macro F1 from 0.4667 to 0.5760.

The optimized model achieved a held-out test macro F1 of 0.4750 and correctly classified 8 of 14 textile samples. Although the model exceeded the majority-class baseline in macro F1, it did not achieve the Blueprint target of 0.70 and performed worse than the baseline in accuracy and balanced accuracy.

Analyzed the six incorrect predictions, identifying three near-threshold errors and three more substantial composition classification errors.

These results establish the limitations of the current RGB-only approach and provide a baseline for subsequent NIR and multimodal fusion experiments.

### Entry #6 — NIR Spectral Classification and Comparative Evaluation

**Purpose:** Develop and evaluate a spectral classification model and compare its performance with the previously developed RGB classifier.

**AI Recommendation:** Reuse the established sample partitions, cross-validation folds, classifier architecture, hyperparameter search space, and evaluation metrics to support a controlled comparison between modalities.

Use identical visualization scales and compare individual sample predictions to investigate the contribution of spectral information.

**What I Learned:** Spectral reflectance measurements provide a fundamentally different representation of textiles than RGB photographs.

I also learned the importance of controlling experimental conditions when comparing models and how identical classification algorithms can perform very differently depending on their input features.

The comparative error analysis demonstrated why aggregate performance metrics alone may not fully explain the practical value of a model.

**Application:** Developed and optimized an NIR classifier using 288 spectral features. Improved validation macro F1 from 0.8728 to 0.9432 through hyperparameter optimization.

The optimized NIR classifier achieved a held-out macro F1 of 0.7143, meeting the Blueprint target of 0.70.

NIR correctly classified 11 of 14 test samples and corrected three RGB classification errors. All remaining errors occurred near the experimental composition threshold.

These findings support further investigation of multimodal fusion while demonstrating the limitations of the current RGB-only approach.

### Entry #7 — Multimodal Fusion and Information Weighting

**Purpose:** Implement and evaluate a multimodal classification architecture combining RGB visual features and NIR spectral reflectance measurements.

**AI Recommendation:** Use feature-level fusion with independent preprocessing branches implemented through scikit-learn's ColumnTransformer. Apply PCA whitening and investigate different numerical weights for the RGB modality.

Use training-set cross-validation to optimize RGB dimensionality, modality weighting, and SVM regularization.

**What I Learned:** Multimodal AI does not necessarily improve predictive performance simply by incorporating additional sources of information.

I learned how nested pipelines, ColumnTransformer, PCA whitening, and modality weighting can be used to integrate fundamentally different feature representations.

I also learned that statistical outliers in experimental results are not necessarily erroneous observations and should not be removed simply because they represent poor model performance.

**Application:** Developed a feature-level fusion classifier and evaluated 36 hyperparameter configurations.

The selected configuration retained five RGB components and ten NIR components, with an RGB feature weight of 0.25 and an SVM C value of 0.1.

Optimization improved validation macro F1 from 0.8378 to 0.8932. The final held-out macro F1 was 0.6500, compared with 0.7143 for NIR alone.

Fusion preserved the three improvements made by NIR over RGB but introduced one additional classification error.

The experiment challenged my initial expectation that multimodal classification would necessarily outperform either individual modality.

These findings demonstrated the importance of empirical evaluation when making AI architecture and system design decisions.

### Entry #8 — Interactive Demonstration and Benchmarking

**Purpose:** Integrate the trained classifiers into an interactive proof of concept and evaluate inference speed.

**AI Recommendation:** Use ipywidgets to create an interactive sample selector in Colab, reuse trained classification pipelines, and benchmark warmed-up software inference.

**What I Learned:** Trained models can be integrated into a user-facing application without repeating model training. I also learned the importance of distinguishing software inference performance from complete physical system performance.

**Application:** Successfully implemented an interactive demonstration displaying textile photographs, spectral signatures, and live predictions from all three classifiers.

All three architectures achieved inference times below the Blueprint target of two seconds per sample.
