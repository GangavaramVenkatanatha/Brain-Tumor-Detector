# 🧠 Brain Tumor Detection using Deep Learning

A MATLAB-based Deep Learning project developed to detect brain tumors from MRI scan images using image classification techniques.

The system uses Deep Learning and Image Processing methods to classify MRI images into Tumor or Healthy categories.

---

## 📌 Project Overview

Brain tumor detection plays an important role in medical diagnosis. Manual analysis of MRI scans can be time-consuming and may require expert interpretation.

This project automates brain MRI analysis using Deep Learning techniques to classify MRI images and assist in early detection.

The model predicts:

- Tumor
- Healthy

---

## ✨ Features

- MRI Brain Image Classification
- Tumor Detection System
- Deep Learning Model Training
- Batch Image Prediction
- Single MRI Image Testing
- Confidence Score Generation
- Automated MRI Analysis
- Dataset Handling using MATLAB ImageDatastore

---

## 🛠 Technologies Used

- MATLAB
- Deep Learning Toolbox
- Image Processing Toolbox
- Neural Networks
- MATLAB ImageDatastore
- MAT File Model Storage

---

## 📂 Project Structure

```

Project/
│
├── project.m                     # Main training script
├── output.m                      # Single image prediction
├── batchTestTumor.m              # Batch image testing
├── BrainTumorModel.mat           # Trained model
│
├── brain_tumor_dataset/
│   ├── Tumor/
│   └── Healthy/
│
└── Project_Report.pdf

```

---

## ▶ How to Run

### Step 1: Install MATLAB

Install MATLAB with the following toolboxes:

- Deep Learning Toolbox
- Image Processing Toolbox

---

### Step 2: Download or Clone Repository

Clone repository:

```bash
git clone https://github.com/your-username/Brain-Tumor-Detection.git
```

Or download ZIP and extract the project folder.

---

### Step 3: Open MATLAB

Open MATLAB.

Navigate to the project directory:

```
Home → Open → Select Project Folder
```

Or use MATLAB command:

```matlab
cd 'Project Folder Path'
```

---

### Step 4: Prepare Dataset

Ensure dataset structure:

```

brain_tumor_dataset/

├── Tumor/
│   ├── image1.jpg
│   ├── image2.jpg

└── Healthy/
    ├── image3.jpg
    ├── image4.jpg

```

Place MRI images inside corresponding folders.

---

### Step 5: Train Model

Run:

```matlab
project
```

This performs:

- Dataset loading
- Image preprocessing
- Neural network training
- Model generation
- Model saving

---

### Step 6: Test Single MRI Image

Run:

```matlab
output
```

Select MRI image.

Example output:

```
Prediction: Tumor
Confidence: 96.8%
```

or

```
Prediction: Healthy
Confidence: 94.2%
```

---

### Step 7: Batch Testing

Run:

```matlab
batchTestTumor
```

This predicts multiple MRI images together.

---

## 📊 Dataset Information

Dataset contains:

- Healthy MRI Brain Images
- Brain Tumor MRI Images

Preprocessing methods:

- Image resizing
- Data normalization
- Feature extraction
- Deep Learning classification

---

## 🎯 Applications

- Medical Image Analysis
- Healthcare AI Systems
- Automated MRI Screening
- Research Applications
- Educational Deep Learning Projects

---

## Screenshots
<img width="1479" height="732" alt="Screenshot 2026-04-01 111144" src="https://github.com/user-attachments/assets/2a7d7367-c123-4d59-a992-1a073df2125e" />
<img width="1178" height="675" alt="Screenshot 2026-04-01 104643" src="https://github.com/user-attachments/assets/799eb301-3307-4dcc-ae8d-2de1d1482011" />
<img width="1665" height="716" alt="Screenshot 2026-04-01 111223" src="https://github.com/user-attachments/assets/3e2b203c-115c-4a09-b959-6515d716380a" />
<img width="1020" height="495" alt="image" src="https://github.com/user-attachments/assets/ee1e1c6f-c683-4f51-b364-0587623db7dd" />
<img width="930" height="945" alt="image" src="https://github.com/user-attachments/assets/51baebe5-be8c-4def-a121-df7cd58d85c9" />
<img width="1010" height="451" alt="image" src="https://github.com/user-attachments/assets/540c00df-12c6-430e-b027-63e1f7bdb67f" />
<img width="662" height="724" alt="image" src="https://github.com/user-attachments/assets/9dd17e6b-add6-4c25-b618-a84ca53ae050" />
<img width="1003" height="454" alt="image" src="https://github.com/user-attachments/assets/7076a8b1-e589-42ee-9e5f-ac7055fb358c" />
<img width="789" height="737" alt="image" src="https://github.com/user-attachments/assets/09e496cb-b1dc-4dd0-82a5-c360c4d10299" />

---

## 🔮 Future Improvements

- CNN Model Optimization
- Multi-Class Tumor Detection
- Web Deployment
- Explainable AI Integration
- Higher Accuracy Models
- Real-Time MRI Analysis

---

## 👨‍💻 Developed By

**Venkatanatha Gangavaram**

Passionate about AI, Deep Learning, Machine Learning, and Software Development.

---

## 📜 License

This project is developed for educational and research purposes.
