function run_recipe(name)
% run_recipe.m
% Runs one cookbook recipe script inside this function, so its variables
% do not mix with the caller's. Used by make_all_figures.m.
%
% Input:
%   name   recipe file name without .m, for example 'single_harmonic'
eval(name);
end
