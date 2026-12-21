% vector_harmonic_types.m
% Compares the four kinds of vector spherical harmonic for one degree and
% order: E (internal-source gradient), F (external-source gradient),
% B (tangential gradient) and C (tangential, toroidal or swirling).
%
% Outputs:
%   E, F      cells {radial, colatitudinal, longitudinal}, ADDMOUT rows
%   B, C      cells {colatitudinal, longitudinal}, size lat x lon

% settings
l = 2;          % degree
m = 1;          % order
ares = 10;      % arrow grid spacing [degrees]
res = 2;        % color grid spacing [degrees]

row = l^2 + l + m + 1;
lon = 0:res:360; lat = 90:-res:-90;
alon = 0:ares:360; alat = 80:-ares:-80;
th = (90-lat)*pi/180; ph = lon*pi/180;
ath = (90-alat)*pi/180; aph = alon*pi/180;
grid2 = @(v, nla, nlo) reshape(v, nla, nlo);

E = elm(l, th, ph);  EA = elm(l, ath, aph);
F = flm(l, th, ph);  FA = flm(l, ath, aph);
[B, C] = blmclm(l, m, ath, aph);

figure(1); clf
subplot(2,2,1)
imagesc(lon, lat, grid2(E{1}(row,:), numel(lat), numel(lon))); axis xy image; hold on
quiver(alon, alat, grid2(EA{3}(row,:), numel(alat), numel(alon)), ...
       -grid2(EA{2}(row,:), numel(alat), numel(alon)), 'k')
kelicol(1); caxis([-1 1]*max(abs(caxis))); title(sprintf('E_{%d,%d}', l, m))
subplot(2,2,2)
% flm keeps a row of zeros for degree 0, so the rows match elm
frow = row;
imagesc(lon, lat, grid2(F{1}(frow,:), numel(lat), numel(lon))); axis xy image; hold on
quiver(alon, alat, grid2(FA{3}(frow,:), numel(alat), numel(alon)), ...
       -grid2(FA{2}(frow,:), numel(alat), numel(alon)), 'k')
kelicol(1); caxis([-1 1]*max(abs(caxis))); title(sprintf('F_{%d,%d}', l, m))
subplot(2,2,3)
quiver(alon, alat, B{2}, -B{1}, 'k'); axis image; axis([0 360 -90 90])
title(sprintf('B_{%d,%d} (no radial part)', l, m))
subplot(2,2,4)
quiver(alon, alat, C{2}, -C{1}, 'k'); axis image; axis([0 360 -90 90])
title(sprintf('C_{%d,%d} (no radial part)', l, m))
