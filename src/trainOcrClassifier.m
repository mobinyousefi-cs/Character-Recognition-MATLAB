% ======================================================================================================================
% Project: Character Recognition Using MATLAB (OCR)
% File: trainOcrClassifier.m
% Author: Mobin Yousefi (GitHub: https://github.com/mobinyousefi-cs)
% Created: 2025-11-19
% Updated: 2025-11-19
% License: MIT License (see LICENSE file for details)
% ======================================================================================================================
%
% Trains a multi-class SVM classifier (via fitcecoc) on HOG features.

function [model, trainInfo] = trainOcrClassifier(imdsTrain, config)
    % Set random seed for reproducibility
    rng(config.randomSeed);

    % Extract HOG features
    [features, labels] = extractFeaturesFromDatastore(imdsTrain, config);

    % Template for SVM learner
    t = templateSVM( ...
        'KernelFunction',  config.svmKernel, ...
        'BoxConstraint',   config.svmBoxConstraint, ...
        'Standardize',     true);

    if config.verbose
        fprintf('  [INFO] Training fitcecoc SVM classifier ...\n');
    end

    model = fitcecoc(features, labels, ...
        'Learners', t, ...
        'Coding',   'onevsall', ...
        'Verbose',  1);

    % Training metadata
    trainInfo = struct();
    trainInfo.featureSize       = size(features, 2);
    trainInfo.numTrainSamples   = numel(labels);
    trainInfo.classNames        = categories(labels);
    trainInfo.svmKernel         = config.svmKernel;
    trainInfo.svmBoxConstraint  = config.svmBoxConstraint;
    trainInfo.randomSeed        = config.randomSeed;

    if config.verbose
        fprintf('  [INFO] Training complete. Classes: %s\n', ...
            strjoin(string(trainInfo.classNames), ', '));
    end
end
