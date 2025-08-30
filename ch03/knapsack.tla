---- MODULE knapsack ----
EXTENDS TLC, Integers, Sequences
PT == INSTANCE PT

Capacity == 7

Items == {"a", "b", "c"}

\* HardcodedItemSet == {
\*     [item |-> "a", size |-> 1, value |-> 1],
\*     [item |-> "b", size |-> 2, value |-> 3],
\*     [item |-> "c", size |-> 3, value |-> 1],
\* }
HardcodedItemSet == [
    a |-> [size |-> 1, value |-> 1],
    b |-> [size |-> 2, value |-> 3],
    c |-> [size |-> 3, value |-> 1]
]

\* set of records like [size |-> 2, value |-> 0], [size |-> 2, value |-> 1], ..., [size |-> 4, value |-> 5]
ItemParams == [size: 2..4, value: 0..5]
\* set of records [a |-> [2, 0], b |-> [2, 0]], [a |-> [2, 0], b |-> [2, 1]], ..., [a |-> [4, 5], b |-> [4, 5]]
\* ItemSets == [a: ItemParams, b: ItemParams, c: ItemParams]
ItemSets == [Items -> ItemParams] \* this is equivalent to the above

KnapsackSize(sack, itemset) ==
    LET size_for(item) == itemset[item].size * sack[item]
    \* Giving item and acc from ReduceSet, then summing up the sizes
    IN PT!ReduceSet(LAMBDA item, acc: size_for(item) + acc, Items, 0)


ValidKnapsacks(itemset) ==
    { sack \in [Items -> 0..4]: KnapsackSize(sack, itemset) <= Capacity }

KnapsackValue(sack, itemset) ==
    LET value_for(item) == itemset[item].value * sack[item]
    IN PT!ReduceSet(LAMBDA item, acc: value_for(item) + acc, Items, 0)

BestKnapsack(itemset) ==
    LET all == ValidKnapsacks(itemset)
    \* the code is like MAX(S) == CHOOSE x \in S : \A y \in S: x >= y
    \* code starting with \A returns TRUE or FALSE so it can be used as a condition for selecting the best
    IN CHOOSE best \in all:
        \A worse \in all \ {best}:
            KnapsackValue(best, itemset) > KnapsackValue(worse, itemset)

\* a: 1 x 1, b: 3 x 2, c: 0 x 3
ASSUME PrintT(
    KnapsackSize( [a |-> 1, b |-> 3, c |-> 0], HardcodedItemSet) 
)

\* ASSUME PrintT(
\*     ValidKnapsacks(HardcodedItemSet)
\* )

\* a: 1 x 1, b: 3 x 3, c: 0 x 1
ASSUME PrintT(
    KnapsackValue( [a |-> 1, b |-> 3, c |-> 0], HardcodedItemSet) 
)

ASSUME PrintT(
    BestKnapsack(HardcodedItemSet)
)
====