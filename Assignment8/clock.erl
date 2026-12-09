
-module(clock).

-export([start/1, get/1, loop/5, ticker/3]).



start(Speed) ->
    Ref = make_ref(),

    ClockPid = spawn(clock, loop, [0, Speed, false, Ref,[]]),

    spawn(clock, ticker, [ClockPid, Speed, Ref]),

    ClockPid.



get(Pid) ->
    Pid ! {get, self()},

    receive
        {clock, Time} ->
            Time
    end.



loop(Time, Speed, Paused, Ref, Subscribers) ->

    receive

        
        {set, Value} ->
            loop(Value, Speed, Paused, Ref, Subscribers);

        
        {get, Pid} ->
            Pid ! {clock, Time},
            loop(Time, Speed, Paused, Ref, Subscribers);

         {subscribe, Pid} ->
            NewSubscribers = [Pid | Subscribers],
            loop(Time, Speed, Paused, Ref, NewSubscribers);

        {unsubscribe, Pid} ->
            NewSubscribers = lists:delete(Pid, Subscribers),
            loop(Time, Speed, Paused, Ref, NewSubscribers);

        
        pause ->
            loop(Time, Speed, true, Ref, Subscribers);

      
        resume ->
            loop(Time, Speed, false, Ref, Subscribers);

        
        stop ->
            ok;

        
        {tick, Ref} ->
            case Paused of
                true ->
                    loop(Time, Speed, Paused, Ref, Subscribers);

                false ->
                      lists:foreach(
                        fun(Pid) -> Pid ! tick end,
                        Subscribers
                    ),
                    loop(Time + 1, Speed, Paused, Ref, Subscribers)
            end;

        %% Ignore invalid tick messages
        {tick, _OtherRef} ->
            loop(Time, Speed, Paused, Ref, Subscribers)

    end.


ticker(ClockPid, Speed, Ref) ->
    Monitor = monitor(process, ClockPid),
    ticker_loop(ClockPid, Speed, Ref, Monitor).

ticker_loop(ClockPid, Speed, Ref, Monitor) ->
    receive
        {'DOWN', Monitor, process, ClockPid, _Reason} ->
            ok
    after Speed ->
        ClockPid ! {tick, Ref},
        ticker_loop(ClockPid, Speed, Ref, Monitor)
    end.