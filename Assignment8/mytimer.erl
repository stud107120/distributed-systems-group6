
-module(mytimer).

-export([start/3, loop/3]).


start(0, Function, ClockPid)
        when is_function(Function, 0), is_pid(ClockPid) ->
    spawn(fun() -> Function() end);

start(Ticks, Function, ClockPid)
        when is_integer(Ticks), Ticks > 0,
             is_function(Function, 0), is_pid(ClockPid) ->
    spawn(?MODULE, loop, [Ticks, Function, ClockPid]).


loop(Remaining, Function, ClockPid) ->
    Monitor = monitor(process, ClockPid),
    ClockPid ! {subscribe, self()},
    wait(Remaining, Function, ClockPid, Monitor).

wait(Remaining, Function, ClockPid, Monitor) ->
    receive
        tick ->
            case Remaining of
                1 ->
                    ClockPid ! {unsubscribe, self()},
                    Function(),
                    ok;

                _ ->
                    wait(Remaining - 1,
                               Function,
                               ClockPid,
                               Monitor)
            end;

        {'DOWN', Monitor, process, ClockPid, _Reason} ->
            ok
    end.

