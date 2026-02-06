function collisionFree = collisionFreeSegment( q1,q2 , delta ,  lengths )

% Checks whether configuration space segment [q1,q2] is collision free
% or not. The segment is sampled at delta interval. The length of the
% robot's arms are stored in lengths vector.
% Note: delta is an interval in the motion plane, not in the 
% n-dimensional configuration space. So the number of samples is determined
% using the distance function maxDiskDistance (longest distance traveled
% by a disk between q1 and q2).

colors = [ [1 0.7 0.7] ; [0.6 1 0.6] ; [0.7 0.7 1] ; [1 0.7 1] ] ;
dimColors = [ [1 0.95 0.95] ; [0.95 1 0.95] ; [0.95 0.95 1] ; [1 0.95 1] ] ;
dimEdges = [ [1 0.8 0.8] ; [0.8 1 0.8] ; [0.8 0.8 1] ; [1 0.8 1] ] ;
lineColors = [ [1 0 0] ; [0 0.8 0] ; [0 0 1] ; [1 0 1] ] ;

longestDistance = maxDiskDistance( q1 , q2 ) ;
nbSteps = ceil( longestDistance / delta ) ;
incrementVector = (q2-q1) / nbSteps ;
angular_diff5 = q2(5)-q1(5);
angular_diff7 = q2(7)-q1(7);
if floor(angular_diff5/2*pi)>floor((angular_diff5+2*pi)/2*pi)
    angular_diff5 = angular_diff5+2*pi;
end 
if floor(angular_diff7/2*pi)>floor((angular_diff7+2*pi)/2*pi)
    angular_diff7 = angular_diff7+2*pi;
end 
q = q1 ;
i = 0 ;
while ~isCollision(q, lengths) && (i<=nbSteps)
%      drawConfiguration( q ,  lengths , [0 100 0 100] , colors,lineColors) ; % This was for tests
%      pause ;
     clf ;
    i = i+1 ;
    q(1:4) = q1(1:4) + i*incrementVector(1:4) ; % For linear variables, we move in a straight line
    q(6) = q1(6) + i*incrementVector(6) ;
    q(8) = q1(8) + i*incrementVector(8) ;% Same for the angles that are constraints
    q(5) = q1(5) + i*angular_diff5;
    q(7) = q1(7) + i*angular_diff7;

end
collisionFree = ( i == nbSteps+1 ) ;
% if ~collisionFree ,
%      sound(randn(100, 1), 8192)
% end   
return
end
