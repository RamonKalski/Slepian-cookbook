% vector_field_from_coefficients.m
% Builds a vector field from E_lm coefficients (an internal-source
% gradient field, like a crustal magnetic field) and plots it.
%
% Outputs:
%   elmcosi    coefficient table [degree order cosine sine] for the E_lm
%   r          cell {radial, colatitudinal, longitudinal}, each lat x lon
%   ra         the same on the coarser arrow grid
%   lon, lat   color grid [degrees]

% settings
L = 10;       % maximum degree
res = 1;      % color grid spacing [degrees]
ares = 8;     % arrow grid spacing [degrees]

% random coefficients in the same table format as scalar fields
elmcosi = plm2rnd(L, -2);
elmcosi(1, 3:4) = 0;   % no degree-0 term, as for a magnetic field

[r, lon, lat] = elm2xyz(elmcosi, res);
[ra, alon, alat] = elm2xyz(elmcosi, ares);

figure(1); clf
imagesc(lon, lat, r{1}); axis xy image; hold on
quiver(alon, alat, ra{3}, -ra{2}, 'k')
kelicol(1); caxis([-1 1]*max(abs(r{1}(:)))); colorbar
xlabel('Longitude [degrees]'); ylabel('Latitude [degrees]')
title('Random E_{lm} field: radial (color), tangential (arrows)')
