% choose_J.m
% Synthetic test: inverts the same noisy data with different numbers of
% Slepian functions J and plots the error against the truth. Too few
% functions miss detail; too many fit the noise.
%
% Outputs:
%   Js     numbers of functions tried
%   err    rms error inside the region / rms truth, one per J (unitless)

% settings
dom = 'africa';       % named region
L = 20;               % maximum degree
Js = 10:10:120;       % values of J to try
rplanet = 6371;       % planet radius [km]
rsat = 6371 + 400;    % average data radius [km]
varalt = 100;         % spread of data altitudes [km]
N = 2000;             % number of data points asked for
noise = 0.2;          % noise as a fraction of the mean data size
res = 1;              % grid spacing for the comparison [degrees]
box = [-25 40 60 -40];   % comparison box [west north east south], degrees

% truth and data, as in invert_radial_data.m
coef = lmcosi2coef(plm2rnd(L, 0));
[lon, lat] = randinpoly(dom, N);
theta = (90-lat)*pi/180; phi = lon*pi/180;
rad = rsat + (rand(size(lon)) - 0.5)*varalt;
data = rGscal(coef, theta, phi, rad, rplanet)';
data = data + noise*mean(abs(data))*randn(size(data));

% grid points inside the region for the comparison
[t, glon, glat] = plm2xyz(coef2lmcosi(coef/sqrt(4*pi)), res, box);
[LO, LA] = meshgrid(glon, glat);
XY = eval(dom); XY(:,1) = mod(XY(:,1)+180, 360) - 180;
in = inpolygon(LO, LA, XY(:,1), XY(:,2));

err = zeros(size(Js));
for k = 1:numel(Js)
  result_coef = LocalIntField(data, rad, theta, phi, dom, L, Js(k), rplanet, rsat);
  r = plm2xyz(coef2lmcosi(result_coef/sqrt(4*pi)), res, box);
  err(k) = sqrt(mean((t(in)-r(in)).^2))/sqrt(mean(t(in).^2));
end
[G, V, EL, EM, Nshannon] = glmalpha(dom, L);

figure(1); clf
plot(Js, err, 'o-'); hold on
plot([Nshannon Nshannon], [0 max(err)], 'r-')
grid on; xlabel('Number of Slepian functions J'); ylabel('Relative error in region')
legend('error', sprintf('Shannon number %.0f', Nshannon), 'location', 'north')
title(sprintf('%s, L = %d, noise %.0f%%', dom, L, 100*noise))
