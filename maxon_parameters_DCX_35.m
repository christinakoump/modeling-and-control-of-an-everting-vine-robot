%maxon_parameters_DCX_35.m
%CHRISTINA KOUMPOGIANNI
%file name
%DCX 35 L 35 mm, Graphite Brushes, ball bearings
radius = 5*10^(-2); %m-- of the pinion
n = 1;
J1 = 9.95*10^(-6); %kg*m^2-- of the dc motor
J2 = (1/2)*(200*10^(-3))*(5*10^(-2))^2; %(1/2)*m*r^2-- inertia of the pinion
m = 200*10^(-2); %kg-- mass of the rack
R = 0.0788; % terminal resistance
L = 0.0263*10^(-3); %H terminal inductance
Kt = 13.7*10^(-3);
tconstant = 4.21*10^(-3); %Sec
B2 = 0.1; %of the pinion
Vs = 12; %source
i_nl = 320*10^(-3); %no load current
w_nl = 8130*2*pi*60; %rpm (rads per minute)-- no load
B1 = i_nl/w_nl * Kt; %viscous friction of the dc motor
B = 0.2;