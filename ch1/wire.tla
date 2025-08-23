---------- MODULE wire ----------
EXTENDS Integers

(* --algorithm wire
variables 
    people = {"alice", "bob"}
    acc = [p \in people |-> 5],
    \* acc = {"alice" : 5, "bob" : 5},
    sender = "alice",
    receiver = "bob",
    amount = 3;

define
    NoOverdraft == \A p \in poeple: acc[p] >= 0;
    
end define;

begin
    Withdraw:
        acc[sender] := acc[sender] - amount;
    Deposit:
        acc[receiver] := acc[receiver] + amount;
    skip;
end algorithm; *)

=================================