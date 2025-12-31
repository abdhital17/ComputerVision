function class_label = dtw_classifier_green(filename, start_frame, end_frame)
trainingframes = read_gt('start_end_frames_model_quan_ex3.txt');
trainingfile = "digits_model_quan_ex3.avi";

testTrajectory = green_hand_trajectory(filename, start_frame, end_frame);
Q = testTrajectory;

rtn = [];
for x = 1:10
    trainingstart = trainingframes(x,2);
    trainingend = trainingframes(x,3);
    trainingTrajectory = green_hand_trajectory(trainingfile, trainingstart, trainingend);
    M = trainingTrajectory;
    
    
    m = size(M,1);
    n = size(Q,1);
    scores = zeros(m, n);

    scores(1,1) = cost(M(1,:),Q(1,:));
    for i = 2:m
        scores(i,1) = scores(i-1,1) + cost(M(i,:), Q(1,:));
        for j = 2:n
            scores(1,j) = scores(1, j-1) + cost(M(1,:), Q(j,:));
            
        end
    end
    
    
    for i = 2:m
        for j = 2:n
            scores(i,j) = cost(M(i,:), Q(j,:))  + min([scores(i-1, j), scores(i,j-1), scores(i-1, j-1)]);
        end
    end
    rtn = [rtn scores(m,n)];
end
[minval, class_label] = min(rtn);
class_label = class_label - 1;
end

function c = cost(M, Q)
c = euclidean_distance(M, Q);
end


