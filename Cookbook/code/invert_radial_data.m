% invert_radial_data.m
% Synthetic test: makes radial-derivative data at satellite altitude above
% a region from a known potential, inverts the data for the potential on
% the surface, and compares with the truth.
%
% Outputs:
%   coef          true potential coefficients on the surface, ADDMON order
%   lon, lat      data locations [degrees]
%   rad           data radius for each point [km]
%   data          negative radial derivative at each point (potential
%                 units per km)
%   result_coef   inverted potential coefficients, ADDMON order
%   err           rms difference inside the region / rms truth (unitless)

% settings
dom = 'africa';       % named region
L = 20;               % maximum degree
J = 40;               % number of Slepian functions in the inversion
rplanet = 6371;       % planet radius [km]
rsat = 6371 + 400;    % average data radius [km]
varalt = 100;         % spread of data altitudes [km]
N = 2000;             % number of data points asked for
noise = 0.05;         % noise as a fraction of the mean data size (0 = none)
res = 0.5;            % plot grid spacing [degrees]
box = [-25 40 60 -40];   % map corners [west north east south], degrees

% a random true potential on the surface, as an ADDMON coefficient vector
coef = lmcosi2coef(plm2rnd(L, 0));

% random data locations and altitudes
[lon, lat] = randinpoly(dom, N);
theta = (90-lat)*pi/180;
phi = lon*pi/180;
rad = rsat + (rand(size(lon)) - 0.5)*varalt;

% data: negative radial derivative of the potential at each point
data = rGscal(coef, theta, phi, rad, rplanet)';
data = data + noise*mean(abs(data))*randn(size(data));

% inversion
result_coef = LocalIntField(data, rad, theta, phi, dom, L, J, rplanet, rsat);

% compare on a grid; the coefficients are unit-normalized, plm2xyz expects
% 4pi-normalized ones, so divide by sqrt(4*pi)
[t, glon, glat] = plm2xyz(coef2lmcosi(coef/sqrt(4*pi)), res, box);
r = plm2xyz(coef2lmcosi(result_coef/sqrt(4*pi)), res, box);
[LO, LA] = meshgrid(glon, glat);
XY = eval(dom); XY(:,1) = mod(XY(:,1)+180, 360) - 180;
in = inpolygon(LO, LA, XY(:,1), XY(:,2));
err = sqrt(mean((t(in)-r(in)).^2))/sqrt(mean(t(in).^2));
fprintf('%d data points, J = %d, error inside region %.3f\n', numel(data), J, err)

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

figure(2); clf
subplot(1,2,1)
plot(mod(lon+180,360)-180, lat, '.', 'markersize', 4); hold on
plot(XY(:,1), XY(:,2), 'k-'); axis image; axis(box([1 3 4 2]))
xlabel('Longitude'); ylabel('Latitude'); title(sprintf('%d data locations', numel(lon)))
subplot(1,2,2)
plot(rad - rplanet, '.', 'markersize', 4)
xlabel('Data point number'); ylabel('Altitude [km]'); title('Data altitudes')
