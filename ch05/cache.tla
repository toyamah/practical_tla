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

process time = "time"
begin
    Tick:
        resource_left := ResourceCap;
        goto Tick;
end process;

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
\* BEGIN TRANSLATION (chksum(pcal) = "6e16e193" /\ chksum(tla) = "1a496b8a")
VARIABLES pc, resource_left

(* define statement *)
ResourceInvariant == resource_left >= 0

VARIABLE resources_needed

vars == << pc, resource_left, resources_needed >>

ProcSet == {"time"} \cup {"actor"}

Init == (* Global variables *)
        /\ resource_left = ResourceCap
        (* Process actor *)
        /\ resources_needed \in 1..MaxConsumerReq
        /\ pc = [self \in ProcSet |-> CASE self = "time" -> "Tick"
                                        [] self = "actor" -> "UseResources"]

Tick == /\ pc["time"] = "Tick"
        /\ resource_left' = ResourceCap
        /\ pc' = [pc EXCEPT !["time"] = "Tick"]
        /\ UNCHANGED resources_needed

time == Tick

UseResources == /\ pc["actor"] = "UseResources"
                /\ resource_left >= resources_needed
                /\ resource_left' = resource_left - resources_needed
                /\ pc' = [pc EXCEPT !["actor"] = "UseResources"]
                /\ UNCHANGED resources_needed

actor == UseResources

Next == time \/ actor

Spec == Init /\ [][Next]_vars

\* END TRANSLATION 
====
