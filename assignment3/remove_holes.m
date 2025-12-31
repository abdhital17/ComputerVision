%Abhishek Dhital
%1001548204

%main function
function [B] = remove_holes(A)

%figure(1); imshow(A, []);

C = ~A;
%C = C*255;
%figure(2); imshow(C, []);
%disp(C);
[labels, number] = bwlabel(C, 4);



if(C(1,1) == 0)
    B = A & 255;
    figure(2); imshow(B);
    return;
end

%disp(size(labels));
%disp(size(C));

labels(labels > 1) = 0;
C = C & labels;

B = ~C;
figure(1); imshow(B);

end
