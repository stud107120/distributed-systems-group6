-module(filter).
-export([start/1]).

start(I) ->
    spawn(fun() ->
        loop(0, none, I)
    end).

loop(Counter, SenderPid, I) ->
    receive
        stop -> ok;
        
        {set_sender, Pid} ->
            loop (Counter, Pid, I);
            
        {filter, Msg} when (Counter + 1) rem I == 0, SenderPid =/= none->
            SenderPid ! {filter, Msg},     
            loop(Counter + 1, SenderPid, I);
            
        {filter, _Msg} ->
            loop(Counter + 1, SenderPid, I)
    end.
    
    
    
