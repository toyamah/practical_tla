---- MODULE cache ----
EXTENDS TLC, Integers

CONSTANT ResourceCap, MaxConsumerReq

ASSUME ResourceCap > 0
ASSUME MaxConsumerReq \in 1..ResourceCap

(* --algorithm cache

variables resource_left = ResourceCap;

define
    ResourceInvariant == resource_left >= 0
end define;

process actor = "actor"
variables
    resources_needed \in 1..MaxConsumerReq
begin
    UseResources:
        while TRUE do
            await resource_left >= resources_needed;
            resource_left := resource_left - resources_needed;
        end while;
end process;

end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "b3355840" /\ chksum(tla) = "5f8dae3e")
VARIABLE resource_left

(* define statement *)
ResourceInvariant == resource_left >= 0

VARIABLE resources_needed

vars == << resource_left, resources_needed >>

ProcSet == {"actor"}

Init == (* Global variables *)
        /\ resource_left = ResourceCap
        (* Process actor *)
        /\ resources_needed \in 1..MaxConsumerReq

actor == /\ resource_left >= resources_needed
         /\ resource_left' = resource_left - resources_needed
         /\ UNCHANGED resources_needed

Next == actor

Spec == Init /\ [][Next]_vars

\* END TRANSLATION 
====
