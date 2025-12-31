%Abhishek Dhital
%1001548204
function camera_matrix = perspective_calibration(correspondences)
n = size(correspondences, 1);
% A = zeros(n*2, 11);
% B = zeros(n*2);
A = []; B = [];
for i = 1:n
    x = correspondences(i, 1);
    y = correspondences(i, 2);
    z = correspondences(i, 3);
    u = correspondences(i, 4);
    v = correspondences(i, 5);
    
    Atemp = [x, y, z, 1, 0, 0, 0, 0, -x*u, -y*u, -z*u;
             0, 0, 0, 0, x, y, z, 1, -x*v, -y*v, -z*v];
    Btemp = [u; v]; 
    
    B = [B; Btemp];
    A = [A; Atemp]; 
end
% disp(A);
%   disp(B);
    X = A\B;
    X = [X; 1];
%     disp(X);
    camera_matrix = [];
    camera_matrix = [camera_matrix X(1:4)];
    camera_matrix = [camera_matrix X(5:8)];
    camera_matrix = [camera_matrix X(9:12)];
    camera_matrix = camera_matrix.';
end
