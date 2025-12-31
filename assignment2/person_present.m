%Abhishek Dhital
%1001548204

%main function
function result = person_present(inputArg1)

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

%disp(max(id));
%person = (labels == id);

%after a few trial and errors, for the given set of data, I picked 1500 as
%an appropriate threshold for the area
%if the area of largest connected component in the image would be greater
%than this threshold, then we will conclude that there is a person in the
%image. If not, we will conclude otherwise.

area_threshold = 1500;

if (area > 1800)
    result = 1;
else
    result = 0;
end
    
end
