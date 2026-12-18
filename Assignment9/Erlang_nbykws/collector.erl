-module(collector).
-export([start/0]).

start() ->
    spawn(fun() ->
        loop([], none)
    end).

loop(List, SenderPid) ->
    receive
        {set_sender, Pid} ->
            loop (List, Pid);

        {filter, Msg} when SenderPid =/= none->
            NewList = List ++ [Msg],
            SenderPid ! {filter, NewList},
            loop (NewList, SenderPid);
        {filter, _Msg} ->
            loop (List, SenderPid);
            
        reset ->
            loop([], SenderPid);            

        stop ->
            ok
    end.
