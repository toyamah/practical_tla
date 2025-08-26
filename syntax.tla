---- MODULE syntax ----
EXTENDS TLC , Integers, Sequences, FiniteSets

(* --algorithm syntax

\* variables
    \* x \in 1..2
    \* ,y \in 1..3
    \* alphas = {"a", "b"}
    \* ,nums = (1..3)
    \* ;

define
    Filter(S, P(_)) == { x \in S : P(x) }
end define;

\* 
\* Operators https://old.learntla.com/tla/sets/
\* Need FiniteSets module
\* 
macro set_operations() begin
    print 1 \in {1, 2} ;
    print 3 \notin {1, 2} ;
    print {1, 2} \subseteq {1, 2, 3} ;
    print {1, 2} \union {2, 3} = {1, 2, 3};
    print {1, 2} \intersect {2, 3} = {2} ;
    print {1, 2} \ {2, 3} = {1}; \* The elements in the first not in the second
    print SUBSET {1, 2} = { {}, {1}, {2}, {1, 2} } ;
    print Cardinality({1, 2, 3}) = 3 ;

    print {x \in {1, 2, 3, 4, 5} : x % 2 = 1} ; \* Filter
    print Filter({1, 2, 3, 4, 5}, LAMBDA x: x % 2 = 1) ; \* Define Filter functin
end macro;

macro tuples() begin
    print <<1, 2>> ;
    print <<1, 2>> = <<2, 1>> ; \* FALSE since order matters
    print <<100, 200>>[1] = 100 ; \* indexing starts at 1
    print Head(<<1, 2>>) = 1 ;
    print Tail(<<1, 2, 3>>) = <<2, 3>> ;
    print Append(<<1, 2>>, 3) = <<1, 2, 3>> ;
    print <<1>> \o <<2>> = <<1, 2>> ; \* combile two tuples
    print Len(<<1, 2, 3>>) = 3 ;
end macro;

begin
    \* print {x, y}; \* {1}, {1, 2}, {1, 3}, {2}, {2, 1} ...

    \* print alphas; \* {"a", "b"}
    \* print nums; \* {1, 2, 3}

    \* set_operations();
    tuples();

end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "5429c3a5" /\ chksum(tla) = "73296a08")
VARIABLE pc

(* define statement *)
Filter(S, P(_)) == { x \in S : P(x) }


vars == << pc >>

Init == /\ pc = "Lbl_1"

Lbl_1 == /\ pc = "Lbl_1"
         /\ PrintT(<<1, 2>>)
         /\ PrintT(<<1, 2>> = <<2, 1>>)
         /\ PrintT(<<100, 200>>[1] = 100)
         /\ PrintT(Head(<<1, 2>>) = 1)
         /\ PrintT(Tail(<<1, 2, 3>>) = <<2, 3>>)
         /\ PrintT(Append(<<1, 2>>, 3) = <<1, 2, 3>>)
         /\ PrintT(<<1>> \o <<2>> = <<1, 2>>)
         /\ PrintT(Len(<<1, 2, 3>>) = 3)
         /\ pc' = "Done"

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == Lbl_1
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
