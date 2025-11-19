% ======================================================================================================================
% Project: Character Recognition Using MATLAB (OCR)
% File: extractCharacterFeatures.m
% Author: Mobin Yousefi (GitHub: https://github.com/mobinyousefi-cs)
% Created: 2025-11-19
% Updated: 2025-11-19
% License: MIT License (see LICENSE file for details)
% ======================================================================================================================
%
% Extracts feature vector from a preprocessed character image.
% Here we use Histogram of Oriented Gradients (HOG) features.

function [featureVector, hogVisualization] = extractCharacterFeatures(I, config)
    % I is expected to be a binary or grayscale image of size config.imageSize

    if islogical(I)
        I = im2single(I);
    end

    [featureVector, hogVisualization] = extractHOGFeatures(I, ...
        'CellSize', config.hogCellSize);
end
