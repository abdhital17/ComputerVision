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
addpath r:\public_html\courses\cse6367_spring2011\lectures\all_code\25_tracking
addpath r:\public_html\courses\cse6367_common_data\1_intro_data\walkstraight

%%

previous = read_gray('frame0053.tif');
current = read_gray('frame0054.tif');
current_frame = 54;

figure(1); imshow(previous, []);
figure(2); imshow(current, []);

%%

% manual initialization: specifying the head location.

block = previous(65:87, 184:206);
block_rows = size(block, 1);
block_cols = size(block, 2);
half_rows = floor(block_rows / 2);
half_cols = floor(block_cols / 2);
figure(3); imshow(block, []);

%%

scores = normalized_correlation(current, block);
max_score = max(max(scores));
[max_rows, max_cols] = find(scores == max_score);
max_location = [max_rows(1), max_cols(1)];

current_top = max_location(1) - half_rows;
current_bottom = max_location(1) + half_rows;
current_left = max_location(2) - half_cols;
current_right = max_location(2) + half_cols;

result = draw_rectangle1(current, current_top, current_bottom, current_left, current_right);
figure(3); imshow(result, []);

%%

% tracking, without updating the object description.

current_frame = current_frame + 1
filename = sprintf('frame00%d.tif', current_frame);
current = read_gray(filename);

scores = normalized_correlation(current, block);
max_score = max(max(scores));
[max_rows, max_cols] = find(scores == max_score);
max_location = [max_rows(1), max_cols(1)];

current_top = max_location(1) - half_rows;
current_bottom = max_location(1) + half_rows;
current_left = max_location(2) - half_cols;
current_right = max_location(2) + half_cols;

result = draw_rectangle1(current, current_top, current_bottom, current_left, current_right);
figure(3); imshow(result, []);


%%

% tracking,  updating the object description.

current_frame = current_frame + 1
filename = sprintf('frame00%d.tif', current_frame);
current = read_gray(filename);

scores = normalized_correlation(current, block);
max_score = max(max(scores));
[max_rows, max_cols] = find(scores == max_score);
max_location = [max_rows(1), max_cols(1)];

current_top = max_location(1) - half_rows;
current_bottom = max_location(1) + half_rows;
current_left = max_location(2) - half_cols;
current_right = max_location(2) + half_cols;

result2 = draw_rectangle1(current, current_top, current_bottom, current_left, current_right);
block = current(current_top:current_bottom, current_left:current_right);
figure(4); imshow(result2, []);




%%

% manual initialization: specifying the right foot location.

previous = read_gray('frame0053.tif');
current = read_gray('frame0054.tif');
current_frame = 53;

figure(1); imshow(previous, []);
figure(2); imshow(current, []);

block = previous(191:209, 233:245);
block_rows = size(block, 1);
block_cols = size(block, 2);
half_rows = floor(block_rows / 2);
half_cols = floor(block_cols / 2);
figure(3); imshow(block, []);
current_top = 191;
current_bottom = 209;
current_left = 233;
current_right = 245;

%%

% tracking, without updating the object description. 
% track lost at frame 57

current_frame = current_frame + 1
filename = sprintf('frame00%d.tif', current_frame);
current = read_gray(filename);

scores = normalized_correlation(current, block);
max_score = max(max(scores));
[max_rows, max_cols] = find(scores == max_score);
max_location = [max_rows(1), max_cols(1)];

current_top = max_location(1) - half_rows;
current_bottom = max_location(1) + half_rows;
current_left = max_location(2) - half_cols;
current_right = max_location(2) + half_cols;

result = draw_rectangle1(current, current_top, current_bottom, current_left, current_right);
figure(3); imshow(result, []);


%%

% tracking,  updating the object description. 
% track lost at frame 58.

current_frame = current_frame + 1
filename = sprintf('frame00%d.tif', current_frame);
current = read_gray(filename);

scores = normalized_correlation(current, block);
max_score = max(max(scores));
[max_rows, max_cols] = find(scores == max_score);
max_location = [max_rows(1), max_cols(1)];

current_top = max_location(1) - half_rows;
current_bottom = max_location(1) + half_rows;
current_left = max_location(2) - half_cols;
current_right = max_location(2) + half_cols;

result2 = draw_rectangle1(current, current_top, current_bottom, current_left, current_right);
block = current(current_top:current_bottom, current_left:current_right);
figure(4); imshow(result2, []);

%%

% tracking, without updating the object description. 
% considering only nearby locations.
% track lost at frame 62

current_frame = current_frame + 1
filename = sprintf('frame00%d.tif', current_frame);
current = read_gray(filename);

scores = normalized_correlation(current, block);
previous_center_row = (current_top + current_bottom) / 2;
previous_center_col = (current_left + current_right) / 2;

radius = 40;
search_top = max(previous_center_row - radius, 1);
search_bottom = min(previous_center_row + radius, size(current, 1));
search_left = max(previous_center_col - radius, 1);
search_right = min(previous_center_col + radius, size(current, 2));
search_region = zeros(size(current));
search_region(search_top:search_bottom, search_left:search_right) = 1;
scores = scores .* search_region;

max_score = max(max(scores));
[max_rows, max_cols] = find(scores == max_score);
max_location = [max_rows(1), max_cols(1)];

current_top = max_location(1) - half_rows;
current_bottom = max_location(1) + half_rows;
current_left = max_location(2) - half_cols;
current_right = max_location(2) + half_cols;

result = draw_rectangle1(current, current_top, current_bottom, current_left, current_right);
figure(3); imshow(result, []);


%%



