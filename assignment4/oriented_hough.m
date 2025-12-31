%Abhishek Dhital
%1001548204

function votes = oriented_hough(grayscale, thetas, rhos, thr1, thr2) 

double_grayscale = double(grayscale);

edges = canny(double_grayscale, thr1);
% figure(4); 
% imshow(edges);

orientations = gradient_orientations(edges, 1.4);

votes = zeros(numel(rhos), numel(thetas));
[r,c] = size(edges);
%disp(r);

for i = 1:r
    for j = 1:c
        if (edges(i,j) ~= 0)
            o = orientations(i, j);
            for k = 1:length(thetas)
                if orientation_difference(o, thetas(k)) <= thr2
                    rho = find_rho(i,j,thetas(k));
                    [m, rho_index] = min(abs(rhos - rho));
                    
%                     disp(rho_index);
                    votes(rho_index, k) = votes(rho_index, k) + 1;
                end
            end
        end
    end
       
end

votes_temp = votes;
for i = 1:2
    
    result = grayscale * 0.5;
    max_value = max(max(votes_temp));
    [rho_indices, theta_indices] = find(votes_temp == max_value);
    rho_index = rho_indices(1);
    theta_index = theta_indices(1);
    rho = rhos(rho_index);
        
    theta = thetas(theta_index);

    result = draw_line2(result, rho, theta);
    votes_temp (rho_index, theta_index) = 0;
    figure(i);imshow(result, []);
    
end

end



function xyz = orientation_difference(an1, an2)

if an2 < 0
    an2 = 180 + an2;
end

if an1 < 0
    an1 = 180 + an1;
end

xyz = min(abs(an1-an2), 180-abs(an1-an2));
end


function r = find_rho(x,y,t)
t = deg2rad(t);
r = y * cos(t)  + x * sin(t);
end


