function result = read_gt(textfile)
file = fopen(textfile, 'r');
result = fscanf(file, "%d %d %d", [3 10])';
end
