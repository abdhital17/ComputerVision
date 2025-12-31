function trajectory = green_hand_trajectory(filename, start_frame, end_frame)
trajectory = [];
frames = read_video_frames(filename);
for i = start_frame:end_frame
    [scores, result, centers] = green_hands(frames, i, [40,30]);
    centers = flip(centers);
    trajectory = [trajectory; centers];
end
end
