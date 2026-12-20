---- MODULE Contract ----
\* sync: 109beee987aa72a4720bd24b019b5ff7fb2fc535
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@109beee
\* anchor accepted: verification/model.k:5@109beee
\* anchor post: verification/model.k:5@109beee
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {10,12,16,18,22,24}
Observed == {10,12,16,18,22,24}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@109beee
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
