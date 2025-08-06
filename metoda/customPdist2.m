function dists = customPdist2(X, features, distanceMetric)
    % customPdist2 - Niestandardowa funkcja obliczania odległości pomiędzy wektorami cech
    % X           - macierz punktów testowych (n x m), gdzie n to liczba próbek, a m to liczba cech
    % features    - macierz zbioru cech (p x m), gdzie p to liczba punktów treningowych, a m to liczba cech
    % distanceMetric - określa miarę odległości (np. 'euclidean', 'manhattan')
    
    [n, m] = size(X); % n - liczba próbek w X, m - liczba cech
    p = size(features, 1); % p - liczba punktów treningowych
    
    dists = zeros(n, p);
    
    switch lower(distanceMetric)
        case 'euclidean'
            for i = 1:n
                for j = 1:p
                    dists(i, j) = sqrt(sum((X(i, :) - features(j, :)).^2));
                end
            end
        case 'manhattan'
            for i = 1:n
                for j = 1:p
                    dists(i, j) = sum(abs(X(i, :) - features(j, :)));
                end
            end
        case 'cosine'
            for i = 1:n
                for j = 1:p
                    dists(i, j) = 1 - (dot(X(i, :), features(j, :)) / (norm(X(i, :)) * norm(features(j, :))));
                end
            end
        otherwise
            error('Nieobsługiwana miara odległości: %s', distanceMetric);
    end
end