---- MODULE syntax ----
EXTENDS TLC , Integers, Sequences, FiniteSets

FLAGS == {"f1", "f2"}
(* --algorithm syntax

variables
    \* x \in 1..2
    \* ,y \in 1..3
    \* alphas = {"a", "b"}
    \* ,nums = (1..3)
    \* flags = [f \in FLAGS]
    \* function: https://old.learntla.com/tla/functions/
    \* flags = [f \in FLAGS |-> FALSE],

    \* \* like set of Map<String, String | Boolean>
    \* HardcodedItemSet = {
    \*     [item |-> "a", size |-> 1, value |-> 1],
    \*     [item |-> "b", size |-> 2, value |-> 3],
    \*     [item |-> "c", size |-> 3, value |-> 1]
    \* },
    \* \* like Map<Item, Map<Size | Value, Integer>>>
    \* HardcodedItemSet = [
    \*     "a" |-> [size |-> 1, value |-> 1],
    \*     "b" |-> [size |-> 2, value |-> 3],
    \*     "c" |-> [size |-> 3, value |-> 1]
    \* ],
    Items = {"a", "b", "c"}
    , ItemParams = [size: 2..3, value: 0..1]
    \* , ItemSets = [a: ItemParams, b: ItemParams]
    , ItemSets = [Items -> ItemParams] \* this is equivalent to the above
    ;

define
    Filter(S, P(_)) == { x \in S : P(x) }
    MAX(S) == CHOOSE x \in S : \A y \in S: x >= y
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

    \* https://old.learntla.com/tla/logic/
    print \A x \in {1, 2, 3}: x >= 1; \* all elements satisfy the condition
    \* print \A x \in <<1, 2, 3>>: x >= 1; \* Error. Not a set
    print \E x \in {1, 2, 3}: x = 2; \* at least one element satisfies the condition
    \* print \E x \in <<1, 2, 3>>: x = 2; \* Error. Not a set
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

    \* https://old.learntla.com/tla/logic/
    print CHOOSE x \in {1, 2, 3} : x > 1; \* 2. Choose one element
    \* print CHOOSE x \in (1, 2, 3) : x > 1; \* Error. Not a set
    print MAX(1..100); \* Define MAX function

end macro;

\* function: https://old.learntla.com/tla/functions/
\* > The word ‘function’ can cause a lot of misunderstanding.
\* > They are not similar to functions in other languages- that’s operators.
\* > Instead, functions are closer in nature to hashes or dictionaries, except that you can choose to programmatically determine the value from the key. 
macro function() begin
    with f \in FLAGS do
        flags[f] := TRUE;
    end with;
    print flags; \* Prints [f1 |-> TRUE, f2 |-> FALSE] and [f1 |-> FALSE, f2 |-> TRUE]
end macro;

begin
    \* print {x, y}; \* {1}, {1, 2}, {1, 3}, {2}, {2, 1} ...

    \* print alphas; \* {"a", "b"}
    \* print nums; \* {1, 2, 3}

    \* set_operations();
    \* tuples();
    \* function();
    \* with s \in HardcodedItemSet do
    \*     print s.item;
    \* end with;

    print ItemSets;
    \* with s \in ItemSets do
    \*     print s.a;
    \*     print s.b;
    \* end with;


end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "4bd15a05" /\ chksum(tla) = "36be6970")
VARIABLES pc, Items, ItemParams, ItemSets

(* define statement *)
Filter(S, P(_)) == { x \in S : P(x) }
MAX(S) == CHOOSE x \in S : \A y \in S: x >= y


vars == << pc, Items, ItemParams, ItemSets >>

Init == (* Global variables *)
        /\ Items = {"a", "b", "c"}
        /\ ItemParams = [size: 2..3, value: 0..1]
        /\ ItemSets = [Items -> ItemParams]
        /\ pc = "Lbl_1"

Lbl_1 == /\ pc = "Lbl_1"
         /\ PrintT(ItemSets)
         /\ pc' = "Done"
         /\ UNCHANGED << Items, ItemParams, ItemSets >>

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == Lbl_1
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
