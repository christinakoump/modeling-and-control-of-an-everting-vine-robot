%parameters_integration.m
%CHRISTINA KOUMPOGIANNI
% parameters of the ODE45
reltol = 1e-3;
%file name
%desired accuracy- relative tolerance
abstol = [1e-2 1e-2]; %maximum permissible error- absolute
tolerance
maxstep = 1e-2; %maximum allowed step size during the integration process.
initstep = 0.001; % initial step size used by the solver at the
%start of the integration process.
%It helps the solver to adapt its step size based on the behavior of the solution

% abstol = [1e-5 1e-5 1e-5 1e-5]; for the whole system run, change to these
% parameters
