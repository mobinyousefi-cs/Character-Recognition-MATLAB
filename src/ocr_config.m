% ======================================================================================================================
% Project: Character Recognition Using MATLAB (OCR)
% File: ocr_config.m
% Author: Mobin Yousefi (GitHub: https://github.com/mobinyousefi-cs)
% Created: 2025-11-19
% Updated: 2025-11-19
% License: MIT License (see LICENSE file for details)
% ======================================================================================================================
%
% Returns a configuration struct for the OCR project.

function config = ocr_config()
    config = struct();

    % Project paths
    config.projectRoot     = pwd;
    config.srcDir          = fullfile(config.projectRoot, 'src');
    config.dataDir         = fullfile(config.projectRoot, 'data');
    config.trainDir        = fullfile(config.dataDir, 'train');
    config.testDir         = fullfile(config.dataDir, 'test');
    config.modelsDir       = fullfile(config.projectRoot, 'models');
    config.modelOutputPath = fullfile(config.modelsDir, 'ocrModel.mat');

    % Image preprocessing parameters
    config.imageSize    = [32 32];  % [height, width]
    config.minPixelArea = 20;       % remove small blobs / noise

    % HOG feature parameters
    config.hogCellSize = [4 4];     % cell size in pixels

    % Training parameters
    config.randomSeed      = 42;
    config.svmKernel       = 'linear';
    config.svmBoxConstraint = 1.0;

    % Verbosity
    config.verbose = true;
end
