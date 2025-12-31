values = load('sample_file2read.txt');
disp(size(values,1));
correspondences1 = load("img1_wc1.txt");
correspondences2 = load("img1_wc2.txt");
c1 = perspective_calibration(correspondences1);
c2 = perspective_calibration(correspondences2);
for i= 1:size(values,1)
   result = estimate_3D_point(c1, c2, values(i,1), values(i,2),values(i,3),values(i,4)); 
   disp(result.')
end