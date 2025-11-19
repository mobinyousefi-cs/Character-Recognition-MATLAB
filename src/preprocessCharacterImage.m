% ======================================================================================================================
% Project: Character Recognition Using MATLAB (OCR)
% File: preprocessCharacterImage.m
% Author: Mobin Yousefi (GitHub: https://github.com/mobinyousefi-cs)
% Created: 2025-11-19
% Updated: 2025-11-19
% License: MIT License (see LICENSE file for details)
% ======================================================================================================================
%
% Preprocesses a character image:
%  - Converts to grayscale
%  - Binarizes (adaptive threshold)
%  - Normalizes foreground/background polarity
%  - Removes small noise
%  - Resizes to a fixed size

function Iout = preprocessCharacterImage(I, config)
    % Convert to grayscale if RGB
    if ndims(I) == 3
        I = rgb2gray(I);
    end

    % Convert to single precision [0,1]
    I = im2single(I);

    % Adaptive thresholding
    bw = imbinarize(I);

    % Ensure characters are white on black background
    % If the mean of foreground is darker than background, invert
    if mean(I(bw)) < mean(I(~bw))
        bw = ~bw;
    end

    % Noise removal
    bw = bwareaopen(bw, config.minPixelArea);

    % Resize
    Iout = imresize(bw, config.imageSize);
end
