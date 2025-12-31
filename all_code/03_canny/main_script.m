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
addpath r:\public_html\courses\cse6367_spring2011\lectures\all_code\03_canny
cd r:\public_html\courses\cse6367_spring2011\lectures\03_canny\data

%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%
%%%         Beginning of edge detection code
%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%

clear;
filename = 'hand20.bmp';
gray = read_gray(filename);
colored_hand = double(imread('hand20.bmp'));

% reminder: since colored_hand was cast to double, we must
% divide by 255 to make it work with imshow.
imshow(colored_hand / 255);

% make it gray. Note the commonly used weights:
% 0.3 for red, 0.59 for green, 0.11 for blue.
imshow(gray, []);

%%

% suppose we want to find vertical edges, how would we?


clear;
filename = 'hand20.bmp';
gray = read_gray(filename);

dx = [
   -1 0 1;
   -2 0 2;
   -1 0 1;
   ];
dx = dx / (sum(abs(dx(:))));

figure(1);
imshow(gray, []);

figure(2);
dxgray = abs(filter2(dx, gray));
imshow(dxgray, [0 15]);

%%

% how about horizontal edges?

clear;
close all;
filename = 'hand20.bmp';
gray = read_gray(filename);

dy = [
   -1 -2 -1;
    0  0  0;
    1  2  1;
   ];
dy = dy / (sum(abs(dy(:))));

figure(3);
dygray = abs(filter2(dy, gray));
imshow(dygray, [0 15]);

%%

% what if we want to emphasize larger scales?

clear;
filename = 'hand20.bmp';
gray = read_gray(filename);
dx = [-1 0 1; -2 0 2; -1 0 1] / 8;
dy = dx';

% generate two blurred versions of the image, see how it looks
% when we apply dx to those blurred versions.

% blurring window, how to generate, what it looks like
blur_window = fspecial('gaussian', 6 * 3 + 1, 3.0);
blurred_gray = imfilter(gray, blur_window, 'symmetric');
blurred_gray2 = imfilter(gray, fspecial('gaussian', 6 * 6 + 1, 6.0), 'symmetric');
dxgray = abs(imfilter(gray, dx, 'symmetric'));
dxb1gray = abs(imfilter(blurred_gray, dx, 'symmetric'));
dxb2gray = abs(imfilter(blurred_gray2, dx, 'symmetric'));

figure(2); imshow(dxgray, [0 15]);
figure(3); imshow(dxb1gray, [0 15]);
figure(4); imshow(dxb2gray, [0 12]);

%%

% finding all edges: look for all orientations.
clear; close all;
filename = 'hand20.bmp';
gray = read_gray(filename);
dx = [-1 0 1; -2 0 2; -1 0 1] / 8;
dy = dx';

blurred_gray = imfilter(gray, fspecial('gaussian', 9, 1.4), 'symmetric');
dxb1gray = imfilter(blurred_gray, dx, 'symmetric');
dyb1gray = imfilter(blurred_gray, dy, 'symmetric');

% computing gradient norms
grad_norms = (dxb1gray.^2 + dyb1gray.^2).^0.5;

figure(1); imshow(gray, []);
figure(2); imshow(grad_norms, [0 15]);

%%

% how about detecting edges at 45 degree angle?

clear; close all;
filename = 'hand20.bmp';
gray = read_gray(filename);
dx = [-1 0 1; -2 0 2; -1 0 1] / 8;
dy = dx';

blurred_gray = imfilter(gray, fspecial('gaussian', 9, 1.4), 'symmetric');
rot45 = imrotate(dx, 45, 'bilinear', 'crop');
rot135 = imrotate(dx, 135, 'bilinear', 'crop');

figure(1); imshow(gray, []);
figure(2); imshow(abs(imfilter(blurred_gray, dx, 'symmetric')), [0 15]);
figure(3); imshow(abs(imfilter(blurred_gray, dy, 'symmetric')), [0 15]);
figure(4); imshow(abs(imfilter(blurred_gray, rot45, 'symmetric')), [0 15]);
figure(5); imshow(abs(imfilter(blurred_gray, rot135, 'symmetric')), [0 15]);

%%

close all;
fcircle = read_gray('fcircle.bmp');

blur_window = fspecial('gaussian', 61, 10.0);
blurred_fcircle = imfilter(fcircle, blur_window, 'symmetric');

figure(1); imshow(fcircle, []);
figure(2); imshow(abs(imfilter(blurred_fcircle, rot45, 'symmetric')), [0 15]);
figure(3); imshow(abs(imfilter(blurred_fcircle, rot135, 'symmetric')), [0 15]);

%%

% finding edges at all orientations using gradient norms.
clear; close all;
filename = 'hand20.bmp';
gray = read_gray(filename);
dx = [-1 0 1; -2 0 2; -1 0 1] / 8;
dy = dx';

