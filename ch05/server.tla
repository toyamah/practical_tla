---- MODULE server ----
EXTENDS TLC, Integers, Sequences
CONSTANTS MaxQueueSize

(*--algorithm server
variables
    queue = <<>>;

define
    BoundedQueue == Len(queue) <= MaxQueueSize
end define;

begin
    print Len(queue);
end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "99b287b9" /\ chksum(tla) = "d37d91f7")
VARIABLES pc, queue

(* define statement *)
BoundedQueue == Len(queue) <= MaxQueueSize


vars == << pc, queue >>

Init == (* Global variables *)
        /\ queue = <<>>
        /\ pc = "Lbl_1"

Lbl_1 == /\ pc = "Lbl_1"
         /\ PrintT(Len(queue))
         /\ pc' = "Done"
         /\ queue' = queue

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == Lbl_1
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
