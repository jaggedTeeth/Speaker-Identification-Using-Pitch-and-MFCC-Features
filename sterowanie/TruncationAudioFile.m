function limitedAds = TruncationAudioFile(ads, maxSamples)
% Assume you already have an audioDatastore

% Display original label distribution
disp('Original label distribution:');
countEachLabel(ads)

% Limit each label to a maximum of 30 samples
limitedFiles = [];
limitedLabels = [];

% Get the unique labels
uniqueLabels = unique(ads.Labels);

% Loop through each label and limit the number of samples
for i = 1:numel(uniqueLabels)
    % Get indices for the current label
    label = uniqueLabels(i);
    idx = find(ads.Labels == label);
    
    % Limit to maxSamples
    limitedIdx = idx(1:min(maxSamples, numel(idx)));
    
    % Collect the files and labels
    limitedFiles = [limitedFiles; ads.Files(limitedIdx)];
    limitedLabels = [limitedLabels; ads.Labels(limitedIdx)];
end

% Create a new audioDatastore with the limited files and labels
limitedAds = audioDatastore(limitedFiles, 'Labels', categorical(limitedLabels));

% Display label distribution after limiting samples
disp('Label distribution after limiting to 30 samples per label:');
countEachLabel(limitedAds)
end