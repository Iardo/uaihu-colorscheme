% comment
%{
block comment
%}
function result = process(items, varargin)
    % Docstring-like help comment.
    MAX_COUNT = 10;
    result = zeros(1, MAX_COUNT);
    text = 'single ''quoted'' string';
    message = "double quoted string\n";
    ratio = 3.14e-2;
    matrix = [1, 2, 3; 4, 5, 6];
    transposed = matrix';
    letters = {'a', 'b', 'c'};
    record.name = 'Ada';
    record.age = 36;

    for index = 1:MAX_COUNT
        if mod(index, 2) == 0 && ~isempty(items)
            result(index) = square(index);
        elseif index >= 5 || index ~= 3
            continue
        else
            break
        end
    end

    while any(result > 100)
        result = result / 2;
    end

    switch record.name
        case 'Ada'
            disp('hi');
        otherwise
            fprintf('%s %d\n', record.name, record.age);
    end

    try
        error('Example:bad', 'Something %s', 'failed');
    catch err
        disp(err.message);
    end

    squared = @(x) x .^ 2;
    mapped = arrayfun(squared, 1:5);
    plot(mapped, '--r', 'LineWidth', 2);
    xlabel('x'); ylabel('y');
end

function output = square(value)
    output = value * value;
end
