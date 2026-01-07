% ============================================================
% Project : DWT-Based Semi-Fragile Watermarking (MATLAB)
% Purpose : Medical X-ray Image Authentication
% Author  : Dhruv Maheshwari
% ============================================================

clc; clear; close all;

%% ================= PATH CONFIGURATION =================
HOST_IMAGE_PATH   = fullfile('dataset_images', 'watermarked_xray.png');
WATERMARK_PATH    = fullfile('dataset_images', 'Apollo-Hospitals-Logo.png');
OUTPUT_DIR        = 'result_images';

%% ================= READ HOST IMAGE =================
I_host = imread(HOST_IMAGE_PATH);
if ndims(I_host) == 3
    I_host_gray = rgb2gray(I_host);
else
    I_host_gray = I_host;
end
I_host_gray = uint8(I_host_gray);

%% ================= READ WATERMARK =================
W_original = imread(WATERMARK_PATH);
if ndims(W_original) == 3
    W_gray = rgb2gray(W_original);
else
    W_gray = W_original;
end

W_binary = imbinarize(W_gray, 'adaptive');

%% ================= PREPARE WATERMARK =================
[LL_temp, ~, ~, ~] = dwt2(double(I_host_gray), 'haar');
W_resized = imresize(W_binary, size(LL_temp));
W_double_original = double(W_resized);

%% ================= EMBEDDING =================
[Watermarked_Image, LL_original] = embedding_module( ...
    HOST_IMAGE_PATH, WATERMARK_PATH, OUTPUT_DIR);

%% ================= IMAGE QUALITY METRICS =================
Watermarked_resized = imresize(Watermarked_Image, size(I_host_gray));
PSNR_value = psnr(Watermarked_resized, I_host_gray);
SSIM_value = ssim(Watermarked_resized, I_host_gray);

fprintf('\n==== IMAGE QUALITY ====\n');
fprintf('PSNR : %.4f dB\n', PSNR_value);
fprintf('SSIM : %.4f\n', SSIM_value);

%% ================= BASELINE EXTRACTION =================
alpha = 10;
[NCC_base, W_base] = extract_and_ncc( ...
    Watermarked_Image, LL_original, W_double_original, alpha);

fprintf('Baseline NCC : %.4f\n', NCC_base);

%% ================= VISUAL RESULTS =================
figure;
subplot(2,2,1); imshow(I_host_gray, []); title('(a) Original X-ray');
subplot(2,2,2); imshow(W_binary, []); title('(b) Watermark');
subplot(2,2,3); imshow(Watermarked_Image, []); title('(c) Watermarked');
subplot(2,2,4); imshow(W_base, []); title('(d) Extracted');

%% ================= ROBUSTNESS TESTS =================
fprintf('\n==== ROBUSTNESS TESTS ====\n');

% JPEG
imwrite(Watermarked_Image, 'attack_jpeg.jpg', 'Quality', 50);
I_jpeg = rgb2gray_if_needed(imread('attack_jpeg.jpg'));
fprintf('JPEG NCC : %.4f\n', extract_and_ncc(I_jpeg, LL_original, W_double_original, alpha));

% Salt & Pepper
I_sp = imnoise(Watermarked_Image, 'salt & pepper', 0.02);
fprintf('S&P NCC : %.4f\n', extract_and_ncc(I_sp, LL_original, W_double_original, alpha));

% Gaussian
I_gauss = imnoise(Watermarked_Image, 'gaussian', 0, 0.002);
fprintf('Gaussian NCC : %.4f\n', extract_and_ncc(I_gauss, LL_original, W_double_original, alpha));

% Median
I_med = medfilt2(Watermarked_Image, [3 3]);
fprintf('Median NCC : %.4f\n', extract_and_ncc(I_med, LL_original, W_double_original, alpha));

% Rotation
I_rot = imrotate(Watermarked_Image, 5, 'bilinear', 'crop');
fprintf('Rotation NCC : %.4f\n', extract_and_ncc(I_rot, LL_original, W_double_original, alpha));

%% ================= TAMPER TEST =================
I_tampered = Watermarked_Image;
[r,c] = size(I_tampered);
I_tampered(r/2-40:r/2+40, c/2-40:c/2+40) = 0;

[NCC_tamper, W_tamper] = extract_and_ncc( ...
    I_tampered, LL_original, W_double_original, alpha);

fprintf('Tamper NCC : %.4f\n', NCC_tamper);

figure;
subplot(1,2,1); imshow(I_tampered, []); title('(e) Tampered');
subplot(1,2,2); imshow(W_tamper, []); title('(f) Extracted');

%% ================= LOCAL FUNCTIONS =================
function img = rgb2gray_if_needed(img)
    if ndims(img) == 3
        img = rgb2gray(img);
    end
end

function [NCC_score, W_extracted] = extract_and_ncc( ...
    I_input, LL_original, W_original, alpha)

    I_double = double(I_input);
    [LL_p, ~, ~, ~] = dwt2(I_double, 'haar');

    W_raw = (LL_p - LL_original) / alpha;
    W_norm = mat2gray(W_raw);
    W_extracted = imbinarize(W_norm);

    NCC_score = corr2(W_original, double(W_extracted));
end
