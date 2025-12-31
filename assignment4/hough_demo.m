function result = hough_demo(image, threshold, result_number)
% calls canny(image, threshold), does hough transform
% on the resulting edge image, and draws the top
% "result_number" results.
edges = canny(image, threshold);
[votes thetas rhos] = hough(edges);
result = image * 0.5;
for i = 1:result_number
max_value = max(max(votes));
[rho_indices, theta_indices] = find(votes == max_value);
rho_index = rho_indices(1);
theta_index = theta_indices(1);
rho = rhos(rho_index);
theta = thetas(theta_index);
result = draw_line2(result, rho, theta);
h(rho_index, theta_index) = 0;
end
imshow(result);
end