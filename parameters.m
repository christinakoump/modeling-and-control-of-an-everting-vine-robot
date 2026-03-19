%file_name: parameters.m
%CHRISTINA KOUMPOGIANNI
% Define the parameters
A = 5*pi*(0.003)^2; %m^2
Us = 5; %volt
Rf = 259352.704259; % kg/(m^4 s)
Ps = 150000; %Pascal, 150kPa
K = 10^3; %stable coefficient of the spring;
%m = 5*10^(-4); %kg, the mass of the growing element and the added mass of displaced fluid
Fc = 11.999; %coulomb friction
fr_static = 12.999; %static friction
DUm=10^(-6); %m/sec
n=1/200;
J2=0.0078; %g*m^2, moment of inerta of pinion
R=0.198;
L=0.128*10^(-3);
Kt=1.5;
rd=2*10^(-3); %m radius of the pinion
tconstant=1.16*10^(-3); %S
B2=0.1; %viscous friction of pinion
B1=0.05; %viscous friction of dc motor
B3=(320*10^(-3)/((8130*2*pi)/60)); %viscous friction of ge+rack+ac
J1=0.0058; %g*m^2 , moment of inertia of dc motor
m_ge=10^(-4);
m_ac=4*10^(-4);