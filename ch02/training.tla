---- MODULE training ----

EXTENDS Sequences, Integers, TLC, FiniteSets

(* --algorithm training
variables
    \* x \in 1..3,
    \* y \in 1..3,
    alphas = {"a", "b", "c"},
    nums = (1..2)
    ;

begin
    \* print {x, y}; \* Prints {1}, {1, 2}, {1, 3}, {2}, {2, 1} ...

    print alphas;
    print nums;
    print alphas \X nums; \* Prints {<<"a", 1>, <<"a", 2>, <<"b", 1>, <<"b", 2>, <<"c", 1>, <<"c", 2>}
end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "8751b93d" /\ chksum(tla) = "7283d91")
VARIABLES pc, alphas, nums

vars == << pc, alphas, nums >>

Init == (* Global variables *)
        /\ alphas = {"a", "b", "c"}
        /\ nums = (1..2)
        /\ pc = "Lbl_1"

Lbl_1 == /\ pc = "Lbl_1"
         /\ PrintT(alphas)
         /\ PrintT(nums)
         /\ PrintT(alphas \X nums)
         /\ pc' = "Done"
         /\ UNCHANGED << alphas, nums >>

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == Lbl_1
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
