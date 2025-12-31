function result = ssd_search(grayscale, template)
grayscale = double(grayscale);
template = double(template);

result = ones(size(grayscale));
result = result .* -1;

[row,col] = size(grayscale);

[r,c] = size(template);
% if(mod(r,2) == 1)
%     template = template(1:r-1,:);
% end
% 
% if(mod(c,2) == 1)
%     template = template(:, 1:c-1);
% end

[r,c] = size(template);

    


% window = grayscale(203-r/2:203+r/2,200-c/2:200+c/2);
% imshow(window,[]);

for i= 1:row
    for j = 1:col
        if i-floor(r/2) > 0 && i+floor(r/2) <=row && j-floor(c/2)>0 && j+floor(c/2) <=col
            window = grayscale(i-floor((r)/2):i+floor((r)/2),j-floor((c)/2):j+floor(c/2));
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

% figure(23);imshow(result, []);
% result(result == -1) = nan;
% minval=min(min(result));
% [x,y] = find (result == minval);
% 
% %grayscale(x,y) = 0;
% figure(3); imshow(draw_rectangle2(grayscale, x, y, r, c), []);
end