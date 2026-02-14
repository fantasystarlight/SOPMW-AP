function Population = EnvironmentalSelection_AP(Population,N)
% The environmental selection of auxiliary population

%------------------------------- Copyright --------------------------------
% Copyright (c) 2024 BIMK Group. You are free to use the PlatEMO for
% research purposes. All publications which use this platform or any code
% in the platform should acknowledge the use of "PlatEMO" and reference "Ye
% Tian, Ran Cheng, Xingyi Zhang, and Yaochu Jin, PlatEMO: A MATLAB platform
% for evolutionary multi-objective optimization [educational forum], IEEE
% Computational Intelligence Magazine, 2017, 12(4): 73-87".
%--------------------------------------------------------------------------

    %% Calculate the fitness of each solution
    PopCon = Population.cons;
    Con1 = mean(PopCon,2);
    Con2 = std(PopCon,[],2);
    [FrontNo,MaxFNo] = NDSort([Con1,Con2],N);
    Next = FrontNo < MaxFNo;
    CrowdDis = CrowdingDistance([Con1,Con2],FrontNo);
    Last     = find(FrontNo==MaxFNo);
    [~,Rank] = sort(CrowdDis(Last),'descend');
    Next(Last(Rank(1:N-sum(Next)))) = true;
    Population = Population(Next);  
end