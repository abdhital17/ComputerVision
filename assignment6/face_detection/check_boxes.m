%Abhishek Dhital
%1001548204
function [current_tp, current_fp, current_fn] = check_boxes(boxes, current_gt, iou_thr)
N = size(boxes, 1);
M = size(current_gt, 1);

current_tp = 0; current_fp = 0; current_fn = 0;
% if (N == 0 || M == 0)
%     return
% end

%checking for the true positive or false positive
for i = 1:N
    check = -1;
    B = boxes(i, :);
    for j = 1:M
        A = current_gt(j, :);
        IoU = getIoU(A, B); 
        if (IoU >= iou_thr)
            check = 1;
        end
    end
    if (check == 1)
        current_tp = current_tp + 1;
    else
        current_fp = current_fp + 1;
    end
end

%checking for the false negative
for i = 1:M
    A = current_gt(i, :);
    check = -1;
    for j = 1:N
        B = boxes(j, :);
        IoU = getIoU(A,B);
        if(IoU >= iou_thr)
            check = 1;
        end
    end
    if (check ~= 1)
        current_fn = current_fn + 1;
    end
end
end

function IoU = getIoU(A, B)
        Ta = A(1); Ba = A(2); La = A(3); Ra = A(4);
        Tb = B(1); Bb = B(2); Lb = B(3); Rb = B(4);
 
       
%         disp([Tb, Bb, Lb, Rb]);
        
        Tanb = max(Ta, Tb);
        Banb = min(Ba, Bb);
        Lanb = max(La, Lb);
        Ranb = min(Ra, Rb);
        
        HeightA = Ba - Ta + 1;
        WidthA = Ra - La + 1;
        AreaA = HeightA * WidthA;
        
        HeightB = Bb - Tb + 1;
        WidthB = Rb - Lb + 1;
        AreaB = HeightB * WidthB;
        
        HeightAnB = Banb - Tanb + 1;
        WidthAnB = Ranb - Lanb + 1;
        AreaAnB = HeightAnB * WidthAnB;
        
        AreaAuB = AreaA + AreaB - AreaAnB;
        
%         disp([AreaAuB, AreaAnB, AreaA, AreaB]);
        
        IoU = AreaAnB / AreaAuB;
        
        if (HeightAnB <= 0 || WidthAnB <= 0)
            IoU = 0;
        end
%         if(IoU > 0.5)
%             disp(IoU);
%                     disp([Tb, Bb, Lb, Rb]);
%         end

end


    


