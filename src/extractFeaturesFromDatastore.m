% ======================================================================================================================
% Project: Character Recognition Using MATLAB (OCR)
% File: extractFeaturesFromDatastore.m
% Author: Mobin Yousefi (GitHub: https://github.com/mobinyousefi-cs)
% Created: 2025-11-19
% Updated: 2025-11-19
% License: MIT License (see LICENSE file for details)
% ======================================================================================================================
%
% Iterates over all images in an imageDatastore, preprocesses them, and
% extracts HOG feature vectors. Returns a feature matrix and labels.

function [featureMatrix, labels] = extractFeaturesFromDatastore(imds, config)
    numImages = numel(imds.Files);

    if numImages == 0
        error('The provided imageDatastore is empty.');
    end

    % Probe first image to determine feature length
    exampleImage = readimage(imds, 1);
    exampleImage = preprocessCharacterImage(exampleImage, config);
    featureVector = extractCharacterFeatures(exampleImage, config);
    featureLength = numel(featureVector);

    featureMatrix = zeros(numImages, featureLength, 'single');
    labels        = imds.Labels;

    if config.verbose
        fprintf('  [INFO] Extracting features for %d images (feature length = %d) ...\n', ...
            numImages, featureLength);
    end

    for i = 1:numImages
        I = readimage(imds, i);
        I = preprocessCharacterImage(I, config);
        featureMatrix(i, :) = extractCharacterFeatures(I, config);

        if config.verbose && mod(i, max(1, floor(numImages / 10))) == 0
            fprintf('    -> %d / %d images processed\n', i, numImages);
        end
    end
end
