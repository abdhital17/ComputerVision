%Abhishek Dhital
%1001548204

%main function
function [top, bottom, left, right] = find_bounding_box(inputArg1)

[sequence_name, frame] = parse_frame_name(inputArg1);

img1 = read_gray(make_frame_name(sequence_name, frame));

img0 = read_gray(make_frame_name(sequence_name, frame - 1));
img2 = read_gray(make_frame_name(sequence_name, frame + 1));

img1 = double(img1);

img0 = double(img0);
img2 = double(img2);

diff1 = abs(img0 - img1);
diff2 = abs(img2 - img1);

motion = min(diff1, diff2);

%imshow(diff1, []);

threshold = 5;
thresholded = (motion > threshold);
%imshow(thresholded, []);

[labels, number] = bwlabel(thresholded, 4);
%figure(1); imshow(labels, []);
colored = label2rgb(labels, @spring, 'c', 'shuffle');
%figure(2); imshow(colored);

% find the largest connected component
% create an array of counters, one for each connected component.
counters = zeros(1,number);
for i = 1:number
    % for each i, we count the number of pixels equal to i in the labels
    % matrix
    % first, we create a component image, that is 1 for pixels belonging to
    % the i-th connected component, and 0 everywhere else.
    component_image = (labels == i);
    
    % now, we count the non-zero pixels in the component image.
    counters(i) = sum(component_image(:));
end

%find the id of the largest component
[area, id] = max(counters);
person = (labels == id);
imshow(person, []);

final_output = regionprops(person, 'BoundingBox');

final_output = final_output.BoundingBox;
%disp(final_output);
top = round(final_output(2));
bottom = round(top + final_output(4));
left = round(final_output(1));
right = round(left + final_output(3));

%disp(top);
%disp(bottom);
%disp(left);
%disp(right);


img1 = imread(make_frame_name(sequence_name, frame), 'tif');
%disp(size(img1));
imshow(draw_rectangle(img1, [255, 255, 0], top, bottom, left, right));
end



