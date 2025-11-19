% ======================================================================================================================
% Project: Character Recognition Using MATLAB (OCR)
% File: loadCharacterDataset.m
% Author: Mobin Yousefi (GitHub: https://github.com/mobinyousefi-cs)
% Created: 2025-11-19
% Updated: 2025-11-19
% License: MIT License (see LICENSE file for details)
% ======================================================================================================================
%
% Loads training and test datasets using imageDatastore.
% Assumes the following folder structure:
%
%   data/train/A/*.png, *.jpg, ...
%   data/train/B/*.png, *.jpg, ...
%   ...
%   data/test/A/*.png, *.jpg, ...
%   data/test/B/*.png, *.jpg, ...
%
% Each subfolder name corresponds to a class label.

function [imdsTrain, imdsTest] = loadCharacterDataset(config)
    if ~isfolder(config.trainDir)
        error('Train directory does not exist: %s', config.trainDir);
    end
    if ~isfolder(config.testDir)
        error('Test directory does not exist: %s', config.testDir);
    end

    imdsTrain = imageDatastore(config.trainDir, ...
        'IncludeSubfolders', true, ...
        'LabelSource', 'foldernames');

    imdsTest = imageDatastore(config.testDir, ...
        'IncludeSubfolders', true, ...
        'LabelSource', 'foldernames');

    % Optional: enforce the same label set and ordering
    commonLabels = intersect(categories(imdsTrain.Labels), categories(imdsTest.Labels));
    imdsTrain = subset(imdsTrain, ismember(imdsTrain.Labels, commonLabels));
    imdsTest  = subset(imdsTest,  ismember(imdsTest.Labels, commonLabels));

    imdsTrain.Labels = removecats(imdsTrain.Labels);
    imdsTest.Labels  = removecats(imdsTest.Labels);
end
