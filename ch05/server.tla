---- MODULE server ----
EXTENDS TLC, Integers, Sequences
CONSTANTS MaxQueueSize

(*--algorithm server
variables
    queue = <<>>;

define
    BoundedQueue == Len(queue) <= MaxQueueSize
end define;

macro add_to_queue(value) begin
    await Len(queue) < MaxQueueSize;
    queue := Append(queue, value);
end macro;

process writer = "writer"
begin Write:
    while TRUE do
        add_to_queue("msg");
    end while;
end process;

process reader = "reader"
variable current_message = "none";
begin Read:
    while TRUE do
        await Len(queue) > 0;
        current_message := Head(queue);
        queue := Tail(queue);
    end while;
end process;

end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "5ed30c9c" /\ chksum(tla) = "15dee3e8")
VARIABLE queue

(* define statement *)
BoundedQueue == Len(queue) <= MaxQueueSize

VARIABLE current_message

vars == << queue, current_message >>

ProcSet == {"writer"} \cup {"reader"}

Init == (* Global variables *)
        /\ queue = <<>>
        (* Process reader *)
        /\ current_message = "none"

writer == /\ Len(queue) < MaxQueueSize
          /\ queue' = Append(queue, "msg")
          /\ UNCHANGED current_message

reader == /\ Len(queue) > 0
          /\ current_message' = Head(queue)
          /\ queue' = Tail(queue)

Next == writer \/ reader

Spec == Init /\ [][Next]_vars

\* END TRANSLATION 
====
