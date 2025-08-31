---- MODULE server ----
EXTENDS TLC, Integers, Sequences
CONSTANTS MaxQueueSize

(*--algorithm server
variables
    queue = <<>>;

define
    BoundedQueue == Len(queue) <= MaxQueueSize
end define;

process writer = "writer"
begin Write:
    while TRUE do
        await Len(queue) < MaxQueueSize;
        queue := Append(queue, 1);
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
\* BEGIN TRANSLATION (chksum(pcal) = "75f87ffb" /\ chksum(tla) = "dd649344")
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
          /\ queue' = Append(queue, 1)
          /\ UNCHANGED current_message

reader == /\ Len(queue) > 0
          /\ current_message' = Head(queue)
          /\ queue' = Tail(queue)

Next == writer \/ reader

Spec == Init /\ [][Next]_vars

\* END TRANSLATION 
====
