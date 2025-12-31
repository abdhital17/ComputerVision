fid = fopen('abc.txt', 'r');
% start_end_frames_model_joni_ex3.txt
A = fscanf(fid,'%i %i %i');
A = reshape(A,3,10)';
for i= 1:10
    xxx = mei_classifier('digits_model_joni_ex3.avi', A(i,2), A(i,3));
    %xxx = dtw_classifier_green('digits_model_joni_ex3.avi', A(i,2), A(i,3));
    disp(xxx);
    
end
