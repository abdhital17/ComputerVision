function result = ssd_bn_search(grayscale, template)
grayscale = double(grayscale);
%grayscale = grayscale - mean(grayscale(:));
% figure(8); imshow(grayscale, []);
template = double(template);
template = template - mean(template(:));
% figure(7); imshow(template,[]);
result = ones(size(grayscale));
result = result .* -1;

[row,col] = size(grayscale);
[r,c] = size(template);

% window = grayscale(203-r/2:203+r/2,200-c/2:200+c/2);
% imshow(window,[]);


for i= 1:row
    for j = 1:col
        if i-floor(r/2) > 0 && i+floor(r/2) <=row && j-floor(c/2)>0 && j+floor(c/2) <=col
            window = grayscale(i-floor((r)/2):i+floor((r)/2),j-floor((c)/2):j+floor(c/2));
            window = window - mean(window(:));
            window_vector = window(:);
            template_vector = template(:);
            diff_vector = window_vector - template_vector;
            squared_diffs = diff_vector .* diff_vector;
            ssd_score = sum(squared_diffs);
            result(i,j) = ssd_score;
        else
            result(i,j) = -1;
            
    end
end
end


% % 
% % imshow(result, []);
% result(result == -1) = nan;
% minval=min(min(result));
% [x,y] = find (result == minval);
% figure; imshow(draw_rectangle2(grayscale, x, y, r, c), []);

end
