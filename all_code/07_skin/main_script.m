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
addpath r:\public_html\courses\cse6367_spring2011\lectures\all_code\07_skin
cd r:\public_html\courses\cse6367_spring2011\lectures\07_skin\data

%%


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%
%%%         Beginning of skin detection code
%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%

% skin_detection
clear;
frame2 = double(imread('frame2.bmp'));
figure(1); imshow(frame2 / 255);

% finding a training sample
figure(2); imshow(frame2(80:120, 120:160, :) / 255);

%%

figure(2); imshow(frame2(80:120, 137:172, :) / 255);

%%

% get a training skin sample.

sample = frame2(80:120, 137:172, :);

% extract the colors of the pixels in the sample

sample_red = sample(:, :, 1);
sample_green = sample(:, :, 2);
sample_blue = sample(:, :, 3);

sample_red = sample_red(:);
sample_green = sample_green(:);
sample_blue = sample_blue(:);

% compute the mean and std for each color.

red_mean = mean(sample_red);
green_mean = mean(sample_green);
blue_mean = mean(sample_blue);

red_std = std(sample_red);
green_std = std(sample_green);
blue_std = std(sample_blue);

%%

% we have now constructed a probabilistic model of skin color.
% we can apply it to a new image:

frame20 = double(imread('frame20.bmp'));
[rows,cols, bands] = size(frame20);

skin_detection = zeros(rows, cols);

for row = 1:rows
    for col = 1:cols
        red = frame20(row, col, 1);
        green = frame20(row, col, 2);
        blue = frame20(row, col, 3);
        
        red_pr = gaussian_probability(red_mean, red_std, red);
        green_pr = gaussian_probability(green_mean, green_std, green);
        blue_pr = gaussian_probability(blue_mean, blue_std, blue);
        prob = red_pr * green_pr * blue_pr;
        skin_detection(row, col) = prob;
    end
end

figure(3); imshow(skin_detection, []);
figure(3); imshow(skin_detection > .0000001, []);

%%
% What improvements can we make?


% try in normalized rg space
clear;
frame2 = double(imread('frame2.bmp'));
figure(1); imshow(frame2 / 255);


sample = frame2(80:120, 137:172, :);

sample_red = sample(:, :, 1);
sample_green = sample(:, :, 2);
sample_blue = sample(:, :, 3);

sample_red = sample_red(:);
sample_green = sample_green(:);
sample_blue = sample_blue(:);

sample_total = sample_red + sample_green + sample_blue;
sample_red2 = sample_red ./ sample_total;
sample_red2(isnan(sample_red2)) = 0;
sample_green2 = sample_green ./ sample_total;
sample_green2(isnan(sample_green2)) = 0;

r_mean = mean(sample_red2);
g_mean = mean(sample_green2);
r_std = std(sample_red2);
g_std = std(sample_green2);

%%

% we can apply the model to a new image:

frame20 = double(imread('frame20.bmp'));
[rows,cols, bands] = size(frame20);

skin_detection2 = zeros(rows, cols);

for row = 1:rows
    for col = 1:cols
        red = frame20(row, col, 1);
        green = frame20(row, col, 2);
        blue = frame20(row, col, 3);
    
        sum = red+green+blue;
        if sum > 0
            r = red / sum;
            g = green / sum;
        else
            r = 0;
            g = 0;
        end
        
        r_prob = gaussian_probability(r_mean, r_std, r);
        g_prob = gaussian_probability(g_mean, g_std, g);
        prob = r_prob * g_prob;
        skin_detection2(row, col) = prob;
    end
end

figure(4); imshow(skin_detection2, []);
figure(4); imshow(skin_detection2 > 10, []);

% trick question: why are some values > 1?
% answer: because what we compute is a probability density function, 
% not a pure probability function.

%%


% read skin histogram
clear;
positive_histogram = read_double_image('positives.bin');

frame20 = double(imread('frame20.bmp'));
%figure(1); imshow(frame2 / 255);

result = detect_skin2(frame20, positive_histogram);
figure (5); imshow(result, []);
figure (6); imshow(result > 0.0001, []);

%%

% read histograms
clear;
negative_histogram = read_double_image('negatives.bin');
positive_histogram = read_double_image('positives.bin');

%%

frame20 = double(imread('frame20.bmp'));
%figure(1); imshow(frame2 / 255);

result = detect_skin(frame20, positive_histogram,  negative_histogram);
figure (5); imshow(result, []);

%%

close all;

