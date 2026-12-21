% single_harmonic.m
% Plots one real spherical harmonic on a flat map and on a Mollweide map.
%
% Outputs:
%   Y     values of the harmonic on the grid, size lat x lon (unitless,
%         unit-normalized as in ylm)
%   lon   grid longitudes [degrees]
%   lat   grid latitudes [degrees], from north to south

% settings
l = 3;        % degree (0 or larger)
m = -2;       % order (-l to l)
res = 0.5;    % grid spacing [degrees]

% grid, from north to south like plm2xyz uses
lon = 0:res:360;
lat = 90:-res:-90;

% evaluate the harmonic (ylm wants colatitude and longitude in radians)
Y = ylm(l, m, (90-lat)*pi/180, lon*pi/180);

% flat map (method 4)
figure(1); clf
plotplm(Y, lon*pi/180, lat*pi/180, 4);
kelicol(1); caxis([-1 1]*max(abs(Y(:)))); colorbar
title(sprintf('Y_{%d,%d}, flat map', l, m))

% Mollweide map (method 1)
figure(2); clf
plotplm(Y, lon*pi/180, lat*pi/180, 1);
kelicol(1); caxis([-1 1]*max(abs(Y(:)))); colorbar
title(sprintf('Y_{%d,%d}, Mollweide map', l, m))
