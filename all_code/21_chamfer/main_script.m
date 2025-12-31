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
addpath r:\public_html\courses\cse6367_spring2011\lectures\all_code\21_chamfer
cd r:\public_html\courses\cse6367_spring2011\lectures\21_chamfer\data


%%

% read an image

clear; close all;
image = read_gray('clutter1.bmp');
figure(1); imshow(image, []);
e1 = canny(image, 7);
figure(2); imshow(e1);

%%

% read a template

t1 = read_gray('hand_lf1.bmp');

% resize template to scale that matches the hand size in the image
t1 = imresize(t1, 0.3, 'bicubic');

% compute distance transform of edge image.
d1 = bwdist(e1);
[r, c] = size(t1);

% extract window where hand is located.
i = 10; j = 30;
window = d1(i:(i+r-1), j:(j+c-1));

% compute chamfer distance from t1 to the window
sum(sum(t1 .* window))

%%

% compute image of chamfer distance scores (from template
% to image windows) with no scaling

result = imfilter(d1, t1, 'symmetric');

% normalize result, to make scores between 0 and 1.
result = result / max(max(result));
figure(1); imshow(e1);
figure(2); imshow(result < .04, []);

% superimpose results on top of original image.
figure(3); imshow(max(image * 0.5, (result < 0.04) * 255), []);

%%

% compute chamfer scores for a specific scale

s = 0.95;
resized = imresize(image, s, 'bilinear');
resized_edges = canny(resized, 7);
resized_dt = bwdist(resized_edges);
chamfer_scores = imfilter(resized_dt, t1, 'symmetric');
figure(3); imshow(chamfer_scores, []);
