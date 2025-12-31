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
addpath r:\public_html\courses\cse6367_spring2011\lectures\all_code\17_gestures
cd r:\public_html\courses\cse6367_common_data\gesture_videos

%%

% detecting hands using skin and motion

filename = 'digits_short_sleeves_tian_ex3.avi';
current_frame = 44;

previous = avi_read_frame(filename, current_frame - 1);
previous_gray = double_gray(previous);
%figure(1); imshow(previous / 255);

current = avi_read_frame(filename, current_frame);
current_gray = double_gray(current);
figure(1); imshow(current / 255);

next = avi_read_frame(filename, current_frame+1);
next_gray = double_gray(next);

%%

negative_histogram = read_double_image('negatives.bin');
positive_histogram = read_double_image('positives.bin');
skin_scores = detect_skin(current, positive_histogram, negative_histogram);
figure(2); imshow(skin_scores, []);

%%

frame_diff = min(abs(current_gray-previous_gray), abs(current_gray-next_gray));
figure(3); imshow(frame_diff > 10, []);

%%

close all;
[scores, result] = detect_hands(previous, current, next, [41 31], 1, 1);
figure(4); imshow(scores, []);
figure(5); imshow(result / 255);

%%

close all;
[scores, result] = detect_hands(previous, current, next, [41 31], 1, 5);
figure(4); imshow(result / 255);

%%

current_frame = current_frame+1;
[scores, result] = frame_hands(filename, current_frame, [41 31], 1, 1);
figure(1); imshow(result / 255);

%%

filename = 'digits_short_sleeves_michalis_ex4.avi';
current_frame = 56;
close all;

[scores, result] = frame_hands(filename, current_frame, [41 31], 1, 1);
figure(1); imshow(result / 255);
%save_normalized(result, 'michalis_1.bmp');

%%

[scores, result] = frame_hands(filename, current_frame, [41 31], 1, 4);
figure(1); imshow(result / 255);
%save_normalized(result, 'michalis_4.bmp');

[scores, result] = frame_hands(filename, current_frame, [41 31], 1, 5);
figure(2); imshow(result / 255);
%save_normalized(result, 'michalis_5.bmp');

%%

% detecting hands using colored glove

filename = 'digits_model_joni_ex3.avi';
current_frame = 44;
[scores, result] = green_hands(filename, current_frame, [41 31]);
figure(1); imshow(result / 255);
%save_normalized(result, 'green1.bmp');

%%

current_frame = current_frame+5;
[scores, result] = green_hands(filename, current_frame, [41 31]);
figure(1); imshow(result / 255);

%%

close all;
mei = compute_mei('digits_model_joni_ex3.avi', 47, 105, 1);
figure(1); imshow(mei, []);
%save_normalized(mei, 'mei_0.bmp');

%%

mei = compute_mei('digits_model_joni_ex3.avi', 183, 212, 1);
figure(1); imshow(mei, []);
%save_normalized(mei, 'mei_1.bmp');

%%

mei = compute_mei('digits_model_joni_ex3.avi', 270, 338, 1);
figure(1); imshow(mei, []);
%save_normalized(mei, 'mei_2.bmp');

%%

mei = compute_mei('digits_model_joni_ex3.avi', 399, 467, 1);
figure(1); imshow(mei, []);
%save_normalized(mei, 'mei_3.bmp');

%%

mei = compute_mei('digits_model_joni_ex3.avi', 532, 578, 1);
figure(1); imshow(mei, []);
%save_normalized(mei, 'mei_4.bmp');

%%

mei = compute_mei('digits_model_joni_ex3.avi', 650, 738, 1);
figure(1); imshow(mei, []);
%save_normalized(mei, 'mei_5.bmp');

%%

mei = compute_mei('digits_model_joni_ex3.avi', 789, 857, 1);
figure(1); imshow(mei, []);
%save_normalized(mei, 'mei_6.bmp');

%%

mei = compute_mei('digits_model_joni_ex3.avi', 915, 964, 1);
figure(1); imshow(mei, []);
%save_normalized(mei, 'mei_7.bmp');

%%

mei = compute_mei('digits_model_joni_ex3.avi',1022, 1137, 1);
figure(1); imshow(mei, []);
%save_normalized(mei, 'mei_8.bmp');

%%

mei = compute_mei('digits_model_joni_ex3.avi', 1200, 1277, 1);
figure(1); imshow(mei, []);
%save_normalized(mei, 'mei_9.bmp');

