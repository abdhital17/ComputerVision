function result = highlight_range(image, low, high)

% function result = highlight_range(image, low, high)

invalid = (image == 0);
result = image-low;
result(image < low) = 0;
result(image > high) = 0;
result(invalid) = 0;
imshow(result, []);


