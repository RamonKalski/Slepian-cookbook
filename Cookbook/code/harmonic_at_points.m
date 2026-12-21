% harmonic_at_points.m
% Evaluates one spherical harmonic at random points inside a spherical cap.
%
% Outputs:
%   lon, lat   random point locations [degrees]
%   Y          harmonic value at each point (unitless)

% settings
l = 3;          % degree
m = -2;         % order
TH = 120;       % cap radius [degrees]
lon0 = 30;      % cap center longitude [degrees]
cola0 = 40;     % cap center colatitude [degrees]
N = 1000;       % number of points asked for

% random points inside the cap
[lon, lat] = randpatch(N, TH, lon0, cola0);

% the last input (irr = 1) says these are separate points, not a grid
Y = ylm(l, m, (90-lat)*pi/180, lon*pi/180, [], [], [], 1);

figure(1); clf
scatter(lon, lat, 12, Y, 'filled')
kelicol(1); caxis([-1 1]*max(abs(Y))); colorbar
axis([0 360 -90 90]); box on
xlabel('Longitude [degrees]'); ylabel('Latitude [degrees]')
title(sprintf('Y_{%d,%d} at %d random points', l, m, numel(lon)))
