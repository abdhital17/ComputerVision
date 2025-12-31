%Abhishek Dhital
%1001548204

function [row_speed, col_speed] = person_speed(initial_frame, final_frame)

[initial_top, initial_bottom, initial_left, initial_right] = find_bounding_box(initial_frame);
[final_top, final_bottom, final_left, final_right] = find_bounding_box(final_frame);

[~,frame_num1] = parse_frame_name(initial_frame);
[~,frame_num2] = parse_frame_name(final_frame);

frame_diff = abs(frame_num2 - frame_num1);

%average displacement in the vertical direction (rows)
%we have two different "differences" to account for displacement in the vertical direction
%since they are not exactly the same, it would be better to use their mean
%as the displacement; same for horizontal direction

avg_vertical_disp = ((final_top - initial_top) + (final_bottom - initial_bottom))/2;

%average displacement in the horizontal direction (columns)
avg_horizontal_disp = ((final_left - initial_left) + (final_right - initial_right))/2;

%row_speed in terms of pixels per frame
row_speed = avg_vertical_disp / frame_diff;

%column_speed in terms of pixels per frame
col_speed = avg_horizontal_disp / frame_diff;

end
