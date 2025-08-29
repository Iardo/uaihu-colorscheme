% comment
# comment
%{
block comment
%}
1;  % script file marker
pkg load statistics

function result = square(value)
  % Help text comment.
  result = value .^ 2;
endfunction

function [total, evens] = process(items, varargin)
  MAX_COUNT = 10;
  total = 0;
  evens = items(mod(items, 2) == 0);
  text = 'single ''quoted'' string';
  message = "double quoted string\n";
  ratio = 3.14e-2;
  matrix = [1, 2, 3; 4, 5, 6];
  transposed = matrix';
  cell_array = {'a', 'b', 'c'};
  record.name = 'Ada';
  record.age = 36;

  for index = 1:numel(items)
    if mod(index, 2) == 0 && !isempty(items)
      total += square(items(index));
    elseif index >= 5 || index != 3
      continue;
    else
      break;
    endif
  endfor

  while any(evens > 100)
    evens /= 2;
  endwhile

  do
    total--;
  until total <= 0

  switch record.name
    case 'Ada'
      disp('hi');
    otherwise
      printf('%s %d\n', record.name, record.age);
  endswitch

  unwind_protect
    error('Example:bad', 'Something %s', 'failed');
  unwind_protect_cleanup
    disp('cleanup');
  end_unwind_protect
endfunction

try
  [total, evens] = process([1 2 3 4]);
catch err
  disp(err.message);
end_try_catch

squared = @(x) x .^ 2;
mapped = arrayfun(squared, 1:5);
plot(mapped, '--r', 'LineWidth', 2);
fprintf('%d\n', numel(mapped));
