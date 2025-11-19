% ======================================================================================================================
% Project: Character Recognition Using MATLAB (OCR)
% File: main.m
% Author: Mobin Yousefi (GitHub: https://github.com/mobinyousefi-cs)
% Created: 2025-11-19
% Updated: 2025-11-19
% License: MIT License (see LICENSE file for details)
% ======================================================================================================================
%
% Entry point of the OCR project.
%  - Loads configuration
%  - Loads train/test datasets
%  - Trains an SVM-based multi-class classifier on HOG features
%  - Evaluates on the test set
%  - Saves the trained model
%  - Runs a simple demo on one random test image

function main()
    clc;
    close all;

    fprintf('=== Character Recognition Using MATLAB (OCR) ===\n');

    % Ensure required folders exist
    projectRoot = pwd;
    srcDir      = fullfile(projectRoot, 'src');
    modelsDir   = fullfile(projectRoot, 'models');

    addpath(srcDir);

    if ~isfolder(modelsDir)
        mkdir(modelsDir);
    end

    % Load configuration
    config = ocr_config();
    fprintf('[INFO] Project root: %s\n', config.projectRoot);
    fprintf('[INFO] Train directory: %s\n', config.trainDir);
    fprintf('[INFO] Test directory:  %s\n', config.testDir);

    % Load dataset
    fprintf('\n[STEP 1] Loading datasets ...\n');
    [imdsTrain, imdsTest] = loadCharacterDataset(config);

    fprintf('  - Training images: %d\n', numel(imdsTrain.Files));
    fprintf('  - Test images:     %d\n', numel(imdsTest.Files));
    fprintf('  - Classes:         %s\n', strjoin(categories(imdsTrain.Labels).', ', ', '));

    % Train classifier
    fprintf('\n[STEP 2] Training classifier ...\n');
    [model, trainInfo] = trainOcrClassifier(imdsTrain, config);

    % Evaluate classifier
    fprintf('\n[STEP 3] Evaluating classifier ...\n');
    metrics = evaluateOcrClassifier(model, imdsTest, config);

    % Save trained model
    fprintf('\n[STEP 4] Saving model ...\n');
    modelOutputPath = config.modelOutputPath;
    save(modelOutputPath, 'model', 'config', 'trainInfo', 'metrics');
    fprintf('  -> Model saved to: %s\n', modelOutputPath);

    % Demo on a random test image
    fprintf('\n[STEP 5] Running demo on a random test image ...\n');
    if ~isempty(imdsTest.Files)
        idxDemo = randi(numel(imdsTest.Files));
        I       = readimage(imdsTest, idxDemo);
        trueLbl = imdsTest.Labels(idxDemo);

        predictedLbl = recognizeSingleCharacter(I, model, config);

        figure('Name', 'OCR Demo');
        imshow(I);
        title(sprintf('True: %s | Predicted: %s', string(trueLbl), string(predictedLbl)), ...
              'Interpreter', 'none', 'FontSize', 14);

        fprintf('  True label:      %s\n', string(trueLbl));
        fprintf('  Predicted label: %s\n', string(predictedLbl));
    else
        fprintf('  [WARN] No test images available for demo.\n');
    end

    fprintf('\n=== Done. OCR pipeline finished successfully. ===\n');
end
