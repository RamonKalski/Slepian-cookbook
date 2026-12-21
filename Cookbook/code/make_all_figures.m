% make_all_figures.m
% Runs every cookbook recipe and saves its figures as png files, named
% <recipe>_<figure number>.png, for the cookbook's images folder.
%
% Outputs (saved files):
%   <outdir>/<recipe>_<n>.png   figure n of each recipe, 130 dots per inch
%
% Run initialize (MATLAB) or initialize_octave (Octave) first.

% settings
outdir = fullfile(fileparts(mfilename('fullpath')), '..', 'images');
recipes = {'single_harmonic', 'harmonic_at_points', 'harmonic_combination', ...
  'field_from_coefficients', 'slepian_named_region', 'slepian_eigenvalues', ...
  'slepian_polar_cap', 'slepian_ring', 'slepian_rotated_cap', ...
  'slepian_custom_region', 'fit_regional_data', 'altitude_potential_slepian', ...
  'altitude_radial_slepian', 'altitude_rotated_cap', 'invert_radial_data', ...
  'choose_J', 'invert_potential_data', 'vector_harmonic_single', ...
  'vector_harmonic_types', 'vector_field_from_coefficients', ...
  'vecslep_internal', 'vecslep_external', 'vecslep_internal_external', ...
  'vecslep_toroidal', 'vecslep_tangential', 'vecslep_altitude', ...
  'invert_vector_data', 'invert_internal_external', ...
  'equal_area_subsampling'};

for k = 1:numel(recipes)
  close all
  fprintf('Running %s\n', recipes{k})
  try
    run_recipe(recipes{k});   % own workspace, so recipes cannot change k
  catch err
    fprintf('  failed: %s\n', err.message)
  end
  figs = sort(findobj(0, 'type', 'figure'));
  for f = 1:numel(figs)
    set(figs(f), 'paperunits', 'inches', 'paperposition', [0 0 7 4.2]);
    print(figs(f), '-dpng', '-r130', fullfile(outdir, sprintf('%s_%d.png', recipes{k}, f)));
  end
end
