%Abhishek Dhital
%1001548204
function result = estimate_3D_point(c1, c2, u1, v1, u2, v2)
x = 0;
[A1,B1, x] = getAB(u1, v1, c1); 
point1 = getPointLine(A1, B1, x);

[A2, B2, x] = getAB(u1, v1, c1);
point2 = getPointLine(A2, B2, x);

[A3, B3, x] = getAB(u2, v2, c2);
point3 = getPointLine(A3, B3, x);

[A4, B4, x] = getAB(u2, v2, c2);
point4 = getPointLine(A4, B4, x);

o1 = (point2 - point1);
o2 = (point4 - point3);

AA = ([o1.' * o1, -o2.' * o1; o1.' * o2, -o2.' * o2]);
BB = ([point3.'*  o1 - point1.' * o1; point3.' * o2 - point1.' * o2]);
% [a1, a2] = ([o1.' * o1, -o2.' * o1; o1.' * o2, -o2.' * o2]) \ ([point3.'*  o1 - point1.' * o1; point3.' * o2 - point1.' * o2]);
ww = AA\BB;
a1 = ww(1);
a2 = ww(2);
result = ((point1 + a1*o1) + (point3 + a2*o2))/2;

end

function [A, B, x] = getAB(u, v, c)
x = rand();
A = [(c(1,2) - c(3,2)*u), (c(1,3) - c(3,3) * u);
    (c(2,2) - c(3,2)* v), (c(2,3) - c(3,3) * v)];

B = [c(3,1)* x * u + u - c(1,1) * x - c(1,4);
     c(3,1)* x * v + v - c(2,1) * x - c(2,4)];
end

function point = getPointLine(A, B, x)
W = A\B;
point = [x, W(1), W(2)].';
end
