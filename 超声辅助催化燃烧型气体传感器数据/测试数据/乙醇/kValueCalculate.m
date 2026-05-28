clc
clear all
Data1 = readmatrix('30%LEL浓度.xlsx');
[m,n] = size(Data1);
Data2 = Data1(:,2:1:n);
Data = Data2(17:1:m,:);

plot(Data);
U00 = zeros(n-1,1);
U0u = zeros(n-1,1);
Ug0 = zeros(n-1,1);
Ugu = zeros(n-1,1);
K = zeros(n-1,1);

for i = 1:1:n-1
    U00(i,1) = sum(Data(31:1:80,i))/length(Data(31:1:80,i));
    U0u(i,1) = sum(Data(251:1:300,i))/length(Data(251:1:300,i));
    Ug0(i,1) = sum(Data(1501:1:1550,i))/length(Data(1501:1:1550,i));
    Ugu(i,1) = sum(Data(1731:1:1780,i))/length(Data(1731:1:1780,i));
    K(i,1) = (Ugu(i,1) - U0u(i,1)) / (Ug0(i,1) - U00(i,1));
end

% 数据范围标记
line([31,31],[0,max(max(Data))],'Color','red','LineStyle','--')
line([80,80],[0,max(max(Data))],'Color','red','LineStyle','--')

line([251,251],[0,max(max(Data))],'Color','red','LineStyle','--')
line([300,300],[0,max(max(Data))],'Color','red','LineStyle','--')

line([1501,1501],[0,max(max(Data))],'Color','red','LineStyle','--')
line([1550,1550],[0,max(max(Data))],'Color','red','LineStyle','--')

line([1731,1731],[0,max(max(Data))],'Color','red','LineStyle','--')
line([1780,1780],[0,max(max(Data))],'Color','red','LineStyle','--')

%图例
labels = strings(n-1,1);
for i = 1:1:n-1
    labels(i,1) = (['第',num2str(i),'列']);
end
legend(labels,'FontSize',16);

%计算参数
DelU0 = Ug0 - U00;
meanDelU0 = mean(DelU0)
DelU0stderr = std(DelU0,0)

DelUu = Ugu - U0u;
meanDelUu = mean(DelUu)
DelUustderr = std(DelUu,0)

meank = mean(K)
kstderr = std(K,0)

% uperror = (maxk - meank) / meank
% lowerror = (mink - meank) / meank

% maxk = max(K)
% mink = min(K)
% K(K==max(K))=[];
% K(K==min(K))=[];
