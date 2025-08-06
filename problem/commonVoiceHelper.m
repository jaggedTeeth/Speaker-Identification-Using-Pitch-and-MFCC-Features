function ads = commonVoiceHelper(dir)

trainTable = readtable(fullfile(dir,"pl","train.tsv"),FileType="text",Delimiter="tab");
 % valTable = readtable(dir + fullfile("pl","test.tsv"),FileType="text",Delimiter="tab");
dataTable = [trainTable];
dataTable

dataTable.age = string(dataTable.age);
dataTable.path = string(dataTable.path);
ids = unique(dataTable.age(~cellfun('isempty', dataTable.age)));
counts = zeros(length(ids),1);
for i = 1:length(ids)
    counts(i) = sum(strcmp(dataTable.age,ids(i)));
end
[s, idxs] = sort(counts);
ids = ids(idxs);
rows = ismember(dataTable.age,ids);

trainPaths = repelem(fullfile("pl","clips"), height(trainTable))';
paths = [trainPaths];

files = fullfile(dir, paths(rows),string(dataTable.path(rows)));

speakers = string(dataTable.age(rows));
ads = audioDatastore(files);
ads.Labels = categorical(speakers,unique(speakers));
end