blurred_gray = imfilter(gray, fspecial('gaussian', 9, 1.4), 'symmetric');
dxb1gray = imfilter(blurred_gray, dx, 'symmetric');
dyb1gray = imfilter(blurred_gray, dy, 'symmetric');

% computing gradient norms
grad_norms = (dxb1gray.^2 + dyb1gray.^2).^0.5;

figure(1); imshow(gray, []);
figure(2); imshow(grad_norms, [0 15]);

%% 

% What happens if we use orientations 45 and 135 instead of 0 and 90
% in computing gradient norms?
% answer: doesn't matter (slightly different results numerically, but
% none of these choices is inherently better than any other).

close all;

rot45 = imrotate(dx, 45, 'bilinear', 'loose');
rot45 = rot45 / sum(sum(abs(rot45)));
rot135 = imrotate(dx, 135, 'bilinear', 'loose');
rot135 = rot135 / sum(sum(abs(rot135)));

d45gray = imfilter(blurred_gray, rot45, 'symmetric');
d135gray = imfilter(blurred_gray, rot135, 'symmetric');

grad_norms2 = (d45gray.^2 + d135gray.^2).^0.5;

figure(1); imshow(gray, []);
figure(2); imshow(grad_norms, [0 15]);
figure(3); imshow(grad_norms2, [0 15]);

disp(sprintf('max absolute difference: %f', max(max(abs(grad_norms - grad_norms2)))));
disp(sprintf('mean absolute difference: %f', mean(mean((abs(grad_norms - grad_norms2))))));

%%

clear; close all;
filename = 'hand20.bmp';
gray = read_gray(filename);
dx = [-1 0 1; -2 0 2; -1 0 1] / 8;
dy = dx';
blurred_gray = imfilter(gray, fspecial('gaussian', 9, 1.4), 'symmetric');
dxb1gray = imfilter(blurred_gray, dx, 'symmetric');
dyb1gray = imfilter(blurred_gray, dy, 'symmetric');


% finding edge orientations

thetas =  atan2(dyb1gray, dxb1gray);

% convert orientations to [0 180] range.
thetas = (thetas) / pi * 180;
thetas(thetas < 0) = thetas(thetas < 0) + 180;
thetas(thetas > 180) = 0;

figure(1); imshow(gray, []);
figure(2); imshow(thetas, []); % not a very intuitive image to visualize.

%%

clear; close all;
filename = 'fcircle.bmp';
gray = read_gray(filename);
dx = [-1 0 1; -2 0 2; -1 0 1] / 8;
dy = dx';
blurred_gray = imfilter(gray, fspecial('gaussian', 9, 1.4), 'symmetric');
dxb1gray = imfilter(blurred_gray, dx, 'symmetric');
dyb1gray = imfilter(blurred_gray, dy, 'symmetric');


% finding edge orientations

thetas =  atan2(dyb1gray, dxb1gray);
% atan2 convention:
% values: [-pi, pi]
% 0 degrees: x axis, pointing left
% y axis points down
% values increase clockwise

% convert orientations to [0 180] range.
thetas = (thetas) / pi * 180;
thetas(thetas < 0) = thetas(thetas < 0) + 180;
thetas(thetas >= 180) = 0;

figure(1); imshow(gray, []);
figure(2); imshow(thetas, []); % a somewhat more intuitive image


%%
% how to do non-max suppression
%%

% non maxima suppression

clear; close all;
filename = 'hand20.bmp';
gray = read_gray(filename);
dx = [-1 0 1; -2 0 2; -1 0 1] / 8;
dy = dx';
blurred_gray = imfilter(gray, fspecial('gaussian', 9, 1.4), 'symmetric');
dxb1gray = imfilter(blurred_gray, dx, 'symmetric');
dyb1gray = imfilter(blurred_gray, dy, 'symmetric');


% finding edge orientations

thetas =  atan2(dyb1gray, dxb1gray);

% convert orientations to [0 180] range.
thetas = (thetas) / pi * 180;
thetas(thetas < 0) = thetas(thetas < 0) + 180;
thetas(thetas > 180) = 0;

grad_norms = gradient_norms(blurred_gray);
thinned = nonmaxsup(grad_norms, thetas, 1.35);

close all;
figure(1); imshow(gray, []);
figure(2); imshow(grad_norms, [0 20]);
figure(3); imshow(thinned, [0 20]);

%%

% hysteresis thresholding
thresholded = hysthresh(thinned, 4, 8);
figure(4); imshow(thresholded, []);

%%

close all;
clear all;

%%

% using the full implementation of canny edge detection

filename = 'hand20.bmp';
gray = read_gray(filename);
result1 = canny(gray, 5);
result2 = canny4(gray, 2, 1.3, 5, 10);

figure(1); imshow(result1);
figure(2); imshow(result2);

%%

close all;

%%
