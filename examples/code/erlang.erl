% comment
-module(example).
-behaviour(gen_server).
-export([start/0, square/1, process/1]).
-include("records.hrl").
-define(MAX_COUNT, 10).
-record(user, {name = "" :: string(), age = 0 :: integer()}).
-type color() :: red | green | blue.

-spec square(integer()) -> integer().
square(Value) ->
    Value * Value.

process(Items) when is_list(Items), length(Items) > 0 ->
    Evens = [square(N) || N <- Items, N rem 2 =:= 0],
    lists:foldl(fun(X, Acc) -> X + Acc end, 0, Evens);
process(_) ->
    {error, empty}.

start() ->
    User = #user{name = "Ada", age = 36},
    Name = User#user.name,
    Atom = 'quoted atom',
    Text = "Hello, ~s!~n",
    Char = $a,
    Binary = <<"binary", 1, 2:16>>,
    Pid = spawn(fun() -> receive {ok, Msg} -> io:format(Text, [Msg]) after 1000 -> timeout end end),
    Pid ! {ok, Name},
    try
        case square(?MAX_COUNT) of
            100 -> ok;
            _ when Char > 5 -> error;
            _ -> unknown
        end
    catch
        error:Reason:Stack -> {Reason, Stack};
        throw:Value -> Value
    after
        io:format("done~n")
    end,
    if Atom =:= foo; Atom =/= bar -> 3.14; true -> 1.0e-3 end.
