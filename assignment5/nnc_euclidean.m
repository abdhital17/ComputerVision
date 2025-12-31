function class_label = nnc_euclidean(test_image);
test_image = double(test_image);
%directory = "digits_training/label";
output = zeros(10,15);
for x = 0:9
    for y = 1:15
    example = "digits_training/label" + num2str(x) + "_" + "training" + num2str(y) + ".png";
    training_image = double(imread(example));
    output(x+1,y) = euclidean_distance (test_image, training_image);
    end
end

 minval = min(min(output));
[outRow, OutCol] = find(output == minval);
class_label = outRow-1;
end

    


