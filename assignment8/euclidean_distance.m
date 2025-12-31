function distance = euclidean_distance(image1, image2);

image1 = double(image1);
image2 = double(image2);

vector_im1 = image1(:);
vector_im2 = image2(:);


difference = abs(vector_im1 - vector_im2);
difference = difference.^2;
difference = sqrt(difference);
distance = sum(difference);
end





