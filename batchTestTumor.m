function batchTestTumor()
    % Batch test multiple images
    load BrainTumorModel.mat;
    
    % Test images (change these to your paths)
    testImages = {'Yes/Y10.jpg', 'No/N1.jpg'};
    
    fprintf('\n===== BATCH TEST RESULTS =====\n');
    for i = 1:length(testImages)
        if exist(testImages{i}, 'file')
            I = imread(testImages{i});
            if size(I,3) == 1
                I = repmat(I, [1,1,3]);
            end
            I = imresize(I, [224, 224]);
            [label, score] = classify(net, I);
            confidence = max(score) * 100;
            fprintf('