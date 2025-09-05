---- MODULE cache ----
EXTENDS TLC, Integers

CONSTANT
    ResourceCap,
    MaxConsumerReq,
    Actors

ASSUME ResourceCap > 0
ASSUME MaxConsumerReq \in 1..ResourceCap
ASSUME Actors /= {}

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

process actor \in Actors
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
\* BEGIN TRANSLATION (chksum(pcal) = "3f011064" /\ chksum(tla) = "bffae8ae")
VARIABLES pc, resource_left

(* define statement *)
ResourceInvariant == resource_left >= 0

VARIABLE resources_needed

vars == << pc, resource_left, resources_needed >>

ProcSet == {"time"} \cup (Actors)

Init == (* Global variables *)
        /\ resource_left = ResourceCap
        (* Process actor *)
        /\ resources_needed \in [Actors -> 1..MaxConsumerReq]
        /\ pc = [self \in ProcSet |-> CASE self = "time" -> "Tick"
                                        [] self \in Actors -> "UseResources"]

Tick == /\ pc["time"] = "Tick"
        /\ resource_left' = ResourceCap
        /\ pc' = [pc EXCEPT !["time"] = "Tick"]
        /\ UNCHANGED resources_needed

time == Tick

UseResources(self) == /\ pc[self] = "UseResources"
                      /\ resource_left >= resources_needed[self]
                      /\ resource_left' = resource_left - resources_needed[self]
                      /\ pc' = [pc EXCEPT ![self] = "UseResources"]
                      /\ UNCHANGED resources_needed

actor(self) == UseResources(self)

Next == time
           \/ (\E self \in Actors: actor(self))

Spec == Init /\ [][Next]_vars

\* END TRANSLATION 
====
