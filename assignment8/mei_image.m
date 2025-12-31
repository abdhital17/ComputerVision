function result = mei_image(filename, start_frame, end_frame)
video = read_video_frames(filename);
frame = video(:,:,:,1);
result = zeros(size(frame));
for i = start_frame+1 : end_frame - 1
    tmpimg = double(video(:,:,:,i));
    prev = double(video(:,:,:,i-1));
    next = double(video(:,:,:,i+1));
    
    diff1 = abs(prev - tmpimg);
    diff2 = abs(next - tmpimg);
    result = result + min(diff1, diff2);
end
result = double(result);
result = (result(:,:,1) + result(:,:,2) + result(:,:,3))/3;
end
