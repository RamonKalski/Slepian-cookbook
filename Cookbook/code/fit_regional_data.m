% fit_regional_data.m
% Makes synthetic data at random points inside a region, then fits them
% with the region's Slepian functions by least squares.
%
% Outputs:
%   lon, lat   data locations [degrees]
%   data       synthetic data values (same units as the model coefficients)
%   J          number of Slepian functions used
%   gcoef      fitted Slepian coefficients, size J x 1
%   coef       fitted spherical-harmonic coefficients, ADDMOUT order
%   misfit     relative misfit at the data points (unitless)

% settings
dom = 'namerica';   % named region
N = 5000;           % number of data points asked for
L = 20;             % maximum degree
res = 0.5;          % plot grid spacing [degrees]
box = [190 75 310 10];   % map corners [west north east south], degrees

% synthetic data: a random field sampled at random points in the region
[lon, lat] = randinpoly(dom, N);
truth = plm2rnd(L, 0);
data = plm2xyz(truth, lat, lon);

% Slepian functions for the region
[G, V, EL, EM, Nshannon] = glmalpha(dom, L);

% how many to use: a rule of thumb, about 1.5 times the Shannon number
J = min((L+1)^2, round(1.5*Nshannon));

% value of each Slepian function at each data point (J x number of points).
% evalManyCoefPotUpInt uses unit-normalized harmonics, plm2xyz uses
% 4pi-normalized ones, so multiply by sqrt(4*pi) to match the data.
theta = (90-lat)*pi/180;
phi = lon*pi/180;
one = ones(size(lat));
Geval = sqrt(4*pi)*evalManyCoefPotUpInt(G(:,1:J), theta, phi, one, 1, 1);

% least-squares fit for the Slepian coefficients
gcoef = (Geval*Geval') \ (Geval*data);

% back to spherical-harmonic coefficients
coef = G(:,1:J)*gcoef;
fit = sqrt(4*pi)*evalManyCoefPotUpInt(coef, theta, phi, one, 1, 1)';
misfit = norm(fit - data)/norm(data);
fprintf('Used J = %d functions, relative misfit %.3f\n', J, misfit)

% plots: data, true field, fitted field
XY = eval(dom);
[dtrue, glon, glat] = plm2xyz(truth, res, box);
dfit = plm2xyz(coef2lmcosi(coef, 1), res, box);
cax = [-1 1]*max(abs(dtrue(:)));

figure(1); clf
subplot(1,3,1)
scatter(lon, lat, 6, data, 'filled'); hold on
plot(XY(:,1), XY(:,2), 'k-'); axis image; axis(box([1 3 4 2]))
set(gca, 'xtick', 200:50:300); kelicol(1); caxis(cax); colorbar('southoutside'); title('Data')
subplot(1,3,2)
imagesc(glon, glat, dtrue); axis xy image; hold on; plot(XY(:,1), XY(:,2), 'k-')
set(gca, 'xtick', 200:50:300); kelicol(1); caxis(cax); colorbar('southoutside'); title('True field')
subplot(1,3,3)
imagesc(glon, glat, dfit); axis xy image; hold on; plot(XY(:,1), XY(:,2), 'k-')
set(gca, 'xtick', 200:50:300); kelicol(1); caxis(cax); colorbar('southoutside'); title(sprintf('Fit, J = %d', J))
