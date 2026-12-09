-module(clock).
-export([start/1, get/1]).

start(Speed) ->
    spawn(fun() -> 
        ClockPid = self(),
        TickerPid = spawn(fun() -> ticker(ClockPid, Speed) end), 
        loop (0, TickerPid, false)
    end).

get(ClockPid) ->
    ClockPid ! {get, self()},
    receive {clock, Value} -> Value end.

    
loop(Value, TickerPid, Paused) ->
    receive
        {get, Pid} ->
            Pid ! {clock, Value},
            loop(Value, TickerPid, Paused);
        {set, Val} ->
            loop(Val, TickerPid, Paused);
        pause -> loop(Value, TickerPid, true);
        resume -> loop(Value, TickerPid, false);
        stop -> ok;
        {tick, ClockPid} when ClockPid =:= TickerPid ->
            if 
                Paused -> loop(Value, TickerPid, Paused);
                true -> loop(Value + 1, TickerPid, Paused)
            end
    end.

    ticker(ClockPid, Speed) ->
        receive
        after Speed ->
            ClockPid ! {tick, self()},
            ticker(ClockPid, Speed)
        end.
        
