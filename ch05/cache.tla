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
    \* UseResources:
    \*     while TRUE do
    \*         await resource_left >= resources_needed;
    \*         resource_left := resource_left - resources_needed;
    \*     end while;
    WaitForResources:
        while TRUE do
            await resource_left >= resources_needed;
            UseResources: 
                while resources_needed > 0 do
                    resource_left := resource_left - 1;
                    resources_needed := resources_needed -1;
                end while;
                with x \in 1..MaxConsumerReq do
                    resources_needed := x;
                end with;
        end while;
end process;

end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "547569c6" /\ chksum(tla) = "d450430d")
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
                                        [] self \in Actors -> "WaitForResources"]

Tick == /\ pc["time"] = "Tick"
        /\ resource_left' = ResourceCap
        /\ pc' = [pc EXCEPT !["time"] = "Tick"]
        /\ UNCHANGED resources_needed

time == Tick

WaitForResources(self) == /\ pc[self] = "WaitForResources"
                          /\ resource_left >= resources_needed[self]
                          /\ pc' = [pc EXCEPT ![self] = "UseResources"]
                          /\ UNCHANGED << resource_left, resources_needed >>

UseResources(self) == /\ pc[self] = "UseResources"
                      /\ IF resources_needed[self] > 0
                            THEN /\ resource_left' = resource_left - 1
                                 /\ resources_needed' = [resources_needed EXCEPT ![self] = resources_needed[self] -1]
                                 /\ pc' = [pc EXCEPT ![self] = "UseResources"]
                            ELSE /\ \E x \in 1..MaxConsumerReq:
                                      resources_needed' = [resources_needed EXCEPT ![self] = x]
                                 /\ pc' = [pc EXCEPT ![self] = "WaitForResources"]
                                 /\ UNCHANGED resource_left

actor(self) == WaitForResources(self) \/ UseResources(self)

Next == time
           \/ (\E self \in Actors: actor(self))

Spec == Init /\ [][Next]_vars

\* END TRANSLATION 
====
