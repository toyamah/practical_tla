---- MODULE server ----
EXTENDS TLC, Integers, Sequences
CONSTANTS MaxQueueSize

(*--algorithm server
variables
    queue = <<>>;

define
    BoundedQueue == Len(queue) <= MaxQueueSize
end define;

\* macro add_to_queue(value) begin
\*     await Len(queue) < MaxQueueSize;
\*     queue := Append(queue, value);
\* end macro;

\* https://old.learntla.com/concurrency/procedures-and-macros/
procedure add_to_queue(value="") begin
    Add:
        await Len(queue) < MaxQueueSize;
        queue := Append(queue, value);
        return;
end procedure;

process writer = "writer"
begin Write:
    while TRUE do
        \* add_to_queue("msg");
        call add_to_queue("msg");
    end while;
end process;

\* process reader = "reader"
process reader \in {"r1", "r2"} \* two reader processes
variable current_message = "none";
begin Read:
    while TRUE do
        await Len(queue) > 0;
        current_message := Head(queue);
        queue := Tail(queue);
        either
            skip;
        or
            NotifyFailure:
                current_message := "none";
                \* add_to_queue(self);
                call add_to_queue(self);
        end either;
    end while;
end process;

end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "dbf7f7e4" /\ chksum(tla) = "51600276")
VARIABLES pc, queue, stack

(* define statement *)
BoundedQueue == Len(queue) <= MaxQueueSize

VARIABLES value, current_message

vars == << pc, queue, stack, value, current_message >>

ProcSet == {"writer"} \cup ({"r1", "r2"})

Init == (* Global variables *)
        /\ queue = <<>>
        (* Procedure add_to_queue *)
        /\ value = [ self \in ProcSet |-> ""]
        (* Process reader *)
        /\ current_message = [self \in {"r1", "r2"} |-> "none"]
        /\ stack = [self \in ProcSet |-> << >>]
        /\ pc = [self \in ProcSet |-> CASE self = "writer" -> "Write"
                                        [] self \in {"r1", "r2"} -> "Read"]

Add(self) == /\ pc[self] = "Add"
             /\ Len(queue) < MaxQueueSize
             /\ queue' = Append(queue, value[self])
             /\ pc' = [pc EXCEPT ![self] = Head(stack[self]).pc]
             /\ value' = [value EXCEPT ![self] = Head(stack[self]).value]
             /\ stack' = [stack EXCEPT ![self] = Tail(stack[self])]
             /\ UNCHANGED current_message

add_to_queue(self) == Add(self)

Write == /\ pc["writer"] = "Write"
         /\ /\ stack' = [stack EXCEPT !["writer"] = << [ procedure |->  "add_to_queue",
                                                         pc        |->  "Write",
                                                         value     |->  value["writer"] ] >>
                                                     \o stack["writer"]]
            /\ value' = [value EXCEPT !["writer"] = "msg"]
         /\ pc' = [pc EXCEPT !["writer"] = "Add"]
         /\ UNCHANGED << queue, current_message >>

writer == Write

Read(self) == /\ pc[self] = "Read"
              /\ Len(queue) > 0
              /\ current_message' = [current_message EXCEPT ![self] = Head(queue)]
              /\ queue' = Tail(queue)
              /\ \/ /\ TRUE
                    /\ pc' = [pc EXCEPT ![self] = "Read"]
                 \/ /\ pc' = [pc EXCEPT ![self] = "NotifyFailure"]
              /\ UNCHANGED << stack, value >>

NotifyFailure(self) == /\ pc[self] = "NotifyFailure"
                       /\ current_message' = [current_message EXCEPT ![self] = "none"]
                       /\ /\ stack' = [stack EXCEPT ![self] = << [ procedure |->  "add_to_queue",
                                                                   pc        |->  "Read",
                                                                   value     |->  value[self] ] >>
                                                               \o stack[self]]
                          /\ value' = [value EXCEPT ![self] = self]
                       /\ pc' = [pc EXCEPT ![self] = "Add"]
                       /\ queue' = queue

reader(self) == Read(self) \/ NotifyFailure(self)

Next == writer
           \/ (\E self \in ProcSet: add_to_queue(self))
           \/ (\E self \in {"r1", "r2"}: reader(self))

Spec == Init /\ [][Next]_vars

\* END TRANSLATION 
====
