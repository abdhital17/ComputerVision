function result = chi_squared(sc1, sc2)
sumOut = [];
for i = 1:5
    sumIn = [];
    for j = 1:12
        temp = ((sc1(i,j) - sc2(i,j))^2)/(sc1(i,j)+sc2(i,j));
        sumIn = [sumIn; temp];
    end
    sumIn = sum(sumIn);
    sumOut = [sumOut; sumIn];
end

result = 1/2 * sum(sumOut);
end