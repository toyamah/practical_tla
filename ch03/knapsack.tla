---- MODULE knapsack ----
EXTENDS TLC, Integers, Sequences
PT == INSTANCE PT

CAPACITY == 7

Items == {"a", "b", "c"}

\* HardcodedItemSet == {
\*     [item |-> "a", size |-> 1, value |-> 1],
\*     [item |-> "b", size |-> 2, value |-> 3],
\*     [item |-> "c", size |-> 3, value |-> 1],
\* }
HardcodedItemSet == [
    "a" |-> [size |-> 1, value |-> 1],
    "b" |-> [size |-> 2, value |-> 3],
    "c" |-> [size |-> 3, value |-> 1]
]

\* set of records like [size |-> 2, value |-> 0], [size |-> 2, value |-> 1], ..., [size |-> 4, value |-> 5]
ItemParams == [size: 2..4, value: 0..5]
\* set of records [a |-> [2, 0], b |-> [2, 0]], [a |-> [2, 0], b |-> [2, 1]], ..., [a |-> [4, 5], b |-> [4, 5]]
\* ItemSets == [a: ItemParams, b: ItemParams, c: ItemParams]
ItemSets == [Items -> ItemParams] \* this is equivalent to the above


====