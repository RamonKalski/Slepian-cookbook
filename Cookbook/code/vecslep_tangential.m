% vecslep_tangential.m
% Computes a tangential vector Slepian function (built from B_lm and C_lm,
% no radial part) for a named region and plots it.
%
% Outputs:
%   data      {fine grid, arrow grid}; data{k}(:,:,1) is the longitudinal
%             part, data{k}(:,:,2) the colatitudinal part
%   lat, lon  matching grids [degrees], as cells
%   C, V      eigenvectors and concentration values, to reuse

% settings
dom = 'australia';        % named region
L = 20;                   % maximum degree
index = 1;                % which function
res = [0.5 3];            % color and arrow grid spacing [degrees]
box = [100 0 165 -50];    % map corners [west north east south], degrees

[data, lat, lon, C, V] = vectorslepian(L, dom, 'tangential', index, res, box);
mag = sqrt(data{1}(:,:,1).^2 + data{1}(:,:,2).^2);

XY = eval(dom);
figure(1); clf
imagesc(lon{1}, lat{1}, mag); axis xy image; hold on
quiver(lon{2}, lat{2}, data{2}(:,:,1), -data{2}(:,:,2), 2, 'r')   % 2 = longer arrows
plot(XY(:,1), XY(:,2), 'k-', 'linewidth', 1)
colormap(flipud(gray)); colorbar
xlabel('Longitude'); ylabel('Latitude')
title(sprintf('Tangential function %d', index))
