% invert_internal_external.m
% Synthetic test: data made from an internal field (like the crust) plus
% an external field (like currents above the satellite). LocalIntExtField
% separates the two.
%
% Outputs:
%   coef          true coefficients: (Lint+1)^2 internal, then
%                 (Lext+1)^2-1 external, ADDMON order
%   data          three-component data [radial; colat.; lon.]
%   result_coef   inverted coefficients, same layout as coef
%   errint        rms error of the internal potential in the region / rms

% settings
dom = 'africa';       % named region
Lint = 20;            % maximum degree, internal field
Lext = 3;             % maximum degree, external field
J = 60;               % number of Slepian functions
rplanet = 6371;       % planet radius [km]
rsat = 6371 + 400;    % average data radius [km]
varalt = 100;         % spread of data altitudes [km]
router = rsat + varalt;  % radius the external field refers to [km]
N = 3000;             % number of data points asked for
res = 0.5;            % plot grid spacing [degrees]
box = [-25 40 60 -40];   % map corners [west north east south], degrees

% true internal and external coefficients (external: no degree 0)
coef_int = lmcosi2coef(plm2rnd(Lint, 0));
ext = plm2rnd(Lext, 0);
coef_ext = 3*flmcosi2fcoef(ext(2:end,:));
coef = [coef_int; coef_ext];

[lon, lat] = randinpoly(dom, N);
theta = (90-lat)*pi/180; phi = lon*pi/180;
rad = rsat + (rand(size(lon)) - 0.5)*varalt;
data = rGvecInOut(coef, Lint, theta, phi, rad, rplanet, router)';

result_coef = LocalIntExtField(data, rad, theta, phi, dom, Lint, Lext, J, ...
                               rplanet, router, rsat);

nint = (Lint+1)^2;
[t, glon, glat] = plm2xyz(coef2lmcosi(coef(1:nint)/sqrt(4*pi)), res, box);
r = plm2xyz(coef2lmcosi(result_coef(1:nint)/sqrt(4*pi)), res, box);
[LO, LA] = meshgrid(glon, glat);
XY = eval(dom); XY(:,1) = mod(XY(:,1)+180, 360) - 180;
in = inpolygon(LO, LA, XY(:,1), XY(:,2));
errint = sqrt(mean((t(in)-r(in)).^2))/sqrt(mean(t(in).^2));
fprintf('Internal field error inside region %.3f\n', errint)

cax = [-1 1]*max(abs(t(:)));
names = {'True internal potential', 'Recovered internal potential', 'Difference'};
fields = {t, r, t - r};
figure(1); clf
for k = 1:3
  subplot(1,3,k)
  imagesc(glon, glat, fields{k}); axis xy image; hold on; plot(XY(:,1), XY(:,2), 'k-')
  kelicol(1); caxis(cax); colorbar('southoutside'); title(names{k})
end
