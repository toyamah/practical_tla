---- MODULE training ----

EXTENDS Sequences, Integers, TLC, FiniteSets

(* --algorithm training
variables
    \* x \in 1..3,
    \* y \in 1..3,
    \* alphas = {"a", "b", "c"}
    \* ,nums = (1..2),
    \* item = [type: {"trash", "recycle"}, size: 1..6]
    \* , items \in item \X item

    \* capacity = [trash |-> 1..10, recycle |-> 1..10] \* generates single record
    \* capacity = [trash: 1..3, recycle: 1..2] \* generates A set containing records like {[trash, 1, recycle, 1], [trash, 1, recycler, 2], ...}
    capacity \in [trash: 1..3, recycle: 1..2] \* generates records like [trash, 1, recycle, 1], [trash, 1, recycler, 2], ...
    ;

begin
    \* print {x, y}; \* Prints {1}, {1, 2}, {1, 3}, {2}, {2, 1} ...

    \* print alphas;
    \* print nums;
    \* print alphas \X nums; \* Prints {<<"a", 1>, <<"a", 2>, <<"b", 1>, <<"b", 2>, <<"c", 1>, <<"c", 2>}

    \* print item; \* Prints [type |-> "trash", size |-> 1], [type |-> "trash", size |-> 2], ... [type |-> "recycler", size |-> 1] ...
    \* print items; \* Prints like <<[trash1] [trash1]>>, <<[trash1], [trash2>> ...

    print capacity;

end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "fe2cacea" /\ chksum(tla) = "9db6ba78")
VARIABLES pc, capacity

vars == << pc, capacity >>

Init == (* Global variables *)
        /\ capacity \in [trash: 1..3, recycle: 1..2]
        /\ pc = "Lbl_1"

Lbl_1 == /\ pc = "Lbl_1"
         /\ PrintT(capacity)
         /\ pc' = "Done"
         /\ UNCHANGED capacity

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == Lbl_1
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
