function result = vector_normalized_correlation(v1, v2)

% function result = vector_normalized_correlation(v1, v2)
%
% Computes the normalized correlation between v1 and v2, which is a single
% number. This is different than normalized_correlation, which returns a
% matrix containing normalized correlation results between v2 and all
% v2-sized subwindows of v1.

centered_v1 = v1 - mean(v1);
centered_v2 = v2 - mean(v2);
norm1 = norm(centered_v1);
norm2 = norm(centered_v2);

result = sum(centered_v1 .* centered_v2) / (norm1 * norm2);
