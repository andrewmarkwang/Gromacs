

%%matlab绘制曲面图代码：

M = readmatrix('/data/Wsy_docking_gromacs/LAC25/2nd/gibbs~.txt') %%读取数据
x=M(:,1) %x赋值
y=M(:,2)
z=M(:,3)
[xq,yq] = meshgrid(0.52:.00003:0.59, 2.31:.00003:2.361); % x从0.95到1.2569，每0.003取一个点
zq = griddata(x,y,z,xq,yq); %插值计算，xq和yq对应的zq
figure(1); %%画图命令
mesh(xq,yq,zq) %%mesh网格曲面图，surf，sufc
hold on
surf(xq,yq,-4+0*zq,zq,'EdgeColor','none');%三维图投影到Z=-4
%%cmap=[1 0 0; 0 0 1]
%%cn=256


cmap = [68 4 90;65 62 133;48 104 141;31 146 139;53 183 119; 145 213 66;255 246 143]/255
cn=256
custom_cmap = interp1(linspace(0,1,size(cmap,1)),cmap,linspace(0,1,cn))
colormap(custom_cmap)
colorbar
hold on
%%plot3(x,y,z,'o') %%查看原始数据
set(gca,'FontName','Times New Roman','FontSize',10)%gac Get current axes handle设置坐标轴刻度字体名称，
%大小‘FontWeight’,’bold’ 加粗 ‘FontAngle’,’italic’ 斜体
xlabel('x');
ylabel('y');
zlabel('Gibbs free energy (KJ/mol)');
xl=xlabel('RMSD (nm)');
set(xl,'rotation',13) %%x轴的角度
yl=ylabel('Gyrate (nm)');
%%输出
f1=figure(1)

print(f1,'/data/Wsy_docking_gromacs/LAC25/2nd/gibbs.pdf','-dpdf','-r1600')

%%exportgraphics(f1,'graph.tif','Resolution',300)%输出tif图
%%savefig(f1,'/data/LQ/FBA/FBA_BDE-3/DLVO_control.fig')%fig
%%save graph工作区.mat %工作区
