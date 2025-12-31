function write_depth_uint8(image, filename)

image = double(image);
gray = uint8(image / max(image(:)) * 255);
imwrite(gray, filename);
