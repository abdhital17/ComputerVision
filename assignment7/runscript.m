d = 10:10:300;
for i = d
    [accuracy, confusion_matrix] = pca_classifier_stats('scrambled_mnist10000.bin',i);
    txt = sprintf("d: %d,   accuracy: %f\n", [i, accuracy]);
    disp(txt);
end
