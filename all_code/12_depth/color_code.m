function result = color_code(depth_image, max_limit)

% function result = color_code(depth_image)
%
% color code:
% white -> yellow -> red -> green -> blue

depth_data = double(depth_image);
if (nargin == 2)
    depth_data(depth_data > max_limit) = 0;
end

nonzero = (depth_data > 0);
nonzero_values = depth_data(nonzero);
minimum = min(nonzero_values);
maximum = max(nonzero_values);
nonzero_values = nonzero_values - minimum + 1;
nonzero_values = nonzero_values * (1020/(maximum-minimum+1));
nonzero_values = round(nonzero_values);
depth_data(nonzero) = nonzero_values;

rows = size(depth_data, 1);
cols = size(depth_data, 2);

result = zeros(rows, cols, 3, 'uint8');
red = zeros(rows, cols, 'uint8');
green = zeros(rows, cols, 'uint8');
blue = zeros(rows, cols, 'uint8');

selected = ((depth_data > 0) & (depth_data <= 255));
red(selected) = 255;
green(selected) = 255;
blue(selected) = 255 - depth_data(selected);

selected = ((depth_data > 255) & (depth_data <= 2*255));
red(selected) = 255;
green(selected) = 510 - depth_data(selected);
blue(selected) = 0;

selected = ((depth_data > 2*255) & (depth_data <= 3*255));
red(selected) = 765 - depth_data(selected);
green(selected) = depth_data(selected) - 510;
blue(selected) = 0;

selected = ((depth_data > 3*255) & (depth_data <= 4*255));
red(selected) = 0;
green(selected) = 1020-depth_data(selected);
blue(selected) = depth_data(selected) - 765;

result(:,:,1) = red;
result(:,:,2) = green;
result(:,:,3) = blue;

result = uint8(result);

