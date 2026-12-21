% vecslep_altitude.m
% Computes altitude-cognizant gradient vector Slepian functions (for
% three-component data measured above the surface) and plots one: its
% potential on the surface and its three field parts at the data altitude.
%
% Outputs:
%   G         Slepian coefficients of the surface potential, ADDMOUT order
%   V         concentration values (0 to 1)
%   coef      chosen function, ADDMON order
%   coefalt   E_lm coefficients of its gradient at the data radius,
%             ADDMON order (per km)
%   r         cell {radial, colatitudinal, longitudinal} at altitude

% settings
dom = 'africa';            % named region, cap radius, or [outer inner] ring
L = 20;                    % maximum degree
rplanet = 6371;            % planet radius [km]
rsat = 6371 + 400;         % average data radius [km]
index = 3;                 % which function to plot
res = 0.5;                 % grid spacing [degrees]
box = [-25 40 60 -40];     % map corners [west north east south], degrees

[G, V] = gradvecglmalphaup(dom, L, rsat, rplanet);
coef = out2on(full(G(:,index)), L);

% gradient at the data radius, written as E_lm coefficients
coefalt = vecupderivative(coef, rsat, rplanet, L);

[pot, lon, lat] = plm2xyz(coef2lmcosi(coef), res, box);
r = elm2xyz(coef2lmcosi(coefalt), res, box);

XY = eval(dom); XY(:,1) = mod(XY(:,1)+180, 360) - 180;
names = {'Potential on surface', 'Radial part at altitude', ...
         'Southward part', 'Eastward part'};
fields = {pot, r{1}, r{2}, r{3}};
figure(1); clf
for k = 1:4
  subplot(2,2,k)
  imagesc(lon, lat, fields{k}); axis xy image; hold on; plot(XY(:,1), XY(:,2), 'k-')
  kelicol(1); caxis([-1 1]*max(abs(fields{k}(:)))); colorbar
  title(names{k})
end
