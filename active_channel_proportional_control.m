%file name: active_channel_proportional_control.m
%CHRISTINA KOUMPOGIANNI
clear;
close all;
y0 = [0 0 0 0];
%[current; spring; velocity_ac;
velocity_ge; at initial state]
tspan = [0 1];
Kp1=5000000; %defined proportional gain
y4_des = 3*10^(-3); %defined desired velocity of ac- y3 and y4 ge
% parameters of the ODE45
parameters_integration;
options = odeset('RelTol', reltol, 'AbsTol', abstol,...
'MaxStep', maxstep, 'InitialStep', initstep);
[t, y] = ode45(@(t,y)DCpneumaticSystem(t,y,Kp1,y4_des), tspan, y0, options);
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
%define error1 of ac and control_signal
error1 = y4_des- y(:,3);
control_signal1 = Kp1 * error1; % Proportional control action
% Plot error
figure;
subplot(3,1,1);
plot(t, error1);
xlabel('Time [sec]');
ylabel('Error in ac Velocity');
title('Proportional Control of Linear Velocity ac');
%plot: control signal1
subplot(3,1,2);
plot(t, control_signal1);
xlabel('Time [sec]');
ylabel('Control Signal of ac');
title('Control signal');
%define error2 of ge
error2 = y4_des- y(:,4);
% Plot error2
subplot(3,1,3);
plot(t, error2);
xlabel('Time [sec]');
ylabel('Error in ge velocity');
title('Error of Linear Velocity of ge');
function [dydt] = DCpneumaticSystem(t, y,Kp1, y4_des)
parameters;
dydt = zeros(4,1);
y1=y(1); %iL- current
y2=y(2); %Fk- spring force
y3=y(3); %Um_ac- linear velocity ac
y4=y(4); %Um_ge- linear velocity ge- y4_act
% Calculate error and proportional control signal of ac
error1 = y4_des- y3; %ac control velocity
control_signal1 = Kp1 * error1; % Proportional control action
%Calculate error and proportional control signal of ge
error2 = y4_des- y4; %ac control velocity
ForceE = Ps*A + y2; %calculate force external
% Calculate frictional force Fr based on the sign of y4-> Um_ge
if ((y4 < DUm) && (y4 >-DUm))
y4 = 0;
if (ForceE < fr_static)
Fr = ForceE; %Î£F=0;
else Fr = fr_static*sign(ForceE); %with or without (-) at the
start
end
else Fr =-Fc * sign(ForceE-fr_static);
end
%diL/dt:
dydt1 = (control_signal1-(R*y1)-Kt*n*(1/rd)*y3)/L;
%dFk/dt:
dydt2=-K*(y4-y3); %Fk=-k*DX, (k)'dk =-K*(Delta_x)' dx
%for extended spring y4 >= y3
%dUm_ac/dt:
dydt3 =(rd*n*Kt*y1- y3*(B1*(n^2)+B2)- y2*(rd^2))/m_ac*rd^2*(J1*(n^2)+J2);
%dUm_ge/dt:
dydt4 =((y2- y4*(B3+1)- Fr + Ps*A)/(m_ge)); %actual velocity
dydt=[dydt1; dydt2; dydt3; dydt4];
% disp(['Final Error1:' num2str(error1)]);
% disp(['Final Error2:' num2str(error2)]);
end