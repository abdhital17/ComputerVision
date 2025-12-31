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
addpath r:\public_html\courses\cse6367_spring2011\lectures\all_code\09_templates
addpath r:\public_html\courses\cse6367_common_data\face_data\frgc2_b
cd r:\public_html\courses\cse6367_common_data\face_data

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%
%%%         Beginning of template matching code
%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%

% computing average face
face_avg = face_average();
imshow(face_avg, []);

% what is wrong with using the average as our template for normalized
% correlation?


% we must keep only the essentials
imshow(face_avg(:, 20:80), []);
imshow(face_avg(25:86, 25:75), []);

%% 

% applying normalized correlation to find faces

clear;
load face_filter;
imshow(face_filter, []);



photo = read_gray('vassilis1g.bmp');
figure(1); imshow(photo, []);
result = normxcorr2(face_filter, photo);
figure(2); imshow(result);

result = normalized_correlation(photo, face_filter);
type normalized_correlation;
figure(3); imshow(result);

% a trick for visualizing the result: superimpose result on a darker 
% version of the original image
visualization = max((result > 0.6)*255, photo * 0.7);
figure(4); imshow(visualization, []);

%%

photo = read_gray('faces5b.bmp');
figure(1); imshow(photo, []);
result = normalized_correlation(photo, face_filter);
figure(3); imshow(result);
% visualizing the result.
figure(4); imshow(max((result > 0.4)*255, photo * 0.7), []);

%%

photo = read_gray('vassilis1e.bmp');
figure(1); imshow(photo, []);
result = normalized_correlation(photo, face_filter);
figure(3); imshow(result);
% visualizing the result.
visualization = max((result > 0.4)*255, photo * 0.7);
figure(4); imshow(visualization, []);

%%
% searching over multiple scales

type multiscale_correlation;
[result2, scales] = multiscale_correlation(photo, face_filter, 0.5:0.1:3);
visualization2 = max((result2 > 0.6)*255, photo * 0.7);
figure(5); imshow(visualization2, []);

close all; clear;
load face_filter;
photo = read_gray('faces5b.bmp');
figure(1); imshow(photo, []);
[result2, scales] = multiscale_correlation(photo, face_filter, 0.5:0.1:3);
visualization2 = max((result2 > 0.72)*255, photo * 0.7);
% visualizing the result.
figure(2); imshow(visualization2, []);

%%

[result, boxes] = template_detector_demo(photo, face_filter, 0.5:0.1:3., 0, 1);
figure(2); imshow(result, [])

%%

% handling rotations
close all; clear;
load face_filter;
photo = read_gray('vassilis2b.bmp');
figure(1); imshow(photo, []);
[result, boxes] = template_detector_demo(photo, face_filter, 0.5:0.1:3., 0, 1);
% the result is incorrect
figure(3); imshow(result, [])

scales = 0.5:0.1:3;
rotations = -10:5:10;
[result2, boxes2] = template_detector_demo(photo, face_filter, scales, rotations, 1);
% the result is correct
figure(4); imshow(result2, [])

%%
% three more examples

close all; clear;
load face_filter;
photo = read_gray('faces5.bmp');
[result, boxes] = template_detector_demo(photo, face_filter, 0.5:0.1:3., 0, 1);
figure(3); imshow(result, [])

%%

clear;
load face_filter;
photo = read_gray('vassilis_joni_matheen.bmp');
[result, boxes] = template_detector_demo(photo, face_filter, 0.5:0.1:3., 0, 3);
figure(2); imshow(result, [])

%%

clear;
load face_filter;
photo = read_gray('faces4.bmp');
[result, boxes] = template_detector_demo(photo, face_filter, 1:0.1:3., 0, 7);
% the correct results have rank 5 and 7
imshow(result, [])

%%
% question: what matrix has the maximum normalized correlation with
% face_filter?



% answer: itself: normalized correlation of x with y is 1 iff x=y

a = normxcorr2(face_filter, face_filter);
max(max(a))
imshow(a)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%
%%%         End of template matching code
%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
