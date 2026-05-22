%% SIMPLE BRAIN TUMOR TEST - COPY ALL THIS
clear; clc; close all;

% Load your trained model
load('BrainTumorModel.mat');
fprintf('✓ Model loaded!\n\n');

% === METHOD 1: SELECT IMAGE USING FILE BROWSER (EASIEST) ===
fprintf('Please select an image file...\n');
[filename, pathname] = uigetfile({'*.jpg;*.png;*.tif;*.bmp;*.jpeg', 'Image Files'}, ...
    'Select a brain image to test');

if isequal(filename, 0)
    fprintf('No image selected. Using sample test...\n\n');
    
    % === METHOD 2: CREATE A SAMPLE TEST IMAGE ===
    fprintf('Creating a sample test image...\n');
    
    % Create a simple test image
    testImg = zeros(224, 224, 3, 'uint8');
    testImg(50:174, 70:154, :) = 200;  % Create a bright spot
    
    % Add some texture to simulate tumor
    testImg(80:144, 100:124, 1) = 255;
    testImg(90:134, 110:114, 2) = 200;
    
    % Classify
    I = imresize(testImg, [224, 224]);
    [label, score] = classify(net, I);
    confidence = max(score) * 100;
    
    % Display
    figure('Position', [100, 100, 800, 600]);
    imshow(testImg);
    title(sprintf('SAMPLE TEST RESULT\nPrediction: %s (%.1f%%)', label, confidence), ...
        'FontSize', 14, 'FontWeight', 'bold');
    
    fprintf('Sample test complete!\n');
    fprintf('Result: %s (%.1f%%)\n', label, confidence);
    
else
    % Load and test the selected image
    fullPath = fullfile(pathname, filename);
    I = imread(fullPath);
    originalI = I;
    
    % Display image info
    fprintf('✓ Image loaded: %s\n', filename);
    fprintf('  Size: %d x %d pixels\n', size(I,1), size(I,2));
    fprintf('  Type: ');
    if size(I,3) == 3
        fprintf('RGB\n');
    else
        fprintf('Grayscale\n');
    end
    
    % Preprocess
    if size(I,3) == 1
        I = repmat(I, [1,1,3]);
        fprintf('  Converted to RGB\n');
    end
    
    I = imresize(I, [224, 224]);
    fprintf('  Resized to 224x224\n');
    
    % Classify
    [label, score] = classify(net, I);
    confidence = max(score) * 100;
    
    % Display result
    figure('Position', [100, 100, 800, 600]);
    imshow(originalI);
    
    if label == 'Tumor'
        title(sprintf('✓ TUMOR DETECTED!\nConfidence: %.1f%%', confidence), ...
            'Color', 'red', 'FontSize', 16, 'FontWeight', 'bold');
        
        % Add a red border
        rectangle('Position', [1, 1, size(originalI,2)-1, size(originalI,1)-1], ...
            'EdgeColor', 'red', 'LineWidth', 3);
    else
        title(sprintf('✓ HEALTHY BRAIN\nConfidence: %.1f%%', confidence), ...
            'Color', 'green', 'FontSize', 16, 'FontWeight', 'bold');
        
        % Add a green border
        rectangle('Position', [1, 1, size(originalI,2)-1, size(originalI,1)-1], ...
            'EdgeColor', 'green', 'LineWidth', 3);
    end
    
    % Print results
    fprintf('\n========================================\n');
    fprintf('TEST RESULT\n');
    fprintf('========================================\n');
    fprintf('Image: %s\n', filename);
    fprintf('Diagnosis: %s\n', label);
    fprintf('Confidence: %.1f%%\n', confidence);
    fprintf('========================================\n');
end

fprintf('\n✓ Testing complete!\n');