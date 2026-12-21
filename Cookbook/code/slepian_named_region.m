% slepian_named_region.m
% Computes scalar Slepian functions for a named region and plots three.
%
% Outputs:
%   G      Slepian coefficients, one column per function, ADDMOUT order
%          (unitless)
%   V      concentration value of each function (0 to 1), sorted
%   N      Shannon number (expected count of well-concentrated functions)

% settings
dom = 'africa';     % named region
L = 20;             % maximum degree (bandwidth)
show = [1 2 5];     % which functions to plot (1 = best concentrated)
res = 0.5;          % plot grid spacing [degrees]
box = [-25 40 60 -40];   % map corners [west north east south], degrees

% Slepian coefficients and concentration values
[G, V, EL, EM, N] = glmalpha(dom, L, [], 0);
fprintf('Shannon number N = %.1f\n', N)

% region outline for the plots (named regions are stored in 0-360+)
XY = eval(dom);
XY(:,1) = mod(XY(:,1)+180, 360) - 180;

figure(1); clf
for k = 1:numel(show)
  subplot(1, numel(show), k)
  lmcosi = coef2lmcosi(G(:, show(k)), 1);   % 1 = input is ADDMOUT
  % evaluate only inside the map box
  [data, lon, lat] = plm2xyz(lmcosi, res, box([1 2 3 4]));
  imagesc(lon, lat, data); axis xy image; hold on
  plot(XY(:,1), XY(:,2), 'k-')
  kelicol(1); caxis([-1 1]*max(abs(data(:)))); colorbar('southoutside')
  xlabel('Longitude'); ylabel('Latitude')
  title(sprintf('Function %d, conc. %.3f', show(k), V(show(k))))
end
