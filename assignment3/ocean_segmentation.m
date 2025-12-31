%Abhishek Dhital
%1001548204

function [] = ocean_segmentation(my_image) 

my_image = double(my_image);
blur = fspecial('gaussian', 19, 2.5);
 my_image  = imfilter(my_image, blur);
dx = [-0.5, 0, 0.5];
% dx = [-1 0 1;
%       -2 0 2;
%       -1 0 1];
  
dy = dx';
  
dxgray = abs(imfilter(my_image, dx));%, 'symmetric', 'same'));
dygray = abs(imfilter(my_image, dy, 'symmetric', 'same'));

%figure(3); imshow(dxgray, []);
%figure(4); imshow(dygray, []);

dxgray = double(dxgray);
dygray = double(dygray);

grad_norms = (dxgray.^2 + dygray.^2).^0.5;

%blur = fspecial('gaussian', 9, 1.4);
%grad_norms  = imfilter(grad_norms, blur);

BW = imbinarize(grad_norms, 1);

%BW = imerode(BW, ones(5,5));
%BW = imdilate(BW, ones(5,5));

figure(7); imshow(get_component(~BW,1), []);
title("image showing the Sky area");

figure(8); imshow(get_component(~BW,2), []);
title("image showing the Ocean area");

%disp(size(get_component(BW,1)));
end
