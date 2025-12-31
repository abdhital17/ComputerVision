function [average, eigenvectors, eigenvalues] = mnist_pca(data_file, class_label, d) 
[mnist_digits, mnist_labels] = loadfile(data_file);

%find the indices in mnist_labels where label is = class_label
indices = find(mnist_labels == class_label);
n = size(indices, 1);

eigenvalues = [];
eigenvectors = [];
vectors = [];
%now use the indices to find the eigenvectors and eigenvalues of images at those indices
for i = 1:n
    img = mnist_digits(:,:,indices(i));
    img = img(:);
    vectors = [vectors img];
end
[average, evectors, evalues] = compute_pca(double(vectors));

%since evalues is already sorted in descending order
eigenvalues = evalues(1:d, :);
for i = 1:d
  eigenvectors = [eigenvectors evectors(:, i)];
end

%disp(evalues(1:d,:));

end

function [mnist_digits, mnist_labels] = loadfile(data_file)
mnist_file = data_file;
fid = fopen(mnist_file , 'r');

[number, count] = fread(fid, 1, 'int32');
if count ~=1
    disp('failed to read number');
end

[mnist_permutation, count] = fread(fid, number, 'int32');
if count ~= mnist_permutation
    disp('failed to read number');
end

[mnist_labels, count] = fread(fid, number, 'uchar');
if count ~= number
    disp('failed to read number');
end
    
mnist_digits = fread(fid, [28, 28 * number], 'uint8=>uint8');
mnist_digits = reshape(mnist_digits, [28, 28, number]);

fclose(fid);
end

function [average, eigenvectors, eigenvalues] = compute_pca(vectors)
number = size(vectors, 2);
average = [mean(vectors')]';
centered_vectors = zeros(size(vectors));

for index = 1:number
    centered_vectors(:, index) = vectors(:, index) - average;
end
covariance_matrix = centered_vectors * centered_vectors';
[eigenvectors eigenvalues] = eig(covariance_matrix);

eigenvalues= diag(eigenvalues);
[eigenvalues, indices] = sort(eigenvalues, 'descend');
eigenvectors = eigenvectors(:, indices);
end


