% vecslep_external.m
% Computes gradient vector Slepian functions for external sources (built
% from the F_lm) for a named region and plots one.
%
% Outputs:
%   G         Slepian coefficients for the F_lm (no degree 0), one column
%             per function, ADDMOUT order (unitless)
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

[G, V] = outgradvecglmalpha(dom, L);

% F_lm coefficients have no degree 0, so use fcoef2flmcosi (1 = ADDMOUT)
flmcosi = fcoef2flmcosi(G(:,index), 1);
[r, lon, lat] = flm2xyz(flmcosi, res, box);
[ra, alon, alat] = flm2xyz(flmcosi, ares, box);

XY = eval(dom); XY(:,1) = mod(XY(:,1)+180, 360) - 180;
figure(1); clf
imagesc(lon, lat, r{1}); axis xy image; hold on
quiver(alon, alat, ra{3}, -ra{2}, 'k')
plot(XY(:,1), XY(:,2), 'k-', 'linewidth', 1)
kelicol(1); caxis([-1 1]*max(abs(r{1}(:)))); colorbar
xlabel('Longitude'); ylabel('Latitude')
title(sprintf('External-source function %d (concentration %.3f)', index, V(index)))
