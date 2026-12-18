# Assignment 9 — commands for the Erlang shell

Start in the folder `Assignment9/Erlang_nbykws` with `erl`, then copy-paste the
blocks below straight into the shell (every line ends with a dot `.`;
the `N>` prompts are shown by the shell itself and must NOT be pasted):

## Setup

```erlang
c(echo). c(filter). c(collector).

E  = spawn(echo, echo, []).
P2 = filter:start(2).
C  = collector:start().
```

## Task 1: P2 → Echo (every 2nd message)

```erlang
P2 ! {set_sender, E}.
P2 ! {filter, 1}.
P2 ! {filter, 2}.
P2 ! {filter, 3}.
P2 ! {filter, 4}.
P2 ! {filter, 5}.
```

Expected: `Echo: {filter,2}` and `Echo: {filter,4}`

## Task 2: collector C → Echo

```erlang
C ! {set_sender, E}.
C ! reset.
C ! {filter, 1}.
C ! {filter, b}.
C ! {filter, 3}.
```

Expected: `Echo: {filter,[1]}`, `{filter,[1,b]}`, `{filter,[1,b,3]}`

## Task 3: pipeline P2 → C → Echo

```erlang
P2 ! {set_sender, C}.
C ! {set_sender, E}.
C ! reset.

P2 ! {filter,120}.
P2 ! {filter,109}.
P2 ! {filter,150}.
P2 ! {filter,101}.
P2 ! {filter,155}.
P2 ! {filter,114}.
P2 ! {filter,189}.
P2 ! {filter,114}.
P2 ! {filter,27}.
P2 ! {filter,121}.
P2 ! {filter,68}.
P2 ! {filter,32}.
P2 ! {filter,198}.
P2 ! {filter,99}.
P2 ! {filter,33}.
P2 ! {filter,104}.
P2 ! {filter,164}.
P2 ! {filter,114}.
P2 ! {filter,212}.
P2 ! {filter,105}.
P2 ! {filter,194}.
P2 ! {filter,115}.
P2 ! {filter,24}.
P2 ! {filter,116}.
P2 ! {filter,148}.
P2 ! {filter,109}.
P2 ! {filter,173}.
P2 ! {filter,97}.
P2 ! {filter,8}.
P2 ! {filter,115}.
P2 ! {filter,191}.
P2 ! {filter,33}.
```

Expected: Echo prints the growing lists of every 2nd number,
e.g. `Echo: {filter,[109]}`, `{filter,[109,101]}`, …

## Cleanup

```erlang
P2 ! stop.
C ! stop.
E ! stop.
halt().
```
