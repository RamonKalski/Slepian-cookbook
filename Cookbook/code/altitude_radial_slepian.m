% altitude_radial_slepian.m
% Computes altitude-cognizant Slepian functions for radial-derivative data
% (for example the radial magnetic field measured by a satellite) and
% plots one as a potential on the surface and as a radial derivative at
% the data altitude.
%
% Outputs:
%   G         Slepian coefficients of the surface potential, ADDMOUT order
%   V         concentration values (0 to 1)
%   coef      the chosen function's coefficients, ADDMON order
%   coefalt   negative radial derivative of that function at the data
%             radius, ADDMON order (per km)

% settings
dom = 'africa';       % named region, cap radius, or [outer inner] ring
L = 20;               % maximum degree
rplanet = 6371;       % planet radius [km]
rsat = 6371 + 400;    % average data radius [km]
index = 5;            % which function to plot
res = 0.5;            % plot grid spacing [degrees]
box = [-25 40 60 -40];   % map corners [west north east south], degrees

[G, V] = glmalphaup(dom, L, rsat, rplanet);

% pick one function and change it to ADDMON order
coef = out2on(full(G(:,index)), L);

% negative radial derivative at the data radius
coefalt = scalupderivative(coef, rsat, rplanet, L);

XY = eval(dom); XY(:,1) = mod(XY(:,1)+180, 360) - 180;
[pot, lon, lat] = plm2xyz(coef2lmcosi(coef), res, box);
der = plm2xyz(coef2lmcosi(coefalt), res, box);

figure(1); clf
subplot(1,2,1)
imagesc(lon, lat, pot); axis xy image; hold on; plot(XY(:,1), XY(:,2), 'k-')
kelicol(1); caxis([-1 1]*max(abs(pot(:)))); colorbar
title('Potential on the surface')
subplot(1,2,2)
imagesc(lon, lat, der); axis xy image; hold on; plot(XY(:,1), XY(:,2), 'k-')
kelicol(1); caxis([-1 1]*max(abs(der(:)))); colorbar
title(sprintf('Radial derivative at %d km', rsat - rplanet))
