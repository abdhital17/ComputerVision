function class_label = mei_classifier(filename, start_frame, end_frame)
trainingframes = read_gt('start_end_frames_model_quan_ex3.txt');
trainingfile = "digits_model_quan_ex3.avi";

testMei = mei_image(filename, start_frame, end_frame);
result = [];
for i = 1:10
    trainingstart = trainingframes(i,2);
    trainingend = trainingframes(i,3);
    trainingmei = mei_image(trainingfile, trainingstart, trainingend);
    
    dist = euclidean_distance(testMei, trainingmei);
    %dist = manhattan(testMei, trainingmei);
    result = [result dist];
    %Idx = knnsearch(testMei,trainingmei,'K', 1, 'Distance', 'Euclidean');
    %knnsearch(X,Y,'K',10,'Distance','minkowski','P',5
end
[minval, class_label] = min(result);
class_label = class_label - 1;
end
