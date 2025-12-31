function [accuracy, confusion_matrix] = pca_classifier_stats(data_file, d)
accuracy = 0;
confusion_matrix = zeros(10,10);
for x = 0:9
    for y = 1:10
        test_image_directory = "digits_test/label" + num2str(x) + "_" + "test" + num2str(y) + ".png";
        test_image = imread(test_image_directory);
        out = pca_classifier(test_image, data_file, d);
        row = x;
        if (out == x)
               accuracy = accuracy + 1;
        end
        if(out == 0)
            out = 10;
        end
        if (x == 0)
            row = 10;
        end
        confusion_matrix(row, out) = confusion_matrix(row, out) + 1;
    end
end
 
accuracy = accuracy/100;
confusion_matrix = confusion_matrix./10;
end
