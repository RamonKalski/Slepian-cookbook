% invert_potential_data.m
% Synthetic test: makes potential-field data (the potential itself, not
% its derivative) at satellite altitude, then inverts them with the
% altitude-cognizant potential Slepian functions.
%
% Outputs:
%   coef          true surface potential, ADDMOUT order (unitless coefs)
%   data          potential at each data point (same units as coef)
%   gcoef         fitted Slepian coefficients, size J x 1
%   result_coef   inverted surface potential, ADDMOUT order
%   err           rms difference inside the region / rms truth (unitless)

% settings
dom = 'africa';       % named region
L = 20;               % maximum degree
J = 40;               % number of Slepian functions in the inversion
rplanet = 6371;       % planet radius [km]
rsat = 6371 + 400;    % average data radius [km]
varalt = 100;         % spread of data altitudes [km]
N = 2000;             % number of data points asked for
noise = 0.05;         % noise as a fraction of the mean data size
res = 0.5;            % plot grid spacing [degrees]
box = [-25 40 60 -40];   % map corners [west north east south], degrees

% random true potential, ADDMOUT order to match the Slepian coefficients
coef = lmcosi2coef(plm2rnd(L, 0), 1);

% data locations, altitudes and values; the last input (1) = ADDMOUT
[lon, lat] = randinpoly(dom, N);
theta = (90-lat)*pi/180; phi = lon*pi/180;
rad = rsat + (rand(size(lon)) - 0.5)*varalt;
data = evalManyCoefPotUpInt(coef, theta, phi, rad, rplanet, 1)';
data = data + noise*mean(abs(data))*randn(size(data));

% Slepian functions for potential data at altitude rsat
[G, V] = glmalphapotup(dom, L, rsat, rplanet);

% value of each of the first J functions at each data point,
% continued upward to that point's own radius
Geval = evalManyCoefPotUpInt(G(:,1:J), theta, phi, rad, rplanet, 1);

% least squares, then back to spherical-harmonic coefficients
gcoef = (Geval*Geval') \ (Geval*data);
result_coef = G(:,1:J)*gcoef;

% compare on a grid (divide by sqrt(4*pi) for plm2xyz)
[t, glon, glat] = plm2xyz(coef2lmcosi(coef/sqrt(4*pi), 1), res, box);
r = plm2xyz(coef2lmcosi(result_coef/sqrt(4*pi), 1), res, box);
[LO, LA] = meshgrid(glon, glat);
XY = eval(dom); XY(:,1) = mod(XY(:,1)+180, 360) - 180;
in = inpolygon(LO, LA, XY(:,1), XY(:,2));
err = sqrt(mean((t(in)-r(in)).^2))/sqrt(mean(t(in).^2));
fprintf('J = %d, error inside region %.3f\n', J, err)

cax = [-1 1]*max(abs(t(:)));
figure(1); clf
names = {'True potential', 'Inverted potential', 'Difference'};
fields = {t, r, t - r};
for k = 1:3
  subplot(1,3,k)
  imagesc(glon, glat, fields{k}); axis xy image; hold on
  plot(XY(:,1), XY(:,2), 'k-')
  kelicol(1); caxis(cax); colorbar('southoutside'); title(names{k})
end
