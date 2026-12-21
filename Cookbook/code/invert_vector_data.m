% invert_vector_data.m
% Synthetic test: makes three-component gradient data (radial, southward,
% eastward) at satellite altitude, inverts them for the surface potential
% with LocalIntField, and compares with the truth.
%
% Outputs:
%   coef          true surface potential, ADDMON order
%   data          gradient data, size 3n x 1, ordered [radial; colatitudinal;
%                 longitudinal] (potential units per km)
%   result_coef   inverted surface potential, ADDMON order
%   err           rms difference inside the region / rms truth (unitless)

% settings
dom = 'africa';       % named region
L = 20;               % maximum degree
J = 40;               % number of Slepian functions
rplanet = 6371;       % planet radius [km]
rsat = 6371 + 400;    % average data radius [km]
varalt = 100;         % spread of data altitudes [km]
N = 2000;             % number of data points asked for
noise = 0.05;         % noise as a fraction of the mean data size
res = 0.5;            % plot grid spacing [degrees]
box = [-25 40 60 -40];   % map corners [west north east south], degrees

coef = lmcosi2coef(plm2rnd(L, 0));
[lon, lat] = randinpoly(dom, N);
theta = (90-lat)*pi/180; phi = lon*pi/180;
rad = rsat + (rand(size(lon)) - 0.5)*varalt;

% rGvec gives all three parts for every point, one after the other
data = rGvec(coef, theta, phi, rad, rplanet)';
data = data + noise*mean(abs(data))*randn(size(data));

% LocalIntField sees three values per point and uses the vector functions
result_coef = LocalIntField(data, rad, theta, phi, dom, L, J, rplanet, rsat);

[t, glon, glat] = plm2xyz(coef2lmcosi(coef/sqrt(4*pi)), res, box);
r = plm2xyz(coef2lmcosi(result_coef/sqrt(4*pi)), res, box);
[LO, LA] = meshgrid(glon, glat);
XY = eval(dom); XY(:,1) = mod(XY(:,1)+180, 360) - 180;
in = inpolygon(LO, LA, XY(:,1), XY(:,2));
err = sqrt(mean((t(in)-r(in)).^2))/sqrt(mean(t(in).^2));
fprintf('Vector data, J = %d, error inside region %.3f\n', J, err)

cax = [-1 1]*max(abs(t(:)));
names = {'True potential', 'Inverted from vector data', 'Difference'};
fields = {t, r, t - r};
figure(1); clf
for k = 1:3
  subplot(1,3,k)
  imagesc(glon, glat, fields{k}); axis xy image; hold on; plot(XY(:,1), XY(:,2), 'k-')
  kelicol(1); caxis(cax); colorbar('southoutside'); title(names{k})
end
