% vecslep_internal_external.m
% Computes mixed Slepian functions that include both internal (E_lm) and
% external (F_lm) sources, then splits one function into its two parts.
%
% Outputs:
%   G         coefficients, first (Lint+1)^2 rows for the E_lm, the
%             remaining (Lext+1)^2-1 rows for the F_lm, ADDMOUT order
%   V         concentration values (0 to 1)
%   rint      internal part {radial, colat., lon.} on the grid
%   rext      external part {radial, colat., lon.} on the grid

% settings
dom = 'eurasia';          % named region or cap radius [degrees]
Lint = 15;                % maximum degree, internal sources
Lext = 5;                 % maximum degree, external sources
index = 1;                % which function to plot
res = 1;                  % grid spacing [degrees]
box = [-15 85 190 0];     % map corners [west north east south], degrees

[G, V] = inoutgradvecglmalpha(dom, Lint, Lext);

% split the column into its internal and external parts
coef = G(:,index);
coefint = coef(1:(Lint+1)^2);
coefext = coef((Lint+1)^2+1:end);

[rint, lon, lat] = elm2xyz(coef2lmcosi(coefint, 1), res, box);
rext = flm2xyz(fcoef2flmcosi(coefext, 1), res, box);

XY = eval(dom); XY(:,1) = mod(XY(:,1)+180, 360) - 180;
cax = [-1 1]*max(abs([rint{1}(:); rext{1}(:)]));
figure(1); clf
subplot(2,1,1)
imagesc(lon, lat, rint{1}); axis xy image; hold on; plot(XY(:,1), XY(:,2), 'k-')
kelicol(1); caxis(cax); colorbar; title('Radial part from internal sources')
subplot(2,1,2)
imagesc(lon, lat, rext{1}); axis xy image; hold on; plot(XY(:,1), XY(:,2), 'k-')
kelicol(1); caxis(cax); colorbar; title('Radial part from external sources')
