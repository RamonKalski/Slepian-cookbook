% vector_harmonic_single.m
% Evaluates one gradient vector spherical harmonic E_lm and plots its
% radial part as color and its tangential part as arrows.
%
% Outputs:
%   Er, Eth, Eph   radial, colatitudinal (southward) and longitudinal
%                  (eastward) parts on the color grid, size lat x lon
%                  (unitless)
%   lon, lat       color grid [degrees]

% settings
l = 2;          % degree
m = -1;         % order
res = 1;        % color grid spacing [degrees]
ares = 10;      % arrow grid spacing [degrees]

% elm returns all degrees 0..l and all orders, in ADDMOUT order;
% this is the row for degree l and order m
row = l^2 + l + m + 1;

% color grid
lon = 0:res:360; lat = 90:-res:-90;
E = elm(l, (90-lat)*pi/180, lon*pi/180);
Er = reshape(E{1}(row,:), numel(lat), numel(lon));

% coarser grid for the arrows
alon = 0:ares:360; alat = 80:-ares:-80;
A = elm(l, (90-alat)*pi/180, alon*pi/180);
Ath = reshape(A{2}(row,:), numel(alat), numel(alon));
Aph = reshape(A{3}(row,:), numel(alat), numel(alon));

figure(1); clf
imagesc(lon, lat, Er); axis xy image; hold on
% the colatitude part points south, so north = minus colatitude part
quiver(alon, alat, Aph, -Ath, 'k')
kelicol(1); caxis([-1 1]*max(abs(Er(:)))); colorbar
xlabel('Longitude [degrees]'); ylabel('Latitude [degrees]')
title(sprintf('E_{%d,%d}: radial part (color), tangential part (arrows)', l, m))
