% ======================================================================================================================
% Project: Character Recognition Using MATLAB (OCR)
% File: recognizeSingleCharacter.m
% Author: Mobin Yousefi (GitHub: https://github.com/mobinyousefi-cs)
% Created: 2025-11-19
% Updated: 2025-11-19
% License: MIT License (see LICENSE file for details)
% ======================================================================================================================
%
% Recognizes a single character from an input image.
%  - inputImage can be:
%       - a matrix (image already loaded), or
%       - a filename (string/char)
%  - model is the trained classifier
%  - config is the configuration struct

function predictedLabel = recognizeSingleCharacter(inputImage, model, config)
    % Load image if filename is given
    if ischar(inputImage) || isstring(inputImage)
        I = imread(inputImage);
    else
        I = inputImage;
    end

    % Preprocess and extract features
    Iprep         = preprocessCharacterImage(I, config);
    featureVector = extractCharacterFeatures(Iprep, config);

    % Ensure row vector
    if iscolumn(featureVector)
        featureVector = featureVector.';
    end

    predictedLabel = predict(model, featureVector);
end
