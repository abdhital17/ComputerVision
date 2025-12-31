function class_label = pca_classifier(image, data_file, d)
% image = double(image);
imgtemp = image;
SSD = zeros(10,1);
for i = 0:9
    [average, eigenvectors, eigenvalues] = mnist_pca1(data_file, i, d);
    average = mean(image(:));
    SSD_temp = [];
   for j = 1:d
        projection = pca_projection(imgtemp(:), average, eigenvectors(:,j));
        backprojection = pca_backprojection(projection, average, eigenvectors(:,j));
        
        difference = backprojection(:) - imgtemp(:);
        SSD_temp = [SSD_temp; sum((difference .* difference))];
        %SSD_temp = sum(difference .* difference);
   end
    SSD_temp = min(SSD_temp);
    %disp(SSD_temp);
    if (i == 0)
        SSD(10) = SSD_temp;
    else
        SSD(i) = SSD_temp;
    end
    
end

%disp(SSD);
[m, class_label] = min(SSD);
if (class_label == 10)
    class_label = 0;
end

end


function result = pca_projection(vector, average, eigenvectors)

centered = vector(:) - average(:);

result = eigenvectors' * centered;
end

function result = pca_backprojection(projection, average, eigenvectors)
projection = projection(:);

centered_result = eigenvectors * projection;

result = centered_result + average(:);
end


