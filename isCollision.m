function collision = isCollision( q , lengths ) 

% Check if any two disks of the configuration interfere. The number of
% arms is length(lengths), so q has 2*length(lengths) elements.
% If the distance between disk i and disk j (j>i) is lower than the sum
% of the length of the arms ???? , then a collision occurs. As soon as one
% (i,j) collision pair is found, stop calculations.
    
    collision = false ;
    for i = 1 : length(lengths)-1
        for j = i+1 : length(lengths)
            collision = ...
                norm( [q(2*i-1) q(2*i)] - [q(2*j-1) q(2*j)] ) < ...
                lengths(i)+lengths(j) ;
            if collision
                return ;
            end
        end
    end
end