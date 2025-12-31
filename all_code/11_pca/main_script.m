% Before you run this code, make sure that you are in the right directory.
%
% First, download the zip files containing code and data for this unit, from 
% the lectures web page (accessible from the course website).
% 
% Second, unzip the zip files.
%
% Third, modify the addpath and cd commands in the beginning of the code,
% to reflect the locations of code and data on your computer
%
% Now you can copy lines from this script file and paste them to Matlab's
% command window.

%%

% The addpath and cd lines are the only lines in the code that you may have
% to change, in order to make the rest of the code work. Adjust
% the paths to reflect the locations where you have stored the code 
% and data in your computer.

restoredefaultpath;
clear all;
close all;

addpath r:\public_html\courses\cse6367_spring2011\lectures\all_code\00_detection
addpath r:\public_html\courses\cse6367_spring2011\lectures\all_code\00_images
addpath r:\public_html\courses\cse6367_spring2011\lectures\all_code\00_utilities
addpath r:\public_html\courses\cse6367_spring2011\lectures\all_code\11_pca
addpath r:\public_html\courses\cse6367_common_data\face_data\frgc2_b
cd r:\public_html\courses\cse6367_common_data\face_data

%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%
%%%         Beginning of PCA code
%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear; close all;
num_points = 100;
theta = 30 * pi/180;
points1 = rand(1, num_points) + 2;
points2 = zeros(2, num_points);
points2(1,:) = points1 * cos(theta);
points2(2,:) = points1 * sin(theta);
points3 = points2 * 3;
points3 = points3 + rand(2, num_points) / 2 - 3;
points = points3;

clear; close all;
load points;
plot_points(points, 1);

