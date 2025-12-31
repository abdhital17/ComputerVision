function result = compute_mei(filename, start_frame, end_frame, blur_sigma)

% function result = compute_mei(filename, start_frame, end_frame, blur_sigma)

previous = avi_read_gray(filename, start_frame);
rows = size(previous, 1);
cols = size(previous, 2);
result = zeros(rows, cols);

for frame = (start_frame+1):end_frame
    disp(frame);
    current = avi_read_gray(filename, frame);
    diff = abs(current-previous);
    diff = blur_image(diff, blur_sigma);
    result = result+diff;
    previous = current;
end

