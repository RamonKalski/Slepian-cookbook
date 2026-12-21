% altitude_potential_slepian.m
% Computes altitude-cognizant Slepian functions for potential-field data
% (data that are the potential itself, measured above the surface) and
% plots one on the surface and at the data altitude.
%
% Outputs:
%   G         Slepian coefficients of the potential on the surface,
%             ADDMOUT order (unitless)
%   V         concentration values (0 to 1)
%   coefalt   the same function continued up to the data altitude

% settings
dom = 'africa';       % named region, cap radius, or [outer inner] ring
L = 20;               % maximum degree
rplanet = 6371;       % planet radius [km]
rsat = 6371 + 400;    % average data radius [km]
index = 1;            % which function to plot (1 = best)
res = 0.5;            % plot grid spacing [degrees]
box = [-25 40 60 -40];   % map corners [west north east south], degrees

[G, V] = glmalphapotup(dom, L, rsat, rplanet);

% continue the chosen function upward to the data altitude
coefalt = potup(G(:,index), rsat, rplanet, L, 0);

% plot on the surface and at altitude, each with its own color range
XY = eval(dom); XY(:,1) = mod(XY(:,1)+180, 360) - 180;
[surf0, lon, lat] = plm2xyz(coef2lmcosi(G(:,index), 1), res, box);
alt0 = plm2xyz(coef2lmcosi(coefalt, 1), res, box);

figure(1); clf
subplot(1,2,1)
imagesc(lon, lat, surf0); axis xy image; hold on; plot(XY(:,1), XY(:,2), 'k-')
kelicol(1); caxis([-1 1]*max(abs(surf0(:)))); colorbar
title(sprintf('Function %d on the surface', index))
subplot(1,2,2)
imagesc(lon, lat, alt0); axis xy image; hold on; plot(XY(:,1), XY(:,2), 'k-')
kelicol(1); caxis([-1 1]*max(abs(alt0(:)))); colorbar
title(sprintf('Same function at %d km altitude', rsat - rplanet))