number = size(points, 2);
% note that we are transposing twice
average = [mean(points')]';
centered_points = zeros(size(points));

for index = 1:number
    centered_points(:, index) = points(:, index) - average;
end

plot_points(centered_points, 2);

%%

covariance_matrix = centered_points * centered_points';
[eigenvectors eigenvalues] = eig( covariance_matrix);

% eigenvalues is a matrix, but only the diagonal matters, so we throw
% away the rest
eigenvalues = diag(eigenvalues);
[eigenvalues, indices] = sort(eigenvalues, 'descend');
eigenvectors = eigenvectors(:, indices);

%%

% visualizing eigenvectors
plot_points(points, 1);
p1 = eigenvectors(:, 1);
p2 = eigenvectors(:, 2);
plot([0 p1(1)], [0, p1(2)], 'k-', 'linewidth', 3);
plot([0 p2(1)], [0, p2(2)], 'r-', 'linewidth', 3);

%%
% project a point
p1 = eigenvectors(:,1);
v10 = points(:, 10);
projection = p1' * (v10 - average);
p1
projection

% equivalent:
projection = sum(p1 .* (v10 - average));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%
%%%  Beginning of code about eigenfaces
%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%


% eigenfaces
%%
% create a set of training images, by cropping and resizing to half size
clear;
filenames = get_frgc2b_filenames();

number = prod(size(filenames));
image_vertical = 31;
image_horizontal = 25;
image_size = image_vertical * image_horizontal;
faces = zeros(image_size, number);

for index = 1: number
    image = read_gray(filenames{index});
    image = image(25:86, 26:75);
    image = imresize(image, 0.5, 'bilinear');
    faces(:, index) = image(:);
    disp(index);
end
%save faces1032 faces

%%
% normalize our training set of faces, so that the mean is 0 and
% the standard deviation is 1.
clear;
load faces1032;
face_size = [31, 25];

number = size(faces, 2);
dimensions = size(faces, 1);

% set mean of all faces to 0, and std to 1.
for index = 1: number
    face = faces(:, index);
    face = (face - mean(face)) / std(face);
%    face = (face - mean(face));
    faces(:, index) = face;
end
%%
% do pca

tic; [mean_face, eigenvectors, eigenvalues] = compute_pca(faces); toc

%%

% visualizing eigenfaces:
close all;  %close all figures currently on display.
figure(1); imshow(imresize(reshape(eigenvectors(:, 1), 31, 25), 10, 'bilinear'), []);
figure(2); imshow(imresize(reshape(eigenvectors(:, 2), 31, 25), 10, 'bilinear'), []);
index = 2;
%%

% execute this chunk of code again and again, to see the next eigenface.

index = index+1 
figure(3); 
evec = reshape(eigenvectors(:, index), 31, 25);
imshow(imresize(evec, 10, 'bilinear'), []);
%%
% An example of reconstruction:

%%
% store in v1 and f1 an example face image (v1 is a vectorized form 
% of f1).

face_size = [31, 25];
v1 = faces(:, 13);
f1 = reshape(v1, face_size);
k = 0;
figure(1); imshow(f1, []);

%%
% representing face image v1 using reconstructed0, which is 
% just the average face

term0 = mean_face;
term0 = reshape(term0, face_size);
reconstructed0 = term0;
figure(2); imshow(reconstructed0, []);

%%
% representing face image v1 using reconstructed1, which is 
% the average face plus a constant times the first eigenvector.

x1 = v1' * eigenvectors(:, 1);
term1 = x1 * eigenvectors(:, 1);
term1 = reshape(term1, face_size);

reconstructed1 = term0 + term1;
figure(3); imshow(reconstructed1, []);
%%
% representing face image v1 using reconstructed1, which is 
% the average face plus a linear combination of the first two
% eigenvectors.

x2 = v1' * eigenvectors(:, 2);
term2 = x2 * eigenvectors(:, 2);
term2 = reshape(term1, face_size);
 
reconstructed2 = reconstructed1 + term2;
figure(2); imshow(reconstructed2, []);

%%
% representing face image v1 using reconstructed1, which is 
% the average face plus a linear combination of the first three
% eigenvectors.

x = v1' * eigenvectors(:, 3);
term = x * eigenvectors(:, 3);
term = reshape(term1, face_size);
 
reconstructed3 = reconstructed2 + term;
figure(3); imshow(reconstructed2, []);

%%
clear;
% loads the mean face, eigenvectors, and eigenvalues
load faces1032;
load final_eigens;

face_size = [31, 25];

% store in f1 an example face image.
f1 = faces(:, 13);
f1 = reshape(f1, size(mean_face));
k = 0;
%%
% execute this chunk of code again and again to see
% how the face is reconstructed using more and more
% eigenvectors. k is the number of eigenvectors used.
k = k+1

% compute the approximation of f1 obtained using the first k eigenvectors.
ev = eigenvectors(:, 1:k);
p = pca_projection(f1, mean_face, ev);
b = pca_backprojection(p, mean_face, ev);
rb = reshape(b, face_size);

%filename = sprintf('face13_%d.bmp', k)
%save_normalized(rb, filename);

rrb = imresize(rb, 9, 'bilinear');
figure(5); imshow(rrb, []);
%%

index = 0;
%% 
ev10 = eigenvectors(:, 1:10);
ev20 = eigenvectors(:, 1:20);
ev40 = eigenvectors(:, 1:40);
ev100 = eigenvectors(:, 1:100);
%%
% visualizing the result of projection/backprojection.
% replace the next line with any value between 1 and 1032. index
% specifies a face from the faces array.
index = index+1

f1 = faces(:, index); 
p10 = pca_projection(f1, mean_face, ev10); 
b10 = pca_backprojection(p10, mean_face, ev10); 
p20 = pca_projection(f1, mean_face, ev20); 
b20 = pca_backprojection(p20, mean_face, ev20); 
p40 = pca_projection(f1, mean_face, ev40); 
b40 = pca_backprojection(p40, mean_face, ev40); 
p100 = pca_projection(f1, mean_face, ev100); 
b100 = pca_backprojection(p100, mean_face, ev100); 

rf1 = imresize(reshape(f1, face_size), 9, 'bilinear');
rb10 = imresize(reshape(b10, face_size), 9, 'bilinear');
rb20 = imresize(reshape(b20, face_size), 9, 'bilinear');
rb40 = imresize(reshape(b40, face_size), 9, 'bilinear');
rb100 = imresize(reshape(b100, face_size), 9, 'bilinear');

figure(1); imshow(rf1, []); 
figure(2); imshow(rb10, []); 
figure(3); imshow(rb40, []); 
figure(4); imshow(rb100, []); 
%%
% ignore the next 7 lines, they were used for saving images 
% for the slides.
%start = 'step';
%extension = sprintf('%d.bmp', index);
%save_normalized(rf1, [start, 'rf1_', extension]);
%save_normalized(rb10, [start, 'rb10_', extension]);
%save_normalized(rb20, [start, 'rb20_', extension]);
%save_normalized(rb40, [start, 'rb40_', extension]);
%save_normalized(rb100, [start, 'rb100_', extension]);

%%
% reconstructing a picture of a tree using eigenfaces.

f = read_gray('resized_gray_tree.bmp');
f1 = f(:);
p10 = pca_projection(f1, mean_face, ev10); 
b10 = pca_backprojection(p10, mean_face, ev10); 
p20 = pca_projection(f1, mean_face, ev20); 
b20 = pca_backprojection(p20, mean_face, ev20); 
p40 = pca_projection(f1, mean_face, ev40); 
b40 = pca_backprojection(p40, mean_face, ev40); 
p100 = pca_projection(f1, mean_face, ev100); 
b100 = pca_backprojection(p100, mean_face, ev100); 

rf1 = imresize(reshape(f1, face_size), 9, 'bilinear');
rb10 = imresize(reshape(b10, face_size), 9, 'bilinear');
rb20 = imresize(reshape(b20, face_size), 9, 'bilinear');
rb40 = imresize(reshape(b40, face_size), 9, 'bilinear');
rb100 = imresize(reshape(b100, face_size), 9, 'bilinear');

figure(1); imshow(rf1, []); 
figure(2); imshow(rb10, []); 
figure(3); imshow(rb40, []); 
figure(4); imshow(rb100, []); 
%%

% interesting indices: 5, 8, 14
% some interesting examples of the effects of PCA on faces.
clear;
load faces1032;
load final_eigens;
face_size = [31 25];

index = 8; 
f1 = faces(:, index);
figure(1);  imshow(imresize(reshape(f1, face_size), 10, 'bilinear'), []);

p = eigenvectors(:, 1:10); pr = pca_projection(f1, mean_face, p);
bp1 = pca_backprojection(pr, mean_face, p);
figure(2); imshow(imresize(reshape(bp1, face_size), 10, 'bilinear'), []);

p =  eigenvectors(:, 1:40); pr = pca_projection(f1, mean_face, p);
bp2 = pca_backprojection(pr, mean_face, p);
figure(3); imshow(imresize(reshape(bp2, face_size), 10, 'bilinear'), []);

p =  eigenvectors(:, 1:100); pr = pca_projection(f1, mean_face, p);
bp3 = pca_backprojection(pr, mean_face, p);
figure(4); imshow(imresize(reshape(bp3, face_size), 10, 'bilinear'), []);

%save_normalized(reshape(f1, 31, 25), 'face5_orig.bmp');
%save_normalized(reshape(bp1, 31, 25), 'face5_10.bmp');
%save_normalized(reshape(bp2, 31, 25), 'face5_40.bmp');
%save_normalized(reshape(bp3, 31, 25), 'face5_100.bmp');

%%

%%
% apply correlation-based detection on a photograph.

clear; close all;
% load average face
load face_filter;

% load a photograph
photo = read_gray('faces4.bmp');

% rotate the photograph to make faces more upright (we 
% are cheating a bit, to save time compared to searching
% over multiple rotations).
photo2 = imrotate(photo, -10, 'bilinear');

% w1 and w2 are the locations of the faces, according to me.
% Used just for bookkeeping.
w1 = photo2(132:218, 221:290);
w2 = photo2(299:372, 133:192);

% apply the normalized correlation-based detector, and get the 
% top 38 matches.
tic; [result1, boxes1] = template_detector_demo(photo2, face_filter, 0.5:0.15:3., 0, 38); toc
figure(1); imshow(result1, [])
% correct results are: w2 at rank 25, w1 at rank 38

%%
% now, apply a face detector that uses normalized correlation to get the 
% top 50 results, and then uses PCA to select 9 out of those 50 results.
% the next line takes 3.5 seconds on my desktop
tic; [result2, boxes2] = face_detector_demo(photo2, 0.5:0.15:3., 0, 9, 10); toc
figure(2); imshow(result2, [])
% correct results are: w1 rank 1, w2 rank 9

%%
% compare the two face detectors on another example
clear; close all;
load face_filter;
photo = read_gray('faces5.bmp');

% w1 is the location of the face, according to me.
% Used just for bookkeeping.
w1 = photo(110:148, 100:130);

% apply the normalized correlation-based detector, and get the 
% top 1 match.
tic; [result1, boxes1] = template_detector_demo(photo, face_filter, 0.5:0.05:3., 0, 1); toc;
figure(1); imshow(result1, [])
% rank of correct result using normalized correlation is 1.

% now, apply the face detector that uses normalized correlation to get the 
% top 50 results, and then uses PCA to select 1 out of those 50 results.
tic; [result2, boxes2] = face_detector_demo(photo, 0.5:0.05:3., 0, 1, 10); toc
figure(2); imshow(result2, [])
% rank of correct result using the normalized correlation/PCA combo 
% is also 1.

%%
% compare the two face detectors on a third example

clear; close all;
load face_filter;
photo = read_gray('vassilis_joni_matheen.bmp');

% locations of faces according to me.
% used just for bookkeeping.
matheen = photo(59:84, 270:290);
joni = photo(65:86, 164:181);
vassilis = photo(88:116, 60:83);

% apply the normalized correlation-based detector, and get the 
% top three matches.
tic; [result1, boxes1] = template_detector_demo(photo, face_filter, 0.5:0.05:3., 0, 3); toc
figure(1); imshow(result1, [])
%

% now, apply the face detector that uses normalized correlation to get the 
% top 50 results, and then uses PCA to select 3 out of those 50 results.
tic; [result2, boxes2] = face_detector_demo(photo, 0.5:0.05:3., 0, 3, 10); toc
figure(2); imshow(result2, [])

%%
