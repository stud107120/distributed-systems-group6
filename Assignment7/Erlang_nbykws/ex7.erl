-module(ex7).
-export([convert/2, maxitem/1, diff/3]).

convert (Amount, cm) ->
    {inch, Amount / 2.54};
convert (Amount, inch) ->
    {cm, Amount * 2.54}.


maxitem([]) ->
    0;
maxitem([H|T]) ->
    io:format("Set Header: ~p to Max~n", [H]),
    maxitem(T, H).
maxitem([], Max) ->
    Max;
maxitem ([H|T], Max) when H > Max ->
    io:format("H=~p greater then Max=~p -> new Max=~p | remaining list: ~p~n", [H, Max, H, T]),
    maxitem(T, H);
maxitem([_H|T], Max) ->
    io:format("H=~p less then Max=~p -> Max=~p | remaining list: ~p~n", [_H, Max, Max,T]),
    maxitem(T, Max).


% TODO 1d: diff(F, X, H) — numerische Ableitung (f(X+H) - f(X-H)) / (2*H)
%   F ist eine anonyme Funktion, z. B. fun(X) -> 2*X*X*X - 12*X + 3 end
%   Test: f(X) = 2*X^3 - 12*X + 3, f'(3) = 42 mit H = 1.0e-10
diff(F, X, H) ->
    ((F(X + H) - F(X - H)) / (2 * H)). 
