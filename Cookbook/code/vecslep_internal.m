% vecslep_internal.m
% Computes gradient vector Slepian functions for internal sources (built
% from the E_lm) for a named region and plots one.
%
% Outputs:
%   G         Slepian coefficients for the E_lm, one column per function,
%             ADDMOUT order (unitless)
%   V         concentration values (0 to 1)
%   r, ra     cells {radial, colatitudinal, longitudinal} on the color
%             and arrow grids

% settings
dom = 'eurasia';          % named region or cap radius [degrees]
L = 10;                   % maximum degree
index = 1;                % which function to plot (1 = best)
res = 1;                  % color grid spacing [degrees]
ares = 6;                 % arrow grid spacing [degrees]
box = [-15 85 190 0];     % map corners [west north east south], degrees

[G, V] = gradvecglmalpha(dom, L);

% G is in ADDMOUT order, so the second input to coef2lmcosi is 1
elmcosi = coef2lmcosi(G(:,index), 1);
[r, lon, lat] = elm2xyz(elmcosi, res, box);
[ra, alon, alat] = elm2xyz(elmcosi, ares, box);

XY = eval(dom); XY(:,1) = mod(XY(:,1)+180, 360) - 180;
figure(1); clf
imagesc(lon, lat, r{1}); axis xy image; hold on
quiver(alon, alat, ra{3}, -ra{2}, 'k')
plot(XY(:,1), XY(:,2), 'k-', 'linewidth', 1)
kelicol(1); caxis([-1 1]*max(abs(r{1}(:)))); colorbar
xlabel('Longitude'); ylabel('Latitude')
title(sprintf('Internal-source function %d (concentration %.3f)', index, V(index)))
