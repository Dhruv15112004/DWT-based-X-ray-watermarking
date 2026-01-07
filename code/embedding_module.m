function [Watermarked_Image, LL_original] = embedding_module( ...
    HOST_IMAGE_PATH, WATERMARK_PATH, OUTPUT_DIR)
% ============================================================
% Function: embedding_module
% Purpose : Embed binary watermark into X-ray image using DWT
% Author  : Dhruv Maheshwari
% ============================================================

    % ---------- Create output directory ----------
    if ~exist(OUTPUT_DIR, 'dir')
        mkdir(OUTPUT_DIR);
    end

    % ---------- Read host image ----------
    I_host = imread(HOST_IMAGE_PATH);
    if ndims(I_host) == 3
        I_host_gray = rgb2gray(I_host);
    else
        I_host_gray = I_host;
    end
    I_host_double = double(I_host_gray);

    % ---------- Read watermark ----------
    W = imread(WATERMARK_PATH);
    if ndims(W) == 3
        W_gray = rgb2gray(W);
    else
        W_gray = W;
    end

    % Binary watermark (stable logo)
    W_binary = imbinarize(W_gray);

    % ---------- DWT decomposition ----------
    [LL, LH, HL, HH] = dwt2(I_host_double, 'haar');
    LL_original = LL;

    % ---------- Resize watermark ----------
    W_resized = imresize(W_binary, size(LL));
    W_double  = double(W_resized);

    % ---------- Embedding ----------
    alpha = 10;   % embedding strength
    LL_watermarked = LL + alpha * W_double;

    % ---------- Inverse DWT ----------
    Watermarked_double = idwt2(LL_watermarked, LH, HL, HH, 'haar');

    % Normalize and convert
    Watermarked_Image = uint8(mat2gray(Watermarked_double) * 255);

    % ---------- Save output ----------
    output_path = fullfile(OUTPUT_DIR, 'watermarked_xray.png');
    imwrite(Watermarked_Image, output_path);

    disp('✔ Watermark embedding completed successfully.');
end
