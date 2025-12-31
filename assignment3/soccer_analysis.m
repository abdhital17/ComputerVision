%Abhishek Dhital
%1001548204

%main function
function [] = soccer_analysis(my_image)
my_image = double(my_image);

kernel = ones(5,5)/25;

r = my_image(:,:,1);
g = my_image(:,:,2);
b = my_image(:,:,3);

green = ((g - r >10) & (g-b > 0));
green = imfilter(green, kernel);
field = get_component(green, 1);
field = remove_holes(field);
title("image showing area of soccer field");


red = ((r-g > 10) & (r-b > 10));
kernel = ones(2,2)/4;
red = imfilter(red, kernel);
%red = imdilate(red, ones(5,5));
red_players = red & field;
red_players = imerode(red_players, ones(3,3));
red_players = imdilate(red_players, ones(3,3));
figure(2); imshow(red_players);
title("image showing locations of red team players");

blue = ((b - r >10) & (b-g > 1));
kernel = ones(1,1);
%blue = imfilter(blue, kernel);
blue_players = blue & field;
%blue_players = imerode(blue_players, ones(2,2));
blue_players = imerode(blue_players, ones(2,2));
blue_players = imdilate(blue_players, ones(1,1));

figure(3); imshow(blue_players);
title("image showing locations of blue team players");

end
