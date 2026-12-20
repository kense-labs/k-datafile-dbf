---- MODULE Contract ----
\* sync: df0968b1c12ea6989f1473743c68074568a35cc7
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@df0968b
\* anchor accepted: verification/model.k:5@df0968b
\* anchor post: verification/model.k:5@df0968b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,5,6}
Observed == {1,2,3,4,5,6}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@df0968b
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
