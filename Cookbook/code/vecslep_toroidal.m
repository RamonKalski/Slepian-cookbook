% vecslep_toroidal.m
% Computes toroidal (swirling, C_lm) vector Slepian functions for a region
% and plots one. Toroidal fields have no radial part.
%
% Outputs:
%   G         coefficients for the C_lm (no degree 0), ADDMOUT order
%   V         concentration values (0 to 1)
%   rtor      field on the grid: rtor(:,:,1) longitudinal part,
%             rtor(:,:,2) colatitudinal part

% settings
dom = 'namerica';          % named region or cap radius [degrees]
L = 10;                    % maximum degree
index = 1;                 % which function to plot
res = 1;                   % color grid spacing [degrees]
ares = 5;                  % arrow grid spacing [degrees]
box = [180 85 320 0];      % map corners [west north east south], degrees

[G, V] = torvecglmalpha(dom, L);
clmcosi = fcoef2flmcosi(G(:,index), 1);

% blmclm2xyz needs B_lm coefficients too: use zeros, degrees 1 to L
[~, ~, ~, blmcosi] = addmon(L);
blmcosi = blmcosi(2:end, :);

[rtor, lon, lat] = blmclm2xyz(blmcosi, clmcosi, res, box);
[ra, alon, alat] = blmclm2xyz(blmcosi, clmcosi, ares, box);
mag = sqrt(rtor(:,:,1).^2 + rtor(:,:,2).^2);

XY = eval(dom);
figure(1); clf
imagesc(lon, lat, mag); axis xy image; hold on
quiver(alon, alat, ra(:,:,1), -ra(:,:,2), 'r')
plot(XY(:,1), XY(:,2), 'k-', 'linewidth', 1)
colormap(flipud(gray)); colorbar
xlabel('Longitude'); ylabel('Latitude')
title(sprintf('Toroidal function %d: size (shade), direction (arrows)', index))
