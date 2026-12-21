% equal_area_subsampling.m
% Thins data that are crowded in some places (for example satellite tracks
% that bunch up near the poles) so that every part of the sphere keeps
% about the same number of points per unit area.
%
% Outputs:
%   lon, lat   all data locations [degrees]
%   keep       true for the points that are kept
%   pcount     number of points in each point's cell before thinning

% settings
N = 20000;     % number of synthetic points
nsph = 4;      % controls the number of equal-area cells (larger = more)
npts = 2;      % points to keep per cell, on average

% synthetic locations: uniform in latitude, so crowded near the poles
lon = 360*rand(N,1);
lat = 180*rand(N,1) - 90;

[keep, pcount] = eqAreaSubs(lon, lat, nsph, npts);
fprintf('Kept %d of %d points\n', sum(keep), N)

figure(1); clf
subplot(1,2,1)
plot(lon, lat, '.', 'markersize', 2); axis image; axis([0 360 -90 90])
title(sprintf('All %d points', N)); xlabel('Longitude'); ylabel('Latitude')
subplot(1,2,2)
plot(lon(keep), lat(keep), '.', 'markersize', 2); axis image; axis([0 360 -90 90])
title(sprintf('%d points kept', sum(keep))); xlabel('Longitude')
