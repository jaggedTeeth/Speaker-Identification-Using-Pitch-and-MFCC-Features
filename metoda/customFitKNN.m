function model = customFitKNN(features, labels, varargin)
    % Parse input arguments
    p = inputParser;

    % Define optional parameters
    addParameter(p, 'Distance', 'euclidean', @(x) ischar(x) || isstring(x));
    addParameter(p, 'NumNeighbors', 5, @(x) isnumeric(x) && isscalar(x) && x > 0);
    addParameter(p, 'ClassNames', unique(labels), @(x) iscell(x) || isvector(x));

    % Parse the arguments
    parse(p, varargin{:});

    % Extract parameters
    distanceMetric = p.Results.Distance;
    numNeighbors = p.Results.NumNeighbors;
    classNames = p.Results.ClassNames;

    % Validate inputs
    if size(features, 1) ~= numel(labels)
        error('Number of rows in features must match the number of elements in labels.');
    end

    if ~iscategorical(labels)
        labels = categorical(labels); % Convert labels to categorical
    end

    % Create the model structure
    model = struct();
    model.Features = features;
    model.Labels = labels;
    model.DistanceMetric = distanceMetric;
    model.NumNeighbors = numNeighbors;
    model.ClassNames = classNames;

    % Add custom prediction function
    model.predict = @(X) customPredictKNN(model, X);

    % Add cross-validation function
    model.crossvalidate = @(c) customCrossValidate(model, c);

    
end

function predictions = customPredictKNN(model, X)
    % Extract model properties
    features = model.Features;
    labels = model.Labels;
    k = model.NumNeighbors;
    distanceMetric = model.DistanceMetric;

    % Calculate pairwise distances
    dists = customPdist2(X, features, distanceMetric);

    % Find the k nearest neighbors
    [~, neighborIndices] = mink(dists, k, 2);

    % Predict labels for each input sample
    numSamples = size(X, 1);
    predictions = strings(numSamples, 1); % Preallocate predictions

    for i = 1:numSamples
        % Get the neighbors' labels
        neighborLabels = labels(neighborIndices(i, :));

        % Determine the majority label (with tie-breaking)
        uniqueLabels = categories(neighborLabels);
        counts = histcounts(categorical(neighborLabels), categorical(uniqueLabels));
        [~, maxIdx] = max(counts);
        predictions(i) = uniqueLabels(maxIdx);
    end

    % Convert predictions to the same data type as the input labels
    if iscategorical(model.Labels)
        predictions = categorical(predictions);
    end
end
function partitionedModel = customCrossValidate(model, c)
    % Custom cross-validation implementation
    if ~isa(c, 'cvpartition')
        error('Input c must be a valid cvpartition object.');
    end

    % Extract data
    features = model.Features;
    labels = model.Labels;

    % Initialize results
    numFolds = c.NumTestSets;
    predictions = cell(numFolds, 1);
    actuals = cell(numFolds, 1);

    % Perform cross-validation
    for fold = 1:numFolds
        % Get training and test indices
        trainIdx = training(c, fold);
        testIdx = test(c, fold);

        % Train a new model on the training set
        trainModel = customFitKNN(features(trainIdx, :), labels(trainIdx), ...
                                  'Distance', model.DistanceMetric, ...
                                  'NumNeighbors', model.NumNeighbors);

        % Predict on the test set
        predictions{fold} = trainModel.predict(features(testIdx, :));
        actuals{fold} = labels(testIdx);
    end

    % Combine results
    partitionedModel = struct();
    partitionedModel.Predictions = predictions;
    partitionedModel.Actuals = actuals;
    partitionedModel.Partition = c;

    % Add kfoldLoss function
    partitionedModel.kfoldLoss = @(varargin) customKfoldLoss(partitionedModel, varargin{:});
end

function loss = customKfoldLoss(partitionedModel, varargin)
    % Default loss function is classification error
    p = inputParser;
    addParameter(p, 'LossFun', 'ClassifError', @(x) ischar(x) || isstring(x));
    parse(p, varargin{:});

    % Extract the loss function
    lossFun = p.Results.LossFun;

    % Initialize concatenated arrays
    allPredictions = [];
    allActuals = [];

    % Concatenate predictions and actuals from each fold
    for i = 1:numel(partitionedModel.Predictions)
        % Ensure predictions and actuals are row vectors before concatenating
        allPredictions = [allPredictions; partitionedModel.Predictions{i}(:)];
        allActuals = [allActuals; partitionedModel.Actuals{i}(:)];
    end

    % Calculate loss based on the specified loss function
    switch lower(lossFun)
        case 'classiferror'
            % Classification error
            loss = mean(allPredictions ~= allActuals);
        otherwise
            error('Unsupported LossFun: %s', lossFun);
    end
end