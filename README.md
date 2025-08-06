# Speaker Identification Using Pitch and MFCC Features

This MATLAB project implements a speaker identification system using audio features including Mel-Frequency Cepstral Coefficients (MFCC) and pitch characteristics. The system classifies speakers into age groups (teens, twenties, thirties, fourties, fifties, nineties) using machine learning techniques.

## Project Overview

The speaker identification system processes audio data from the Common Voice dataset and extracts relevant acoustic features to train a k-Nearest Neighbors (k-NN) classifier. The system achieves speaker age group classification with high accuracy using voice characteristics.

## Features

- **Audio Feature Extraction**: Extracts MFCC, pitch, zero-crossing rate, and short-time energy features
- **Voice Activity Detection**: Filters out non-speech segments using energy and zero-crossing rate thresholds
- **Machine Learning Classification**: Uses k-NN classifier for speaker age group identification
- **Cross-Validation**: Implements k-fold cross-validation for model validation
- **Performance Evaluation**: Provides detailed accuracy metrics and confusion matrices
- **Visualization**: Generates confusion charts for both frame-level and file-level predictions

## Dataset

The project uses the Common Voice 19.0 dataset (Polish language):
- **Source**: `cv-corpus-19.0-2024-09-13/pl/`
- **Format**: MP3 audio files
- **Labels**: Speaker age groups (teens, twenties, thirties, fourties, fifties, nineties)
- **Split**: 80% training, 20% testing

## Project Structure

```
SpeakerIdentificationUsingPitchAndMFCCExample/
├── plik_moniturujacy.m          # Main script
├── metoda/                      # Custom methods
│   ├── customFitKNN.m          # Custom k-NN implementation
│   └── customPdist2.m          # Custom distance calculation
├── problem/                     # Problem-specific utilities
│   └── commonVoiceHelper.m     # Common Voice dataset helper
├── sterowanie/                  # Control utilities
│   └── TruncationAudioFile.m   # Audio file truncation (testing)
└── cv-corpus-19.0-2024-09-13/  # Dataset directory
    └── pl/                     # Polish language data
        ├── clips/              # Audio files
        └── *.tsv              # Metadata files
```

## Requirements

### MATLAB Toolboxes
- Audio Toolbox
- Signal Processing Toolbox
- Statistics and Machine Learning Toolbox

### System Requirements
- MATLAB R2020b or later
- Sufficient disk space for the Common Voice dataset (~several GB)

## Configuration Parameters

The main script (`plik_moniturujacy.m`) includes several configurable parameters:

```matlab
k = 5;                          % Number of neighbors for k-NN
energyThreshold = 0.005;        % Energy threshold for speech detection
zcrThreshold = 0.2;             % Zero-crossing rate threshold for voicing
fs = 48000;                     % Sample rate
windowLength = 0.025*fs;        % Window length (25ms)
overlapLength = 0.0125*fs;      % Overlap length (12.5ms)
splitPercent = 0.8;             % Train/test split ratio
MfccM = 13;                     % Number of MFCC coefficients
```

## Usage

1. **Setup**: Ensure all required MATLAB toolboxes are installed
2. **Dataset**: Place the Common Voice dataset in the project directory
3. **Run**: Execute the main script:

```matlab
run('plik_moniturujacy.m')
```

## Workflow

The system follows these main steps:

1. **Data Loading**: Load audio files and labels using `commonVoiceHelper`
2. **Data Splitting**: Split dataset into training (80%) and testing (20%) sets
3. **Feature Extraction**: Extract MFCC, pitch, zero-crossing rate, and energy features
4. **Voice Activity Detection**: Filter frames using energy and voicing thresholds
5. **Feature Normalization**: Normalize features using z-score normalization
6. **Model Training**: Train k-NN classifier with extracted features
7. **Cross-Validation**: Perform k-fold cross-validation for model assessment
8. **Testing**: Evaluate model on test set with frame-level and file-level metrics
9. **Visualization**: Generate confusion matrices and accuracy reports

## Performance

The system achieves the following performance metrics:

- **Validation Accuracy**: ~89% (cross-validation)
- **Frame-level Accuracy**: Individual accuracy per age group varies (49-94%)
- **File-level Accuracy**: Aggregated predictions using majority voting

### Age Group Performance:
- Fifties: 93.85%
- Fourties: 84.97%
- Teens: 86.54%
- Twenties: 85.00%
- Thirties: 80.60%
- Nineties: 49.70% (limited data)

## Output

The system generates:
- Training and validation accuracy metrics
- Confusion matrices for both frame-level and file-level predictions
- Visual confusion charts
- Detailed performance statistics per age group

## Customization

### Adding New Features
Modify the `audioFeatureExtractor` configuration in the main script to include additional features.

### Changing Classification Algorithm
Replace the `customFitKNN` call with alternative classifiers from MATLAB's Machine Learning Toolbox.

### Adjusting Thresholds
Tune `energyThreshold` and `zcrThreshold` parameters for different noise conditions or audio quality.

## Troubleshooting

### Common Issues:
1. **Memory Issues**: Reduce dataset size using `TruncationAudioFile` function
2. **Audio Format Issues**: Ensure audio files are in supported formats (MP3, WAV, etc.)
3. **Path Issues**: Verify that all subdirectories are properly added to MATLAB path

### Performance Optimization:
- Use parallel processing for feature extraction on large datasets
- Consider feature selection techniques to reduce dimensionality
- Experiment with different window sizes and overlap ratios

## Contributors

This project implements speaker identification techniques for academic and research purposes.

## License

This project is for educational and research use. Please respect the Common Voice dataset license terms.
