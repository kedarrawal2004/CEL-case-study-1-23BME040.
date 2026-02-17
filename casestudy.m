%name : kedar rawal
%lab : case study 1
%Topic: intersecting two non linear curves (iteration method)
%roll no. : 23BME040
clc;
close all; 
clear all;

g = @(x) sqrt(2*x + 3);
x0 = 2;
tol = 0.0001;

max_iter = 50;
fprintf('Iteration       x value\n')

for i = 1:max_iter
    x1 = g(x0);
    fprintf('%d              %f\n',i,x1)

    if abs(x1-x0) < tol
        break
    end

    x0 = x1;
end

root = x1;
fprintf('\nRoot = %f\n',root)

y = root^2;
fprintf('Intersection Point = (%f , %f)\n',root,y)
x = -5:0.1:5;
y1 = x.^2;
y2 = 2*x + 3;

figure
plot(x,y1,'r','LineWidth',2)
hold on
plot(x,y2,'b','LineWidth',2)
plot(root,y,'ko','MarkerSize',10,'MarkerFaceColor','k')
grid on

legend('y = x^2','y = 2x+3','Intersection')
title('Intersection using Fixed Point Iteration')
xlabel('x')
ylabel('y')