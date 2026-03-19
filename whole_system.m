%file_name: whole_system.m
%CHRISTINA KOUMPOGIANNI
clear;
close all;
y0 = [0 0 0 0];
%[current; spring; velocity_ac;
velocity_ge;]
tspan = [0 5];
%5 seconds
% parameters of the ODE45
parameters_integration;
options = odeset('RelTol', reltol, 'AbsTol', abstol,...
'MaxStep', maxstep, 'InitialStep', initstep);
[t, y] = ode45(@(t,y)DCpneumaticSystem(t,y), tspan, y0, options);
% Plot
figure;
subplot(4,1,1);
plot(t, y(:, 1));
xlabel('Time [sec]');
ylabel('Current iL [A]');
title('DC Hydraulic System- Current');
subplot(4,1,2);
plot(t, y(:, 2));
xlabel('Time [sec]');
ylabel('Spring Force [N] ');
title('Hydraulic System- Spring Force ');
subplot(4,1,3);
plot(t, y(:, 3));
xlabel('Time [sec]');
ylabel('Linear Velocity [m/sec] ');
title('DC Hydraulic System- Linear Velocity ac');
subplot(4,1,4);
plot(t, y(:, 4));
xlabel('Time [sec]');
ylabel('Linear Velocity [m/sec] ');
title('Hydraulic System- Linear Velocity ge ');
function dydt = DCpneumaticSystem(t, y)
parameters;
dydt = zeros(4,1);
y1=y(1); %iL- current
y2=y(2); %Fk- spring force
y3=y(3); %Um_ac- linear velocity ac
y4=y(4); %Um_ge- linear velocity ge
ForceE = Ps*A + y2; %calculate force external
% Calculate frictional force Fr based on the sign of y4-> Um_ge
if ((y4 < DUm) && (y4 >-DUm)) %DUm is almost zero
y4 = 0;
if (ForceE < fr_static)
Fr = ForceE; %equilibrium condition
else Fr = fr_static*sign(ForceE); %with or without (-) at the
start
end
else Fr =-Fc * sign(ForceE-fr_static);
end
%diL/dt:
dydt1 = (Us-(R*y1)-Kt*n*(1/rd)*y3)/L;
%dFk/dt:5
dydt2=-K*(y4-y3); %Fk=-k*Dx
%dUm_ac/dt:
dydt3 =(rd*n*Kt*y1- y3*(B1*(n^2)+B2)- y2*(rd^2))/m_ac*(rd^2+J1*(n^2)+J2);
%dUm_ge/dt:
dydt4 =(y2- y4*(B3+1)- Fr + Ps*A)/m_ge;
dydt=[dydt1; dydt2; dydt3; dydt4];
end