function result = hog_feature(image, top, left, block_size)
image = double(image);
dx = [-1, 0, 1];
dy = dx';
grid_size = block_size/2;

gradient_x = imfilter(image, dx, 'same', 'symmetric');
gradient_y = imfilter(image, dy, 'same', 'symmetric');

gradient_orientation = atan2(gradient_y, gradient_x);
gradient_orientation = gradient_orientation/pi * 180;
gradient_orientation(gradient_orientation < 0) = gradient_orientation(gradient_orientation < 0) + 180;
gradient_orientation(gradient_orientation > 180) = 180;

temp = gradient_orientation(top : (top + block_size - 1), left : (left + block_size -1));

result = temp / norm(temp);
result(result > 0.2) = 0.2;
result = result/norm(result);

end
