-module(mytimer).
-export([start/1, start/2]).

start(TimeSpan) ->
    start(TimeSpan, fun() -> io:format("Time is up!~n") end).
    
start(TimeSpan, Fun) ->
    spawn(fun() -> 
        TimerPid = self(),
        TickerPid = spawn(fun() -> ticker(TimerPid) end),
        timer_loop(TickerPid, TimeSpan, Fun)        
    end).

timer_loop(_TickerPid, 0, Fun) ->
    Fun(),
    ok;

timer_loop(TickerPid, RestTicks, Fun) ->
    io:format("~p~n", [RestTicks]), 
    receive
      {tick, TimerPid} when TimerPid =:= TickerPid ->                    
          timer_loop(TickerPid, RestTicks - 1, Fun)
    end.
    
ticker(TimerPid) ->
    receive
    after 1000 ->
        TimerPid ! {tick, self()},
        ticker(TimerPid)
    end.
