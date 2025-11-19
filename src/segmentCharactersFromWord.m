% ======================================================================================================================
% Project: Character Recognition Using MATLAB (OCR)
% File: segmentCharactersFromWord.m
% Author: Mobin Yousefi (GitHub: https://github.com/mobinyousefi-cs)
% Created: 2025-11-19
% Updated: 2025-11-19
% License: MIT License (see LICENSE file for details)
% ======================================================================================================================
%
% Segments multiple characters from a word/line image using connected
% component analysis.
%
% INPUT:
%   I       : input word/line image (RGB or grayscale)
%   config  : configuration struct
%
% OUTPUT:
%   charImages    : cell array of segmented character images (resized)
%   boundingBoxes : Nx4 matrix of bounding boxes [x y width height]
%
% You can use this function to build a higher-level OCR pipeline
% that converts entire words/lines into sequences of characters.

function [charImages, boundingBoxes] = segmentCharactersFromWord(I, config)
    % Convert to grayscale if needed
    if ndims(I) == 3
        I = rgb2gray(I);
    end

    I = im2single(I);

    % Binarize
    bw = imbinarize(I);

    % Ensure characters are foreground (1)
    if mean(bw(:)) > 0.5
        bw = ~bw;
    end

    % Remove small components (noise)
    bw = bwareaopen(bw, config.minPixelArea);

    % Connected components
    cc    = bwconncomp(bw);
    stats = regionprops(cc, 'BoundingBox', 'Area');

    numChars = numel(stats);
    if numChars == 0
        charImages    = {};
        boundingBoxes = zeros(0, 4);
        return;
    end

    boundingBoxes = zeros(numChars, 4);
    charImages    = cell(numChars, 1);

    for k = 1:numChars
        bbox = stats(k).BoundingBox;  % [x y width height]
        boundingBoxes(k, :) = bbox;

        charImg = imcrop(bw, bbox);
        charImg = imresize(charImg, config.imageSize);
        charImages{k} = charImg;
    end

    % Sort characters from left to right based on x-coordinate
    [~, order]     = sort(boundingBoxes(:, 1), 'ascend');
    boundingBoxes  = boundingBoxes(order, :);
    charImages     = charImages(order);
end
