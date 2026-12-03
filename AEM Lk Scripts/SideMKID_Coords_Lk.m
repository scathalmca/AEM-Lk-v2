function [LeftX, LeftY, RightX, RightY] = SideMKID_Coords_Lk(Project, All_GND_Coords)
%  SIDEMKID_COORDS 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% This function is used to find the coordinates of the vertical polygon that forms the 
% sides of the MKID geometry provided by the user in AEM.
% This is achieved by scanning through points from the middle of the left GND plane polygon in
% until the function detects a
% polygon in Sonnet.
% The "scan" of points starts at x1,y2 and scans in the vertical direction to find
% the first polygon (i.e. the left & right sides of the MKID IDC).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

LeftGND_XCoords = All_GND_Coords{1,2}(1,:);
LeftGND_YCoords = All_GND_Coords{1,2}(2,:);
RightGND_XCoords = All_GND_Coords{1,3}(1,:);
RightGND_YCoords = All_GND_Coords{1,3}(2,:);



for i= LeftGND_XCoords(2) +1 : 1 : RightGND_XCoords(1) -1
    % Check to see if a polygon exists that point (i,j,0)
    answer=Project.findPolygonUsingPoint(i, mean([LeftGND_YCoords(1)  LeftGND_YCoords(3)]), 0);



end



% Starting Left side k=0
% Starting Right side k=1
for k = 0 : 1
    for j = mean([LeftGND_YCoords(1)  LeftGND_YCoords(3)])-1 : -1 : RightGND_YCoords(1)+1
        % Start scanning left until a polygon is detected
        if k == 0
            Start = LeftGND_XCoords(2) +1;
            Steps = 1;
            End = RightGND_XCoords(1) -1;
        else
            Start = RightGND_XCoords(1) -1;
            Steps = -1;
            End = LeftGND_XCoords(2) +1;
        end
        for i= Start : Steps : End
            % Check to see if a polygon exists that point (i,j,0)
            answer=Project.findPolygonUsingPoint(i, j, 0);
            if isempty(answer)~=1
                % If answer is not empty, a polygon exists at those coordinates
                XCoords=cell2mat(answer.XCoordinateValues);
                YCoords=cell2mat(answer.YCoordinateValues);
                % Finding X Coords

                %XCoords = [XCoords{1}  XCoords{2}  XCoords{3}  XCoords{4}  XCoords{5}];
                XCoords =round([min(XCoords)  max(XCoords)  max(XCoords)  min(XCoords)]);
                % Finding Y Coords
                %YCoords = [YCoords{2}  YCoords{3}  YCoords{4}  YCoords{5}];
                YCoords =round([min(YCoords)  min(YCoords)  max(YCoords)  max(YCoords)]);
                if k == 0
                    % Append Values for Left Side of MKID
                    LeftX = XCoords;
                    LeftY = YCoords;
                else
                    % Append Values for Right Side of MKID
                    RightX = XCoords;
                    RightY = YCoords;
                end
                break
            end
        end
        % Continue looping through y and x directions until a polygon is found
        if isempty(answer)~=1
            break
        end
    end
end


end