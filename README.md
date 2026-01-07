# DWT-Based Semi-Fragile Watermarking for Medical X-ray Images

## Overview
This project demonstrates a **semi-fragile watermarking system** for medical X-ray images using the
**Discrete Wavelet Transform (DWT)** in MATLAB. The goal is to authenticate medical images while
maintaining high visual quality and robustness against common image processing attacks.

This repository is intended for **learning, demonstration, and interview discussion purposes**.

---

## Key Features
- Single-level Haar DWT-based watermark embedding
- Binary logo watermark for authentication
- Robustness testing against common attacks
- Image quality evaluation using PSNR and SSIM
- Authentication verification using NCC (Normalized Cross-Correlation)
- Tamper detection capability

---

## Folder Structure

.
├── code/
│ ├── main_authentication.m
│ └── embedding_module.m
│
├── dataset_images/
│ ├── watermarked_xray.png
│ └── Apollo-Hospitals-Logo.png
│
├── result_images/
│ ├── watermarked_xray.png
│ ├── attack_jpeg.jpg
│ ├── gaussian.png
│ ├── salt_pepper.png
│ ├── median.png
│ └── rotation.png
│
├── README.md
├── .gitignore
└── LICENSE


---

## Technologies Used
- MATLAB
- Image Processing Toolbox
- Wavelet Transform (Haar DWT)

---

## How to Run the Project
1. Open **MATLAB**
2. Set the **project root folder** as the current directory
3. Run the following command in the MATLAB Command Window:
```matlab
run('code/main_authentication.m')

All output images and results will be saved in the result_images/ folder.

Attacks Tested

The robustness of the watermark is evaluated against:

JPEG Compression

Salt & Pepper Noise

Gaussian Noise

Median Filtering

Image Rotation

Region-based Tampering

Evaluation Metrics

PSNR (Peak Signal-to-Noise Ratio) – visual quality

SSIM (Structural Similarity Index) – structural similarity

NCC (Normalized Cross-Correlation) – watermark authentication

Results Summary

High PSNR and SSIM indicate minimal visual distortion

NCC values close to 1 confirm successful watermark extraction

Tampered regions lead to noticeable degradation in NCC, enabling authentication failure detection

Skills Demonstrated

Digital Image Processing

Wavelet Transforms

MATLAB Programming

Security & Authentication Concepts

Experimental Evaluation & Analysis

Notes

This project is created for educational and demonstration purposes

Not intended for clinical or real-world medical deployment

Author

Dhruv Maheshwari

License

This project is licensed under the MIT License.


---

# 🔍 FINAL CHECKLIST BEFORE PUSHING

✔ `README.md` present in root  
✔ `.gitignore` present  
✔ `LICENSE` present  
✔ Code runs using:
```matlab
run('code/main_authentication.m')


✔ No screenshots / temp files
✔ Paths are relative