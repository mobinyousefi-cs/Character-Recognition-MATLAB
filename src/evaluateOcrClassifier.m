% ======================================================================================================================
% Project: Character Recognition Using MATLAB (OCR)
% File: evaluateOcrClassifier.m
% Author: Mobin Yousefi (GitHub: https://github.com/mobinyousefi-cs)
% Created: 2025-11-19
% Updated: 2025-11-19
% License: MIT License (see LICENSE file for details)
% ======================================================================================================================
%
% Evaluates the trained classifier on the test set.
% Returns a metrics struct containing accuracy and confusion matrix.

function metrics = evaluateOcrClassifier(model, imdsTest, config)
    if numel(imdsTest.Files) == 0
        warning('Test datastore is empty. Skipping evaluation.');
        metrics = struct('accuracy', NaN, 'confusionMatrix', [], 'labels', []);
        return;
    end

    [features, labels] = extractFeaturesFromDatastore(imdsTest, config);

    if config.verbose
        fprintf('  [INFO] Predicting labels for test set ...\n');
    end

    predictedLabels = predict(model, features);

    % Compute confusion matrix and accuracy
    cm       = confusionmat(labels, predictedLabels);
    accuracy = sum(predictedLabels == labels) / numel(labels);

    metrics = struct();
    metrics.accuracy        = accuracy;
    metrics.confusionMatrix = cm;
    metrics.labels          = categories(labels);

    fprintf('  [RESULT] Test Accuracy: %.2f %%\n', accuracy * 100);

    % Optional: plot confusion matrix
    figure('Name', 'Confusion Matrix');
    confusionchart(labels, predictedLabels);
    title(sprintf('OCR Confusion Matrix (Accuracy = %.2f %%)', accuracy * 100));
end
