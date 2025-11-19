# Character Recognition Using MATLAB (OCR)

This project implements a complete **Optical Character Recognition (OCR)** system in MATLAB. The pipeline covers image preprocessing, feature extraction, model training, evaluation, segmentation, and final character recognition. The approach is based on classical machine learning using **HOG features + SVM (ECOC)** but is modular and extensible for deep-learning integration.

## Features

- Modular MATLAB codebase
- Preprocessing: grayscale, adaptive threshold, polarity normalization, noise removal, resizing
- HOG feature extraction
- Multi-class SVM (ECOC) classification
- Evaluation with confusion matrix and accuracy
- API for single-character recognition
- Word/line segmentation via connected components

## Project Structure

```
character-recognition-matlab/
├── src/
│   ├── main.m
│   ├── ocr_config.m
│   ├── loadCharacterDataset.m
│   ├── preprocessCharacterImage.m
│   ├── extractCharacterFeatures.m
│   ├── extractFeaturesFromDatastore.m
│   ├── trainOcrClassifier.m
│   ├── evaluateOcrClassifier.m
│   ├── recognizeSingleCharacter.m
│   └── segmentCharactersFromWord.m
├── data/
│   ├── train/
│   └── test/
└── models/
    └── ocrModel.mat
```

## Dataset

Organize dataset in folders per class:

```
data/train/A/
data/train/B/
...
data/test/A/
data/test/B/
...
```

Supports EMNIST, MNIST, printed fonts, custom handwritten sets.

## Running

```
cd src
main
```

Pipeline: load → preprocess → HOG → train SVM → evaluate → save model.

## Single Character Recognition

```matlab
load('models/ocrModel.mat');
img = imread('sample.png');
label = recognizeSingleCharacter(img, model, config)
```

## Requirements

- MATLAB R2019b+
- Image Processing Toolbox
- Computer Vision Toolbox
- Statistics & Machine Learning Toolbox

## Output

- Confusion Matrix
- Accuracy
- Trained model saved at `models/ocrModel.mat`

## Author

**Mobin Yousefi**  
GitHub: https://github.com/mobinyousefi-cs

## License

MIT License.
