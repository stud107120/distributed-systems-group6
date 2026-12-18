-module(echo).
-export([echo/0]).

echo() ->
    receive
        stop -> ok;
        Msg -> io:format("Echo: ~p~n", [Msg]), echo()
    end.

