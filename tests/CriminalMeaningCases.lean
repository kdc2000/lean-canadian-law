import CaLaw.Semantics.Adapters

/-! Boundary witnesses for each Criminal Code correspondence. -/

-- calaw-cc-715-44-altmeas-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_44_ALTMEAS.evaluate { hasAdult := true, hasAllegedOffence := true, hasJudicialProcess := false } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_44_ALTMEAS.evaluate { hasAdult := false, hasAllegedOffence := false, hasJudicialProcess := false } == false

-- calaw-cc-715-44-rj-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_44_RJ.evaluate { hasOffenceHarm := true, hasRepairIndividualOrRelationship := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_44_RJ.evaluate { hasOffenceHarm := false, hasRepairIndividualOrRelationship := false } == false

-- calaw-cc-715-44-rjp-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_44_RJP.evaluate { hasEligibleParticipant := true, hasDirect := false, hasIndirect := true, hasSeeksRepair := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_44_RJP.evaluate { hasEligibleParticipant := false, hasDirect := false, hasIndirect := false, hasSeeksRepair := false } == false

-- calaw-cc-715-45-1-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_45_1.evaluate { hasRespectForLaw := true, hasJustPeacefulSafeSociety := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_45_1.evaluate { hasRespectForLaw := false, hasJustPeacefulSafeSociety := false } == false

-- calaw-cc-715-46-1-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_46_1.evaluate { hasResourcePriority := true, hasPublicSafetyRisk := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_46_1.evaluate { hasResourcePriority := false, hasPublicSafetyRisk := false } == false

-- calaw-cc-715-47-1-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_47_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_47_1.evaluate { p1 := false } == false

-- calaw-cc-715-47-2-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_47_2.evaluate { hasPoliceOmission := true, hasInvalidityClaimOnly := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_47_2.evaluate { hasPoliceOmission := false, hasInvalidityClaimOnly := false } == false

-- calaw-cc-715-48-1-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_48_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_48_1.evaluate { p1 := false } == false

-- calaw-cc-715-48-2-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_48_2.evaluate { hasProsecutorOmission := true, hasInvalidityClaimOnly := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_48_2.evaluate { hasProsecutorOmission := false, hasInvalidityClaimOnly := false } == false

-- calaw-cc-715-49-1-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_49_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true, p6 := true, p7 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_49_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false, p6 := false, p7 := false } == false

-- calaw-cc-715-5-1-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_5_1.evaluate { hasDeniesInvolvement := false, hasWantsCourt := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_5_1.evaluate { hasDeniesInvolvement := false, hasWantsCourt := false } == false

-- calaw-cc-715-51-1-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_51_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_51_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715-52-1-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_1.evaluate { hasMeasuresUsed := true, hasProposedProceedings := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_1.evaluate { hasMeasuresUsed := false, hasProposedProceedings := false } == false

-- calaw-cc-715-52-2-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715-52-3-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_3.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_3.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-715-52-4-gate
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_4.evaluate { hasInformationLaid := true, hasIndependentBar := false } == true
#guard CaLaw.Semantics.AlternativeMeasuresAMeaning.CC_715_52_4.evaluate { hasInformationLaid := false, hasIndependentBar := false } == false

-- calaw-cc-715.44-altmeas-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_44_ALTMEAS.evaluate { hasAdult := true, hasAllegedOffence := true, hasJudicialProcess := false } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_44_ALTMEAS.evaluate { hasAdult := false, hasAllegedOffence := false, hasJudicialProcess := false } == false

-- calaw-cc-715.44-rj-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_44_RJ.evaluate { hasOffenceHarm := true, hasRepairIndividualOrRelationship := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_44_RJ.evaluate { hasOffenceHarm := false, hasRepairIndividualOrRelationship := false } == false

-- calaw-cc-715.44-rjp-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_44_RJP.evaluate { hasEligibleParticipant := true, hasDirect := false, hasIndirect := true, hasSeeksRepair := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_44_RJP.evaluate { hasEligibleParticipant := false, hasDirect := false, hasIndirect := false, hasSeeksRepair := false } == false

-- calaw-cc-715.53-1-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_53_1.evaluate { hasRestorativeProcess := true, hasAdditionalPrinciples := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_53_1.evaluate { hasRestorativeProcess := false, hasAdditionalPrinciples := false } == false

-- calaw-cc-715.54-1-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_54_1.evaluate { hasCriminalJusticeStage := true, hasRestorativeProcess := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_54_1.evaluate { hasCriminalJusticeStage := false, hasRestorativeProcess := false } == false

-- calaw-cc-715.54-2-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_54_2.evaluate { hasMediation := false, hasDialogue := true, hasRestorativePurpose := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_54_2.evaluate { hasMediation := false, hasDialogue := false, hasRestorativePurpose := false } == false

-- calaw-cc-715.54-3-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_54_3.evaluate { hasRestorativeProcess := true, hasAsAlternativeMeasure := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_54_3.evaluate { hasRestorativeProcess := false, hasAsAlternativeMeasure := false } == false

-- calaw-cc-715.55-1-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715.55-2-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_2.evaluate { hasConference := true, hasFacilitationObjective := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_2.evaluate { hasConference := false, hasFacilitationObjective := false } == false

-- calaw-cc-715.55-3-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_3.evaluate { p1 := false } == false

-- calaw-cc-715.55-4-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_55_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715.56-1-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_56_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_56_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715.57-1-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_57_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_57_1.evaluate { p1 := false } == false

-- calaw-cc-715.58-1-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_58_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_58_1.evaluate { p1 := false } == false

-- calaw-cc-715.58-2-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_58_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_58_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715.58-3-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_58_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_58_3.evaluate { p1 := false } == false

-- calaw-cc-715.59-1-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_59_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_59_1.evaluate { p1 := false } == false

-- calaw-cc-715.59-2-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_59_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_59_2.evaluate { p1 := false } == false

-- calaw-cc-715.6-1-a-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715.6-1-b-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715.6-1-c-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_C.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_C.evaluate { p1 := false } == false

-- calaw-cc-715.6-1-d-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_D.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_1_D.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-715.6-2-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-715.6-3-p-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_3_P.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_3_P.evaluate { p1 := false } == false

-- calaw-cc-715.6-3-x-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_3_X.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_3_X.evaluate { p1 := false } == false

-- calaw-cc-715.6-4-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_4.evaluate { hasEligibleForRecord := true, hasInformationFromRecord := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_4.evaluate { hasEligibleForRecord := false, hasInformationFromRecord := false } == false

-- calaw-cc-715.6-5-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_5.evaluate { p1 := false } == false

-- calaw-cc-715.6-6-gate
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AlternativeMeasuresBMeaning.CC_715_6_6.evaluate { p1 := false } == false

-- calaw-cc-445-1-a-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_1_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_1_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-445-1-b-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_1_b.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_1_b.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-445-2-a-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_2_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_2_a.evaluate { p1 := false } == false

-- calaw-cc-445-2-b-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_2_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_2_b.evaluate { p1 := false } == false

-- calaw-cc-445.01-1-law-enforcement-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_1_LAW_ENFORCEMENT.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_1_LAW_ENFORCEMENT.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-445.01-1-military-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_1_MILITARY.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_1_MILITARY.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-445.01-1-service-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_1_SERVICE.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_1_SERVICE.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-445.01-2-a-maximum-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_2_a_MAXIMUM.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_2_a_MAXIMUM.evaluate { p1 := false } == false

-- calaw-cc-445.01-2-a-minimum-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_2_a_MINIMUM.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_2_a_MINIMUM.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-445.01-2-b-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_2_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_2_b.evaluate { p1 := false } == false

-- calaw-cc-445.01-3-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-445.01-4-law-enforcement-animal-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_LAW_ENFORCEMENT_ANIMAL.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_LAW_ENFORCEMENT_ANIMAL.evaluate { p1 := false } == false

-- calaw-cc-445.01-4-law-enforcement-officer-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_LAW_ENFORCEMENT_OFFICER.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_LAW_ENFORCEMENT_OFFICER.evaluate { p1 := false } == false

-- calaw-cc-445.01-4-military-animal-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_MILITARY_ANIMAL.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_MILITARY_ANIMAL.evaluate { p1 := false } == false

-- calaw-cc-445.01-4-service-animal-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_SERVICE_ANIMAL.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_01_4_SERVICE_ANIMAL.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-445.1-1-a-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_a.evaluate { p1 := false } == false

-- calaw-cc-445.1-1-b-i-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_b_i.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_b_i.evaluate { p1 := false } == false

-- calaw-cc-445.1-1-b-ii-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_b_ii.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_b_ii.evaluate { p1 := false } == false

-- calaw-cc-445.1-1-c-direct-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_c_DIRECT.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_c_DIRECT.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-445.1-1-c-permission-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_c_PERMISSION.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_c_PERMISSION.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-445.1-1-d-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_d.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_d.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-445.1-1-e-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_e.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_1_e.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-445.1-2-a-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_2_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_2_a.evaluate { p1 := false } == false

-- calaw-cc-445.1-2-b-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_2_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_2_b.evaluate { p1 := false } == false

-- calaw-cc-445.1-3-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_3.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_3.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-445.1-4-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_4.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_1_4.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-445.2-1-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_1.evaluate { p1 := false } == false

-- calaw-cc-445.2-2-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2.evaluate { p1 := false } == false

-- calaw-cc-445.2-2-a-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-445.2-2-b-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_b.evaluate { p1 := false } == false

-- calaw-cc-445.2-2-c-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_c.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_c.evaluate { p1 := false } == false

-- calaw-cc-445.2-2.1-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_dot_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_dot_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-445.2-2.2-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_dot_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_2_dot_2.evaluate { p1 := false } == false

-- calaw-cc-445.2-3-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-445.2-3-a-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-445.2-3-b-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-445.2-3-c-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_c.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_c.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-445.2-3.1-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_dot_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_3_dot_1.evaluate { p1 := false } == false

-- calaw-cc-445.2-4-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_4.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_4.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-445.2-5-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_445_dot_2_5.evaluate { p1 := false } == false

-- calaw-cc-446-1-a-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-446-1-b-abandonment-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_1_b_ABANDONMENT.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_1_b_ABANDONMENT.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-446-1-b-care-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_1_b_CARE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_1_b_CARE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-446-2-a-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_2_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_2_a.evaluate { p1 := false } == false

-- calaw-cc-446-2-b-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_2_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_2_b.evaluate { p1 := false } == false

-- calaw-cc-446-3-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_3.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_446_3.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-447-1-acting-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_1_ACTING.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_1_ACTING.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-447-1-allowing-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_1_ALLOWING.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_1_ALLOWING.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-447-2-a-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_2_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_2_a.evaluate { p1 := false } == false

-- calaw-cc-447-2-b-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_2_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_2_b.evaluate { p1 := false } == false

-- calaw-cc-447.1-1-a-order-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_1_a_ORDER.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_1_a_ORDER.evaluate { p1 := false } == false

-- calaw-cc-447.1-1-a-minimum-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_1_a_MINIMUM.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_1_a_MINIMUM.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-447.1-1-b-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_1_b.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_1_b.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-447.1-2-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-447.1-3-gate
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAnimalOffencesOrdersMeaning.CC_447_dot_1_3.evaluate { p1 := false } == false

-- calaw-cc-696.7-applicant-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_7_APPLICANT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_7_APPLICANT.evaluate { p1 := false } == false

-- calaw-cc-696.7-commission-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_7_COMMISSION.evaluate { hasPartXXI_2 := true, hasEstablishedUnder696_71 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_7_COMMISSION.evaluate { hasPartXXI_2 := false, hasEstablishedUnder696_71 := false } == false

-- calaw-cc-696.7-minister-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_7_MINISTER.evaluate { hasPartXXI_2 := true, hasJusticeMinister := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_7_MINISTER.evaluate { hasPartXXI_2 := false, hasJusticeMinister := false } == false

-- calaw-cc-696.71-1-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_1.evaluate { hasStatutoryCommission := true, hasReviewOfMiscarriages := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_1.evaluate { hasStatutoryCommission := false, hasReviewOfMiscarriages := false } == false

-- calaw-cc-696.71-2-composition-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_2_COMPOSITION.evaluate { hasChiefPresent := true, hasAtLeastFourOthers := true, hasAtMostEightOthers := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_2_COMPOSITION.evaluate { hasChiefPresent := false, hasAtLeastFourOthers := false, hasAtMostEightOthers := false } == false

-- calaw-cc-696.71-2-appointment-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_2_APPOINTMENT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_2_APPOINTMENT.evaluate { p1 := false } == false

-- calaw-cc-696.71-3-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_3.evaluate { hasCanadianLocation := true, hasDesignatedByCabinet := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_71_3.evaluate { hasCanadianLocation := false, hasDesignatedByCabinet := false } == false

-- calaw-cc-696.72-a-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_72_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_72_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-696.72-b-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_72_b.evaluate { hasRecommendation := true, hasSystemicIssue := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_72_b.evaluate { hasRecommendation := false, hasSystemicIssue := false } == false

-- calaw-cc-696.73-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_73.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_73.evaluate { p1 := false } == false

-- calaw-cc-696.74-chief-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_74_CHIEF.evaluate { hasChiefCommissioner := true, hasFullTime := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_74_CHIEF.evaluate { hasChiefCommissioner := false, hasFullTime := false } == false

-- calaw-cc-696.74-other-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_74_OTHER.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_74_OTHER.evaluate { p1 := false } == false

-- calaw-cc-696.75-1-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_75_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_75_1.evaluate { p1 := false } == false

-- calaw-cc-696.75-2-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_75_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_75_2.evaluate { p1 := false } == false

-- calaw-cc-696.75-3-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_75_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_75_3.evaluate { p1 := false } == false

-- calaw-cc-696.76-1-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_76_1.evaluate { hasChiefCommissioner := true, hasExecutiveManagement := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_76_1.evaluate { hasChiefCommissioner := false, hasExecutiveManagement := false } == false

-- calaw-cc-696.76-2-acting-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_76_2_ACTING.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_76_2_ACTING.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-696.76-2-limit-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_76_2_LIMIT.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_76_2_LIMIT.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-696.77-1-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_77_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_77_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-696.77-2-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_77_2.evaluate { hasCommissioner := true, hasRepeatAppointment := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_77_2.evaluate { hasCommissioner := false, hasRepeatAppointment := false } == false

-- calaw-cc-696.77-3-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_77_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_77_3.evaluate { p1 := false } == false

-- calaw-cc-696.78-1-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_1.evaluate { hasCommissioner := true, hasCompensationFixedByCabinet := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_1.evaluate { hasCommissioner := false, hasCompensationFixedByCabinet := false } == false

-- calaw-cc-696.78-2-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_2.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_2.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-696.78-3-compensation-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_3_COMPENSATION.evaluate { hasCommissioner := true, hasGovernmentEmployeeCompensation := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_3_COMPENSATION.evaluate { hasCommissioner := false, hasGovernmentEmployeeCompensation := false } == false

-- calaw-cc-696.78-3-aeronautics-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_3_AERONAUTICS.evaluate { hasCommissioner := true, hasAeronauticsPurpose := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_78_3_AERONAUTICS.evaluate { hasCommissioner := false, hasAeronauticsPurpose := false } == false

-- calaw-cc-696.79-1-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_79_1.evaluate { hasChiefCommissioner := true, hasCommissionMeeting := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_79_1.evaluate { hasChiefCommissioner := false, hasCommissionMeeting := false } == false

-- calaw-cc-696.79-2-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_79_2.evaluate { hasPresentAtLeastHalf := true, hasHoldingOffice := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_79_2.evaluate { hasPresentAtLeastHalf := false, hasHoldingOffice := false } == false

-- calaw-cc-696.79-3-gate
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_79_3.evaluate { hasMeeting := true, hasMajorityOfPresent := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionEstablishmentMeaning.CC_696_79_3.evaluate { hasMeeting := false, hasMajorityOfPresent := false } == false

-- calaw-cc-686-1-a-i-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_a_i.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_a_i.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-686-1-a-ii-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_a_ii.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_a_ii.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-686-1-a-iii-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_a_iii.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_a_iii.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-686-1-b-i-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_i.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_i.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-686-1-b-ii-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_ii.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_ii.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-686-1-b-iii-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_iii.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_iii.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-686-1-b-iv-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_iv.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_b_iv.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-686-1-c-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-686-1-d-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_d.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_1_d.evaluate { p1 := false } == false

-- calaw-cc-686-2-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_2.evaluate { p1 := false } == false

-- calaw-cc-686-3-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_3.evaluate { p1 := false } == false

-- calaw-cc-686-4-a-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_4_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_4_a.evaluate { p1 := false } == false

-- calaw-cc-686-4-b-i-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_4_b_i.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_4_b_i.evaluate { p1 := false } == false

-- calaw-cc-686-4-b-ii-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_4_b_ii.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_4_b_ii.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-686-5-a-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-686-5-b-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_b.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_b.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-686-5-c-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_c.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_c.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-686-5-d-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_d.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_d.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-686-5.01-a-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-686-5.01-b-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_b.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_b.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-686-5.01-c-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_c.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_c.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-686-5.01-d-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_d.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_01_d.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-686-5.1-a-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-686-5.1-b-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_1_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_1_b.evaluate { p1 := false } == false

-- calaw-cc-686-5.1-c-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_1_c.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_1_c.evaluate { p1 := false } == false

-- calaw-cc-686-5.2-elect-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_2_ELECT.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_2_ELECT.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-686-5.2-deem-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_2_DEEM.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_2_DEEM.evaluate { p1 := false } == false

-- calaw-cc-686-5.2-apply-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_2_APPLY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_5_2_APPLY.evaluate { p1 := false } == false

-- calaw-cc-686-6-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_6.evaluate { p1 := false } == false

-- calaw-cc-686-7-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_7.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_7.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-686-8-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_8.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_686_8.evaluate { p1 := false } == false

-- calaw-cc-687-1-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-687-1-a-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-687-1-b-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_1_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_1_b.evaluate { p1 := false } == false

-- calaw-cc-687-2-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_687_2.evaluate { p1 := false } == false

-- calaw-cc-688-1-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-688-2-a-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_a.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_a.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-688-2-b-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_b.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_b.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-688-2-c-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_c.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_c.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-688-2-leave-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_LEAVE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_LEAVE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-688-2.1-a-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_1_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_1_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-688-2.1-b-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_1_b.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_2_1_b.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-688-3-a-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_3_a.evaluate { hasAppellant := true, hasWrittenCaseAndArgument := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_3_a.evaluate { hasAppellant := false, hasWrittenCaseAndArgument := false } == false

-- calaw-cc-688-3-b-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_3_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_3_b.evaluate { p1 := false } == false

-- calaw-cc-688-4-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_688_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-689-1-a-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_689_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_689_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-689-1-b-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_689_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_689_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-689-2-gate
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_689_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictablePowersMeaning.CC_689_2.evaluate { p1 := false } == false

-- calaw-cc-679-1-a-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-679-1-b-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-679-1-c-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_1_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_1_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-679-2-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_2.evaluate { p1 := false } == false

-- calaw-cc-679-3-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_3.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_3.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-679-4-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_4.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_4.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-679-5-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_5.evaluate { p1 := false } == false

-- calaw-cc-679-5.1-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_5_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_5_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-679-6-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_6.evaluate { p1 := false } == false

-- calaw-cc-679-7-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_7.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_7.evaluate { p1 := false } == false

-- calaw-cc-679-7.1-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_7_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_7_1.evaluate { p1 := false } == false

-- calaw-cc-679-7.1-judge-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_7_1_JUDGE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_7_1_JUDGE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-679-8-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_8.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_8.evaluate { p1 := false } == false

-- calaw-cc-679-10-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_10.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_679_10.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-680-1-a-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_1_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_1_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-680-1-b-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_1_b.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_1_b.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-680-2-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_2.evaluate { p1 := false } == false

-- calaw-cc-680-3-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_680_3.evaluate { p1 := false } == false

-- calaw-cc-682-1-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-682-2-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-682-2-d-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_2_d.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_2_d.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-682-2-dispense-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_2_DISPENSE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_2_DISPENSE.evaluate { p1 := false } == false

-- calaw-cc-682-4-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-682-5-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_682_5.evaluate { p1 := false } == false

-- calaw-cc-683-1-a-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-683-1-b-i-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_b_i.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_b_i.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-683-1-b-ii-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_b_ii.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_b_ii.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-683-1-c-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_c.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_c.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-683-1-d-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_d.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_d.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-683-1-e-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_e.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_e.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-683-1-f-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_f.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_f.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-683-1-g-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_g.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_1_g.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-683-2-examine-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_EXAMINE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_EXAMINE.evaluate { p1 := false } == false

-- calaw-cc-683-2-inquiry-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_INQUIRY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_INQUIRY.evaluate { p1 := false } == false

-- calaw-cc-683-2.1-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-683-2.2-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_2.evaluate { p1 := false } == false

-- calaw-cc-683-2.3-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_2_3.evaluate { p1 := false } == false

-- calaw-cc-683-3-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_3.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_3.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-683-3-costs-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_3_COSTS.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_3_COSTS.evaluate { p1 := false } == false

-- calaw-cc-683-4-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_4.evaluate { p1 := false } == false

-- calaw-cc-683-5-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_5.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_5.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-683-5.1-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_5_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_5_1.evaluate { p1 := false } == false

-- calaw-cc-683-6-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_6.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_6.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-683-7-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_7.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_683_7.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-684-1-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-684-2-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-684-3-a-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_3_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_3_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-684-3-b-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_3_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_684_3_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-685-1-refer-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_1_REFER.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_1_REFER.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-685-1-dismiss-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_1_DISMISS.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_1_DISMISS.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-685-2-refer-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_2_REFER.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_2_REFER.evaluate { p1 := false } == false

-- calaw-cc-685-2-dismiss-gate
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_2_DISMISS.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableProcedureMeaning.CC_685_2_DISMISS.evaluate { p1 := false } == false

-- calaw-cc-673-1a-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1A.evaluate { hasTrialJurisdiction := true, hasAppealCourtUnderSectionTwo := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1A.evaluate { hasTrialJurisdiction := false, hasAppealCourtUnderSectionTwo := false } == false

-- calaw-cc-673-1b-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1B.evaluate { hasInformation := false, hasCharge := true, hasSubjectToIndictableTrial := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1B.evaluate { hasInformation := false, hasCharge := false, hasSubjectToIndictableTrial := false } == false

-- calaw-cc-673-1c-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1C.evaluate { hasAppealRegistrar := false, hasAppealClerk := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1C.evaluate { hasAppealRegistrar := false, hasAppealClerk := false } == false

-- calaw-cc-673-1d-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1D.evaluate { hasListedDeclaration := false, hasListedOrder := false, hasListedDisposition := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1D.evaluate { hasListedDeclaration := false, hasListedOrder := false, hasListedDisposition := false } == false

-- calaw-cc-673-1e-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1E.evaluate { hasTriedAccused := true, hasConvictedAccused := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_673_1E.evaluate { hasTriedAccused := false, hasConvictedAccused := false } == false

-- calaw-cc-674-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_674.evaluate { hasIndictableAppeal := true, hasAuthorisedRoute := false } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_674.evaluate { hasIndictableAppeal := false, hasAuthorisedRoute := false } == false

-- calaw-cc-675-1a-i-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1A_I.evaluate { hasConviction := true, hasLawAlone := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1A_I.evaluate { hasConviction := false, hasLawAlone := false } == false

-- calaw-cc-675-1a-ii-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1A_II.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1A_II.evaluate { p1 := false } == false

-- calaw-cc-675-1a-iii-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1A_III.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1A_III.evaluate { p1 := false } == false

-- calaw-cc-675-1b-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1B.evaluate { p1 := false } == false

-- calaw-cc-675-1.1-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_1_1.evaluate { p1 := false } == false

-- calaw-cc-675-2-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2.evaluate { p1 := false } == false

-- calaw-cc-675-2.1-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2_1.evaluate { p1 := false } == false

-- calaw-cc-675-2.2-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2_2.evaluate { p1 := false } == false

-- calaw-cc-675-2.3-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_2_3.evaluate { p1 := false } == false

-- calaw-cc-675-3-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_3.evaluate { p1 := false } == false

-- calaw-cc-675-4-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_675_4.evaluate { p1 := false } == false

-- calaw-cc-676-1a-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1A.evaluate { p1 := false } == false

-- calaw-cc-676-1b-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1B.evaluate { p1 := false } == false

-- calaw-cc-676-1c-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1C.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1C.evaluate { p1 := false } == false

-- calaw-cc-676-1d-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1D.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1D.evaluate { p1 := false } == false

-- calaw-cc-676-1.1-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1_1.evaluate { p1 := false } == false

-- calaw-cc-676-2-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_2.evaluate { hasAcquittedOnCharge := true, hasConvictedOfIncludedOffence := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_2.evaluate { hasAcquittedOnCharge := false, hasConvictedOfIncludedOffence := false } == false

-- calaw-cc-676-3-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_3.evaluate { p1 := false } == false

-- calaw-cc-676-4-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_4.evaluate { p1 := false } == false

-- calaw-cc-676-5-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_5.evaluate { p1 := false } == false

-- calaw-cc-676-6-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_6.evaluate { p1 := false } == false

-- calaw-cc-676.1-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_676_1.evaluate { p1 := false } == false

-- calaw-cc-677-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_677.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_677.evaluate { p1 := false } == false

-- calaw-cc-678-1-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_678_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_678_1.evaluate { p1 := false } == false

-- calaw-cc-678-2-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_678_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_678_2.evaluate { p1 := false } == false

-- calaw-cc-678-1a-gate
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_678_1A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsIndictableRightsMeaning.CC_678_1A.evaluate { p1 := false } == false

-- calaw-cc-696.1-1-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_1_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_1_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-696.1-2-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_1_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_1_2.evaluate { p1 := false } == false

-- calaw-cc-696.2-1-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_2_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_2_1.evaluate { p1 := false } == false

-- calaw-cc-696.2-2-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_2_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_2_2.evaluate { p1 := false } == false

-- calaw-cc-696.2-3-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_2_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_2_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-696.3-1-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_1.evaluate { hasReviewReferral := true, hasAppealCourtUnder673 := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_1.evaluate { hasReviewReferral := false, hasAppealCourtUnder673 := false } == false

-- calaw-cc-696.3-2-refer-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_2_REFER.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_2_REFER.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-696.3-2-opinion-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_2_OPINION.evaluate { p1 := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_2_OPINION.evaluate { p1 := false } == false

-- calaw-cc-696.3-3-a-i-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_3_a_i.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_3_a_i.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-696.3-3-a-ii-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_3_a_ii.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_3_a_ii.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-696.3-3-b-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_3_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_3_b.evaluate { p1 := false } == false

-- calaw-cc-696.3-4-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_3_4.evaluate { p1 := false } == false

-- calaw-cc-696.4-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_4.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_4.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-696.5-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_5.evaluate { p1 := false } == false

-- calaw-cc-696.6-a-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_6_a.evaluate { hasCabinet := true, hasApplicationFormOrContent := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_6_a.evaluate { hasCabinet := false, hasApplicationFormOrContent := false } == false

-- calaw-cc-696.6-b-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_6_b.evaluate { hasCabinet := true, hasReviewProcess := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_6_b.evaluate { hasCabinet := false, hasReviewProcess := false } == false

-- calaw-cc-696.6-c-gate
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_6_c.evaluate { hasCabinet := true, hasReportFormOrContent := true } == true
#guard CaLaw.Semantics.MiscarriagesOfJusticeMeaning.CC_696_dot_6_c.evaluate { hasCabinet := false, hasReportFormOrContent := false } == false

-- calaw-cc-2-court-of-appeal-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_COURT_OF_APPEAL.evaluate { hasProvincialJurisdiction := true, hasProvincialAppealCourt := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_COURT_OF_APPEAL.evaluate { hasProvincialJurisdiction := false, hasProvincialAppealCourt := false } == false

-- calaw-cc-2-person-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_PERSON.evaluate { hasNaturalPerson := false, hasOrganisation := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_PERSON.evaluate { hasNaturalPerson := false, hasOrganisation := false } == false

-- calaw-cc-2-organization-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_ORGANIZATION.evaluate { hasListedBody := false, hasAssociation := true, hasCommonPurpose := true, hasStructure := true, hasPublicHoldingOut := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_ORGANIZATION.evaluate { hasListedBody := false, hasAssociation := false, hasCommonPurpose := false, hasStructure := false, hasPublicHoldingOut := false } == false

-- calaw-cc-2-prosecutor-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_PROSECUTOR.evaluate { hasAttorneyGeneral := false, hasAgIntervention := false, hasInstitutingParty := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_PROSECUTOR.evaluate { hasAttorneyGeneral := false, hasAgIntervention := false, hasInstitutingParty := false } == false

-- calaw-cc-2-provincial-court-judge-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_PROVINCIAL_COURT_JUDGE.evaluate { hasAppointedOrAuthorised := true, hasProvincialJudgeFunctions := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_PROVINCIAL_COURT_JUDGE.evaluate { hasAppointedOrAuthorised := false, hasProvincialJudgeFunctions := false } == false

-- calaw-cc-2-mental-disorder-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_MENTAL_DISORDER.evaluate { hasDiseaseOfMind := true, hasCodeContext := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_MENTAL_DISORDER.evaluate { hasDiseaseOfMind := false, hasCodeContext := false } == false

-- calaw-cc-2-unfit-to-stand-trial-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_UNFIT_TO_STAND_TRIAL.evaluate { hasMentalDisorder := true, hasUnableToConductDefence := false, hasUnableToInstruct := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_2_UNFIT_TO_STAND_TRIAL.evaluate { hasMentalDisorder := false, hasUnableToConductDefence := false, hasUnableToInstruct := false } == false

-- calaw-cc-673-1-a-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_673_1_A.evaluate { hasAppealCourtUnderSectionTwo := true, hasTrialJurisdiction := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_673_1_A.evaluate { hasAppealCourtUnderSectionTwo := false, hasTrialJurisdiction := false } == false

-- calaw-cc-691-1-a-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_1_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_1_A.evaluate { p1 := false } == false

-- calaw-cc-691-1-b-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_1_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_1_B.evaluate { p1 := false } == false

-- calaw-cc-691-2-a-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_2_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_2_A.evaluate { p1 := false } == false

-- calaw-cc-691-2-b-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_2_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_2_B.evaluate { p1 := false } == false

-- calaw-cc-691-2-c-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_2_C.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_691_2_C.evaluate { p1 := false } == false

-- calaw-cc-692-1-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_1.evaluate { p1 := false } == false

-- calaw-cc-692-2-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_2.evaluate { p1 := false } == false

-- calaw-cc-692-3-a-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_3_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_3_A.evaluate { p1 := false } == false

-- calaw-cc-692-3-b-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_3_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_692_3_B.evaluate { p1 := false } == false

-- calaw-cc-693-1-a-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_693_1_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_693_1_A.evaluate { p1 := false } == false

-- calaw-cc-693-1-b-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_693_1_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_693_1_B.evaluate { p1 := false } == false

-- calaw-cc-693-2-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_693_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_693_2.evaluate { p1 := false } == false

-- calaw-cc-694-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_694.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_694.evaluate { p1 := false } == false

-- calaw-cc-695-1-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_695_1.evaluate { hasPartXXIAppeal := true, hasOrderAvailableBelow := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_695_1.evaluate { hasPartXXIAppeal := false, hasOrderAvailableBelow := false } == false

-- calaw-cc-695-2-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_695_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_695_2.evaluate { p1 := false } == false

-- calaw-cc-695-3-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_695_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_695_3.evaluate { p1 := false } == false

-- calaw-cc-696-gate
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_696.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsSupremeCourtMeaning.CC_696.evaluate { p1 := false } == false

-- calaw-cc-2-bh-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_2_BH.evaluate { hasHurtOrInjury := true, hasInterferesHealthOrComfort := true, hasMerelyTransientOrTrifling := false } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_2_BH.evaluate { hasHurtOrInjury := false, hasInterferesHealthOrComfort := false, hasMerelyTransientOrTrifling := false } == false

-- calaw-cc-2-comp-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_2_COMP.evaluate { hasVictim := true, hasAllegedOffence := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_2_COMP.evaluate { hasVictim := false, hasAllegedOffence := false } == false

-- calaw-cc-2-po-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_2_PO.evaluate { hasListedPeaceRole := true, hasWithinRoleLimits := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_2_PO.evaluate { hasListedPeaceRole := false, hasWithinRoleLimits := false } == false

-- calaw-cc-2-pubo-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_2_PUBO.evaluate { hasCustomsOfficer := false, hasExciseOfficer := false, hasOtherListedOfficer := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_2_PUBO.evaluate { hasCustomsOfficer := false, hasExciseOfficer := false, hasOtherListedOfficer := false } == false

-- calaw-cc-264.1-1-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_264_1_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_264_1_1.evaluate { p1 := false } == false

-- calaw-cc-264.1-2-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_264_1_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_264_1_2.evaluate { p1 := false } == false

-- calaw-cc-264.1-3-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_264_1_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_264_1_3.evaluate { p1 := false } == false

-- calaw-cc-265-1-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_265_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_265_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-265-2-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_265_2.evaluate { hasOrdinaryAssault := false, hasSexualAssault := false, hasAggravatedAssault := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_265_2.evaluate { hasOrdinaryAssault := false, hasSexualAssault := false, hasAggravatedAssault := false } == false

-- calaw-cc-265-3-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_265_3.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_265_3.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-265-4-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_265_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_265_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-266-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_266.evaluate { hasAssault := true, hasIndictment := false, hasSummary := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_266.evaluate { hasAssault := false, hasIndictment := false, hasSummary := false } == false

-- calaw-cc-267-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_267.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_267.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-268-1-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_268_1.evaluate { hasWounds := false, hasMaims := false, hasDisfigures := false, hasEndangersLife := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_268_1.evaluate { hasWounds := false, hasMaims := false, hasDisfigures := false, hasEndangersLife := false } == false

-- calaw-cc-268-2-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_268_2.evaluate { hasAggravatedAssault := true, hasIndictment := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_268_2.evaluate { hasAggravatedAssault := false, hasIndictment := false } == false

-- calaw-cc-268-3-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_268_3.evaluate { p1 := false, p2 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_268_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-268-4-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_268_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_268_4.evaluate { p1 := false } == false

-- calaw-cc-268.1-1-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_268_1_1.evaluate { hasSterilisationProcedure := true, hasSection268Inquiry := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_268_1_1.evaluate { hasSterilisationProcedure := false, hasSection268Inquiry := false } == false

-- calaw-cc-268.1-2-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_268_1_2.evaluate { hasCoveredMethod := true, hasReproductiveCapacityAffected := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_268_1_2.evaluate { hasCoveredMethod := false, hasReproductiveCapacityAffected := false } == false

-- calaw-cc-269-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269.evaluate { hasUnlawfulConduct := true, hasCausesBodilyHarm := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269.evaluate { hasUnlawfulConduct := false, hasCausesBodilyHarm := false } == false

-- calaw-cc-269-p-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_P.evaluate { hasUnlawfulBodilyHarm := true, hasIndictment := false, hasSummary := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_P.evaluate { hasUnlawfulBodilyHarm := false, hasIndictment := false, hasSummary := false } == false

-- calaw-cc-269.01-1-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_01_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_01_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-269.01-employee-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_01_EMPLOYEE.evaluate { hasEmployedOrContracted := true, hasPublicTransit := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_01_EMPLOYEE.evaluate { hasEmployedOrContracted := false, hasPublicTransit := false } == false

-- calaw-cc-269.01-vehicle-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_01_VEHICLE.evaluate { hasBus := false, hasParatransit := false, hasLicensedTaxi := false, hasTrain := false, hasOtherCoveredVehicle := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_01_VEHICLE.evaluate { hasBus := false, hasParatransit := false, hasLicensedTaxi := false, hasTrain := false, hasOtherCoveredVehicle := false } == false

-- calaw-cc-269.1-1-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_1.evaluate { hasOfficial := false, hasOfficialInstigation := false, hasOfficialConsentOrAcquiescence := true, hasInflictsTorture := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_1.evaluate { hasOfficial := false, hasOfficialInstigation := false, hasOfficialConsentOrAcquiescence := false, hasInflictsTorture := false } == false

-- calaw-cc-269.1-1p-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_1P.evaluate { hasTortureOffence := true, hasIndictment := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_1P.evaluate { hasTortureOffence := false, hasIndictment := false } == false

-- calaw-cc-269.1-official-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_OFFICIAL.evaluate { hasPeaceOfficer := false, hasPublicOfficer := false, hasOtherListedOfficial := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_OFFICIAL.evaluate { hasPeaceOfficer := false, hasPublicOfficer := false, hasOtherListedOfficial := false } == false

-- calaw-cc-269.1-torture-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_TORTURE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_TORTURE.evaluate { p1 := false } == false

-- calaw-cc-269.1-3-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_3.evaluate { hasTortureCharge := true, hasSuperiorOrder := false, hasExceptionalCircumstances := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_3.evaluate { hasTortureCharge := false, hasSuperiorOrder := false, hasExceptionalCircumstances := false } == false

-- calaw-cc-269.1-4-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_269_1_4.evaluate { p1 := false } == false

-- calaw-cc-270-1-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-270-2-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_2.evaluate { hasOffence270 := true, hasIndictment := false, hasSummary := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_2.evaluate { hasOffence270 := false, hasIndictment := false, hasSummary := false } == false

-- calaw-cc-270.01-1-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_01_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_01_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-270.01-2-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_01_2.evaluate { hasOffence270_01 := true, hasIndictment := false, hasSummary := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_01_2.evaluate { hasOffence270_01 := false, hasIndictment := false, hasSummary := false } == false

-- calaw-cc-270.02-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_02.evaluate { hasAssault270 := true, hasWounds := false, hasMaims := false, hasDisfigures := false, hasEndangersLife := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_02.evaluate { hasAssault270 := false, hasWounds := false, hasMaims := false, hasDisfigures := false, hasEndangersLife := false } == false

-- calaw-cc-270.02-p-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_02_P.evaluate { hasOffence270_02 := true, hasIndictment := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_02_P.evaluate { hasOffence270_02 := false, hasIndictment := false } == false

-- calaw-cc-270.03-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_03.evaluate { hasListedOfficerAssault := true, hasOtherSentenceSameEvent := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_03.evaluate { hasListedOfficerAssault := false, hasOtherSentenceSameEvent := false } == false

-- calaw-cc-270.1-1-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_1_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_1_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-270.1-2-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_1_2.evaluate { hasDesignedToInjure := false, hasDesignedToKill := false, hasDesignedToIncapacitate := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_1_2.evaluate { hasDesignedToInjure := false, hasDesignedToKill := false, hasDesignedToIncapacitate := false } == false

-- calaw-cc-270.1-3-gate
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_1_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAssaultsMeaning.CC_270_1_3.evaluate { p1 := false } == false

-- calaw-cc-714-gate
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-714.1-gate
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true, p6 := true, p7 := true, p8 := true, p9 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false, p6 := false, p7 := false, p8 := false, p9 := false } == false

-- calaw-cc-714.2-1-gate
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_2_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_2_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-714.2-2-gate
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_2_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_2_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-714.3-gate
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_3.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true, p6 := true, p7 := true, p8 := true, p9 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_3.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false, p6 := false, p7 := false, p8 := false, p9 := false } == false

-- calaw-cc-714.4-gate
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_4.evaluate { p1 := false } == false

-- calaw-cc-714.41-gate
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_41.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_41.evaluate { p1 := false } == false

-- calaw-cc-714.5-gate
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_5.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_5.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-714.6-gate
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_6.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_6.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-714.7-gate
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_7.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_7.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-714.8-gate
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_8.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceBMeaning.CC_714_dot_8.evaluate { p1 := false } == false

-- calaw-cc-715-1-gate
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-715-2-gate
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715-2.1-gate
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_2_dot_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_2_dot_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715-3-gate
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_3.evaluate { p1 := false } == false

-- calaw-cc-715-4-gate
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_4.evaluate { p1 := false } == false

-- calaw-cc-715.01-1-gate
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715.01-2-gate
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_2.evaluate { p1 := false } == false

-- calaw-cc-715.01-3-gate
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_3.evaluate { p1 := false } == false

-- calaw-cc-715.01-4-gate
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715.01-5-gate
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_5.evaluate { p1 := false } == false

-- calaw-cc-715.01-6-gate
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_01_6.evaluate { p1 := false } == false

-- calaw-cc-715.1-1-gate
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_1_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_1_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-715.1-2-gate
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_1_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_1_2.evaluate { p1 := false } == false

-- calaw-cc-715.2-1-gate
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_2_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_2_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-715.2-2-gate
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_2_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceEvidenceMeaning.CC_715_dot_2_2.evaluate { p1 := false } == false

-- calaw-cc-697-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_697.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_697.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-698-1-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_698_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_698_1.evaluate { p1 := false } == false

-- calaw-cc-698-2-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_698_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_698_2.evaluate { p1 := false } == false

-- calaw-cc-698-3-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_698_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_698_3.evaluate { p1 := false } == false

-- calaw-cc-699-1-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_1.evaluate { p1 := false } == false

-- calaw-cc-699-2-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_2.evaluate { p1 := false } == false

-- calaw-cc-699-3-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_3.evaluate { p1 := false } == false

-- calaw-cc-699-4-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_4.evaluate { hasCourtIssued := true, hasSubpoena := false, hasWarrant := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_4.evaluate { hasCourtIssued := false, hasSubpoena := false, hasWarrant := false } == false

-- calaw-cc-699-5-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_5.evaluate { hasJusticeOrProvincialJudge := true, hasSubpoena := false, hasWarrant := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_5.evaluate { hasJusticeOrProvincialJudge := false, hasSubpoena := false, hasWarrant := false } == false

-- calaw-cc-699-5.1-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_5_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_5_1.evaluate { p1 := false } == false

-- calaw-cc-699-6-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_6.evaluate { hasSubpoena := true, hasException699_7 := false } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_6.evaluate { hasSubpoena := false, hasException699_7 := false } == false

-- calaw-cc-699-7-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_7.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_699_7.evaluate { p1 := false } == false

-- calaw-cc-700-1-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_700_1.evaluate { hasSubpoena := true, hasAttendanceForEvidence := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_700_1.evaluate { hasSubpoena := false, hasAttendanceForEvidence := false } == false

-- calaw-cc-700-2-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_700_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_700_2.evaluate { p1 := false } == false

-- calaw-cc-701-1-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_701_1.evaluate { hasServiceInProvince := true, hasException701_2 := false } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_701_1.evaluate { hasServiceInProvince := false, hasException701_2 := false } == false

-- calaw-cc-701-2-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_701_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_701_2.evaluate { p1 := false } == false

-- calaw-cc-702-1-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_702_1.evaluate { hasProvincialJudge := false, hasListedCourt := true, hasSubpoena := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_702_1.evaluate { hasProvincialJudge := false, hasListedCourt := false, hasSubpoena := false } == false

-- calaw-cc-702-2-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_702_2.evaluate { hasJusticeIssued := true, hasSubpoena := true, hasIssuingProvince := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_702_2.evaluate { hasJusticeIssued := false, hasSubpoena := false, hasIssuingProvince := false } == false

-- calaw-cc-703-1-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_1.evaluate { hasSuperiorCriminalCourt := true, hasArrestOrCommittalWarrant := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_1.evaluate { hasSuperiorCriminalCourt := false, hasArrestOrCommittalWarrant := false } == false

-- calaw-cc-703-2-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_2.evaluate { hasJusticeWarrant := true, hasSpecifiedException := false } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_2.evaluate { hasJusticeWarrant := false, hasSpecifiedException := false } == false

-- calaw-cc-703-1-summons-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_1_SUMMONS.evaluate { hasSummons := true, hasServedInCanada := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_1_SUMMONS.evaluate { hasSummons := false, hasServedInCanada := false } == false

-- calaw-cc-703-2-org-gate
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_2_ORG.evaluate { p1 := true } == true
#guard CaLaw.Semantics.AttendanceProcessAMeaning.CC_703_2_ORG.evaluate { p1 := false } == false

-- calaw-apb-704-1-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_704_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_704_1.evaluate { p1 := false, p2 := false } == false

-- calaw-apb-704-2-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_704_2.evaluate { hasWarrant704 := true, hasEndorsement528 := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_704_2.evaluate { hasWarrant704 := false, hasEndorsement528 := false } == false

-- calaw-apb-704-3-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_704_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_704_3.evaluate { p1 := false } == false

-- calaw-apb-705-1-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-apb-705-2-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_2.evaluate { p1 := false } == false

-- calaw-apb-705-3-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_3.evaluate { hasWarrant705 := true, hasExecutionInCanada := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_3.evaluate { hasWarrant705 := false, hasExecutionInCanada := false } == false

-- calaw-apb-705-4-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_4.evaluate { hasWarrant705 := true, hasForm29_1Endorsement := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_4.evaluate { hasWarrant705 := false, hasForm29_1Endorsement := false } == false

-- calaw-apb-705-5-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_5.evaluate { hasReleaseAuthorisation := true, hasNecessaryForAttendance := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_5.evaluate { hasReleaseAuthorisation := false, hasNecessaryForAttendance := false } == false

-- calaw-apb-705-6-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_6.evaluate { hasUndertaking705 := true, hasVariationRequest := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_6.evaluate { hasUndertaking705 := false, hasVariationRequest := false } == false

-- calaw-apb-705-7-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_7.evaluate { hasUndertaking705 := true, hasVariationGranted := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705_7.evaluate { hasUndertaking705 := false, hasVariationGranted := false } == false

-- calaw-apb-705.1-1-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-apb-705.1-2-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_2.evaluate { hasWitnessUndertaking := true, hasIdentificationAndContact := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_2.evaluate { hasWitnessUndertaking := false, hasIdentificationAndContact := false } == false

-- calaw-apb-705.1-3-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_3.evaluate { hasWitnessUndertaking := true, hasCourtAttendance := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_3.evaluate { hasWitnessUndertaking := false, hasCourtAttendance := false } == false

-- calaw-apb-705.1-4-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_4.evaluate { hasWitnessUndertaking := true, hasConditionImposed := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_4.evaluate { hasWitnessUndertaking := false, hasConditionImposed := false } == false

-- calaw-apb-705.1-5-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_5.evaluate { hasPersonUnder705_1 := false, hasPersonUnder705_2 := true, hasUndertakingGiven := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_5.evaluate { hasPersonUnder705_1 := false, hasPersonUnder705_2 := false, hasUndertakingGiven := false } == false

-- calaw-apb-705.1-6-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_6.evaluate { p1 := false } == false

-- calaw-apb-705.1-7-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_7.evaluate { hasUndertaking := true, hasCancelled := false, hasChanged := false, hasAppearanceAndDischarge := false } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_705p1_7.evaluate { hasUndertaking := false, hasCancelled := false, hasChanged := false, hasAppearanceAndDischarge := false } == false

-- calaw-apb-706-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_706.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_706.evaluate { p1 := false } == false

-- calaw-apb-707-1-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_707_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_707_1.evaluate { p1 := false } == false

-- calaw-apb-707-2-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_707_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_707_2.evaluate { p1 := false } == false

-- calaw-apb-707-3-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_707_3.evaluate { hasWitnessDetained := true, hasContinuedDetentionJustified := false } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_707_3.evaluate { hasWitnessDetained := false, hasContinuedDetentionJustified := false } == false

-- calaw-apb-708-1-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708_1.evaluate { p1 := false, p2 := false } == false

-- calaw-apb-708-2-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708_2.evaluate { p1 := false } == false

-- calaw-apb-708-3-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708_3.evaluate { hasContemptConviction := false, hasRelatedCommittal := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708_3.evaluate { hasContemptConviction := false, hasRelatedCommittal := false } == false

-- calaw-apb-708.1-gate
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708p1.evaluate { hasQualifyingCopy := true, hasCodeProceeding := true } == true
#guard CaLaw.Semantics.CcAttendanceProcessBMeaning.apb_708p1.evaluate { hasQualifyingCopy := false, hasCodeProceeding := false } == false

-- calaw-cc-25-2-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_2.evaluate { hasExecutingUnderAuthority := false, hasAssistingExecutor := true, hasGoodFaith := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_2.evaluate { hasExecutingUnderAuthority := false, hasAssistingExecutor := false, hasGoodFaith := false } == false

-- calaw-cc-25.1-1-ca-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_1_CA.evaluate { hasRcmpAndSafetyMinister := false, hasProvincialPoliceAndPolicingMinister := false, hasOtherOfficerAndEnforcementMinister := true, hasMinisterPersonally := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_1_CA.evaluate { hasRcmpAndSafetyMinister := false, hasProvincialPoliceAndPolicingMinister := false, hasOtherOfficerAndEnforcementMinister := false, hasMinisterPersonally := false } == false

-- calaw-cc-25.1-1-po-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_1_PO.evaluate { hasPeaceOfficer := false, hasPublicOfficerWithFederalPeacePowers := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_1_PO.evaluate { hasPeaceOfficer := false, hasPublicOfficerWithFederalPeacePowers := false } == false

-- calaw-cc-25.1-1-so-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_1_SO.evaluate { hasSeniorEnforcementResponsibility := true, hasDesignatedUnderSubsectionFive := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_1_SO.evaluate { hasSeniorEnforcementResponsibility := false, hasDesignatedUnderSubsectionFive := false } == false

-- calaw-cc-25.1-2-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_2.evaluate { hasEffectiveEnforcement := true, hasRuleOfLaw := true, hasExpressJustificationLimits := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_2.evaluate { hasEffectiveEnforcement := false, hasRuleOfLaw := false, hasExpressJustificationLimits := false } == false

-- calaw-cc-25.1-3-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_3.evaluate { hasCompetentAuthority := true, hasPublicOfficer := true, hasOversightWhereRequired := true, hasSeniorAdvice := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_3.evaluate { hasCompetentAuthority := false, hasPublicOfficer := false, hasOversightWhereRequired := false, hasSeniorAdvice := false } == false

-- calaw-cc-25.1-3.1-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_3_1.evaluate { hasRcmpOrProvincialMinister := true, hasCivilianOversightAuthority := false } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_3_1.evaluate { hasRcmpOrProvincialMinister := false, hasCivilianOversightAuthority := false } == false

-- calaw-cc-25.1-3.2-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_3_2.evaluate { hasFederalCabinet := false, hasProvincialCabinet := true, hasDesignatedPersonOrBody := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_3_2.evaluate { hasFederalCabinet := false, hasProvincialCabinet := false, hasDesignatedPersonOrBody := false } == false

-- calaw-cc-25.1-4-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_4.evaluate { hasOrdinaryDesignation := true, hasSeniorAdvice := true, hasGeneralDutiesConsidered := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_4.evaluate { hasOrdinaryDesignation := false, hasSeniorAdvice := false, hasGeneralDutiesConsidered := false } == false

-- calaw-cc-25.1-5-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_5.evaluate { hasCompetentAuthority := true, hasSeniorOfficial := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_5.evaluate { hasCompetentAuthority := false, hasSeniorOfficial := false } == false

-- calaw-cc-25.1-6-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_6.evaluate { hasExigencyPreventsOrdinaryDesignation := true, hasOtherwiseJustifiedInOfficialsOpinion := true, hasAtMost48Hours := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_6.evaluate { hasExigencyPreventsOrdinaryDesignation := false, hasOtherwiseJustifiedInOfficialsOpinion := false, hasAtMost48Hours := false } == false

-- calaw-cc-25.1-6-notify-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_6_NOTIFY.evaluate { hasSeniorOfficial := true, hasMadeEmergencyDesignation := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_6_NOTIFY.evaluate { hasSeniorOfficial := false, hasMadeEmergencyDesignation := false } == false

-- calaw-cc-25.1-7-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_7.evaluate { hasOrdinaryDesignation := false, hasEmergencyDesignation := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_7.evaluate { hasOrdinaryDesignation := false, hasEmergencyDesignation := false } == false

-- calaw-cc-25.1-8-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_8.evaluate { hasInvestigationOrEnforcement := true, hasOrdinaryOrEmergencyDesignation := true, hasReasonableProportionalBelief := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_8.evaluate { hasInvestigationOrEnforcement := false, hasOrdinaryOrEmergencyDesignation := false, hasReasonableProportionalBelief := false } == false

-- calaw-cc-25.1-9-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_9.evaluate { hasLikelySeriousPropertyLossOrDamage := false, hasDirectsCommission := true, hasBaseRequirements := false, hasPersonalWrittenAuthority := false, hasQualifyingExigency := false } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_9.evaluate { hasLikelySeriousPropertyLossOrDamage := false, hasDirectsCommission := false, hasBaseRequirements := false, hasPersonalWrittenAuthority := false, hasQualifyingExigency := false } == false

-- calaw-cc-25.1-10-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_10.evaluate { hasOfficerDirection := true, hasReasonableBeliefInAuthority := true, hasReasonableBeliefAssistingEnforcement := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_10.evaluate { hasOfficerDirection := false, hasReasonableBeliefInAuthority := false, hasReasonableBeliefAssistingEnforcement := false } == false

-- calaw-cc-25.1-11-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_11.evaluate { hasIntentionalOrNegligentDeathOrHarm := false, hasWilfulJusticeObstruction := false, hasSexualIntegrityViolation := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_11.evaluate { hasIntentionalOrNegligentDeathOrHarm := false, hasWilfulJusticeObstruction := false, hasSexualIntegrityViolation := false } == false

-- calaw-cc-25.1-12-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_12.evaluate { hasExistingCanadianProtection := false, hasExistingDefence := false, hasExistingImmunity := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_12.evaluate { hasExistingCanadianProtection := false, hasExistingDefence := false, hasExistingImmunity := false } == false

-- calaw-cc-25.1-13-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_13.evaluate { hasPublicOfficer := true, hasEvidenceCollectionBreach := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_13.evaluate { hasPublicOfficer := false, hasEvidenceCollectionBreach := false } == false

-- calaw-cc-25.1-14-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_14.evaluate { hasPartOneDrugOffence := false, hasCoveredCannabisOffence := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_1_14.evaluate { hasPartOneDrugOffence := false, hasCoveredCannabisOffence := false } == false

-- calaw-cc-25.2-report-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_2_REPORT.evaluate { hasOfficerCommitsUnderNine := false, hasOfficerDirectsUnderNine := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_2_REPORT.evaluate { hasOfficerCommitsUnderNine := false, hasOfficerDirectsUnderNine := false } == false

-- calaw-cc-25.3-1-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_3_1.evaluate { hasCompetentAuthority := true, hasPriorReportingYear := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_3_1.evaluate { hasCompetentAuthority := false, hasPriorReportingYear := false } == false

-- calaw-cc-25.3-2-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_3_2.evaluate { hasInvestigationRisk := false, hasIdentityRisk := false, hasSafetyRisk := false, hasProceedingRisk := false, hasContraryPublicInterest := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_3_2.evaluate { hasInvestigationRisk := false, hasIdentityRisk := false, hasSafetyRisk := false, hasProceedingRisk := false, hasContraryPublicInterest := false } == false

-- calaw-cc-25.4-1-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_4_1.evaluate { hasCoveredActOrDirection := true, hasResultingLossOrSeriousDamage := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_4_1.evaluate { hasCoveredActOrDirection := false, hasResultingLossOrSeriousDamage := false } == false

-- calaw-cc-25.4-2-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_4_2.evaluate { hasDeferralAuthorised := true, hasAuthoritySatisfiedAllRisksCleared := false } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_25_4_2.evaluate { hasDeferralAuthorised := false, hasAuthoritySatisfiedAllRisksCleared := false } == false

-- calaw-cc-26-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_26.evaluate { hasForceAuthorised := true, hasExcess := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_26.evaluate { hasForceAuthorised := false, hasExcess := false } == false

-- calaw-cc-27-a-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_a.evaluate { hasArrestableWithoutWarrant := true, hasLikelyImmediateSeriousInjury := true, hasReasonablyNecessaryForce := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_a.evaluate { hasArrestableWithoutWarrant := false, hasLikelyImmediateSeriousInjury := false, hasReasonablyNecessaryForce := false } == false

-- calaw-cc-27-b-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_b.evaluate { hasReasonableBeliefInCoveredOffence := true, hasReasonablyNecessaryForce := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_b.evaluate { hasReasonableBeliefInCoveredOffence := false, hasReasonablyNecessaryForce := false } == false

-- calaw-cc-27.1-1-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_1_1.evaluate { hasOnCoveredAircraft := true, hasReasonableBeliefImmediateSeriousInjury := true, hasReasonablyNecessaryForce := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_1_1.evaluate { hasOnCoveredAircraft := false, hasReasonableBeliefImmediateSeriousInjury := false, hasReasonablyNecessaryForce := false } == false

-- calaw-cc-27.1-2-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_1_2.evaluate { hasInFlight := true, hasCanadianAirspace := false, hasRegisteredInCanada := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_27_1_2.evaluate { hasInFlight := false, hasCanadianAirspace := false, hasRegisteredInCanada := false } == false

-- calaw-cc-28-1-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_28_1.evaluate { hasAuthorisedExecutor := true, hasGoodFaith := true, hasReasonableGrounds := true, hasBelievesNamedPerson := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_28_1.evaluate { hasAuthorisedExecutor := false, hasGoodFaith := false, hasReasonableGrounds := false, hasBelievesNamedPerson := false } == false

-- calaw-cc-28-2-a-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_28_2_a.evaluate { hasAuthorisedExecution := true, hasCalledToAssist := true, hasBelievesNamedPerson := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_28_2_a.evaluate { hasAuthorisedExecution := false, hasCalledToAssist := false, hasBelievesNamedPerson := false } == false

-- calaw-cc-28-2-b-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_28_2_b.evaluate { hasAuthorisedExecution := true, hasKeeperRequiredToDetain := true, hasBelievesArrestUnderWarrant := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_28_2_b.evaluate { hasAuthorisedExecution := false, hasKeeperRequiredToDetain := false, hasBelievesArrestUnderWarrant := false } == false

-- calaw-cc-29-1-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_29_1.evaluate { hasExecutingProcessOrWarrant := true, hasFeasibleToCarry := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_29_1.evaluate { hasExecutingProcessOrWarrant := false, hasFeasibleToCarry := false } == false

-- calaw-cc-29-2-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_29_2.evaluate { hasArrest := true, hasFeasibleToNotify := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_29_2.evaluate { hasArrest := false, hasFeasibleToNotify := false } == false

-- calaw-cc-29-3-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_29_3.evaluate { hasExecutorArrestorOrAssistant := true, hasNonComplianceAlone := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_29_3.evaluate { hasExecutorArrestorOrAssistant := false, hasNonComplianceAlone := false } == false

-- calaw-cc-30-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_30.evaluate { hasWitness := true, hasCommittingJoiningOrRenewing := true, hasHandoverPurpose := true, hasForceWithinLimit := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_30.evaluate { hasWitness := false, hasCommittingJoiningOrRenewing := false, hasHandoverPurpose := false, hasForceWithinLimit := false } == false

-- calaw-cc-31-1-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_31_1.evaluate { hasWitnessingOfficer := false, hasLawfulAssistant := true, hasFoundCommitting := false, hasReasonableBeliefJoiningOrRenewing := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_31_1.evaluate { hasWitnessingOfficer := false, hasLawfulAssistant := false, hasFoundCommitting := false, hasReasonableBeliefJoiningOrRenewing := false } == false

-- calaw-cc-31-2-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_31_2.evaluate { hasPeaceOfficer := true, hasDeliveredAsParticipant := true, hasActualOrReasonablyBelievedWitness := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_31_2.evaluate { hasPeaceOfficer := false, hasDeliveredAsParticipant := false, hasActualOrReasonablyBelievedWitness := false } == false

-- calaw-cc-32-1-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_1.evaluate { hasPeaceOfficer := true, hasGoodFaithReasonableNecessityBelief := true, hasGoodFaithReasonableNonExcessBelief := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_1.evaluate { hasPeaceOfficer := false, hasGoodFaithReasonableNecessityBelief := false, hasGoodFaithReasonableNonExcessBelief := false } == false

-- calaw-cc-32-2-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_2.evaluate { hasMilitaryObedienceDuty := true, hasSuperiorRiotOrder := true, hasManifestlyUnlawful := false } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_2.evaluate { hasMilitaryObedienceDuty := false, hasSuperiorRiotOrder := false, hasManifestlyUnlawful := false } == false

-- calaw-cc-32-3-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_3.evaluate { hasPeaceOfficerRiotOrder := true, hasGoodFaith := true, hasManifestlyUnlawful := false } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_3.evaluate { hasPeaceOfficerRiotOrder := false, hasGoodFaith := false, hasManifestlyUnlawful := false } == false

-- calaw-cc-32-4-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_4.evaluate { hasReasonableGoodFaithBeliefSeriousMischiefBeforeAttendance := true, hasReasonableNecessityBelief := true, hasReasonableNonExcessBelief := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_4.evaluate { hasReasonableGoodFaithBeliefSeriousMischiefBeforeAttendance := false, hasReasonableNecessityBelief := false, hasReasonableNonExcessBelief := false } == false

-- calaw-cc-32-5-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_5.evaluate { hasRiotOrder := true, hasManifestIllegalityQuestion := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_32_5.evaluate { hasRiotOrder := false, hasManifestIllegalityQuestion := false } == false

-- calaw-cc-33-1-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_33_1.evaluate { hasProclamation := false, hasOffence68a := false, hasOffence68b := true, hasNonCompliance := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_33_1.evaluate { hasProclamation := false, hasOffence68a := false, hasOffence68b := false, hasNonCompliance := false } == false

-- calaw-cc-33-2-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_33_2.evaluate { hasOfficerOrRequiredAssistant := true, hasDeathOrInjuryFromResistance := true, hasPerformingDuty := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_33_2.evaluate { hasOfficerOrRequiredAssistant := false, hasDeathOrInjuryFromResistance := false, hasPerformingDuty := false } == false

-- calaw-cc-33-3-gate
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_33_3.evaluate { hasCodePower := false, hasCodeDuty := false, hasCodeFunction := true, hasRiotSuppression := true } == true
#guard CaLaw.Semantics.AuthorityPeaceOfficersMeaning.CC_33_3.evaluate { hasCodePower := false, hasCodeDuty := false, hasCodeFunction := false, hasRiotSuppression := false } == false

-- calaw-cc-244-1-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_1 { facts := fun a => a == .dischargesFirearmAtPerson || a == .intendsToPreventArrestOrDetention } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_1 { facts := fun _ => false } == false

-- calaw-cc-244-2-a-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_a { facts := fun a => a == .commitsOffenceUnderS244_1 || a == .committedForCriminalOrganization } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_a { facts := fun _ => false } == false

-- calaw-cc-244-2-b-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_b { facts := fun a => a == .commitsOffenceUnderS244_1 } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_b { facts := fun _ => false } == false

-- calaw-cc-244-3-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_3 { facts := fun a => a == .earlierConvictionListedParaC || a == .firearmUsedInEarlierParaCOffence, yearsElapsedNonCustody := 9 } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_3 { facts := fun _ => false, yearsElapsedNonCustody := 10 } == false

-- calaw-cc-244-4-gate
#guard CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_244_4.evaluate { hasPriorConvictionInquiry := true, hasConvictionSequenceMet := true } == true
#guard CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_244_4.evaluate { hasPriorConvictionInquiry := false, hasConvictionSequenceMet := false } == false

-- calaw-cc-244.1-airgun-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_1_AIRGUN { facts := fun a => a == .dischargesAirOrCompressedGasGunAtPerson || a == .intendsToPreventArrestOrDetention } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_1_AIRGUN { facts := fun _ => false } == false

-- calaw-cc-244.2-1-a-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_1_a { facts := fun a => a == .intentionallyDischargesFirearm || a == .dischargeIsIntoOrAtPlace || a == .recklessWhetherAnotherPersonPresentInPlace } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_1_a { facts := fun _ => false } == false

-- calaw-cc-244.2-1-b-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_1_b { facts := fun a => a == .intentionallyDischargesFirearm || a == .recklessAsToLifeOrSafetyOfAnotherPerson } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_1_b { facts := fun _ => false } == false

-- calaw-cc-244.2-2-gate
#guard CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_244_2_2.evaluate { hasBuildingOrPart := false, hasStructureOrPart := false, hasMotorVehicle := false, hasVessel := false, hasAircraft := false, hasRailVehicle := false, hasContainer := false, hasTrailer := true } == true
#guard CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_244_2_2.evaluate { hasBuildingOrPart := false, hasStructureOrPart := false, hasMotorVehicle := false, hasVessel := false, hasAircraft := false, hasRailVehicle := false, hasContainer := false, hasTrailer := false } == false

-- calaw-cc-244.2-3-a-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_3_a { facts := fun a => a == .commitsOffenceUnderS244_2_1 || a == .committedForCriminalOrganization } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_3_a { facts := fun _ => false } == false

-- calaw-cc-244.2-3-b-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_3_b { facts := fun a => a == .commitsOffenceUnderS244_2_1 } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_3_b { facts := fun _ => false } == false

-- calaw-cc-244.2-4-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_4 { facts := fun a => a == .earlierConvictionListedParaC || a == .firearmUsedInEarlierParaCOffence, yearsElapsedNonCustody := 9 } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_244_2_4 { facts := fun _ => false, yearsElapsedNonCustody := 10 } == false

-- calaw-cc-244.2-5-gate
#guard CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_244_2_5.evaluate { hasPredicateConvictionInquiry := true, hasConvictionSequenceMet := true } == true
#guard CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_244_2_5.evaluate { hasPredicateConvictionInquiry := false, hasConvictionSequenceMet := false } == false

-- calaw-cc-245-1-a-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_245_1_a { facts := fun a => a == .administersOrCausesTakenPoisonOrNoxiousThing || a == .intendsToEndangerLifeOrCauseBodilyHarm } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_245_1_a { facts := fun _ => false } == false

-- calaw-cc-245-1-b-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_245_1_b { facts := fun a => a == .administersOrCausesTakenPoisonOrNoxiousThing || a == .intendsToAggrieveOrAnnoy } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_245_1_b { facts := fun _ => false } == false

-- calaw-cc-245-2-a-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_245_2_a { facts := fun a => a == .isMedicalOrNursePractitioner || a == .providesMaidInAccordanceWithS241_2 } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_245_2_a { facts := fun _ => false } == false

-- calaw-cc-245-2-b-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_245_2_b { facts := fun a => a == .aidsPractitionerToProvideMaid || a == .maidProvidedInAccordanceWithS241_2 } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_245_2_b { facts := fun _ => false } == false

-- calaw-cc-245-3-gate
#guard CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_245_3.evaluate { hasSection245_2 := true, hasMaidUnder241_1 := false, hasMedicalPractitionerUnder241_1 := false, hasNursePractitionerUnder241_1 := true } == true
#guard CaLaw.Semantics.BodilyHarmThreatsMeaning.CC_245_3.evaluate { hasSection245_2 := false, hasMaidUnder241_1 := false, hasMedicalPractitionerUnder241_1 := false, hasNursePractitionerUnder241_1 := false } == false

-- calaw-cc-246-a-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_246_a { facts := fun a => a == .intendsToEnableOrAssistIndictableOffence || a == .attemptsByChokingMeansToRenderInsensibleOrIncapable } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_246_a { facts := fun _ => false } == false

-- calaw-cc-246-b-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_246_b { facts := fun a => a == .intendsToEnableOrAssistIndictableOffence || a == .administersOrAttemptsStupefyingOrOverpoweringDrug } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_246_b { facts := fun _ => false } == false

-- calaw-cc-247-1-a-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_1_a { facts := fun a => a == .intendsToCauseDeathOrBodilyHarmByTrap || a == .setsOrPlacesLikelyHarmfulTrap } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_1_a { facts := fun _ => false } == false

-- calaw-cc-247-1-b-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_1_b { facts := fun a => a == .intendsToCauseDeathOrBodilyHarmByTrap || a == .occupiesOrPossessesPlace || a == .knowinglyPermitsLikelyHarmfulTrapToRemain } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_1_b { facts := fun _ => false } == false

-- calaw-cc-247-2-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_2 { facts := fun a => a == .intendsToCauseDeathOrBodilyHarmByTrap || a == .occupiesOrPossessesPlace || a == .knowinglyPermitsLikelyHarmfulTrapToRemain || a == .trapCausesBodilyHarm } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_2 { facts := fun _ => false } == false

-- calaw-cc-247-3-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_3 { facts := fun a => a == .intendsToCauseDeathOrBodilyHarmByTrap || a == .occupiesOrPossessesPlace || a == .knowinglyPermitsLikelyHarmfulTrapToRemain || a == .placeKeptForAnotherIndictableOffence } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_3 { facts := fun _ => false } == false

-- calaw-cc-247-4-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_4 { facts := fun a => a == .intendsToCauseDeathOrBodilyHarmByTrap || a == .occupiesOrPossessesPlace || a == .knowinglyPermitsLikelyHarmfulTrapToRemain || a == .placeKeptForAnotherIndictableOffence || a == .trapCausesBodilyHarm } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_4 { facts := fun _ => false } == false

-- calaw-cc-247-5-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_5 { facts := fun a => a == .intendsToCauseDeathOrBodilyHarmByTrap || a == .occupiesOrPossessesPlace || a == .knowinglyPermitsLikelyHarmfulTrapToRemain || a == .trapCausesDeath } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_247_5 { facts := fun _ => false } == false

-- calaw-cc-248-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_248 { facts := fun a => a == .intendsToEndangerSafetyOfAnyPerson || a == .placesOrDoesAnythingToTransportationProperty || a == .transportationActLikelyToCauseDeathOrBodilyHarm } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_248 { facts := fun _ => false } == false

-- calaw-cc-262-a-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_262_a { facts := fun a => a == .preventsImpedesOrAttemptsToPreventImpedeOther || a == .otherAttemptingToSaveOwnLife } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_262_a { facts := fun _ => false } == false

-- calaw-cc-262-b-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_262_b { facts := fun a => a == .preventsImpedesOrAttemptsToPreventImpedeOther || a == .otherAttemptingToSaveAnotherPersonsLife } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_262_b { facts := fun _ => false } == false

-- calaw-cc-263-1-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1 { facts := fun a => a == .makesOrCausesOpeningInIce || a == .iceOpenToOrFrequentedByPublic } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1 { facts := fun _ => false } == false

-- calaw-cc-263-2-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_2 { facts := fun a => a == .leavesExcavationOnLand || a == .ownsOrHasChargeOrSupervisionOfLand } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_2 { facts := fun _ => false } == false

-- calaw-cc-263-3-a-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_3_a { facts := fun a => a == .failsToPerformS263Duty || a == .deathResultsFromFailure } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_3_a { facts := fun _ => false } == false

-- calaw-cc-263-3-b-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_3_b { facts := fun a => a == .failsToPerformS263Duty || a == .bodilyHarmResultsFromFailure } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_3_b { facts := fun _ => false } == false

-- calaw-cc-263-3-c-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_3_c { facts := fun a => a == .failsToPerformS263Duty } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_3_c { facts := fun _ => false } == false

-- calaw-cc-263.1-1-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_1 { facts := fun a => a == .commitsIncludedOffence || a == .violenceUsedThreatenedOrAttemptedAgainstIntimatePartner } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_1 { facts := fun _ => false } == false

-- calaw-cc-263.1-2-a-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_2_a { facts := fun a => a == .proceedingsTakenUnderS263_1_1 || a == .includedOffenceSummaryOnly } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_2_a { facts := fun _ => false } == false

-- calaw-cc-263.1-2-b-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_2_b { facts := fun a => a == .proceedingsTakenUnderS263_1_1 || a == .includedOffenceIndictableOnly } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_2_b { facts := fun _ => false } == false

-- calaw-cc-263.1-3-a-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_a { facts := fun a => a == .foundGuiltyIndictableUnderS263_1_1, includedMaxImprisonmentYears := 2 } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_a { facts := fun _ => false, includedMaxImprisonmentYears := 1 } == false

-- calaw-cc-263.1-3-b-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_b { facts := fun a => a == .foundGuiltyIndictableUnderS263_1_1, includedMaxImprisonmentYears := 5 } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_b { facts := fun _ => false, includedMaxImprisonmentYears := 4 } == false

-- calaw-cc-263.1-3-c-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_c { facts := fun a => a == .foundGuiltyIndictableUnderS263_1_1, includedMaxImprisonmentYears := 10 } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_c { facts := fun _ => false, includedMaxImprisonmentYears := 9 } == false

-- calaw-cc-263.1-3-d-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_d { facts := fun a => a == .foundGuiltyIndictableUnderS263_1_1 || a == .includedMaxIsLife, includedMaxImprisonmentYears := 13 } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_3_d { facts := fun _ => false, includedMaxImprisonmentYears := 13 } == false

-- calaw-cc-263.1-4-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_4 { facts := fun a => a == .offenceUnderS263_1_1 || a == .provisionApplicableToIncludedOffence } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_263_1_4 { facts := fun _ => false } == false

-- calaw-cc-264-2-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_264_2 { facts := fun a => a == .engagesInThreateningConductTowardPersonOrAnimal } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_264_2 { facts := fun _ => false } == false

-- calaw-cc-264-4-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_264_4 { facts := fun a => a == .convictedOfS264Offence || a == .contravenedSimilarOrderRecognizanceOrUndertaking } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_264_4 { facts := fun _ => false } == false

-- calaw-cc-264-5-gate
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_264_5 { facts := fun a => a == .courtSatisfiedOfS264_4AggravatingFactor || a == .courtDecidesNotToGiveEffectForSentencing } == true
#guard CaLaw.Rules.evalRuleCcBhtCond CaLaw.Rules.BodilyHarmThreats.rule_CC_264_5 { facts := fun _ => false } == false

-- calaw-cc-742-change-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_CHANGE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_CHANGE.evaluate { p1 := false } == false

-- calaw-cc-742-optional-conditions-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_OPTIONAL_CONDITIONS.evaluate { hasConditionalSentence := true, hasCondition742_3_2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_OPTIONAL_CONDITIONS.evaluate { hasConditionalSentence := false, hasCondition742_3_2 := false } == false

-- calaw-cc-742-supervisor-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_SUPERVISOR.evaluate { hasPerson := true, hasAgDesignation := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_SUPERVISOR.evaluate { hasPerson := false, hasAgDesignation := false } == false

-- calaw-cc-742.1-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-742.1-a-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.1-b-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_b.evaluate { p1 := false } == false

-- calaw-cc-742.1-c-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c.evaluate { p1 := false } == false

-- calaw-cc-742.1-c-i-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_i.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_i.evaluate { p1 := false } == false

-- calaw-cc-742.1-c-ii-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_ii.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_ii.evaluate { p1 := false } == false

-- calaw-cc-742.1-c-ii.1-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_ii_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_ii_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.1-c-ii.2-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_ii_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_ii_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.1-c-iii-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_iii.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_iii.evaluate { p1 := false } == false

-- calaw-cc-742.1-c.1-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-742.1-c.2-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_2.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_c_2.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-742.1-d-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_d.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_1_d.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-742.2-1-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_2_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_2_1.evaluate { p1 := false } == false

-- calaw-cc-742.2-2-gate
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_2_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceEligibilityMeaning.CC_742_2_2.evaluate { p1 := false } == false

-- calaw-cc-742.4-1-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_1.evaluate { p1 := false } == false

-- calaw-cc-742.4-2-a-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_2_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_2_a.evaluate { p1 := false } == false

-- calaw-cc-742.4-2-b-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_2_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_2_b.evaluate { p1 := false } == false

-- calaw-cc-742.4-2-hear-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_2_HEAR.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_2_HEAR.evaluate { p1 := false } == false

-- calaw-cc-742.4-3-a-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_3_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_3_a.evaluate { p1 := false } == false

-- calaw-cc-742.4-3-b-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_3_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_3_b.evaluate { p1 := false } == false

-- calaw-cc-742.4-4-effect-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_4_EFFECT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_4_EFFECT.evaluate { p1 := false } == false

-- calaw-cc-742.4-4-notice-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_4_NOTICE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_4_NOTICE.evaluate { p1 := false } == false

-- calaw-cc-742.4-5-apply-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_5_APPLY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_5_APPLY.evaluate { p1 := false } == false

-- calaw-cc-742.4-5-hear-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_5_HEAR.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_5_HEAR.evaluate { p1 := false } == false

-- calaw-cc-742.4-6-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_4_6.evaluate { p1 := false } == false

-- calaw-cc-742.5-1-transfer-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_TRANSFER.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_TRANSFER.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-742.5-1-enforce-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_ENFORCE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_ENFORCE.evaluate { p1 := false } == false

-- calaw-cc-742.5-1.1-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_1.evaluate { p1 := false } == false

-- calaw-cc-742.5-1.1-a-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_1_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_1_a.evaluate { p1 := false } == false

-- calaw-cc-742.5-1.1-b-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_1_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_1_1_b.evaluate { p1 := false } == false

-- calaw-cc-742.5-2-gate
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceModificationTransferMeaning.CC_742_5_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-742.6-1-a-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_a.evaluate { p1 := false } == false

-- calaw-cc-742.6-1-b-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_b.evaluate { p1 := false } == false

-- calaw-cc-742.6-1-c-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.6-1-c-i-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c_i.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c_i.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.6-1-c-ii-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c_ii.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c_ii.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.6-1-c-iii-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c_iii.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_c_iii.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.6-1-d-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_d.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_d.evaluate { p1 := false } == false

-- calaw-cc-742.6-1-e-release-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_e_RELEASE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_e_RELEASE.evaluate { p1 := false } == false

-- calaw-cc-742.6-1-e-appearance-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_e_APPEARANCE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_e_APPEARANCE.evaluate { p1 := false } == false

-- calaw-cc-742.6-1-f-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_f.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_f.evaluate { p1 := false } == false

-- calaw-cc-742.6-1.1-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_1_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.6-2-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_2.evaluate { p1 := false } == false

-- calaw-cc-742.6-3-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.6-3.1-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.6-3.2-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-742.6-3.3-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_3_3.evaluate { p1 := false } == false

-- calaw-cc-742.6-4-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_4.evaluate { p1 := false } == false

-- calaw-cc-742.6-5-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_5.evaluate { p1 := false } == false

-- calaw-cc-742.6-8-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_8.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_8.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.6-9-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9.evaluate { p1 := false } == false

-- calaw-cc-742.6-9-a-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_a.evaluate { p1 := false } == false

-- calaw-cc-742.6-9-b-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_b.evaluate { p1 := false } == false

-- calaw-cc-742.6-9-c-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_c.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_c.evaluate { p1 := false } == false

-- calaw-cc-742.6-9-c-i-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_c_i.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_c_i.evaluate { p1 := false } == false

-- calaw-cc-742.6-9-c-ii-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_c_ii.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_c_ii.evaluate { p1 := false } == false

-- calaw-cc-742.6-9-d-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_d.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_9_d.evaluate { p1 := false } == false

-- calaw-cc-742.6-10-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_10.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_10.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.6-11-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_11.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_11.evaluate { p1 := false } == false

-- calaw-cc-742.6-12-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_12.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_12.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.6-13-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_13.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_13.evaluate { p1 := false } == false

-- calaw-cc-742.6-14-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_14.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_14.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-742.6-15-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_15.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_15.evaluate { p1 := false } == false

-- calaw-cc-742.6-16-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_16.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_16.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.6-17-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17.evaluate { p1 := false } == false

-- calaw-cc-742.6-17-a-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17_a.evaluate { p1 := false } == false

-- calaw-cc-742.6-17-b-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17_b.evaluate { p1 := false } == false

-- calaw-cc-742.6-17-c-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17_c.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_6_17_c.evaluate { p1 := false } == false

-- calaw-cc-742.7-1-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.7-2-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.7-3-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_3.evaluate { p1 := false } == false

-- calaw-cc-742.7-4-gate
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceSupervisionBreachMeaning.CC_742_7_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-290-1-a-i-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_a_i { facts := fun a => a == .actTakesPlaceInCanada || a == .personIsMarried || a == .goesThroughFormOfMarriageWithAnotherPerson } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_a_i { facts := fun _ => false } == false

-- calaw-cc-290-1-a-ii-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_a_ii { facts := fun a => a == .actTakesPlaceInCanada || a == .knowsOtherPersonIsMarried || a == .goesThroughFormOfMarriageWithThatPerson } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_a_ii { facts := fun _ => false } == false

-- calaw-cc-290-1-a-iii-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_a_iii { facts := fun a => a == .actTakesPlaceInCanada || a == .onSameDayOrSimultaneously || a == .goesThroughFormOfMarriageWithMoreThanOnePerson } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_a_iii { facts := fun _ => false } == false

-- calaw-cc-290-1-b-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_b { facts := fun a => a == .isCanadianCitizen || a == .isResidentInCanada || a == .leavesCanadaWithIntentToDoS290_1_a || a == .actsPursuantToThatIntent || a == .onSameDayOrSimultaneously || a == .goesThroughFormOfMarriageWithMoreThanOnePerson } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_1_b { facts := fun _ => false } == false

-- calaw-cc-290-2-a-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_a { facts := fun a => a == .believesSpouseIsDead || a == .beliefInGoodFaith || a == .beliefOnReasonableGrounds } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_a { facts := fun _ => false } == false

-- calaw-cc-290-2-b-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_b { facts := fun a => a == .spouseContinuouslyAbsentImmediatelyPreceding, spouseContinuousAbsenceYears := 7 } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_b { facts := fun _ => false, spouseContinuousAbsenceYears := 6 } == false

-- calaw-cc-290-2-c-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_c { facts := fun a => a == .divorcedFromBondOfFirstMarriage } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_c { facts := fun _ => false } == false

-- calaw-cc-290-2-d-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_d { facts := fun a => a == .formerMarriageDeclaredVoidByCompetentCourt } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_2_d { facts := fun _ => false } == false

-- calaw-cc-290-3-gate
#guard CaLaw.Semantics.ConjugalMarriageMeaning.CC_290_3.evaluate { hasBigamyAlleged := true, hasLocalIncapacityIfUnmarried := true } == true
#guard CaLaw.Semantics.ConjugalMarriageMeaning.CC_290_3.evaluate { hasBigamyAlleged := false, hasLocalIncapacityIfUnmarried := false } == false

-- calaw-cc-290-4-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_4 { facts := fun _ => false } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_290_4 { facts := fun a => a == .accusedEstablishesMarriageOrFormInvalid } == false

-- calaw-cc-290-5-gate
#guard CaLaw.Semantics.ConjugalMarriageMeaning.CC_290_5.evaluate { hasBigamyCharge := true, hasOtherwiseValid := true, hasAccusedActOrOmission := true } == true
#guard CaLaw.Semantics.ConjugalMarriageMeaning.CC_290_5.evaluate { hasBigamyCharge := false, hasOtherwiseValid := false, hasAccusedActOrOmission := false } == false

-- calaw-cc-291-1-gate
#guard CaLaw.Semantics.ConjugalMarriageMeaning.CC_291_1.evaluate { hasBigamy := true, hasIndictment := false, hasSummary := true } == true
#guard CaLaw.Semantics.ConjugalMarriageMeaning.CC_291_1.evaluate { hasBigamy := false, hasIndictment := false, hasSummary := false } == false

-- calaw-cc-291-2-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_291_2 { facts := fun a => a == .certificateOfMarriageIssuedUnderAuthorityOfLaw } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_291_2 { facts := fun _ => false } == false

-- calaw-cc-292-1-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_292_1 { facts := fun a => a == .knowinglyAidsInProcuringFeignedMarriageWithAnother } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_292_1 { facts := fun _ => false } == false

-- calaw-cc-292-2-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_292_2 { facts := fun a => a == .offenceUnderS292, witnessCount := 1 } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_292_2 { facts := fun _ => false, witnessCount := 0 } == false

-- calaw-cc-293-1-a-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_293_1_a { facts := fun a => a == .agreesOrConsentsToPolygamyOrMultiConjugalUnion } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_293_1_a { facts := fun _ => false } == false

-- calaw-cc-293-1-b-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_293_1_b { facts := fun a => a == .celebratesAssistsOrPartyToRiteCeremonyContractOrConsent || a == .ritePurportsToSanctionS293_1_aRelationship } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_293_1_b { facts := fun _ => false } == false

-- calaw-cc-293-2-evid-gate
#guard CaLaw.Semantics.ConjugalMarriageMeaning.CC_293_2_EVID.evaluate { hasSection293Charge := true, hasMethodOfEntryProof := false, hasIntercourseProof := true } == true
#guard CaLaw.Semantics.ConjugalMarriageMeaning.CC_293_2_EVID.evaluate { hasSection293Charge := false, hasMethodOfEntryProof := false, hasIntercourseProof := false } == false

-- calaw-cc-293.1-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_293_1 { facts := fun a => a == .celebratesAidsOrParticipatesInMarriageRiteOrCeremony || a == .knowsPersonMarryingAgainstTheirWill } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_293_1 { facts := fun _ => false } == false

-- calaw-cc-293.2-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_293_2 { facts := fun a => a == .celebratesAidsOrParticipatesInMarriageRiteOrCeremony || a == .knowsPersonBeingMarriedIsUnder16, spouseAgeYears := 15 } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_293_2 { facts := fun _ => false, spouseAgeYears := 16 } == false

-- calaw-cc-294-a-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_294_a { facts := fun a => a == .pretendsToSolemnizeMarriage } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_294_a { facts := fun _ => false } == false

-- calaw-cc-294-b-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_294_b { facts := fun a => a == .procuresAnotherToSolemnizeMarriage || a == .knowsOtherPersonLacksLawfulAuthorityToSolemnize } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_294_b { facts := fun _ => false } == false

-- calaw-cc-295-gate
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_295 { facts := fun a => a == .hasLawfulAuthorityToSolemnizeMarriage || a == .solemnizesMarriage || a == .knowinglyContravenesFederalOrProvincialMarriageLaw } == true
#guard CaLaw.Rules.evalRuleCcCmCond CaLaw.Rules.ConjugalMarriage.rule_CC_295 { facts := fun _ => false } == false

-- calaw-cc-746-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746.evaluate { p1 := false } == false

-- calaw-cc-746-a-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-746-b-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-746.1-1-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-746.1-2-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-746.1-2-a-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-746.1-2-b-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2_b.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2_b.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-746.1-2-c-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2_c.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_2_c.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-746.1-3-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-746.1-3-a-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-746.1-3-b-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3_b.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3_b.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-746.1-3-c-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3_c.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_746_1_3_c.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-748-1-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1.evaluate { p1 := false } == false

-- calaw-cc-748-2-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_2.evaluate { p1 := false } == false

-- calaw-cc-748-3-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_3.evaluate { p1 := false } == false

-- calaw-cc-748-4-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-748.1-1-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1_1.evaluate { p1 := false } == false

-- calaw-cc-748.1-2-proceeding-costs-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1_2_PROCEEDING_COSTS.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1_2_PROCEEDING_COSTS.evaluate { p1 := false } == false

-- calaw-cc-748.1-2-private-costs-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1_2_PRIVATE_COSTS.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_748_1_2_PRIVATE_COSTS.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-749-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_749.evaluate { hasRoyalPrerogative := true, hasMercy := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_749.evaluate { hasRoyalPrerogative := false, hasMercy := false } == false

-- calaw-cc-750-1-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-750-2-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-750-3-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3.evaluate { p1 := false } == false

-- calaw-cc-750-3-a-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3_a.evaluate { p1 := false } == false

-- calaw-cc-750-3-b-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3_b.evaluate { p1 := false } == false

-- calaw-cc-750-3-c-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3_c.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_3_c.evaluate { p1 := false } == false

-- calaw-cc-750-4-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-750-5-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_5.evaluate { p1 := false } == false

-- calaw-cc-750-6-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_750_6.evaluate { p1 := false } == false

-- calaw-cc-751-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_751.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_751.evaluate { p1 := false } == false

-- calaw-cc-751.1-entry-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_751_1_ENTRY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_751_1_ENTRY.evaluate { p1 := false } == false

-- calaw-cc-751.1-enforcement-gate
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_751_1_ENFORCEMENT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcCustodyAdministrationMeaning.CC_751_1_ENFORCEMENT.evaluate { p1 := false } == false

-- calaw-cc-297-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_297 { facts := fun a => a == .isPaperMagazineOrPeriodical || a == .printedToBeDispersedAndMadePublic || a == .containsAdvertisementsExclusivelyOrPrincipally, publicationIntervalDays := 31 } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_297 { facts := fun _ => false, publicationIntervalDays := 32 } == false

-- calaw-cc-298-1-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_298_1 { facts := fun a => a == .matterPublished || a == .designedToInsultSubject } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_298_1 { facts := fun _ => false } == false

-- calaw-cc-298-2-gate
#guard CaLaw.Semantics.DefamatoryLibelMeaning.CC_298_2.evaluate { hasDirectExpression := false, hasInsinuation := false, hasIrony := true, hasLegibleWords := false, hasSignifyingObject := true } == true
#guard CaLaw.Semantics.DefamatoryLibelMeaning.CC_298_2.evaluate { hasDirectExpression := false, hasInsinuation := false, hasIrony := false, hasLegibleWords := false, hasSignifyingObject := false } == false

-- calaw-cc-299-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_299 { facts := fun a => a == .showsOrDeliversOrCausesShownOrDelivered || a == .intendsReadOrSeenByOtherThanDefamed } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_299 { facts := fun _ => false } == false

-- calaw-cc-300-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_300 { facts := fun a => a == .publishesDefamatoryLibel || a == .knowsLibelIsFalse } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_300 { facts := fun _ => false } == false

-- calaw-cc-301-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_301 { facts := fun a => a == .publishesDefamatoryLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_301 { facts := fun _ => false } == false

-- calaw-cc-302-1-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_302_1 { facts := fun a => a == .offersToPreventPublicationOfDefamatoryLibel || a == .intendsToInduceAppointmentOrOfficeOfProfitOrTrust } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_302_1 { facts := fun _ => false } == false

-- calaw-cc-302-2-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_302_2 { facts := fun a => a == .personRefusedAppointmentOrOffice || a == .actsAsResultOfRefusal || a == .threatensToPublishDefamatoryLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_302_2 { facts := fun _ => false } == false

-- calaw-cc-302-3-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_302_3 { facts := fun a => a == .offersToPreventPublicationOfDefamatoryLibel || a == .intendsToInduceAppointmentOrOfficeOfProfitOrTrust } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_302_3 { facts := fun _ => false } == false

-- calaw-cc-303-1-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_303_1 { facts := fun a => a == .isNewspaperProprietor || a == .defamatoryMatterInsertedAndPublishedInNewspaper } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_303_1 { facts := fun _ => false } == false

-- calaw-cc-303-2-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_303_2 { facts := fun a => a == .proprietorGivesGeneralAuthorityToManageNewspaper || a == .authorizedManagerInsertsDefamatoryMatter } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_303_2 { facts := fun _ => false } == false

-- calaw-cc-303-3-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_303_3 { facts := fun a => a == .sellsNumberOrPartOfNewspaperContainingLibel || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_303_3 { facts := fun _ => false } == false

-- calaw-cc-304-1-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_304_1 { facts := fun a => a == .sellsNonNewspaperItemContainingDefamatoryMatter || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_304_1 { facts := fun _ => false } == false

-- calaw-cc-304-2-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_304_2 { facts := fun a => a == .servantInCourseOfEmploymentSellsNonNewspaperItem } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_304_2 { facts := fun _ => false } == false

-- calaw-cc-305-a-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_305_a { facts := fun a => a == .publishesInJudicialCourtProceeding || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_305_a { facts := fun _ => false } == false

-- calaw-cc-305-b-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_305_b { facts := fun a => a == .publishesInInquiry || a == .inquiryUnderPublicOrProvincialDepartment || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_305_b { facts := fun _ => false } == false

-- calaw-cc-306-a-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_306_a { facts := fun a => a == .publishesPetitionMatterToLegislature || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_306_a { facts := fun _ => false } == false

-- calaw-cc-306-b-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_306_b { facts := fun a => a == .publishesPaperByOrderOrAuthorityOfLegislature || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_306_b { facts := fun _ => false } == false

-- calaw-cc-306-c-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_306_c { facts := fun a => a == .publishesExtractOrAbstractOfS306Paper || a == .publishesInGoodFaith || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_306_c { facts := fun _ => false } == false

-- calaw-cc-307-1-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_307_1 { facts := fun a => a == .publishesInGoodFaith || a == .fairCommentOnParliamentaryOrPublicCourtProceedings || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_307_1 { facts := fun _ => false } == false

-- calaw-cc-307-2-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_307_2 { facts := fun a => a == .publishesReportOfParliamentaryMarriageOrDivorceEvidence } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_307_2 { facts := fun _ => false } == false

-- calaw-cc-308-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_308 { facts := fun a => a == .publishesInGoodFaith || a == .publishedInNewspaper || a == .fairAndAccurateReportOfPublicMeeting || a == .meetingLawfullyConvenedForLawfulPurpose || a == .meetingOpenToPublic || a == .publicationForPublicBenefit || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_308 { facts := fun _ => false } == false

-- calaw-cc-309-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_309 { facts := fun a => a == .publishesDefamatoryMatter || a == .believesMatterIsTrue || a == .beliefOfTruthOnReasonableGrounds || a == .relevantToPublicInterestDiscussionForPublicBenefit || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_309 { facts := fun _ => false } == false

-- calaw-cc-310-a-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_310_a { facts := fun a => a == .publishesFairCommentsOnPublicConductOfPublicAffairsPerson || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_310_a { facts := fun _ => false } == false

-- calaw-cc-310-b-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_310_b { facts := fun a => a == .publishesFairCommentsOnPublishedWorkExhibitionOrPublicCommunication || a == .commentsConfinedToCriticismOfIt || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_310_b { facts := fun _ => false } == false

-- calaw-cc-311-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_311 { facts := fun a => a == .provesPublicationMannerForPublicBenefitAtTime || a == .provesMatterItselfWasTrue } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_311 { facts := fun _ => false } == false

-- calaw-cc-312-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_312 { facts := fun a => a == .publishesAsNecessaryToRefuteSubjectsDefamation || a == .believesMatterIsTrue || a == .relevantToInvitationChallengeOrRefutation || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_312 { facts := fun _ => false } == false

-- calaw-cc-313-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_313 { facts := fun a => a == .publishesInAnswerToInquiries || a == .publisherBelievesOnReasonableGroundsInquirerHasInterest || a == .publishesInGoodFaith || a == .forPurposeOfGivingInfoInAnswerToInquiries || a == .believesMatterIsTrue || a == .relevantToInquiries || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_313 { facts := fun _ => false } == false

-- calaw-cc-314-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_314 { facts := fun a => a == .publishesToAnotherForPurposeOfGivingInfo || a == .publisherBelievesOnReasonableGroundsRecipientHasInterest || a == .giversConductReasonableInCircumstances || a == .relevantToSubjectMatter || a == .believesMatterIsTrue || a == .beliefOfTruthOnReasonableGrounds || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_314 { facts := fun _ => false } == false

-- calaw-cc-315-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_315 { facts := fun a => a == .publishesInGoodFaith || a == .forPurposeOfSeekingRedressForWrongOrGrievance || a == .publisherBelievesOnReasonableGroundsRecipientHasRightOrObligation || a == .believesMatterIsTrue || a == .relevantToRedressSought || a == .noOtherGroundForLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_315 { facts := fun _ => false } == false

-- calaw-cc-316-1-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_316_1 { facts := fun a => a == .accusedAllegedToHavePublishedDefamatoryLibel } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_316_1 { facts := fun _ => false } == false

-- calaw-cc-316-2-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_316_2 { facts := fun a => a == .accusedAllegedToHavePublishedDefamatoryLibel || a == .courtSatisfiedMatterInLegislaturePaper } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_316_2 { facts := fun _ => false } == false

-- calaw-cc-316-3-gate
#guard CaLaw.Semantics.DefamatoryLibelMeaning.CC_316_3.evaluate { hasAuthorisedSpeakerOrClerk := true, hasCertifiedLegislativePublication := true } == true
#guard CaLaw.Semantics.DefamatoryLibelMeaning.CC_316_3.evaluate { hasAuthorisedSpeakerOrClerk := false, hasCertifiedLegislativePublication := false } == false

-- calaw-cc-317-jury-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_317_JURY { facts := fun a => a == .trialOfIndictmentForPublishingDefamatoryLibel || a == .pleaOfNotGuiltyPleaded } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_317_JURY { facts := fun _ => false } == false

-- calaw-cc-317-judge-gate
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_317_JUDGE { facts := fun a => a == .trialOfIndictmentForPublishingDefamatoryLibel || a == .pleaOfNotGuiltyPleaded } == true
#guard CaLaw.Rules.evalRuleCcDlCond CaLaw.Rules.DefamatoryLibel.rule_CC_317_JUDGE { facts := fun _ => false } == false

-- calaw-cc-214-aoe-gate
#guard CaLaw.Semantics.DutiesNegligenceMeaning.CC_214_AOE.evaluate { hasLegalDuty := false, hasWilfulOmission := false, hasLikelyUnprotectedExposure := true } == true
#guard CaLaw.Semantics.DutiesNegligenceMeaning.CC_214_AOE.evaluate { hasLegalDuty := false, hasWilfulOmission := false, hasLikelyUnprotectedExposure := false } == false

-- calaw-cc-214-fom-gate
#guard CaLaw.Semantics.DutiesNegligenceMeaning.CC_214_FOM.evaluate { hasMarriageCeremony := true, hasRecognisedAtCelebration := false, hasRecognisedAtTrial := true } == true
#guard CaLaw.Semantics.DutiesNegligenceMeaning.CC_214_FOM.evaluate { hasMarriageCeremony := false, hasRecognisedAtCelebration := false, hasRecognisedAtTrial := false } == false

-- calaw-cc-214-guard-gate
#guard CaLaw.Semantics.DutiesNegligenceMeaning.CC_214_GUARD.evaluate { hasLegalCustodyOrControl := false, hasFactualCustodyOrControl := true } == true
#guard CaLaw.Semantics.DutiesNegligenceMeaning.CC_214_GUARD.evaluate { hasLegalCustodyOrControl := false, hasFactualCustodyOrControl := false } == false

-- calaw-cc-215-1-a-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_1_a { childAge := 15 } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_1_a { childAge := 16 } == false

-- calaw-cc-215-1-b-gate
#guard CaLaw.Semantics.DutiesNegligenceMeaning.CC_215_1_b.evaluate { hasSpouse := false, hasCommonLawPartner := true } == true
#guard CaLaw.Semantics.DutiesNegligenceMeaning.CC_215_1_b.evaluate { hasSpouse := false, hasCommonLawPartner := false } == false

-- calaw-cc-215-1-c-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_1_c { facts := [.personUnderCharge, .unableToWithdrawFromCharge, .unableToProvideSelfNecessaries] } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_1_c { facts := [] } == false

-- calaw-cc-215-2-a-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_2_a { facts := [.dutyUnder215_1aOr1b, .failsToPerformDuty, .causesOrLikelyPermanentHealthEndangerment] } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_2_a { facts := [] } == false

-- calaw-cc-215-2-b-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_2_b { facts := [.dutyUnder215_1c, .failsToPerformDuty, .causesOrLikelyPermanentHealthInjury] } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_2_b { facts := [] } == false

-- calaw-cc-215-3-gate
#guard CaLaw.Semantics.DutiesNegligenceMeaning.CC_215_3.evaluate { hasOffenceUnder215_2 := true, hasIndictmentWithinFiveYears := false, hasSummary := true } == true
#guard CaLaw.Semantics.DutiesNegligenceMeaning.CC_215_3.evaluate { hasOffenceUnder215_2 := false, hasIndictmentWithinFiveYears := false, hasSummary := false } == false

-- calaw-cc-215-4-b-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_4_b { facts := [.proceedingsUnderS215, .evidenceRecognizedChild] } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_4_b { facts := [] } == false

-- calaw-cc-215-4-c-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_4_c { facts := [.proceedingsUnderS215], childAge := 15, maintenanceFailureMonths := 1 } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_4_c { facts := [], childAge := 16, maintenanceFailureMonths := 0 } == false

-- calaw-cc-215-4-d-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_4_d { facts := [.proceedingsUnderS215, .receivedNecessariesFromPersonWithoutLegalDuty] } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_215_4_d { facts := [] } == false

-- calaw-cc-216-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_216 { facts := [.undertakesMedicalOrLifeEndangeringAct] } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_216 { facts := [] } == false

-- calaw-cc-217-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_217 { facts := [.undertakesToDoAct, .omissionMayBeDangerousToLife] } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_217 { facts := [] } == false

-- calaw-cc-217.1-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_217_1 { facts := [.undertakesOrHasAuthorityToDirectWork] } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_217_1 { facts := [] } == false

-- calaw-cc-218-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_218 { facts := [.unlawfullyAbandonsOrExposesChild, .causesOrLikelyPermanentHealthInjury], childAge := 9 } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_218 { facts := [], childAge := 10 } == false

-- calaw-cc-219-1-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_219_1 { facts := [.actsOrOmitsLegalDuty, .showsWantonOrRecklessDisregardForLifeOrSafety] } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_219_1 { facts := [] } == false

-- calaw-cc-219-2-gate
#guard CaLaw.Semantics.DutiesNegligenceMeaning.CC_219_2.evaluate { hasSection219 := true, hasLegallyImposed := true } == true
#guard CaLaw.Semantics.DutiesNegligenceMeaning.CC_219_2.evaluate { hasSection219 := false, hasLegallyImposed := false } == false

-- calaw-cc-220-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_220 { facts := [.causesDeathByCriminalNegligence] } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_220 { facts := [] } == false

-- calaw-cc-220-a-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_220_a { facts := [.firearmUsedInOffence] } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_220_a { facts := [] } == false

-- calaw-cc-220-b-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_220_b { facts := [] } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_220_b { facts := [.firearmUsedInOffence] } == false

-- calaw-cc-221-gate
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_221 { facts := [.causesBodilyHarmByCriminalNegligence] } == true
#guard CaLaw.Rules.evalRuleCcDnCond CaLaw.Rules.DutiesNegligence.rule_CC_221 { facts := [] } == false

-- calaw-cc-777-1-protect-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_1_PROTECT.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_1_PROTECT.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-777-1-appeal-powers-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_1_APPEAL_POWERS.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_1_APPEAL_POWERS.evaluate { p1 := false } == false

-- calaw-cc-777-2-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-777-2-a-i-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_a_i.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_a_i.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-777-2-a-ii-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_a_ii.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true, p6 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_a_ii.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false, p6 := false } == false

-- calaw-cc-777-2-a-iii-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_a_iii.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true, p6 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_a_iii.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false, p6 := false } == false

-- calaw-cc-777-2-b-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_b.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_2_b.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-777-3-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_3.evaluate { p1 := false } == false

-- calaw-cc-777-4-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_777_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-778-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_778.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_778.evaluate { p1 := false } == false

-- calaw-cc-779-1-general-order-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_779_1_GENERAL_ORDER.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_779_1_GENERAL_ORDER.evaluate { p1 := false } == false

-- calaw-cc-779-1-security-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_779_1_SECURITY.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_779_1_SECURITY.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-779-2-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_779_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_779_2.evaluate { p1 := false } == false

-- calaw-cc-780-return-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_780_RETURN.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_780_RETURN.evaluate { p1 := false } == false

-- calaw-cc-780-enforce-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_780_ENFORCE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_780_ENFORCE.evaluate { p1 := false } == false

-- calaw-cc-781-1-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_781_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_781_1.evaluate { p1 := false } == false

-- calaw-cc-781-2-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_781_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_781_2.evaluate { p1 := false } == false

-- calaw-cc-782-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_782.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_782.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-783-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_783.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_783.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-784-1-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_1.evaluate { p1 := false } == false

-- calaw-cc-784-2-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_2.evaluate { p1 := false } == false

-- calaw-cc-784-3-repeat-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_3_REPEAT.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_3_REPEAT.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-784-3-court-of-appeal-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_3_COURT_OF_APPEAL.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_3_COURT_OF_APPEAL.evaluate { p1 := false } == false

-- calaw-cc-784-3-supreme-court-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_3_SUPREME_COURT.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_3_SUPREME_COURT.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-784-4-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_4.evaluate { p1 := false } == false

-- calaw-cc-784-5-court-of-appeal-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_5_COURT_OF_APPEAL.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_5_COURT_OF_APPEAL.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-784-5-supreme-court-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_5_SUPREME_COURT.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_5_SUPREME_COURT.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-784-6-gate
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ExtraordinaryRemediesReviewMeaning.CC_784_6.evaluate { p1 := false } == false

-- calaw-cc-361-1-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_361_1.evaluate { hasPastOrPresentRepresentation := true, hasKnownFalse := true, hasFraudulentInducement := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_361_1.evaluate { hasPastOrPresentRepresentation := false, hasKnownFalse := false, hasFraudulentInducement := false } == false

-- calaw-cc-361-2-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_361_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_361_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-361-3-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_361_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_361_3.evaluate { p1 := false } == false

-- calaw-cc-362-1a-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_1A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_1A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-362-1b-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_1B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_1B.evaluate { p1 := false } == false

-- calaw-cc-362-1c-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_1C.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_1C.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-362-1d-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_1D.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_1D.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-362-2a-i-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_2A_I.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_2A_I.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-362-2a-ii-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_2A_II.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_2A_II.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-362-2b-i-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_2B_I.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_2B_I.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-362-2b-ii-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_2B_II.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_2B_II.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-362-3a-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_3A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_3A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-362-3b-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_3B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_3B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-362-4-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_4.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_4.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-362-5-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_5.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_362_5.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-363-a-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_363_A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_363_A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-363-b-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_363_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_363_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-363-i-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_363_I.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_363_I.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-363-s-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_363_S.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_363_S.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-364-1-off-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_364_1_OFF.evaluate { p1 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_364_1_OFF.evaluate { p1 := false } == false

-- calaw-cc-364-1-s-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_364_1_S.evaluate { p1 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_364_1_S.evaluate { p1 := false } == false

-- calaw-cc-364-2-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_364_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_364_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-364-3-gate
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_364_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.FalsePretencesMeaning.CC_364_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-366-1-a-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_1_A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_1_A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-366-1-b-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_1_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_1_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-366-2-a-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_2_A.evaluate { hasGenuineDocument := true, hasMaterialAlteration := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_2_A.evaluate { hasGenuineDocument := false, hasMaterialAlteration := false } == false

-- calaw-cc-366-2-b-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_2_B.evaluate { hasGenuineDocument := true, hasMaterialAddition := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_2_B.evaluate { hasGenuineDocument := false, hasMaterialAddition := false } == false

-- calaw-cc-366-2-c-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_2_C.evaluate { hasGenuineDocument := true, hasMaterialErasureOrRemoval := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_2_C.evaluate { hasGenuineDocument := false, hasMaterialErasureOrRemoval := false } == false

-- calaw-cc-366-3-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_3.evaluate { p1 := false } == false

-- calaw-cc-366-4-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_4.evaluate { p1 := false } == false

-- calaw-cc-366-5-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_5.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_366_5.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-367-a-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_367_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_367_A.evaluate { p1 := false } == false

-- calaw-cc-367-b-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_367_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_367_B.evaluate { p1 := false } == false

-- calaw-cc-368-1-a-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_A.evaluate { p1 := false } == false

-- calaw-cc-368-1-b-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_B.evaluate { p1 := false } == false

-- calaw-cc-368-1-c-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_C.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_C.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-368-1-d-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_D.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_D.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-368-1.1-a-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_1_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_1_A.evaluate { p1 := false } == false

-- calaw-cc-368-1.1-b-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_1_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_1_B.evaluate { p1 := false } == false

-- calaw-cc-368-2-place-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_2_PLACE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_2_PLACE.evaluate { p1 := false } == false

-- calaw-cc-368.1-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-368.1-penalty-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_PENALTY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_1_PENALTY.evaluate { p1 := false } == false

-- calaw-cc-368.2-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_368_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-369-a-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_369_A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_369_A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-369-b-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_369_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_369_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-369-penalty-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_369_PENALTY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_369_PENALTY.evaluate { p1 := false } == false

-- calaw-cc-372-1-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-372-2-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-372-3-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_3.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_3.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-372-4-a-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_4_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_4_A.evaluate { p1 := false } == false

-- calaw-cc-372-4-b-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_4_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_372_4_B.evaluate { p1 := false } == false

-- calaw-cc-374-a-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_374_A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_374_A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-374-b-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_374_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_374_B.evaluate { p1 := false } == false

-- calaw-cc-374-penalty-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_374_PENALTY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_374_PENALTY.evaluate { p1 := false } == false

-- calaw-cc-375-conduct-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_375_CONDUCT.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_375_CONDUCT.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-375-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_375.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_375.evaluate { p1 := false } == false

-- calaw-cc-376-1-a-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_A.evaluate { p1 := false } == false

-- calaw-cc-376-1-b-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_B.evaluate { p1 := false } == false

-- calaw-cc-376-1-b2-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_B2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_B2.evaluate { p1 := false } == false

-- calaw-cc-376-1-c-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_C.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_C.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-376-2-a-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_A.evaluate { p1 := false } == false

-- calaw-cc-376-2-b-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_B.evaluate { p1 := false } == false

-- calaw-cc-376-2-c-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_C.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_C.evaluate { p1 := false } == false

-- calaw-cc-376-2-d-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_D.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_D.evaluate { p1 := false } == false

-- calaw-cc-376-1-penalty-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_PENALTY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_1_PENALTY.evaluate { p1 := false } == false

-- calaw-cc-376-2-penalty-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_PENALTY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_2_PENALTY.evaluate { p1 := false } == false

-- calaw-cc-376-3-mark-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_3_MARK.evaluate { hasListedMark := true, hasGovernmentUse := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_3_MARK.evaluate { hasListedMark := false, hasGovernmentUse := false } == false

-- calaw-cc-376-3-stamp-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_3_STAMP.evaluate { hasImpressed := false, hasAdhesive := true, hasGovernmentalRevenue := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_376_3_STAMP.evaluate { hasImpressed := false, hasAdhesive := false, hasGovernmentalRevenue := false } == false

-- calaw-cc-377-1-a-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-377-1-b-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-377-1-c-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_C.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_C.evaluate { p1 := false } == false

-- calaw-cc-377-1-d-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_D.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_D.evaluate { p1 := false } == false

-- calaw-cc-377-1-penalty-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_PENALTY.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_1_PENALTY.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-377-2-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_2.evaluate { hasStatutoryElection := true, hasWritingIssuedUnderLegislativeAuthority := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_377_2.evaluate { hasStatutoryElection := false, hasWritingIssuedUnderLegislativeAuthority := false } == false

-- calaw-cc-378-penalty-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_PENALTY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_PENALTY.evaluate { p1 := false } == false

-- calaw-cc-378-a-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-378-b-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-378-c-gate
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_C.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ForgeryDocumentsMeaning.CC_378_C.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-318-1-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_1.evaluate { p1 := false } == false

-- calaw-cc-318-2-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_2.evaluate { hasIdentifiableGroup := true, hasDestructionIntent := true, hasKilling := false, hasImposedDestructiveConditions := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_2.evaluate { hasIdentifiableGroup := false, hasDestructionIntent := false, hasKilling := false, hasImposedDestructiveConditions := false } == false

-- calaw-cc-318-3-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_3.evaluate { p1 := false } == false

-- calaw-cc-318-4-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_4.evaluate { hasPublicSection := true, hasListedCharacteristic := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_318_4.evaluate { hasPublicSection := false, hasListedCharacteristic := false } == false

-- calaw-cc-319-1-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-319-2-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-319-2.1-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-319-2.2-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-319-2.3-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_2_3.evaluate { p1 := false } == false

-- calaw-cc-319-3-a-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_a.evaluate { p1 := false } == false

-- calaw-cc-319-3-c-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_c.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_c.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-319-3-d-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_d.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_d.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-319-3.1-a-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_1_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_1_a.evaluate { p1 := false } == false

-- calaw-cc-319-3.1-c-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_1_c.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_1_c.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-319-3.1-d-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_1_d.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_1_d.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-319-3.2-a-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_2_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_2_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-319-3.2-b-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_2_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_3_2_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-319-4-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-319-5-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_5.evaluate { hasCoveredOffence := true, hasSeizureOfCommunicationFacility := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_5.evaluate { hasCoveredOffence := false, hasSeizureOfCommunicationFacility := false } == false

-- calaw-cc-319-6-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_6.evaluate { hasCommunication := true, hasMereDiscreditHumiliationHurtOrOffence := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_6.evaluate { hasCommunication := false, hasMereDiscreditHumiliationHurtOrOffence := false } == false

-- calaw-cc-319-6.1-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_6_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_6_1.evaluate { p1 := false } == false

-- calaw-cc-319-7-comm-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_COMM.evaluate { hasTelephone := false, hasBroadcast := false, hasOtherAudibleOrVisibleMeans := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_COMM.evaluate { hasTelephone := false, hasBroadcast := false, hasOtherAudibleOrVisibleMeans := false } == false

-- calaw-cc-319-7-hatred-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_HATRED.evaluate { hasIntenseExtreme := true, hasVilificationAndDetestation := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_HATRED.evaluate { hasIntenseExtreme := false, hasVilificationAndDetestation := false } == false

-- calaw-cc-319-7-hol-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_HOL.evaluate { hasPlannedDeliberateStatePersecution := true, hasTargetedJews := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_HOL.evaluate { hasPlannedDeliberateStatePersecution := false, hasTargetedJews := false } == false

-- calaw-cc-319-7-ig-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_IG.evaluate { hasSection319 := true, hasGroupUnder318 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_IG.evaluate { hasSection319 := false, hasGroupUnder318 := false } == false

-- calaw-cc-319-7-pub-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_PUB.evaluate { hasPublicAccess := true, hasRight := false, hasInvitation := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_PUB.evaluate { hasPublicAccess := false, hasRight := false, hasInvitation := false } == false

-- calaw-cc-319-7-stmt-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_STMT.evaluate { hasSpoken := false, hasWritten := false, hasRecorded := false, hasGesturesOrVisibleRepresentation := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_319_7_STMT.evaluate { hasSpoken := false, hasWritten := false, hasRecorded := false, hasGesturesOrVisibleRepresentation := false } == false

-- calaw-cc-320-1-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-320-2-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-320-3-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_3.evaluate { p1 := false } == false

-- calaw-cc-320-4-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_4.evaluate { p1 := false } == false

-- calaw-cc-320-5-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_5.evaluate { p1 := false } == false

-- calaw-cc-320-6-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_6.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_6.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-320-7-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_7.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_7.evaluate { p1 := false } == false

-- calaw-cc-320-8-court-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_COURT.evaluate { hasListedCourt := true, hasCorrespondingProvince := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_COURT.evaluate { hasListedCourt := false, hasCorrespondingProvince := false } == false

-- calaw-cc-320-8-gen-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_GEN.evaluate { hasSection320 := true, hasGenocideUnder318 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_GEN.evaluate { hasSection320 := false, hasGenocideUnder318 := false } == false

-- calaw-cc-320-8-hp-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_HP.evaluate { hasWritingOrSignOrRepresentation := true, hasAdvocatesGenocide := false, hasCommunicatesCoveredStatement := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_HP.evaluate { hasWritingOrSignOrRepresentation := false, hasAdvocatesGenocide := false, hasCommunicatesCoveredStatement := false } == false

-- calaw-cc-320-8-judge-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_JUDGE.evaluate { hasJudge := true, hasMemberOfListedCourt := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_8_JUDGE.evaluate { hasJudge := false, hasMemberOfListedCourt := false } == false

-- calaw-cc-320.1-1-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-320.1-2-a-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_2_A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_2_A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-320.1-2-b-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_2_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_2_B.evaluate { p1 := false } == false

-- calaw-cc-320.1-3-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_3.evaluate { hasPoster := true, hasAppearanceOrRepresentation := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_3.evaluate { hasPoster := false, hasAppearanceOrRepresentation := false } == false

-- calaw-cc-320.1-4-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_4.evaluate { p1 := false } == false

-- calaw-cc-320.1-5-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_5.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_5.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-320.1-6-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_6.evaluate { p1 := false } == false

-- calaw-cc-320.1-7-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_7.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_7.evaluate { p1 := false } == false

-- calaw-cc-320.1-8-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_8.evaluate { hasOnlineProceeding := true, hasIncorporated320Rules := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_8.evaluate { hasOnlineProceeding := false, hasIncorporated320Rules := false } == false

-- calaw-cc-320.1-9-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_9.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1_9.evaluate { p1 := false } == false

-- calaw-cc-320.1001-1-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-320.1001-2-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_2.evaluate { hasHateMotivationInquiry := true, hasHatredUnder319 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_2.evaluate { hasHateMotivationInquiry := false, hasHatredUnder319 := false } == false

-- calaw-cc-320.1001-3-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_3.evaluate { hasFederalOffence := true, hasMereOffenceOrDiscredit := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_3.evaluate { hasFederalOffence := false, hasMereOffenceOrDiscredit := false } == false

-- calaw-cc-320.1001-4-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_4.evaluate { p1 := false } == false

-- calaw-cc-320.1001-5-a-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-320.1001-5-b-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-320.1001-5-c-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-320.1001-5-d-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_d.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_5_d.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-320.1001-6-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_1001_6.evaluate { p1 := false } == false

-- calaw-cc-320.101-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_101.evaluate { hasPracticeTreatmentOrService := true, hasProhibitedChangeOrSuppressionAim := true, hasExcludedExploration := false } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_101.evaluate { hasPracticeTreatmentOrService := false, hasProhibitedChangeOrSuppressionAim := false, hasExcludedExploration := false } == false

-- calaw-cc-320.102-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_102.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_102.evaluate { p1 := false } == false

-- calaw-cc-320.103-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_103.evaluate { p1 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_103.evaluate { p1 := false } == false

-- calaw-cc-320.104-gate
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_104.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.HateConversionTherapyMeaning.CC_320_104.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-279-1-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1 { facts := [.kidnapsPerson, .intentToHoldForRansomOrServiceAgainstWill] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1 { facts := [] } == false

-- calaw-cc-279-1.1-a-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_a { facts := [.committedS279_1Kidnapping, .anyFirearmUsed, .committedForBenefitDirectionOrAssociationWithCriminalOrg] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_a { facts := [] } == false

-- calaw-cc-279-1.1-a.1-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_a_1 { facts := [.committedS279_1Kidnapping, .anyFirearmUsed] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_a_1 { facts := [] } == false

-- calaw-cc-279-1.1-a.2-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_a_2 { facts := [.committedS279_1Kidnapping], victimAgeYears := 15 } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_a_2 { facts := [], victimAgeYears := 16 } == false

-- calaw-cc-279-1.1-b-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_b { facts := [.committedS279_1Kidnapping], victimAgeYears := 16 } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1_b { facts := [], victimAgeYears := 16 } == false

-- calaw-cc-279-1.2-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2 { facts := [.earlierConvictionUnderS220_236_239_272_273_279pt1_344_Or_346, .firearmUsedInEarlierPredicateOffence], yearsElapsedNonCustody := 9 } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2 { facts := [], yearsElapsedNonCustody := 10 } == false

-- calaw-cc-279-1.21-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_21 { facts := [.courtImposingSentenceUnderS279_1_1_a_2] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_21 { facts := [] } == false

-- calaw-cc-279-1.3-gate
#guard CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_1_3.evaluate { hasRepeatOffenceInquiry := true, hasConvictionSequenceMet := true } == true
#guard CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_1_3.evaluate { hasRepeatOffenceInquiry := false, hasConvictionSequenceMet := false } == false

-- calaw-cc-279-2-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_2 { facts := [.confinesImprisonsOrForciblySeizesAnotherPerson] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_2 { facts := [] } == false

-- calaw-cc-279.01-1-a-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_01_1_a { facts := [.recruitsTransportsTransfersReceivesHoldsConcealsHarboursOrControlsMovements, .actsForPurposeOfExploitingOrFacilitatingExploitation, .causesDeathToVictimDuringOffence] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_01_1_a { facts := [] } == false

-- calaw-cc-279.01-1-b-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_01_1_b { facts := [.recruitsTransportsTransfersReceivesHoldsConcealsHarboursOrControlsMovements, .actsForPurposeOfExploitingOrFacilitatingExploitation] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_01_1_b { facts := [] } == false

-- calaw-cc-279.01-2-gate
#guard CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_01_2.evaluate { hasTraffickingCharge := true, hasPurportedConsent := true } == true
#guard CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_01_2.evaluate { hasTraffickingCharge := false, hasPurportedConsent := false } == false

-- calaw-cc-279.01-3-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_01_3 { facts := [.evidenceNonExploitedPersonLivesWithOrHabituallyInCompanyOfExploitedPerson] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_01_3 { facts := [] } == false

-- calaw-cc-279.011-1-a-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_011_1_a { facts := [.recruitsTransportsTransfersReceivesHoldsConcealsHarboursOrControlsMovements, .actsForPurposeOfExploitingOrFacilitatingExploitation, .causesDeathToVictimDuringOffence], victimAgeYears := 17 } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_011_1_a { facts := [], victimAgeYears := 18 } == false

-- calaw-cc-279.011-1-b-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_011_1_b { facts := [.recruitsTransportsTransfersReceivesHoldsConcealsHarboursOrControlsMovements, .actsForPurposeOfExploitingOrFacilitatingExploitation], victimAgeYears := 17 } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_011_1_b { facts := [], victimAgeYears := 18 } == false

-- calaw-cc-279.011-2-gate
#guard CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_011_2.evaluate { hasMinorTraffickingCharge := true, hasPurportedConsent := true } == true
#guard CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_011_2.evaluate { hasMinorTraffickingCharge := false, hasPurportedConsent := false } == false

-- calaw-cc-279.02-1-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_02_1 { facts := [.receivesFinancialOrOtherMaterialBenefit, .knowsBenefitDerivedFromS279_01_1Offence] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_02_1 { facts := [] } == false

-- calaw-cc-279.02-2-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_02_2 { facts := [.receivesFinancialOrOtherMaterialBenefit, .knowsBenefitDerivedFromS279_011_1Offence] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_02_2 { facts := [] } == false

-- calaw-cc-279.03-1-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_03_1 { facts := [.concealsRemovesWithholdsOrDestroysAnotherPersonsTravelOrIdentityDocument, .actsForPurposeOfCommittingOrFacilitatingS279_01_1Offence] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_03_1 { facts := [] } == false

-- calaw-cc-279.03-2-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_03_2 { facts := [.concealsRemovesWithholdsOrDestroysAnotherPersonsTravelOrIdentityDocument, .actsForPurposeOfCommittingOrFacilitatingS279_011_1Offence] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_03_2 { facts := [] } == false

-- calaw-cc-279.04-1-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_04_1 { facts := [.causesOtherPersonToProvideOrOfferLabourOrService, .conductCouldReasonablyCauseBeliefSafetyOfPersonOrKnownPersonThreatened] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_04_1 { facts := [] } == false

-- calaw-cc-279.04-2-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_04_2 { facts := [.courtDeterminingWhetherAccusedExploitsComplainantUnderS279_04_1] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_04_2 { facts := [] } == false

-- calaw-cc-279.04-3-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_04_3 { facts := [.causesOtherPersonToHaveOrganOrTissueRemoved, .byUseOrThreatOfForceOrOtherCoercion] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_04_3 { facts := [] } == false

-- calaw-cc-279.04-4-gate
#guard CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_04_4.evaluate { hasExploitationInquiry := true, hasPsychologicalSafety := true } == true
#guard CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_04_4.evaluate { hasExploitationInquiry := false, hasPsychologicalSafety := false } == false

-- calaw-cc-279.1-1-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1 { facts := [.confinesImprisonsForciblySeizesOrDetainsAnotherPerson, .threatensContinuedConfinementImprisonmentOrDetentionOfHostage, .intentToInduceThirdPartyGroupStateOrIntlOrgActOrOmissionAsReleaseCondition] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_1 { facts := [] } == false

-- calaw-cc-279.1-2-a-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_a { facts := [.takesPersonHostage, .anyFirearmUsed, .committedForBenefitDirectionOrAssociationWithCriminalOrg] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_a { facts := [] } == false

-- calaw-cc-279.1-2-a.1-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_a_1 { facts := [.takesPersonHostage, .anyFirearmUsed] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_a_1 { facts := [] } == false

-- calaw-cc-279.1-2-b-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_b { facts := [.takesPersonHostage] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_b { facts := [] } == false

-- calaw-cc-279.1-2.1-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_1 { facts := [.earlierConvictionUnderS220_236_239_272_273_279_1_344_Or_346, .firearmUsedInEarlierPredicateOffence], yearsElapsedNonCustody := 9 } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_279_1_2_1 { facts := [], yearsElapsedNonCustody := 10 } == false

-- calaw-cc-279.1-2.2-gate
#guard CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_1_2_2.evaluate { hasHostageRepeatInquiry := true, hasConvictionSequenceMet := true } == true
#guard CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_279_1_2_2.evaluate { hasHostageRepeatInquiry := false, hasConvictionSequenceMet := false } == false

-- calaw-cc-280-1-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_280_1 { facts := [.takesOrCausesTakenOutOfPossessionOfParentGuardianOrCaregiver, .takingIsAgainstWillOfParentGuardianOrCaregiver], victimAgeYears := 15 } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_280_1 { facts := [], victimAgeYears := 16 } == false

-- calaw-cc-280-2-gate
#guard CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_280_2.evaluate { hasLegalCustodyOrControl := false, hasFactualCustodyOrControl := true } == true
#guard CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_280_2.evaluate { hasLegalCustodyOrControl := false, hasFactualCustodyOrControl := false } == false

-- calaw-cc-281-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_281 { facts := [.unlawfullyTakesEnticesConcealsDetainsReceivesOrHarboursChild, .intentToDepriveParentGuardianOrCaregiverOfPossession], victimAgeYears := 13 } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_281 { facts := [], victimAgeYears := 14 } == false

-- calaw-cc-282-1-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_282_1 { facts := [.offenderIsParentGuardianOrLawfulCaregiverS281To283, .takesEnticesConcealsDetainsReceivesOrHarboursChild, .contravenesCanadianCustodyOrParentingOrder, .intentToDepriveParentGuardianOrCaregiverOfPossession], victimAgeYears := 13 } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_282_1 { facts := [], victimAgeYears := 14 } == false

-- calaw-cc-282-2-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_282_2 { facts := [.countChargesS282_1Offence, .s282_1NotProvenOnlyBecauseAccusedDidNotBelieveValidOrder, .evidenceProvesS283Offence] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_282_2 { facts := [] } == false

-- calaw-cc-283-1-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_283_1 { facts := [.offenderIsParentGuardianOrLawfulCaregiverS281To283, .takesEnticesConcealsDetainsReceivesOrHarboursChild, .intentToDepriveParentGuardianOrCaregiverOfPossession], victimAgeYears := 13 } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_283_1 { facts := [], victimAgeYears := 14 } == false

-- calaw-cc-283-2-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_283_2 { facts := [.proceedingsToBeCommencedUnderS283_1] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_283_2 { facts := [] } == false

-- calaw-cc-284-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_284 { facts := [.chargedUnderS283, .accusedEstablishesConsentOfParentGuardianOrLawfulCaregiver] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_284 { facts := [] } == false

-- calaw-cc-285-gate
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_285 { facts := [.chargedUnderS283, .accusedEscapingFromDangerOfImminentHarm] } == true
#guard CaLaw.Rules.evalRuleCcKtaCond CaLaw.Rules.KidnappingTraffickingAbduction.rule_CC_285 { facts := [] } == false

-- calaw-cc-286-gate
#guard CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_286.evaluate { hasProceedings280To283 := true, hasYouthConsented := false, hasYouthSuggested := true } == true
#guard CaLaw.Semantics.KidnappingTraffickingAbductionMeaning.CC_286.evaluate { hasProceedings280To283 := false, hasYouthConsented := false, hasYouthSuggested := false } == false

-- calaw-cc-240.1-1-a-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_1_a { facts := [.obtainsOrganForTransplantIntoSelfOrOther, .recklessAsToInformedConsent] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_1_a { facts := [] } == false

-- calaw-cc-240.1-1-b-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_1_b { facts := [.carriesOutParticipatesOrFacilitatesOrganRemoval, .recklessAsToInformedConsent] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_1_b { facts := [] } == false

-- calaw-cc-240.1-1-c-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_1_c { facts := [.doesAnythingInConnectionWithOrganRemoval, .actsOnBehalfAtDirectionOrInAssociationWithRemover, .recklessAsToInformedConsent] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_1_c { facts := [] } == false

-- calaw-cc-240.1-2-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_2 { facts := [.obtainsParticipatesOrFacilitatesObtainingOrganFromOther, .purposeIsTransplantIntoSelfOrOther, .recklessAsToConsideration] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_2 { facts := [] } == false

-- calaw-cc-240.1-3-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_3 { facts := [.committedOffence240_1_2] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_240_1_3 { facts := [] } == false

-- calaw-cc-241-1-a-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_a { facts := [.abetsPersonInDyingBySuicide] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_a { facts := [] } == false

-- calaw-cc-241-1-b-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_b { facts := [.aidsPersonToDieBySuicide] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_b { facts := [] } == false

-- calaw-cc-241-2-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2 { facts := [.practitionerProvidesMaidToPerson, .maidProvidedInAccordanceWithS241_2] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2 { facts := [] } == false

-- calaw-cc-241-3-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_3 { facts := [.doesAnythingToAidPractitionerProvideMaid, .maidProvidedInAccordanceWithS241_2] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_3 { facts := [] } == false

-- calaw-cc-241-4-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4 { facts := [.pharmacistDispensesSubstanceToNonPractitioner, .dispensedFurtherToPractitionerMaidPrescription, .maidProvidedInAccordanceWithS241_2] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4 { facts := [] } == false

-- calaw-cc-241-5-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_5 { facts := [.actsAtOtherPersonsExplicitRequest, .purposeIsAidSelfAdministerPrescribedMaidSubstance, .maidProvidedInAccordanceWithS241_2] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_5 { facts := [] } == false

-- calaw-cc-241-5.1-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_5_1 { facts := [.healthCareProfessionalProvidesLawfulMaidInfo] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_5_1 { facts := [] } == false

-- calaw-cc-241-6-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_6 { facts := [.invokesExemptionInS241_2_To_5, .hasReasonableButMistakenBeliefAboutExemptionFact] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_6 { facts := [] } == false

-- calaw-cc-241-7-maid-gate
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_MAID.evaluate { hasSection241 := true, hasMaidWithin241_1 := true } == true
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_MAID.evaluate { hasSection241 := false, hasMaidWithin241_1 := false } == false

-- calaw-cc-241-7-mp-gate
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_MP.evaluate { hasSection241 := true, hasMedicalPractitionerWithin241_1 := true } == true
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_MP.evaluate { hasSection241 := false, hasMedicalPractitionerWithin241_1 := false } == false

-- calaw-cc-241-7-np-gate
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_NP.evaluate { hasSection241 := true, hasNursePractitionerWithin241_1 := true } == true
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_NP.evaluate { hasSection241 := false, hasNursePractitionerWithin241_1 := false } == false

-- calaw-cc-241-7-pharm-gate
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_PHARM.evaluate { hasSection241 := true, hasPharmacistWithin241_1 := true } == true
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_7_PHARM.evaluate { hasSection241 := false, hasPharmacistWithin241_1 := false } == false

-- calaw-cc-241.1-maid-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_MAID { facts := [.practitionerPrescribesOrProvidesSubstanceForSelfAdminAtRequest] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_MAID { facts := [] } == false

-- calaw-cc-241.1-mp-gate
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_1_MP.evaluate { hasEntitledUnderProvincialLaw := true, hasPractiseMedicine := true } == true
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_1_MP.evaluate { hasEntitledUnderProvincialLaw := false, hasPractiseMedicine := false } == false

-- calaw-cc-241.1-np-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_NP { facts := [.isRegisteredNurse, .entitledUnderProvincialLawAsNpOrEquivalent, .entitledToAutonomouslyDiagnoseTestPrescribeAndTreat] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_1_NP { facts := [] } == false

-- calaw-cc-241.1-pharm-gate
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_1_PHARM.evaluate { hasEntitledUnderProvincialLaw := true, hasPractisePharmacy := true } == true
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_1_PHARM.evaluate { hasEntitledUnderProvincialLaw := false, hasPractisePharmacy := false } == false

-- calaw-cc-241.2-1-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_1 { facts := [.eligibleForCanadianGovFundedHealthServicesOrWaitingPeriod, .capableOfHealthDecisions, .hasGrievousAndIrremediableMedicalCondition, .madeVoluntaryRequestFreeOfExternalPressure, .givesInformedConsentAfterSufferingReliefAndPalliativeInfo], ageYears := 18 } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_1 { facts := [], ageYears := 17 } == false

-- calaw-cc-241.2-2-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_2 { facts := [.hasSeriousAndIncurableIllnessDiseaseOrDisability, .inAdvancedStateOfIrreversibleDeclineInCapability, .causesEnduringIntolerableUnrelievableSuffering] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_2 { facts := [] } == false

-- calaw-cc-241.2-2.1-gate
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_2_2_1.evaluate { hasParagraphTwoA := true, hasMentalIllness := true } == true
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_2_2_1.evaluate { hasParagraphTwoA := false, hasMentalIllness := false } == false

-- calaw-cc-241.2-3-a-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_a { facts := [.naturalDeathReasonablyForeseeable, .beforeProvidingMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_a { facts := [] } == false

-- calaw-cc-241.2-3-b-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_b { facts := [.naturalDeathReasonablyForeseeable, .beforeProvidingMaid, .requestInWritingSignedDatedByProxyUnderS241_2_4, .requestSignedDatedAfterInformedOfGimcByPractitioner] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_b { facts := [] } == false

-- calaw-cc-241.2-3-c-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_c { facts := [.naturalDeathReasonablyForeseeable, .beforeProvidingMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_c { facts := [] } == false

-- calaw-cc-241.2-3-d-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_d { facts := [.naturalDeathReasonablyForeseeable, .beforeProvidingMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_d { facts := [] } == false

-- calaw-cc-241.2-3-e-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_e { facts := [.naturalDeathReasonablyForeseeable, .beforeProvidingMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_e { facts := [] } == false

-- calaw-cc-241.2-3-f-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_f { facts := [.naturalDeathReasonablyForeseeable, .beforeProvidingMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_f { facts := [] } == false

-- calaw-cc-241.2-3-g-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_g { facts := [.naturalDeathReasonablyForeseeable, .beforeProvidingMaid, .personHasDifficultyCommunicating] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_g { facts := [] } == false

-- calaw-cc-241.2-3-h-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_h { facts := [.naturalDeathReasonablyForeseeable, .beforeProvidingMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_h { facts := [] } == false

-- calaw-cc-241.2-3.1-a-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_a { facts := [.beforeProvidingMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_a { facts := [] } == false

-- calaw-cc-241.2-3.1-b-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_b { facts := [.beforeProvidingMaid, .requestInWritingSignedDatedByProxyUnderS241_2_4, .requestSignedDatedAfterInformedOfGimcByPractitioner] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_b { facts := [] } == false

-- calaw-cc-241.2-3.1-c-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_c { facts := [.beforeProvidingMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_c { facts := [] } == false

-- calaw-cc-241.2-3.1-d-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_d { facts := [.beforeProvidingMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_d { facts := [] } == false

-- calaw-cc-241.2-3.1-e-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_e { facts := [.beforeProvidingMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_e { facts := [] } == false

-- calaw-cc-241.2-3.1-e.1-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_e_1 { facts := [.beforeProvidingMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_e_1 { facts := [] } == false

-- calaw-cc-241.2-3.1-f-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_f { facts := [.beforeProvidingMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_f { facts := [] } == false

-- calaw-cc-241.2-3.1-g-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_g { facts := [.beforeProvidingMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_g { facts := [] } == false

-- calaw-cc-241.2-3.1-h-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_h { facts := [.beforeProvidingMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_h { facts := [] } == false

-- calaw-cc-241.2-3.1-i-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_i { facts := [.beforeProvidingMaid, .assessmentsCompleted, .bothPractitionersOpineCapacityLossImminent, .firstPractitionerConsidersShorterPeriodAppropriate], clearDaysSinceFirstAssessment := 89 } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_i { facts := [], clearDaysSinceFirstAssessment := 89 } == false

-- calaw-cc-241.2-3.1-j-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_j { facts := [.beforeProvidingMaid, .personHasDifficultyCommunicating] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_j { facts := [] } == false

-- calaw-cc-241.2-3.1-k-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_k { facts := [.beforeProvidingMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_1_k { facts := [] } == false

-- calaw-cc-241.2-3.2-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_2 { facts := [.naturalDeathReasonablyForeseeable, .metS241_2_1AndOtherS241_2_3SafeguardsBeforeCapacityLoss, .enteredWrittenArrangementForAdminOnSpecifiedDay, .informedOfRiskOfLosingCapacityBeforeSpecifiedDay, .consentedInWrittenArrangementToAdminIfCapacityLost, .hasLostCapacityToConsentToMaid, .substanceAdministeredPerArrangementTerms] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_2 { facts := [] } == false

-- calaw-cc-241.2-3.3-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_3 { facts := [.wordsSoundsGesturesInvoluntaryResponseToContact] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_3 { facts := [] } == false

-- calaw-cc-241.2-3.4-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_4 { facts := [.demonstratesRefusalOrResistanceByWordsSoundsOrGestures, .maidProvidedOnBasisOfAdvanceConsentS241_2_3_2_a_iv] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_4 { facts := [] } == false

-- calaw-cc-241.2-3.5-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_5 { facts := [.lostCapacityAfterSelfAdministeringS241_2Substance, .enteredWrittenArrangementForPresenceAndSecondSubstance, .selfAdministeredFirstSubstanceAndDidNotDieWithinPeriod, .secondSubstanceAdministeredPerArrangementTerms] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_3_5 { facts := [] } == false

-- calaw-cc-241.2-4-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_4 { facts := [.requesterUnableToSignAndDateRequest, .understandsNatureOfMaidRequest, .signsAndDatesInPresenceOnBehalfAndExpressDirection], ageYears := 18 } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_4 { facts := [], ageYears := 17 } == false

-- calaw-cc-241.2-5-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_5 { facts := [.understandsNatureOfMaidRequest], ageYears := 18 } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_5 { facts := [], ageYears := 17 } == false

-- calaw-cc-241.2-5.1-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_5_1 { facts := [.understandsNatureOfMaidRequest, .providesHealthOrPersonalCareAsPrimaryOccupation, .paidToProvideCareToRequester], ageYears := 18 } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_5_1 { facts := [], ageYears := 17 } == false

-- calaw-cc-241.2-6-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_6 { facts := [] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_6 { facts := [.practitionerConnectedAffectingObjectivity] } == false

-- calaw-cc-241.2-7-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_7 { facts := [.practitionerProvidesMaidToPerson] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_7 { facts := [] } == false

-- calaw-cc-241.2-8-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_8 { facts := [.practitionerPrescribesOrObtainsSubstanceForMaid, .beforeAnyPharmacistDispensesSubstance] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_2_8 { facts := [] } == false

-- calaw-cc-241.2-9-gate
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_2_9.evaluate { hasParticipationOrProvision := true, hasAllegedCompulsionSolelyBySection := true } == true
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_2_9.evaluate { hasParticipationOrProvision := false, hasAllegedCompulsionSolelyBySection := false } == false

-- calaw-cc-241.3-safe-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_3_SAFE { facts := [.practitionerProvidesMaidToPerson, .knowinglyFailsS241_2_3_h] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_3_SAFE { facts := [] } == false

-- calaw-cc-241.31-1-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_1 { facts := [.practitionerReceivesWrittenMaidRequest] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_1 { facts := [] } == false

-- calaw-cc-241.31-1.1-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_1_1 { facts := [.responsibleForPreliminaryS241_2_1Assessments] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_1_1 { facts := [] } == false

-- calaw-cc-241.31-2-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_2 { facts := [.pharmacyTechnicianDispensesSubstanceToAidPractitionerMaid] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_2 { facts := [] } == false

-- calaw-cc-241.31-3-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_3 { facts := [.ministerConsidersRegulationsNecessary, .regsCoverMonitoringProvisionAndCollection, .regsCoverUseAnalysisAndInterpretation, .regsCoverProtectionPublicationAndDisclosure, .regsCoverDisposal, .regsCoverClassExemptionsFromS241_31_1_To_2] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_3 { facts := [] } == false

-- calaw-cc-241.31-3.1-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_3_1 { facts := [.ministerConsultedProvincialHealthRepresentatives, .guidelinesConcernDeathCertificatesWhereMaidProvided] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_3_1 { facts := [] } == false

-- calaw-cc-241.31-4-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_4 { facts := [.pharmacistOrTechKnowinglyFailsS241_31_2] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_4 { facts := [] } == false

-- calaw-cc-241.31-5-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_5 { facts := [.knowinglyContravenesS241_31_3Regulations] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_5 { facts := [] } == false

-- calaw-cc-241.31-6-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_6 { facts := [.ministerPerformingS241_31_3FunctionsOrDuties, .consultationWithDisabilitiesMinisterAppropriate] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_31_6 { facts := [] } == false

-- calaw-cc-241.4-1-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4_1 { facts := [.commitsForgeryInRelationToMaidRequest] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4_1 { facts := [] } == false

-- calaw-cc-241.4-2-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4_2 { facts := [.destroysDocumentRelatingToMaidRequest, .intendsInterfereWithS241_31InfoProvision] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4_2 { facts := [] } == false

-- calaw-cc-241.4-3-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4_3 { facts := [.committedOffence241_4_2] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_241_4_3 { facts := [] } == false

-- calaw-cc-241.4-4-gate
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_4_4.evaluate { hasSubsection241_4_2 := true, hasDocumentUnder321 := true } == true
#guard CaLaw.Semantics.MaidSuicideOrgansMeaning.CC_241_4_4.evaluate { hasSubsection241_4_2 := false, hasDocumentUnder321 := false } == false

-- calaw-cc-242-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_242 { facts := [.isFemalePregnantAndAboutToBeDelivered, .failsToProvideReasonableDeliveryAssistance, .intendsToConcealBirthOfChild, .childDiesNearBirthAsResultOfFailure] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_242 { facts := [] } == false

-- calaw-cc-243-gate
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_243 { facts := [.disposesOfDeadBodyOfChild, .intendsToConcealMotherDeliveredOfChild] } == true
#guard CaLaw.Rules.evalRuleCcMaidCond CaLaw.Rules.MaidSuicideOrgans.rule_CC_243 { facts := [] } == false

-- calaw-cc-438-1-a-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-438-1-b-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-438-1-indictable-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_INDICTABLE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_INDICTABLE.evaluate { p1 := false } == false

-- calaw-cc-438-1-summary-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_SUMMARY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_1_SUMMARY.evaluate { p1 := false } == false

-- calaw-cc-438-2-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_438_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-439-1-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-439-2-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-439-2-a-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_2_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_2_a.evaluate { p1 := false } == false

-- calaw-cc-439-2-b-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_2_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_439_2_b.evaluate { p1 := false } == false

-- calaw-cc-440-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_440.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_440.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-440-a-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_440_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_440_a.evaluate { p1 := false } == false

-- calaw-cc-440-b-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_440_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_440_b.evaluate { p1 := false } == false

-- calaw-cc-441-building-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_BUILDING.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_BUILDING.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-441-severance-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_SEVERANCE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_SEVERANCE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-441-a-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_a.evaluate { p1 := false } == false

-- calaw-cc-441-b-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_441_b.evaluate { p1 := false } == false

-- calaw-cc-442-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_442.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_442.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-443-1-a-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-443-1-b-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-443-1-indictable-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_INDICTABLE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_INDICTABLE.evaluate { p1 := false } == false

-- calaw-cc-443-1-summary-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_SUMMARY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_1_SUMMARY.evaluate { p1 := false } == false

-- calaw-cc-443-2-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-443-2-a-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_2_a.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_2_a.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-443-2-b-gate
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_2_b.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.CcMaritimePropertyBoundariesMeaning.CC_443_2_b.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-672.72-1-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_1.evaluate { hasParty := true, hasDisposition := false, hasPlacementDecision := true, hasProvinceOfDecision := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_1.evaluate { hasParty := false, hasDisposition := false, hasPlacementDecision := false, hasProvinceOfDecision := false } == false

-- calaw-cc-672.72-2-notice-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_2_NOTICE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_2_NOTICE.evaluate { p1 := false } == false

-- calaw-cc-672.72-2-extend-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_2_EXTEND.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_2_EXTEND.evaluate { p1 := false } == false

-- calaw-cc-672.72-3-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_72_3.evaluate { p1 := false } == false

-- calaw-cc-672.73-1-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_73_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_73_1.evaluate { p1 := false } == false

-- calaw-cc-672.73-2-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_73_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_73_2.evaluate { p1 := false } == false

-- calaw-cc-672.74-1-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_1.evaluate { p1 := false } == false

-- calaw-cc-672.74-2-transmit-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_2_TRANSMIT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_2_TRANSMIT.evaluate { p1 := false } == false

-- calaw-cc-672.74-2-time-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_2_TIME.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_2_TIME.evaluate { p1 := false } == false

-- calaw-cc-672.74-3-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_3.evaluate { p1 := false } == false

-- calaw-cc-672.74-4-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.74-5-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_74_5.evaluate { p1 := false } == false

-- calaw-cc-672.75-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_75.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_75.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.76-1-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.76-2-a-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.76-2-a.1-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_a_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_a_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.76-2-b-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_b.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_b.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.76-2-c-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_c.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_c.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.76-2-d-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_d.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_d.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.76-2-e-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_e.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_2_e.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.76-3-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_76_3.evaluate { p1 := false } == false

-- calaw-cc-672.77-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_77.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_77.evaluate { p1 := false } == false

-- calaw-cc-672.78-1-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_1.evaluate { p1 := false } == false

-- calaw-cc-672.78-2-a-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_2_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_2_a.evaluate { p1 := false } == false

-- calaw-cc-672.78-2-b-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_2_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_2_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.78-3-a-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_3_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_3_a.evaluate { p1 := false } == false

-- calaw-cc-672.78-3-b-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_3_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_3_b.evaluate { p1 := false } == false

-- calaw-cc-672.78-3-c-gate
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_3_c.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAppealsMeaning.CC_672_78_3_c.evaluate { p1 := false } == false

-- calaw-cc-672.11-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.11-a-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.11-b-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.11-c-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.11-d-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_d.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_d.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.11-d.1-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_d_dot_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_d_dot_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.11-e-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_e.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_11_e.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.12-1-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_12_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_12_1.evaluate { p1 := false } == false

-- calaw-cc-672.12-2-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_12_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_12_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.12-3-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_12_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_12_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.121-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.121-a-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.121-b-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.121-b-i-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b_i.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b_i.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.121-b-ii-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b_ii.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b_ii.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.121-b-iii-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b_iii.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_b_iii.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.121-c-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_121_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.13-1-a-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_1_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_1_a.evaluate { p1 := false } == false

-- calaw-cc-672.13-1-b-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_1_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_1_b.evaluate { p1 := false } == false

-- calaw-cc-672.13-1-c-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_1_c.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_1_c.evaluate { p1 := false } == false

-- calaw-cc-672.13-2-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_13_2.evaluate { p1 := false } == false

-- calaw-cc-672.14-1-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_14_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_14_1.evaluate { p1 := false } == false

-- calaw-cc-672.14-2-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_14_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_14_2.evaluate { p1 := false } == false

-- calaw-cc-672.14-3-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_14_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_14_3.evaluate { p1 := false } == false

-- calaw-cc-672.15-1-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_15_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_15_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.15-2-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_15_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_15_2.evaluate { p1 := false } == false

-- calaw-cc-672.16-1-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.16-1-a-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.16-1-b-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.16-1-c-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.16-1.1-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.16-1.1-a-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.16-1.1-b-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.16-1.1-c-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_1_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.16-1.2-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_1_dot_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.16-2-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.16-3-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_16_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.17-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_17.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_17.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.18-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_18.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_18.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.19-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_19.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_19.evaluate { p1 := false } == false

-- calaw-cc-672.191-gate
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_191.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderAssessmentOrdersMeaning.CC_672_dot_191.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.1-accused-gate
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_ACCUSED.evaluate { hasSummaryDefendant := false, hasIncludedAccused := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_ACCUSED.evaluate { hasSummaryDefendant := false, hasIncludedAccused := false } == false

-- calaw-cc-672.1-assessment-gate
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_ASSESSMENT.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_ASSESSMENT.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.1-chairperson-gate
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_CHAIRPERSON.evaluate { hasAlternate := true, hasDesignatedUnderPart := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_CHAIRPERSON.evaluate { hasAlternate := false, hasDesignatedUnderPart := false } == false

-- calaw-cc-672.1-court-gate
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_COURT.evaluate { hasSummaryCourt := false, hasOtherIncludedCourt := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_COURT.evaluate { hasSummaryCourt := false, hasOtherIncludedCourt := false } == false

-- calaw-cc-672.1-disposition-gate
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_DISPOSITION.evaluate { hasOrder672_54 := false, hasOrder672_58 := false, hasFinding672_64 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_DISPOSITION.evaluate { hasOrder672_54 := false, hasOrder672_58 := false, hasFinding672_64 := false } == false

-- calaw-cc-672.1-dual-status-gate
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_DUAL_STATUS.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_DUAL_STATUS.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.1-high-risk-gate
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_HIGH_RISK.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_HIGH_RISK.evaluate { p1 := false } == false

-- calaw-cc-672.1-hospital-gate
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_HOSPITAL.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_HOSPITAL.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.1-medical-practitioner-gate
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_MEDICAL_PRACTITIONER.evaluate { hasProvincialEntitlement := true, hasMedicalPractice := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_MEDICAL_PRACTITIONER.evaluate { hasProvincialEntitlement := false, hasMedicalPractice := false } == false

-- calaw-cc-672.1-party-gate
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_PARTY.evaluate { p1 := true, p2 := false, p3 := false, p4 := false, p5 := false, p6 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_PARTY.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false, p6 := false } == false

-- calaw-cc-672.1-placement-gate
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_PLACEMENT.evaluate { hasBoardDecision := true, hasDualStatus := true, hasCustodyLocation := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_PLACEMENT.evaluate { hasBoardDecision := false, hasDualStatus := false, hasCustodyLocation := false } == false

-- calaw-cc-672.1-prescribed-gate
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_PRESCRIBED.evaluate { hasEnglishPrescribedTerm := true, hasRegulation := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_PRESCRIBED.evaluate { hasEnglishPrescribedTerm := false, hasRegulation := false } == false

-- calaw-cc-672.1-review-board-gate
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_REVIEW_BOARD.evaluate { hasEstablished := false, hasDesignated := true, hasProvinceUnder672_38 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_REVIEW_BOARD.evaluate { hasEstablished := false, hasDesignated := false, hasProvinceUnder672_38 := false } == false

-- calaw-cc-672.1-ncr-verdict-gate
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_NCR_VERDICT.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_NCR_VERDICT.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.1-ag-reference-gate
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_AG_REFERENCE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDefinitionsMeaning.CC_672_1_AG_REFERENCE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.81-1-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.81-1.1-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.81-1.2-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_2.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_2.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-672.81-1.3-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_3.evaluate { hasExtendedReview := true, hasIndictable := true, hasViolenceOrAttempt := false, hasEndangermentOrRisk := false, hasSeverePsychologicalDamageOrRisk := false, hasListedSexualOffenceOrAttempt := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_3.evaluate { hasExtendedReview := false, hasIndictable := false, hasViolenceOrAttempt := false, hasEndangermentOrRisk := false, hasSeverePsychologicalDamageOrRisk := false, hasListedSexualOffenceOrAttempt := false } == false

-- calaw-cc-672.81-1.31-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_31.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_31.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.81-1.32-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_32.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_32.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.81-1.4-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_4.evaluate { p1 := false } == false

-- calaw-cc-672.81-1.5-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_1_dot_5.evaluate { p1 := false } == false

-- calaw-cc-672.81-2-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.81-2.1-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_2_dot_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_2_dot_1.evaluate { p1 := false } == false

-- calaw-cc-672.81-3-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_81_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.82-1-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_82_1.evaluate { hasBoard := true, hasDispositionWithinPower := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_82_1.evaluate { hasBoard := false, hasDispositionWithinPower := false } == false

-- calaw-cc-672.82-1.1-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_82_1_dot_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_82_1_dot_1.evaluate { p1 := false } == false

-- calaw-cc-672.82-2-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_82_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_82_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.83-1-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_83_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_83_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.84-1-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.84-2-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.84-3-revoke-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_3_REVOKE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_3_REVOKE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.84-3-disposition-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_3_DISPOSITION.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_3_DISPOSITION.evaluate { p1 := false } == false

-- calaw-cc-672.84-4-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_4.evaluate { p1 := false } == false

-- calaw-cc-672.84-5-send-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_5_SEND.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_5_SEND.evaluate { p1 := false } == false

-- calaw-cc-672.84-5-review-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_5_REVIEW.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_5_REVIEW.evaluate { p1 := false } == false

-- calaw-cc-672.84-6-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_84_6.evaluate { p1 := false } == false

-- calaw-cc-672.85-a-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_85_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_85_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.85-b-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_85_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionReviewsMeaning.CC_672_dot_85_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.54-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54.evaluate { p1 := false } == false

-- calaw-cc-672.54-a-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.54-b-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.54-c-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_54_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.5401-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_5401.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_5401.evaluate { p1 := false } == false

-- calaw-cc-672.541-a-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_541_a.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_541_a.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-672.541-b-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_541_b.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_541_b.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-672.541-c-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_541_c.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_541_c.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-672.542-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542.evaluate { p1 := false } == false

-- calaw-cc-672.542-a-contact-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542_a_CONTACT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542_a_CONTACT.evaluate { p1 := false } == false

-- calaw-cc-672.542-a-place-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542_a_PLACE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542_a_PLACE.evaluate { p1 := false } == false

-- calaw-cc-672.542-b-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_542_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.55-1-direction-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_55_1_DIRECTION.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_55_1_DIRECTION.evaluate { p1 := false } == false

-- calaw-cc-672.55-1-condition-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_55_1_CONDITION.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_55_1_CONDITION.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.56-1-delegation-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_1_DELEGATION.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_1_DELEGATION.evaluate { p1 := false } == false

-- calaw-cc-672.56-1-deeming-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_1_DEEMING.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_1_DEEMING.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.56-1.1-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_1_dot_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_1_dot_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.56-2-a-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_2_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_2_a.evaluate { p1 := false } == false

-- calaw-cc-672.56-2-b-accused-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_2_b_ACCUSED.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_2_b_ACCUSED.evaluate { p1 := false } == false

-- calaw-cc-672.56-2-b-board-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_2_b_BOARD.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_56_2_b_BOARD.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.57-warrant-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_57_WARRANT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_57_WARRANT.evaluate { p1 := false } == false

-- calaw-cc-672.57-form-gate
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_57_FORM.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderDispositionTermsMeaning.CC_672_dot_57_FORM.evaluate { p1 := false } == false

-- calaw-cc-672.9-gate
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_9.evaluate { hasAssessmentOrDispositionProcess := true, hasCanadianExecution := true } == true
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_9.evaluate { hasAssessmentOrDispositionProcess := false, hasCanadianExecution := false } == false

-- calaw-cc-672.91-gate
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_91.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_91.evaluate { p1 := false } == false

-- calaw-cc-672.92-1-gate
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.92-2-gate
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.92-3-gate
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_3.evaluate { p1 := false } == false

-- calaw-cc-672.92-4-gate
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_4.evaluate { p1 := false } == false

-- calaw-cc-672.92-5-gate
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_5.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_92_5.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.93-1-gate
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.93-1.1-gate
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_1_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_1_1.evaluate { p1 := false } == false

-- calaw-cc-672.93-2-gate
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.93-2-notice-gate
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_2_NOTICE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_93_2_NOTICE.evaluate { p1 := false } == false

-- calaw-cc-672.94-gate
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_94.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_94.evaluate { p1 := false } == false

-- calaw-cc-672.94-duty-gate
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_94_DUTY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_94_DUTY.evaluate { p1 := false } == false

-- calaw-cc-672.95-a-gate
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_95_a.evaluate { hasCabinet := true, hasPrescribedMatter := true } == true
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_95_a.evaluate { hasCabinet := false, hasPrescribedMatter := false } == false

-- calaw-cc-672.95-b-gate
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_95_b.evaluate { hasCabinet := true, hasCarryingOutPart := true } == true
#guard CaLaw.Semantics.CcMentalDisorderEnforcementMeaning.CC_672_95_b.evaluate { hasCabinet := false, hasCarryingOutPart := false } == false

-- calaw-cc-672.22-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_22.evaluate { hasAccused := true, hasUnfitnessEstablished := false } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_22.evaluate { hasAccused := false, hasUnfitnessEstablished := false } == false

-- calaw-cc-672.23-1-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_23_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_23_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.23-2-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_23_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_23_2.evaluate { p1 := false } == false

-- calaw-cc-672.24-1-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.24-2-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.24-3-application-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_3_APPLICATION.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_3_APPLICATION.evaluate { p1 := false } == false

-- calaw-cc-672.24-3-taxation-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_3_TAXATION.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_24_3_TAXATION.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.25-1-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_25_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_25_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.25-2-a-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_25_2_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_25_2_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.25-2-b-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_25_2_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_25_2_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.26-a-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_26_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_26_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.26-b-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_26_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_26_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.27-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_27.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_27.evaluate { p1 := false } == false

-- calaw-cc-672.28-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_28.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_28.evaluate { p1 := false } == false

-- calaw-cc-672.29-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_29.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_29.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.3-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.31-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_31.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_31.evaluate { p1 := false } == false

-- calaw-cc-672.32-1-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_32_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_32_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.32-2-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_32_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_32_2.evaluate { p1 := false } == false

-- calaw-cc-672.33-1-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_1.evaluate { p1 := false } == false

-- calaw-cc-672.33-1.1-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_1_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_1_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.33-2-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.33-3-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_3.evaluate { p1 := false } == false

-- calaw-cc-672.33-4-a-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_4_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_4_a.evaluate { p1 := false } == false

-- calaw-cc-672.33-4-b-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_4_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_4_b.evaluate { p1 := false } == false

-- calaw-cc-672.33-5-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_5.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_5.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.33-6-gate
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_6.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderFitnessMeaning.CC_672_33_6.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.51-1-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_1.evaluate { p1 := false } == false

-- calaw-cc-672.51-2-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.51-3-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_3.evaluate { p1 := false } == false

-- calaw-cc-672.51-4-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_4.evaluate { p1 := false } == false

-- calaw-cc-672.51-5-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_5.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_5.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.51-6-a-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_6_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_6_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.51-6-b-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_6_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_6_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.51-7-a-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_7_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_7_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.51-7-b-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_7_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_7_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.51-8-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_8.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_8.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.51-9-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.51-9-a-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.51-9-b-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.51-9-c-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9_c.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_9_c.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.51-10-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_10.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_10.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.51-11-a-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_11_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_11_a.evaluate { p1 := false } == false

-- calaw-cc-672.51-11-b-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_11_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_11_b.evaluate { p1 := false } == false

-- calaw-cc-672.51-12-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_12.evaluate { hasIndependentPower := true, hasCourt := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_51_12.evaluate { hasIndependentPower := false, hasCourt := false } == false

-- calaw-cc-672.52-1-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_52_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_52_1.evaluate { p1 := false } == false

-- calaw-cc-672.52-2-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_52_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_52_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.52-3-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_52_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_52_3.evaluate { p1 := false } == false

-- calaw-cc-672.53-gate
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_53.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHearingRecordsMeaning.CC_672_53.evaluate { p1 := false } == false

-- calaw-cc-672.64-1-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-672.64-1-a-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.64-1-b-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.64-2-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_2.evaluate { p1 := false } == false

-- calaw-cc-672.64-3-detention-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_3_DETENTION.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_3_DETENTION.evaluate { p1 := false } == false

-- calaw-cc-672.64-3-absence-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_3_ABSENCE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_3_ABSENCE.evaluate { p1 := false } == false

-- calaw-cc-672.64-4-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_4.evaluate { p1 := false } == false

-- calaw-cc-672.64-5-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_64_5.evaluate { p1 := false } == false

-- calaw-cc-672.67-1-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_67_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_67_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.67-2-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_67_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_67_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.68-1-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_1.evaluate { hasPublicSafetyMinister := false, hasResponsibleProvincialCorrectionsMinister := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_1.evaluate { hasPublicSafetyMinister := false, hasResponsibleProvincialCorrectionsMinister := false } == false

-- calaw-cc-672.68-2-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.68-3-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_3.evaluate { p1 := false } == false

-- calaw-cc-672.68-4-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_4.evaluate { p1 := false } == false

-- calaw-cc-672.68-5-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_68_5.evaluate { p1 := false } == false

-- calaw-cc-672.69-1-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.69-2-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.69-3-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.69-4-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_69_4.evaluate { p1 := false } == false

-- calaw-cc-672.7-1-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_7_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_7_1.evaluate { p1 := false } == false

-- calaw-cc-672.7-2-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_7_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_7_2.evaluate { p1 := false } == false

-- calaw-cc-672.71-1-service-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_71_1_SERVICE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_71_1_SERVICE.evaluate { p1 := false } == false

-- calaw-cc-672.71-1-confinement-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_71_1_CONFINEMENT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_71_1_CONFINEMENT.evaluate { p1 := false } == false

-- calaw-cc-672.71-2-gate
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_71_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderHighRiskDualStatusMeaning.CC_672_71_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.45-1-own-motion-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_1_OWN_MOTION.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_1_OWN_MOTION.evaluate { p1 := false } == false

-- calaw-cc-672.45-1-application-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_1_APPLICATION.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_1_APPLICATION.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.45-1.1-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_1_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_1_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.45-2-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_45_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.46-1-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_46_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_46_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.46-2-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_46_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_46_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.47-1-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.47-2-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.47-3-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_3.evaluate { p1 := false } == false

-- calaw-cc-672.47-4-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_4.evaluate { p1 := false } == false

-- calaw-cc-672.47-5-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_5.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_47_5.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.48-1-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.48-2-board-referral-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_2_BOARD_REFERRAL.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_2_BOARD_REFERRAL.evaluate { p1 := false } == false

-- calaw-cc-672.48-2-court-verdict-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_2_COURT_VERDICT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_2_COURT_VERDICT.evaluate { p1 := false } == false

-- calaw-cc-672.48-3-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_3.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_48_3.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-672.49-1-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_49_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_49_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.49-2-gate
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_49_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInitialHearingsMeaning.CC_672_49_2.evaluate { p1 := false } == false

-- calaw-cc-672.86-1-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.86-2-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_2.evaluate { p1 := false } == false

-- calaw-cc-672.86-2.1-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_2_dot_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_2_dot_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.86-3-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_3.evaluate { p1 := false } == false

-- calaw-cc-672.86-3-a-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_3_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_3_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.86-3-b-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_3_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_86_3_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.87-a-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_87_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_87_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.87-b-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_87_b.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_87_b.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.88-1-jurisdiction-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_1_JURISDICTION.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_1_JURISDICTION.evaluate { p1 := false } == false

-- calaw-cc-672.88-1-powers-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_1_POWERS.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_1_POWERS.evaluate { p1 := false } == false

-- calaw-cc-672.88-1-duties-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_1_DUTIES.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_1_DUTIES.evaluate { p1 := false } == false

-- calaw-cc-672.88-2-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_88_2.evaluate { p1 := false } == false

-- calaw-cc-672.89-1-jurisdiction-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_1_JURISDICTION.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_1_JURISDICTION.evaluate { p1 := false } == false

-- calaw-cc-672.89-1-powers-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_1_POWERS.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_1_POWERS.evaluate { p1 := false } == false

-- calaw-cc-672.89-1-duties-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_1_DUTIES.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_1_DUTIES.evaluate { p1 := false } == false

-- calaw-cc-672.89-2-gate
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderInterprovincialTransfersMeaning.CC_672_dot_89_2.evaluate { p1 := false } == false

-- calaw-cc-672.501-1-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.501-2-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.501-3-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_3.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_3.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-672.501-4-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.501-5-a-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_5_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_5_a.evaluate { p1 := false } == false

-- calaw-cc-672.501-5-b-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_5_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_5_b.evaluate { p1 := false } == false

-- calaw-cc-672.501-6-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_6.evaluate { p1 := false } == false

-- calaw-cc-672.501-7-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_7.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_7.evaluate { p1 := false } == false

-- calaw-cc-672.501-8-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_8.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_8.evaluate { p1 := false } == false

-- calaw-cc-672.501-9-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_9.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_9.evaluate { p1 := false } == false

-- calaw-cc-672.501-10-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10.evaluate { p1 := false } == false

-- calaw-cc-672.501-10-a-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.501-10-b-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.501-10-c-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_10_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.501-11-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_11.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_11.evaluate { p1 := false } == false

-- calaw-cc-672.501-12-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_12.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_501_12.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.5011-1-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.5011-2-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_2.evaluate { p1 := false } == false

-- calaw-cc-672.5011-3-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.5011-4-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.5011-5-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_5.evaluate { p1 := false } == false

-- calaw-cc-672.5011-6-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_6.evaluate { p1 := false } == false

-- calaw-cc-672.5011-7-gate
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_7.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderPublicationOrdersMeaning.CC_672_5011_7.evaluate { p1 := false } == false

-- calaw-cc-672.2-1-gate
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_1.evaluate { p1 := false } == false

-- calaw-cc-672.2-2-gate
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_2.evaluate { p1 := false } == false

-- calaw-cc-672.2-3-gate
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_3.evaluate { p1 := false } == false

-- calaw-cc-672.2-4-gate
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_2_4.evaluate { p1 := false } == false

-- calaw-cc-672.21-1-gate
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.21-2-gate
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.21-3-gate
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.21-3-a-gate
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.21-3-b-gate
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.21-3-c-gate
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.21-3-d-gate
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_d.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_d.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.21-3-e-gate
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_e.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_e.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.21-3-f-gate
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_f.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_f.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.21-3-g-gate
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_g.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderReportPrivilegeMeaning.CC_672_21_3_g.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.851-1-gate
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.851-2-gate
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_2.evaluate { p1 := false } == false

-- calaw-cc-672.851-3-gate
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_3.evaluate { p1 := false } == false

-- calaw-cc-672.851-4-gate
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_4.evaluate { p1 := false } == false

-- calaw-cc-672.851-5-gate
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_5.evaluate { p1 := false } == false

-- calaw-cc-672.851-6-gate
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_6.evaluate { p1 := false } == false

-- calaw-cc-672.851-7-gate
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_7.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_7.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-672.851-8-gate
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_8.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_8.evaluate { p1 := false } == false

-- calaw-cc-672.851-9-granted-gate
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_9_GRANTED.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_9_GRANTED.evaluate { p1 := false } == false

-- calaw-cc-672.851-9-refused-gate
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_9_REFUSED.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_851_9_REFUSED.evaluate { p1 := false } == false

-- calaw-cc-672.852-1-gate
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_852_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_852_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.852-2-gate
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_852_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderStaysMeaning.CC_672_852_2.evaluate { p1 := false } == false

-- calaw-cc-672.58-treatment-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_58_TREATMENT.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_58_TREATMENT.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.58-noncustodial-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_58_NONCUSTODIAL.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_58_NONCUSTODIAL.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.59-1-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.59-2-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2.evaluate { p1 := false } == false

-- calaw-cc-672.59-2-a-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_a.evaluate { p1 := false } == false

-- calaw-cc-672.59-2-b-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_b.evaluate { p1 := false } == false

-- calaw-cc-672.59-2-c-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_c.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_c.evaluate { p1 := false } == false

-- calaw-cc-672.59-2-d-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_d.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_59_2_d.evaluate { p1 := false } == false

-- calaw-cc-672.6-1-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_6_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_6_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.6-2-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_6_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_6_2.evaluate { p1 := false } == false

-- calaw-cc-672.61-1-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_61_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_61_1.evaluate { p1 := false } == false

-- calaw-cc-672.61-2-ect-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_61_2_ECT.evaluate { hasBrainStimulation := true, hasInducedGeneralisedConvulsions := true, hasTreatment := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_61_2_ECT.evaluate { hasBrainStimulation := false, hasInducedGeneralisedConvulsions := false, hasTreatment := false } == false

-- calaw-cc-672.61-2-psychosurgery-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_61_2_PSYCHOSURGERY.evaluate { hasBrainAccess := true, hasTissueInterruption := false, hasCoveredImplant := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_61_2_PSYCHOSURGERY.evaluate { hasBrainAccess := false, hasTissueInterruption := false, hasCoveredImplant := false } == false

-- calaw-cc-672.62-1-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_62_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_62_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.62-2-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_62_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_62_2.evaluate { p1 := false } == false

-- calaw-cc-672.63-start-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_63_START.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_63_START.evaluate { p1 := false } == false

-- calaw-cc-672.63-duration-gate
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_63_DURATION.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderTreatmentOrdersMeaning.CC_672_63_DURATION.evaluate { p1 := false } == false

-- calaw-cc-672.34-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_34.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_34.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.35-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35.evaluate { p1 := false } == false

-- calaw-cc-672.35-a-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.35-b-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.35-c-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_35_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.36-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_36.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_36.evaluate { p1 := false } == false

-- calaw-cc-672.37-1-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_37_1.evaluate { hasEmploymentForm := true, hasDepartment := false, hasCrownCorporation := false, hasOtherFederalEmployer := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_37_1.evaluate { hasEmploymentForm := false, hasDepartment := false, hasCrownCorporation := false, hasOtherFederalEmployer := false } == false

-- calaw-cc-672.37-2-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_37_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_37_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.37-3-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_37_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_37_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.38-1-establish-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_1_ESTABLISH.evaluate { hasProvince := true, hasEstablishedOrDesignatedBoard := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_1_ESTABLISH.evaluate { hasProvince := false, hasEstablishedOrDesignatedBoard := false } == false

-- calaw-cc-672.38-1-members-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_1_MEMBERS.evaluate { hasBoard := true, hasAtLeastFive := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_1_MEMBERS.evaluate { hasBoard := false, hasAtLeastFive := false } == false

-- calaw-cc-672.38-2-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_2.evaluate { hasReviewBoard := true, hasCorrespondingProvince := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_2.evaluate { hasReviewBoard := false, hasCorrespondingProvince := false } == false

-- calaw-cc-672.38-3-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_38_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.39-psychiatrist-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_39_PSYCHIATRIST.evaluate { hasMember := true, hasProvinciallyAuthorisedPsychiatrist := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_39_PSYCHIATRIST.evaluate { hasMember := false, hasProvinciallyAuthorisedPsychiatrist := false } == false

-- calaw-cc-672.39-other-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_39_OTHER.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_39_OTHER.evaluate { p1 := false } == false

-- calaw-cc-672.4-1-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_4_1.evaluate { hasServingListedJudge := false, hasQualifiedForAppointment := false, hasRetiredListedJudge := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_4_1.evaluate { hasServingListedJudge := false, hasQualifiedForAppointment := false, hasRetiredListedJudge := false } == false

-- calaw-cc-672.4-2-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_4_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_4_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-672.41-1-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_41_1.evaluate { hasChair := true, hasPsychiatrist := true, hasOtherMember := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_41_1.evaluate { hasChair := false, hasPsychiatrist := false, hasOtherMember := false } == false

-- calaw-cc-672.41-2-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_41_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_41_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.42-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_42.evaluate { hasPresentAndVoting := true, hasMajority := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_42.evaluate { hasPresentAndVoting := false, hasMajority := false } == false

-- calaw-cc-672.43-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_43.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_43.evaluate { p1 := false } == false

-- calaw-cc-672.44-1-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_1.evaluate { p1 := false } == false

-- calaw-cc-672.44-2-application-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_2_APPLICATION.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_2_APPLICATION.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-672.44-2-publication-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_2_PUBLICATION.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_2_PUBLICATION.evaluate { p1 := false } == false

-- calaw-cc-672.44-3-regulate-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_3_REGULATE.evaluate { hasCabinet := true, hasBoardPracticeOrProcedure := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_3_REGULATE.evaluate { hasCabinet := false, hasBoardPracticeOrProcedure := false } == false

-- calaw-cc-672.44-3-priority-gate
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_3_PRIORITY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMentalDisorderVerdictsBoardsMeaning.CC_672_dot_44_3_PRIORITY.evaluate { p1 := false } == false

-- calaw-cc-428-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_428.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_428.evaluate { p1 := false } == false

-- calaw-cc-429-1-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-429-2-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-429-3-a-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_3_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_3_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-429-3-b-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_3_b.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_429_3_b.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-430-1-a-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-1-b-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-1-c-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-1-d-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_d.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_d.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-1.1-a-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-1.1-b-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-1.1-c-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-1.1-d-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_d.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_1_dot_1_d.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-2-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_2.evaluate { p1 := false } == false

-- calaw-cc-430-3-a-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_3_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_3_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-3-b-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_3_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_3_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-4-a-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-4-b-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-4.1-a-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_1_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_1_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-430-4.1-b-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_1_b.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_1_b.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-430-4.101-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101.evaluate { p1 := false } == false

-- calaw-cc-430-4.101-a-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_a.evaluate { p1 := false } == false

-- calaw-cc-430-4.101-b-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_b.evaluate { p1 := false } == false

-- calaw-cc-430-4.101-c-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_c.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_c.evaluate { p1 := false } == false

-- calaw-cc-430-4.101-d-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_d.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_101_d.evaluate { p1 := false } == false

-- calaw-cc-430-4.11-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11.evaluate { p1 := false } == false

-- calaw-cc-430-4.11-a-i-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_a_i.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_a_i.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-4.11-a-ii-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_a_ii.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_a_ii.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-4.11-a-iii-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_a_iii.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_a_iii.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-4.11-b-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-4.11-c-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_11_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-4.2-a-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_2_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_2_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-4.2-b-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_2_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_4_dot_2_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-5-a-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-5-b-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-5.1-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_dot_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_dot_1.evaluate { p1 := false } == false

-- calaw-cc-430-5.1-a-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_dot_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_dot_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-5.1-b-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_dot_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_5_dot_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-430-6-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6.evaluate { p1 := false } == false

-- calaw-cc-430-6-a-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6_a.evaluate { p1 := false } == false

-- calaw-cc-430-6-b-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6_b.evaluate { p1 := false } == false

-- calaw-cc-430-6-c-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6_c.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_6_c.evaluate { p1 := false } == false

-- calaw-cc-430-7-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_7.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_7.evaluate { p1 := false } == false

-- calaw-cc-430-8-gate
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_8.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcMischiefGeneralMeaning.CC_430_8.evaluate { p1 := false } == false

-- calaw-cc-229-a-i-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_229_a_i { facts := [.isCulpableHomicide, .meansToCauseDeath] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_229_a_i { facts := [] } == false

-- calaw-cc-229-a-ii-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_229_a_ii { facts := [.isCulpableHomicide, .meansToCauseBodilyHarm, .knowsBodilyHarmLikelyToCauseDeath, .recklessWhetherDeathEnsues] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_229_a_ii { facts := [] } == false

-- calaw-cc-229-b-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_229_b { facts := [.isCulpableHomicide, .meansToCauseBodilyHarm, .knowsBodilyHarmLikelyToCauseDeath, .recklessWhetherDeathEnsues, .causesDeathOfAnotherHumanBeingByAccidentOrMistake] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_229_b { facts := [] } == false

-- calaw-cc-229-c-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_229_c { facts := [.isCulpableHomicide, .actsForUnlawfulObject, .doesAnythingKnownLikelyToCauseDeath, .therebyCausesDeathOfHumanBeing] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_229_c { facts := [] } == false

-- calaw-cc-231-1-gate
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_231_1.evaluate { hasMurder := true, hasFirstDegree := false, hasSecondDegree := true } == true
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_231_1.evaluate { hasMurder := false, hasFirstDegree := false, hasSecondDegree := false } == false

-- calaw-cc-231-2-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_2 { facts := [.isMurder, .isPlannedAndDeliberate] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_2 { facts := [] } == false

-- calaw-cc-231-3-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_3 { facts := [.isMurder, .committedUnderArrangementForMoneyOrValueToPassOrPromised, .considerationForCounsellingActCausingOrAssistingDeath] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_3 { facts := [] } == false

-- calaw-cc-231-4-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_4 { facts := [.isMurder, .victimWorkingInPrisonWithAuthorityPermission, .victimActingInCourseOfPrisonWork] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_4 { facts := [] } == false

-- calaw-cc-231-5-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_5 { facts := [.isMurder, .whileCommittingOrAttemptingS279_1HostageTaking] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_5 { facts := [] } == false

-- calaw-cc-231-5.1-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_5_1 { facts := [.isMurder, .motivatedByHateOnListedGround] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_5_1 { facts := [] } == false

-- calaw-cc-231-6-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_6 { facts := [.isMurder, .whileCommittingOrAttemptingS264CriminalHarassment, .intentToCauseFearForVictimOrKnownPersonsSafety] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_6 { facts := [] } == false

-- calaw-cc-231-6.01-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_6_01 { facts := [.isMurder, .whileCommittingOrAttemptingFederalIndictableOffence, .offenceActOrOmissionConstitutesTerroristActivity] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_6_01 { facts := [] } == false

-- calaw-cc-231-6.1-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_6_1 { facts := [.isMurder, .whileCommittingOrAttemptingFederalIndictableOffence, .committedForBenefitDirectionOrAssociationWithCriminalOrg] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_6_1 { facts := [] } == false

-- calaw-cc-231-6.2-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_6_2 { facts := [.isMurder, .whileCommittingOrAttemptingS423_1Intimidation] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_6_2 { facts := [] } == false

-- calaw-cc-231-7-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_7 { facts := [.isMurder] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_231_7 { facts := [] } == false

-- calaw-cc-232-1-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_232_1 { facts := [.culpableHomicideWouldOtherwiseBeMurder, .committedInHeatOfPassionCausedBySuddenProvocation] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_232_1 { facts := [] } == false

-- calaw-cc-232-2-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_232_2 { facts := [.victimConductConstitutesCriminalCodeIndictableOffence, .sufficientToDepriveOrdinaryPersonOfSelfControl, .accusedActedOnSuddenBeforePassionCooled], victimOffenceMaxYears := 5 } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_232_2 { facts := [], victimOffenceMaxYears := 4 } == false

-- calaw-cc-232-3-gate
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_232_3.evaluate { hasVictimProvocationQuestion := false, hasLossOfSelfControlQuestion := true } == true
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_232_3.evaluate { hasVictimProvocationQuestion := false, hasLossOfSelfControlQuestion := false } == false

-- calaw-cc-232-3-noprov-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_232_3_NOPROV { facts := [.accusedIncitedVictimToProvideExcuseForDeathOrBodilyHarm] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_232_3_NOPROV { facts := [] } == false

-- calaw-cc-232-4-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_232_4 { facts := [.culpableHomicideWouldOtherwiseBeMurder, .committedByPersonBeingArrestedIllegally] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_232_4 { facts := [] } == false

-- calaw-cc-233-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_233 { facts := [.femaleCausesDeathOfNewlyBornChildByWilfulActOrOmission, .notFullyRecoveredFromEffectsOfGivingBirth, .mindDisturbedByReasonOfLactationConsequentOnBirth] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_233 { facts := [] } == false

-- calaw-cc-234-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_234 { facts := [.isCulpableHomicide] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_234 { facts := [] } == false

-- calaw-cc-235-2-gate
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_235_2.evaluate { hasPartXXIII := true, hasLifeSentence235 := true, hasFirstDegree := false, hasSecondDegree := true } == true
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_235_2.evaluate { hasPartXXIII := false, hasLifeSentence235 := false, hasFirstDegree := false, hasSecondDegree := false } == false

-- calaw-cc-236-1-gate
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_236_1.evaluate { hasManslaughter := true, hasIndictableRoute := true } == true
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_236_1.evaluate { hasManslaughter := false, hasIndictableRoute := false } == false

-- calaw-cc-236-1-a-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_236_1_a { facts := [.anyFirearmUsed] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_236_1_a { facts := [] } == false

-- calaw-cc-236-1-b-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_236_1_b { facts := [] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_236_1_b { facts := [.anyFirearmUsed] } == false

-- calaw-cc-236-2-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_236_2 { facts := [.committedManslaughter, .motivatedByHateOnListedGround] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_236_2 { facts := [] } == false

-- calaw-cc-237-gate
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_237.evaluate { hasInfanticide := true, hasIndictmentWithinFiveYears := false, hasSummary := true } == true
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_237.evaluate { hasInfanticide := false, hasIndictmentWithinFiveYears := false, hasSummary := false } == false

-- calaw-cc-238-1-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_238_1 { facts := [.causesDeathInActOfBirthOfChildNotYetHumanBeing, .mannerWouldBeMurderIfChildWereHumanBeing] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_238_1 { facts := [] } == false

-- calaw-cc-238-2-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_238_2 { facts := [.causesDeathByMeansInGoodFaithConsideredNecessaryToPreserveMotherLife] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_238_2 { facts := [] } == false

-- calaw-cc-239-1-gate
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_239_1.evaluate { hasAttemptedMurder := true, hasIndictableRoute := true } == true
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_239_1.evaluate { hasAttemptedMurder := false, hasIndictableRoute := false } == false

-- calaw-cc-239-1-a-i-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_1_a_i { facts := [.anyFirearmUsed, .committedForBenefitDirectionOrAssociationWithCriminalOrg] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_1_a_i { facts := [] } == false

-- calaw-cc-239-1-a-ii-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_1_a_ii { facts := [.anyFirearmUsed, .committedForBenefitDirectionOrAssociationWithCriminalOrg, .isSecondOrSubsequentOffenceUnderS239_2] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_1_a_ii { facts := [] } == false

-- calaw-cc-239-1-a.1-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_1_a_1 { facts := [.anyFirearmUsed] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_1_a_1 { facts := [] } == false

-- calaw-cc-239-1-b-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_1_b { facts := [] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_1_b { facts := [.restrictedOrProhibitedFirearmUsed] } == false

-- calaw-cc-239-2-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_2 { facts := [.earlierConvictionUnderS220_236_272_273_279_1_Or_279pt1_344_Or_346, .firearmUsedInEarlierPredicateOffence] } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_2 { facts := [] } == false

-- calaw-cc-239-2-lapse-gate
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_2_LAPSE { yearsElapsedNonCustody := 10 } == true
#guard CaLaw.Rules.evalRuleCcMurderCond CaLaw.Rules.MurderManslaughter.rule_CC_239_2_LAPSE { yearsElapsedNonCustody := 9 } == false

-- calaw-cc-239-3-gate
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_239_3.evaluate { hasRepeatAttemptInquiry := true, hasConvictionSequenceMet := true } == true
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_239_3.evaluate { hasRepeatAttemptInquiry := false, hasConvictionSequenceMet := false } == false

-- calaw-cc-240-gate
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_240.evaluate { hasAccessoryAfterFact := true, hasMurder := true } == true
#guard CaLaw.Semantics.MurderManslaughterMeaning.CC_240.evaluate { hasAccessoryAfterFact := false, hasMurder := false } == false

-- calaw-cc-431-offence-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_OFFENCE.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_OFFENCE.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-431-penalty-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_PENALTY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_PENALTY.evaluate { p1 := false } == false

-- calaw-cc-431.1-offence-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_1_OFFENCE.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_1_OFFENCE.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-431.1-penalty-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_1_PENALTY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_1_PENALTY.evaluate { p1 := false } == false

-- calaw-cc-431.2-1-device-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_DEVICE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_DEVICE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-431.2-1-infrastructure-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_INFRASTRUCTURE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_INFRASTRUCTURE.evaluate { p1 := false } == false

-- calaw-cc-431.2-1-military-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_MILITARY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_MILITARY.evaluate { p1 := false } == false

-- calaw-cc-431.2-1-public-use-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_PUBLIC_USE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_PUBLIC_USE.evaluate { p1 := false } == false

-- calaw-cc-431.2-1-public-transport-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_PUBLIC_TRANSPORT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_1_PUBLIC_TRANSPORT.evaluate { p1 := false } == false

-- calaw-cc-431.2-2-harm-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_2_HARM.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_2_HARM.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-431.2-2-destruction-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_2_DESTRUCTION.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_2_DESTRUCTION.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-431.2-2-penalty-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_2_PENALTY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_2_PENALTY.evaluate { p1 := false } == false

-- calaw-cc-431.2-3-armed-conflict-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_3_ARMED_CONFLICT.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_3_ARMED_CONFLICT.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-431.2-3-official-duties-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_3_OFFICIAL_DUTIES.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_431_dot_2_3_OFFICIAL_DUTIES.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-432-1-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-432-1-a-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_1_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_1_a.evaluate { p1 := false } == false

-- calaw-cc-432-1-b-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_1_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_1_b.evaluate { p1 := false } == false

-- calaw-cc-432-2-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-432-2-a-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_2_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_2_a.evaluate { p1 := false } == false

-- calaw-cc-432-2-b-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_2_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_2_b.evaluate { p1 := false } == false

-- calaw-cc-432-3-forfeiture-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_3_FORFEITURE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_3_FORFEITURE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-432-3-disposal-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_3_DISPOSAL.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_3_DISPOSAL.evaluate { p1 := false } == false

-- calaw-cc-432-4-gate
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcPartXiProtectedPremisesRecordingMeaning.CC_432_4.evaluate { p1 := false } == false

-- calaw-cc-770-1-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-770-2-send-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_2_SEND.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_2_SEND.evaluate { p1 := false } == false

-- calaw-cc-770-2-keep-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_2_KEEP.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_2_KEEP.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-770-3-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_3.evaluate { p1 := false } == false

-- calaw-cc-770-4-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_770_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-771-1-a-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_1_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_1_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-771-1-b-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_1_b.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_1_b.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-771-2-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-771-3-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3.evaluate { p1 := false } == false

-- calaw-cc-771-3.1-file-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3_dot_1_FILE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3_dot_1_FILE.evaluate { p1 := false } == false

-- calaw-cc-771-3.1-issue-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3_dot_1_ISSUE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3_dot_1_ISSUE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-771-3.1-deliver-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3_dot_1_DELIVER.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_3_dot_1_DELIVER.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-771-4-no-writ-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_4_NO_WRIT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_4_NO_WRIT.evaluate { p1 := false } == false

-- calaw-cc-771-4-transfer-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_4_TRANSFER.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_771_4_TRANSFER.evaluate { p1 := false } == false

-- calaw-cc-772-1-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_772_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_772_1.evaluate { p1 := false } == false

-- calaw-cc-772-2-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_772_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_772_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-773-1-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-773-2-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_2.evaluate { p1 := false } == false

-- calaw-cc-773-3-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_3.evaluate { p1 := false } == false

-- calaw-cc-773-3-a-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_3_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_3_a.evaluate { p1 := false } == false

-- calaw-cc-773-3-b-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_3_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_3_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-773-4-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_4.evaluate { p1 := false } == false

-- calaw-cc-773-5-gate
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecognizancesDefaultEnforcementMeaning.CC_773_5.evaluate { p1 := false } == false

-- calaw-cc-278.29-1-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_29_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_29_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-278.29-2-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_29_2.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_29_2.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-278.29-3-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_29_3.evaluate { hasAdmissibilityInquiry := true, hasRelevantListedCircumstance := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_29_3.evaluate { hasAdmissibilityInquiry := false, hasRelevantListedCircumstance := false } == false

-- calaw-cc-278.3-1-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_1.evaluate { hasAccused := false, hasOnBehalf := true, hasAdmissibilityApplication := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_1.evaluate { hasAccused := false, hasOnBehalf := false, hasAdmissibilityApplication := false } == false

-- calaw-cc-278.3-2-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_2.evaluate { hasApplication := true, hasWritten := true, hasSupportingAffidavit := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_2.evaluate { hasApplication := false, hasWritten := false, hasSupportingAffidavit := false } == false

-- calaw-cc-278.3-3-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_3.evaluate { hasApplicationAndAffidavit := true, hasRequiredRecipient := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_3.evaluate { hasApplicationAndAffidavit := false, hasRequiredRecipient := false } == false

-- calaw-cc-278.3-4-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_4.evaluate { hasApplicationConsideration := true, hasJuryExcluded := true, hasPublicExcluded := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_4.evaluate { hasApplicationConsideration := false, hasJuryExcluded := false, hasPublicExcluded := false } == false

-- calaw-cc-278.3-5-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_5.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_5.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-278.3-6-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_3_6.evaluate { p1 := false } == false

-- calaw-cc-278.31-1-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_1.evaluate { hasHearing := true, hasJuryOrPublic := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_1.evaluate { hasHearing := false, hasJuryOrPublic := false } == false

-- calaw-cc-278.31-2-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_2.evaluate { hasComplainant := true, hasAdmissibilityHearing := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_2.evaluate { hasComplainant := false, hasAdmissibilityHearing := false } == false

-- calaw-cc-278.31-3-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_3.evaluate { p1 := false } == false

-- calaw-cc-278.31-4-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_4.evaluate { hasHearingConcluded := true, hasAdmissibilityDecision := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_4.evaluate { hasHearingConcluded := false, hasAdmissibilityDecision := false } == false

-- calaw-cc-278.31-5-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_5.evaluate { hasReasonsGiven := true, hasRecordOrWrittenReasons := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_31_5.evaluate { hasReasonsGiven := false, hasRecordOrWrittenReasons := false } == false

-- calaw-cc-278.32-1-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_32_1.evaluate { hasCoveredApplicationOrHearingContent := true, hasPublicationOrTransmission := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_32_1.evaluate { hasCoveredApplicationOrHearingContent := false, hasPublicationOrTransmission := false } == false

-- calaw-cc-278.32-1.1-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_32_1_1.evaluate { hasJusticeAdministrationWithoutCommunityAim := false, hasPermittedPersonalDisclosure := false, hasOtherStatutoryException := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_32_1_1.evaluate { hasJusticeAdministrationWithoutCommunityAim := false, hasPermittedPersonalDisclosure := false, hasOtherStatutoryException := false } == false

-- calaw-cc-278.32-2-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_32_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_32_2.evaluate { p1 := false } == false

-- calaw-cc-278.33-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_33.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_33.evaluate { p1 := false } == false

-- calaw-cc-278.34-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_34.evaluate { hasAppeal675Or676 := true, hasAdmissibilityDetermination := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_34.evaluate { hasAppeal675Or676 := false, hasAdmissibilityDetermination := false } == false

-- calaw-cc-278.35-1-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_1.evaluate { hasProsecutorAndAccused := true, hasComplainantOrWitness := true, hasJointApplication := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_1.evaluate { hasProsecutorAndAccused := false, hasComplainantOrWitness := false, hasJointApplication := false } == false

-- calaw-cc-278.35-2-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_2.evaluate { hasJointApplication := true, hasWritten := true, hasSignedByRequiredParties := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_2.evaluate { hasJointApplication := false, hasWritten := false, hasSignedByRequiredParties := false } == false

-- calaw-cc-278.35-3-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_3.evaluate { hasJointApplication := true, hasFilingWithCourt := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_3.evaluate { hasJointApplication := false, hasFilingWithCourt := false } == false

-- calaw-cc-278.35-4-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_4.evaluate { hasJointApplication := true, hasClosedConsideration := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_4.evaluate { hasJointApplication := false, hasClosedConsideration := false } == false

-- calaw-cc-278.35-5-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_5.evaluate { hasAdmissibleRecord := true, hasJudicialSatisfaction := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_5.evaluate { hasAdmissibleRecord := false, hasJudicialSatisfaction := false } == false

-- calaw-cc-278.35-6-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_6.evaluate { p1 := false } == false

-- calaw-cc-278.35-7-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_7.evaluate { hasJointProcedure := true, hasTherapeuticRecord := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_7.evaluate { hasJointProcedure := false, hasTherapeuticRecord := false } == false

-- calaw-cc-278.35-8-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_8.evaluate { hasJointProcedure := true, hasComplainant := false, hasWitness := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_35_8.evaluate { hasJointProcedure := false, hasComplainant := false, hasWitness := false } == false

-- calaw-cc-278.36-1-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_36_1.evaluate { hasJointApplicationContent := true, hasPublishBroadcastTransmit := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_36_1.evaluate { hasJointApplicationContent := false, hasPublishBroadcastTransmit := false } == false

-- calaw-cc-278.36-1.1-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_36_1_1.evaluate { hasJusticeAdministrationWithoutCommunityAim := false, hasPermittedPersonalDisclosure := false, hasOtherStatutoryException := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_36_1_1.evaluate { hasJusticeAdministrationWithoutCommunityAim := false, hasPermittedPersonalDisclosure := false, hasOtherStatutoryException := false } == false

-- calaw-cc-278.36-2-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_36_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_36_2.evaluate { p1 := false } == false

-- calaw-cc-278.37-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_37.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_37.evaluate { p1 := false } == false

-- calaw-cc-278.38-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_38.evaluate { hasAppeal675Or676 := true, hasJointDetermination := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_38.evaluate { hasAppeal675Or676 := false, hasJointDetermination := false } == false

-- calaw-cc-278.98-1-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_1.evaluate { p1 := false } == false

-- calaw-cc-278.98-2-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_2.evaluate { p1 := false } == false

-- calaw-cc-278.98-3-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_3.evaluate { hasReasonsUnder278_98 := true, hasEnteredOrWritten := true } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_3.evaluate { hasReasonsUnder278_98 := false, hasEnteredOrWritten := false } == false

-- calaw-cc-278.98-4-gate
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_4.evaluate { hasJudge := true, hasJury := false } == true
#guard CaLaw.Semantics.RecordsAdmissibilityMeaning.r_CC_278_98_4.evaluate { hasJudge := false, hasJury := false } == false

-- calaw-cc-278.1-rec-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_1_REC.evaluate { hasPersonalInformation := true, hasReasonablePrivacyExpectation := true, hasExcludedInvestigativeRecord := false } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_1_REC.evaluate { hasPersonalInformation := false, hasReasonablePrivacyExpectation := false, hasExcludedInvestigativeRecord := false } == false

-- calaw-cc-278.1-trec-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_1_TREC.evaluate { hasRecord := true, hasTherapeuticPurpose := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_1_TREC.evaluate { hasRecord := false, hasTherapeuticPurpose := false } == false

-- calaw-cc-278.11-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_11_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_11_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-278.11-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_11_2.evaluate { hasProsecutor := false, hasAccused := false } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_11_2.evaluate { hasProsecutor := false, hasAccused := true } == false

-- calaw-cc-278.12-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_1.evaluate { p1 := false } == false

-- calaw-cc-278.12-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_2.evaluate { hasThirdPartyApplication := true, hasOtherProceeding := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_2.evaluate { hasThirdPartyApplication := false, hasOtherProceeding := false } == false

-- calaw-cc-278.12-3-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_3.evaluate { hasThirdPartyApplication := true, hasWritten := true, hasRequiredParticulars := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_3.evaluate { hasThirdPartyApplication := false, hasWritten := false, hasRequiredParticulars := false } == false

-- calaw-cc-278.12-4-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_4.evaluate { hasListedAssertions := true, hasFurtherGrounds := false } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_4.evaluate { hasListedAssertions := false, hasFurtherGrounds := false } == false

-- calaw-cc-278.12-5-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_5.evaluate { hasThirdPartyApplication := true, hasRequiredServiceRecipient := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_5.evaluate { hasThirdPartyApplication := false, hasRequiredServiceRecipient := false } == false

-- calaw-cc-278.12-6-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_6.evaluate { hasThirdPartyApplication := true, hasAdditionalServiceOrder := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_6.evaluate { hasThirdPartyApplication := false, hasAdditionalServiceOrder := false } == false

-- calaw-cc-278.12-7-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_7.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_12_7.evaluate { p1 := false } == false

-- calaw-cc-278.13-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_1.evaluate { hasProductionReviewDecision := true, hasInCamera := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_1.evaluate { hasProductionReviewDecision := false, hasInCamera := false } == false

-- calaw-cc-278.13-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_2.evaluate { hasHolder := false, hasComplainant := false, hasWitness := false, hasAffectedPerson := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_2.evaluate { hasHolder := false, hasComplainant := false, hasWitness := false, hasAffectedPerson := false } == false

-- calaw-cc-278.13-3-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_3.evaluate { p1 := false } == false

-- calaw-cc-278.13-4-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_4.evaluate { hasCoveredParticipant := true, hasHearingParticipation := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_13_4.evaluate { hasCoveredParticipant := false, hasHearingParticipation := false } == false

-- calaw-cc-278.14-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_14_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_14_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-278.14-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_14_2.evaluate { hasReviewProductionDecision := true, hasRelevantStatutoryFactors := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_14_2.evaluate { hasReviewProductionDecision := false, hasRelevantStatutoryFactors := false } == false

-- calaw-cc-278.15-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_15_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_15_1.evaluate { p1 := false } == false

-- calaw-cc-278.15-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_15_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_15_2.evaluate { p1 := false } == false

-- calaw-cc-278.15-3-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_15_3.evaluate { hasSecondHearing := true, hasParticipationProtections := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_15_3.evaluate { hasSecondHearing := false, hasParticipationProtections := false } == false

-- calaw-cc-278.16-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-278.16-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-278.16-3-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_3.evaluate { hasAccusedProductionDecision := true, hasRelevantStatutoryFactors := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_3.evaluate { hasAccusedProductionDecision := false, hasRelevantStatutoryFactors := false } == false

-- calaw-cc-278.16-4-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_4.evaluate { p1 := false } == false

-- calaw-cc-278.16-5-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_5.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_5.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-278.16-6-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_6.evaluate { hasProducedUnder278_16 := true, hasProposedOtherProceeding := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_6.evaluate { hasProducedUnder278_16 := false, hasProposedOtherProceeding := false } == false

-- calaw-cc-278.16-7-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_7.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_16_7.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-278.17-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_17_1.evaluate { hasOrderProduction := false, hasRefuseProduction := true, hasReasonsRequiredAtStage := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_17_1.evaluate { hasOrderProduction := false, hasRefuseProduction := false, hasReasonsRequiredAtStage := false } == false

-- calaw-cc-278.17-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_17_2.evaluate { hasProductionReasons := true, hasEnteredOrWritten := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_17_2.evaluate { hasProductionReasons := false, hasEnteredOrWritten := false } == false

-- calaw-cc-278.18-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_18_1.evaluate { hasApplicationOrProtectedEvidence := true, hasDissemination := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_18_1.evaluate { hasApplicationOrProtectedEvidence := false, hasDissemination := false } == false

-- calaw-cc-278.18-1.1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_18_1_1.evaluate { hasJusticeAdministrationWithoutCommunityAim := false, hasLawfulPersonalDisclosure := false, hasOtherListedException := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_18_1_1.evaluate { hasJusticeAdministrationWithoutCommunityAim := false, hasLawfulPersonalDisclosure := false, hasOtherListedException := false } == false

-- calaw-cc-278.18-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_18_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_18_2.evaluate { p1 := false } == false

-- calaw-cc-278.19-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_19.evaluate { hasAppeal675Or676 := true, hasProductionDecision := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_19.evaluate { hasAppeal675Or676 := false, hasProductionDecision := false } == false

-- calaw-cc-278.2-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-278.2-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_2.evaluate { hasIntendsToAdduce := false, hasDirectlyRelatedRecord := false, hasOtherPermittedCategory := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_2.evaluate { hasIntendsToAdduce := false, hasDirectlyRelatedRecord := false, hasOtherPermittedCategory := false } == false

-- calaw-cc-278.2-3-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_3.evaluate { p1 := false } == false

-- calaw-cc-278.2-4-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_4.evaluate { hasProsecutorProduced := true, hasAdmissibilityRegime := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_2_4.evaluate { hasProsecutorProduced := false, hasAdmissibilityRegime := false } == false

-- calaw-cc-278.21-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_1.evaluate { p1 := false } == false

-- calaw-cc-278.21-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_2.evaluate { hasProsecutorRecordApplication := true, hasOtherProceeding := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_2.evaluate { hasProsecutorRecordApplication := false, hasOtherProceeding := false } == false

-- calaw-cc-278.21-3-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_3.evaluate { hasProsecutorRecordApplication := true, hasWritten := true, hasRequiredParticulars := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_3.evaluate { hasProsecutorRecordApplication := false, hasWritten := false, hasRequiredParticulars := false } == false

-- calaw-cc-278.21-4-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_4.evaluate { hasListedAssertions := true, hasFurtherGrounds := false } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_4.evaluate { hasListedAssertions := false, hasFurtherGrounds := false } == false

-- calaw-cc-278.21-5-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_5.evaluate { hasProsecutorRecordApplication := true, hasRequiredServiceRecipient := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_5.evaluate { hasProsecutorRecordApplication := false, hasRequiredServiceRecipient := false } == false

-- calaw-cc-278.21-6-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_6.evaluate { hasProsecutorRecordApplication := true, hasAdditionalServiceOrder := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_6.evaluate { hasProsecutorRecordApplication := false, hasAdditionalServiceOrder := false } == false

-- calaw-cc-278.21-7-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_7.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_21_7.evaluate { p1 := false } == false

-- calaw-cc-278.22-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_1.evaluate { hasProsecutorProductionReview := true, hasInCamera := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_1.evaluate { hasProsecutorProductionReview := false, hasInCamera := false } == false

-- calaw-cc-278.22-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_2.evaluate { hasComplainant := false, hasWitness := false, hasAffectedPerson := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_2.evaluate { hasComplainant := false, hasWitness := false, hasAffectedPerson := false } == false

-- calaw-cc-278.22-3-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_3.evaluate { p1 := false } == false

-- calaw-cc-278.22-4-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_4.evaluate { hasCoveredParticipant := true, hasHearingParticipation := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_22_4.evaluate { hasCoveredParticipant := false, hasHearingParticipation := false } == false

-- calaw-cc-278.23-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_23_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_23_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-278.23-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_23_2.evaluate { hasProsecutorReviewDecision := true, hasRelevantFactors := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_23_2.evaluate { hasProsecutorReviewDecision := false, hasRelevantFactors := false } == false

-- calaw-cc-278.24-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_24_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_24_1.evaluate { p1 := false } == false

-- calaw-cc-278.24-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_24_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_24_2.evaluate { p1 := false } == false

-- calaw-cc-278.24-3-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_24_3.evaluate { hasSecondHearing := true, hasParticipationProtections := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_24_3.evaluate { hasSecondHearing := false, hasParticipationProtections := false } == false

-- calaw-cc-278.25-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-278.25-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-278.25-3-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_3.evaluate { hasProductionToAccused := true, hasRelevantFactors := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_3.evaluate { hasProductionToAccused := false, hasRelevantFactors := false } == false

-- calaw-cc-278.25-4-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_4.evaluate { p1 := false } == false

-- calaw-cc-278.25-5-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_5.evaluate { hasProducedUnder278_25 := true, hasProposedOtherProceeding := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_5.evaluate { hasProducedUnder278_25 := false, hasProposedOtherProceeding := false } == false

-- calaw-cc-278.25-6-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_6.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_25_6.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-278.26-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_26_1.evaluate { hasOrderProduction := false, hasRefuseProduction := true, hasReasonsRequiredAtStage := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_26_1.evaluate { hasOrderProduction := false, hasRefuseProduction := false, hasReasonsRequiredAtStage := false } == false

-- calaw-cc-278.26-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_26_2.evaluate { hasProductionReasons := true, hasEnteredOrWritten := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_26_2.evaluate { hasProductionReasons := false, hasEnteredOrWritten := false } == false

-- calaw-cc-278.27-1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_27_1.evaluate { hasProtectedContent := true, hasDissemination := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_27_1.evaluate { hasProtectedContent := false, hasDissemination := false } == false

-- calaw-cc-278.27-1.1-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_27_1_1.evaluate { hasJusticeAdministrationWithoutCommunityAim := false, hasLawfulPersonalDisclosure := false, hasOtherListedException := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_27_1_1.evaluate { hasJusticeAdministrationWithoutCommunityAim := false, hasLawfulPersonalDisclosure := false, hasOtherListedException := false } == false

-- calaw-cc-278.27-2-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_27_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_27_2.evaluate { p1 := false } == false

-- calaw-cc-278.28-gate
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_28.evaluate { hasAppeal675Or676 := true, hasProductionDecision := true } == true
#guard CaLaw.Semantics.RecordsProductionMeaning.r_CC_278_28.evaluate { hasAppeal675Or676 := false, hasProductionDecision := false } == false

-- calaw-cc-715-3-court-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_court.evaluate { hasSuperiorCriminalCourt := true, hasAppealCourt := false } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_court.evaluate { hasSuperiorCriminalCourt := false, hasAppealCourt := false } == false

-- calaw-cc-715-3-offence-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_offence.evaluate { hasOffence := true, hasListedInSchedule := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_offence.evaluate { hasOffence := false, hasListedInSchedule := false } == false

-- calaw-cc-715-3-organization-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_organization.evaluate { hasOrganisationUnderTwo := true, hasPublicBody := false, hasTradeUnion := false, hasMunicipality := false } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_organization.evaluate { hasOrganisationUnderTwo := false, hasPublicBody := false, hasTradeUnion := false, hasMunicipality := false } == false

-- calaw-cc-715-3-agreement-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_agreement.evaluate { hasProsecutorAndOrganisation := true, hasComplianceForStay := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_agreement.evaluate { hasProsecutorAndOrganisation := false, hasComplianceForStay := false } == false

-- calaw-cc-715-3-victim-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_victim.evaluate { hasRemediationContext := true, hasVictimUnderTwo := false, hasOutsideCanada := true, hasCorruptionOffenceThreeOrFour := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_victim.evaluate { hasRemediationContext := false, hasVictimUnderTwo := false, hasOutsideCanada := false, hasCorruptionOffenceThreeOrFour := false } == false

-- calaw-cc-715-3-2-third-party-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_2_third_party.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_3_2_third_party.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-715-34-1-a-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_a.evaluate { hasAgreement := true, hasFactsAndInvolvement := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_a.evaluate { hasAgreement := false, hasFactsAndInvolvement := false } == false

-- calaw-cc-715-34-1-b-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_b.evaluate { hasAgreement := true, hasAdmissionOfResponsibility := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_b.evaluate { hasAgreement := false, hasAdmissionOfResponsibility := false } == false

-- calaw-cc-715-34-1-c-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_c.evaluate { hasAgreement := true, hasDisclosureObligation := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_c.evaluate { hasAgreement := false, hasDisclosureObligation := false } == false

-- calaw-cc-715-34-1-d-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_d.evaluate { hasAgreement := true, hasCooperationObligation := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_d.evaluate { hasAgreement := false, hasCooperationObligation := false } == false

-- calaw-cc-715-34-1-e-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_e.evaluate { hasAgreement := true, hasPropertyDispositionTerm := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_e.evaluate { hasAgreement := false, hasPropertyDispositionTerm := false } == false

-- calaw-cc-715-34-1-f-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_f.evaluate { hasAgreement := true, hasPenaltyTerm := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_f.evaluate { hasAgreement := false, hasPenaltyTerm := false } == false

-- calaw-cc-715-34-1-g-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_g.evaluate { hasAgreement := true, hasReparationsOrRequiredExplanation := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_g.evaluate { hasAgreement := false, hasReparationsOrRequiredExplanation := false } == false

-- calaw-cc-715-34-1-h-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_h.evaluate { hasAgreement := true, hasSurchargeTerm := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_h.evaluate { hasAgreement := false, hasSurchargeTerm := false } == false

-- calaw-cc-715-34-1-i-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_i.evaluate { hasAgreement := true, hasReportingTerm := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_i.evaluate { hasAgreement := false, hasReportingTerm := false } == false

-- calaw-cc-715-34-1-j-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_j.evaluate { hasAgreement := true, hasLegalEffects := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_j.evaluate { hasAgreement := false, hasLegalEffects := false } == false

-- calaw-cc-715-34-1-k-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_k.evaluate { hasAgreement := true, hasGoodFaith := true, hasAccuracyAndCompleteness := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_k.evaluate { hasAgreement := false, hasGoodFaith := false, hasAccuracyAndCompleteness := false } == false

-- calaw-cc-715-34-1-l-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_l.evaluate { hasAgreement := true, hasPermittedUses := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_l.evaluate { hasAgreement := false, hasPermittedUses := false } == false

-- calaw-cc-715-34-1-m-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_m.evaluate { hasAgreement := true, hasBreachWarning := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_m.evaluate { hasAgreement := false, hasBreachWarning := false } == false

-- calaw-cc-715-34-1-n-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_n.evaluate { hasAgreement := true, hasTaxNonDeduction := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_n.evaluate { hasAgreement := false, hasTaxNonDeduction := false } == false

-- calaw-cc-715-34-1-o-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_o.evaluate { hasAgreement := true, hasVariationOrTerminationRight := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_o.evaluate { hasAgreement := false, hasVariationOrTerminationRight := false } == false

-- calaw-cc-715-34-1-p-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_p.evaluate { hasAgreement := true, hasComplianceDeadline := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_1_p.evaluate { hasAgreement := false, hasComplianceDeadline := false } == false

-- calaw-cc-715-34-2-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715-34-3-a-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_3_a.evaluate { hasAgreement := true, hasComplianceMeasures := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_3_a.evaluate { hasAgreement := false, hasComplianceMeasures := false } == false

-- calaw-cc-715-34-3-b-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_3_b.evaluate { hasAgreement := true, hasIdentifiedAdministrationCosts := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_3_b.evaluate { hasAgreement := false, hasIdentifiedAdministrationCosts := false } == false

-- calaw-cc-715-34-3-c-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_3_c.evaluate { hasAgreement := true, hasIndependentMonitorTerms := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_34_3_c.evaluate { hasAgreement := false, hasIndependentMonitorTerms := false } == false

-- calaw-cc-715-35-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_35.evaluate { hasMonitorCandidate := true, hasPreviousOrCurrentRelationship := true, hasActualOrPerceivedImpact := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_35.evaluate { hasMonitorCandidate := false, hasPreviousOrCurrentRelationship := false, hasActualOrPerceivedImpact := false } == false

-- calaw-cc-715-36-1-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_36_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_36_1.evaluate { p1 := false } == false

-- calaw-cc-715-36-2-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_36_2.evaluate { hasNoticeRegime := true, hasReasonableApplication := true, hasLikelyInterference := false } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_36_2.evaluate { hasNoticeRegime := false, hasReasonableApplication := false, hasLikelyInterference := false } == false

-- calaw-cc-715-36-3-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_36_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_36_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715-37-1-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_1.evaluate { p1 := false } == false

-- calaw-cc-715-37-2-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_2.evaluate { hasRemediationAgreement := true, hasCourtApproval := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_2.evaluate { hasRemediationAgreement := false, hasCourtApproval := false } == false

-- calaw-cc-715-37-3-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_3.evaluate { hasApprovalInquiry := true, hasRelevantFactors := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_3.evaluate { hasApprovalInquiry := false, hasRelevantFactors := false } == false

-- calaw-cc-715-37-4-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4.evaluate { hasImpactStatement := true, hasSubsection722_6 := false } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4.evaluate { hasImpactStatement := false, hasSubsection722_6 := false } == false

-- calaw-cc-715-37-4-a-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4_a.evaluate { hasApprovalInquiry := true, hasImpactStatement := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4_a.evaluate { hasApprovalInquiry := false, hasImpactStatement := false } == false

-- calaw-cc-715-37-4-b-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4_b.evaluate { hasApprovalInquiry := true, hasInquiryUnder722 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4_b.evaluate { hasApprovalInquiry := false, hasInquiryUnder722 := false } == false

-- calaw-cc-715-37-4-c-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4_c.evaluate { hasImpactStatement := true, hasClerkTransmissionDuty := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_4_c.evaluate { hasImpactStatement := false, hasClerkTransmissionDuty := false } == false

-- calaw-cc-715-37-5-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_5.evaluate { p1 := false } == false

-- calaw-cc-715-37-6-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_6.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_6.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-715-37-7-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_7.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_7.evaluate { p1 := false } == false

-- calaw-cc-715-37-8-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_8.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_8.evaluate { p1 := false } == false

-- calaw-cc-715-37-9-gate
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_9.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsApprovalMeaning.cc_715_37_9.evaluate { p1 := false } == false

-- calaw-cc-715.3-court-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_COURT.evaluate { hasSuperiorCriminalCourt := true, hasAppealCourt := false } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_COURT.evaluate { hasSuperiorCriminalCourt := false, hasAppealCourt := false } == false

-- calaw-cc-715.3-offence-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_OFFENCE.evaluate { hasListedInPartSchedule := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_OFFENCE.evaluate { hasListedInPartSchedule := false } == false

-- calaw-cc-715.3-org-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_ORG.evaluate { hasOrganizationUnderSectionTwo := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_ORG.evaluate { hasOrganizationUnderSectionTwo := false } == false

-- calaw-cc-715.3-remediation-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_REMEDIATION.evaluate { hasAccusedOrganization := true, hasProsecutor := true, hasAgreementToStayOnCompliance := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_REMEDIATION.evaluate { hasAccusedOrganization := false, hasProsecutor := false, hasAgreementToStayOnCompliance := false } == false

-- calaw-cc-715.3-victim-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_VICTIM.evaluate { hasVictimUnderTwo := false, hasOutsideCanada := true, hasCorruptionOffenceThreeOrFour := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_3_VICTIM.evaluate { hasVictimUnderTwo := false, hasOutsideCanada := false, hasCorruptionOffenceThreeOrFour := false } == false

-- calaw-cc-715.38-1-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_38_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_38_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715.38-2-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_38_2.evaluate { hasAgreement := true, hasModificationApproved := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_38_2.evaluate { hasAgreement := false, hasModificationApproved := false } == false

-- calaw-cc-715.39-1-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_39_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_39_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715.39-2-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_39_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_39_2.evaluate { p1 := false } == false

-- calaw-cc-715.39-3-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_39_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_39_3.evaluate { p1 := false } == false

-- calaw-cc-715.4-1-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715.4-2a-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_2A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_2A.evaluate { p1 := false } == false

-- calaw-cc-715.4-2b-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_2B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_2B.evaluate { p1 := false } == false

-- calaw-cc-715.4-2c-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_2C.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_4_2C.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715.41-1a-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_41_1A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_41_1A.evaluate { p1 := false } == false

-- calaw-cc-715.41-1b-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_41_1B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_41_1B.evaluate { p1 := false } == false

-- calaw-cc-715.41-2-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_41_2.evaluate { hasAgreement := true, hasTerminationOrder := false, hasTermsMetOrder := false } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_41_2.evaluate { hasAgreement := false, hasTerminationOrder := false, hasTermsMetOrder := false } == false

-- calaw-cc-715.42-1-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_1.evaluate { hasCourtDecisionWithinPublicationDuty := true, hasSubsectionTwoException := false } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_1.evaluate { hasCourtDecisionWithinPublicationDuty := false, hasSubsectionTwoException := false } == false

-- calaw-cc-715.42-2-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_2.evaluate { p1 := false } == false

-- calaw-cc-715.42-3-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_3.evaluate { p1 := false } == false

-- calaw-cc-715.42-4-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_4.evaluate { p1 := false } == false

-- calaw-cc-715.42-5a-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_5A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_5A.evaluate { p1 := false } == false

-- calaw-cc-715.42-5b-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_5B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_42_5B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715.43-1-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_43_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_43_1.evaluate { p1 := false } == false

-- calaw-cc-715.43-2-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_43_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_43_2.evaluate { p1 := false } == false

-- calaw-cc-715.43-3-gate
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_43_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcRemediationAgreementsBMeaning.CC_715_43_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715.21-gate
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_21.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_21.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-715.22-gate
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_22.evaluate { hasAppearanceProvision := true, hasRemoteParticipation := true } == true
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_22.evaluate { hasAppearanceProvision := false, hasRemoteParticipation := false } == false

-- calaw-cc-715.221-gate
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_221.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_221.evaluate { p1 := false } == false

-- calaw-cc-715.222-gate
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_222.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_222.evaluate { p1 := false } == false

-- calaw-cc-715.23-gate
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_23.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true, p6 := true, p7 := true } == true
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_23.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false, p6 := false, p7 := false } == false

-- calaw-cc-715.231-gate
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_231.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_231.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-715.232-a-gate
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_232_a.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_232_a.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-715.232-b-gate
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_232_b.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_232_b.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-715.233-power-gate
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_233_POWER.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_233_POWER.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-715.233-jury-gate
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_233_JURY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcRemoteAttendanceAMeaning.CC_715_233_JURY.evaluate { p1 := false } == false

-- calaw-cc-730-1-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-730-2-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_2.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_2.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-730-3-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3.evaluate { p1 := false } == false

-- calaw-cc-730-3a-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3A.evaluate { p1 := false } == false

-- calaw-cc-730-3b-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-730-3c-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3C.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_3C.evaluate { p1 := false } == false

-- calaw-cc-730-4a-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_4A.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_4A.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-730-4b-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_4B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_730_4B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-731-1a-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-731-1b-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1B.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1B.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-731-2-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_2.evaluate { p1 := false } == false

-- calaw-cc-731.1-1-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1_1.evaluate { p1 := false } == false

-- calaw-cc-731.1-2-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_731_1_2.evaluate { p1 := false } == false

-- calaw-cc-732-1a-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_1A.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_1A.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-732-1b-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_1B.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_1B.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-732-2-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-732-3-gate
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingDischargeMeaning.r_CC_732_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734-1-a-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734-1-b-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734-2-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_2.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_2.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-734-3-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_3.evaluate { hasFine := true, hasDeadlineReached := true, hasPaidInFull := false } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_3.evaluate { hasFine := false, hasDeadlineReached := false, hasPaidInFull := false } == false

-- calaw-cc-734-4-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_4.evaluate { p1 := false } == false

-- calaw-cc-734-5-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_5.evaluate { p1 := false } == false

-- calaw-cc-734-6-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_6.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_6.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-734-7-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_7.evaluate { hasProvincialExecutive := true, hasCostsOfCommittalAndConveyance := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_7.evaluate { hasProvincialExecutive := false, hasCostsOfCommittalAndConveyance := false } == false

-- calaw-cc-734-8-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8.evaluate { p1 := false } == false

-- calaw-cc-734-8-exc-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_EXC.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_EXC.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.1-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_1.evaluate { p1 := false } == false

-- calaw-cc-734.2-1-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_2_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_2_1.evaluate { p1 := false } == false

-- calaw-cc-734.2-2-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_2_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_2_2.evaluate { p1 := false } == false

-- calaw-cc-734.3-change-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_3_CHANGE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_3_CHANGE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.3-read-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_3_READ.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_3_READ.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.4-1-belong-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_1_BELONG.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_1_BELONG.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.4-1-pay-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_1_PAY.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_1_PAY.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.4-2-belong-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_2_BELONG.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_2_BELONG.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.4-2-pay-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_2_PAY.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_2_PAY.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.4-3-a-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_3_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_3_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.4-3-b-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_3_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_4_3_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.5-a-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_5_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_5_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.5-b-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_5_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_5_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.5-c-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_5_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_5_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.6-1-c-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_6_1_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_6_1_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.6-1-d-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_6_1_d.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_6_1_d.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.6-2-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_6_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_6_2.evaluate { p1 := false } == false

-- calaw-cc-734.7-1-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.7-2-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.7-2.1-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_2_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_2_1.evaluate { p1 := false } == false

-- calaw-cc-734.7-3-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_3.evaluate { p1 := false } == false

-- calaw-cc-734.7-4-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_7_4.evaluate { p1 := false } == false

-- calaw-cc-734.8-1-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_1.evaluate { hasFineComponent := true, hasRegulatedCommittalCostsComponent := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_1.evaluate { hasFineComponent := false, hasRegulatedCommittalCostsComponent := false } == false

-- calaw-cc-734.8-2-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_2.evaluate { p1 := false } == false

-- calaw-cc-734.8-3-a-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_3_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_3_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.8-3-b-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_3_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_3_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.8-4-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-734.8-5-gate
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingFinesMeaning.CC_734_8_5.evaluate { p1 := false } == false

-- calaw-cc-732.11-1-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.11-2-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.11-3-offender-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_3_OFFENDER.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_3_OFFENDER.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.11-3-proceeding-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_3_PROCEEDING.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_3_PROCEEDING.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.11-3-research-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_3_RESEARCH.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_3_RESEARCH.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.11-4-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_11_4.evaluate { p1 := false } == false

-- calaw-cc-732.2-1-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.2-1-a-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_A.evaluate { p1 := false } == false

-- calaw-cc-732.2-1-b-release-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_B_RELEASE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_B_RELEASE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.2-1-b-expiry-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_B_EXPIRY.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_B_EXPIRY.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.2-1-c-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_C.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_1_C.evaluate { p1 := false } == false

-- calaw-cc-732.2-2-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_2.evaluate { p1 := false } == false

-- calaw-cc-732.2-2-a-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_2_A.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_2_A.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-732.2-2-b-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_2_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_2_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.2-3-appear-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_APPEAR.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_APPEAR.evaluate { p1 := false } == false

-- calaw-cc-732.2-3-a-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_A.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_A.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-732.2-3-b-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.2-3-c-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_C.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_C.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.2-3-endorse-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_ENDORSE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_ENDORSE.evaluate { p1 := false } == false

-- calaw-cc-732.2-3-inform-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_INFORM.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_3_INFORM.evaluate { p1 := false } == false

-- calaw-cc-732.2-4-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_4.evaluate { p1 := false } == false

-- calaw-cc-732.2-5-appear-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_APPEAR.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_APPEAR.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-732.2-5-a-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_A.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_A.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-732.2-5-b-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.2-5-c-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_C.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_C.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-732.2-5-d-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_D.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_D.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-732.2-5-e-change-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_E_CHANGE.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_E_CHANGE.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-732.2-5-e-extend-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_E_EXTEND.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true, p6 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_E_EXTEND.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false, p6 := false } == false

-- calaw-cc-732.2-5-endorse-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_ENDORSE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_ENDORSE.evaluate { p1 := false } == false

-- calaw-cc-732.2-5-inform-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_INFORM.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_5_INFORM.evaluate { p1 := false } == false

-- calaw-cc-732.2-6-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_6.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_732_2_6.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-733-1-transfer-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_TRANSFER.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_TRANSFER.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-733-1-enforce-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_ENFORCE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_ENFORCE.evaluate { p1 := false } == false

-- calaw-cc-733-11-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_11.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_11.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-733-11-a-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_11_A.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_11_A.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-733-11-b-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_11_B.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_11_B.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-733-2-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-733.1-1-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-733.1-1-a-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_1_A.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_1_A.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-733.1-1-b-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_1_B.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_1_B.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-733.1-2-venue-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_2_VENUE.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_2_VENUE.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-733.1-2-consent-gate
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_2_CONSENT.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.ProbationAdministrationMeaning.r_CC_733_1_2_CONSENT.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-732.1-1-change-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_1_CHANGE.evaluate { hasOptionalCondition := true, hasVariation := false, hasDeletion := false, hasAddition := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_1_CHANGE.evaluate { hasOptionalCondition := false, hasVariation := false, hasDeletion := false, hasAddition := false } == false

-- calaw-cc-732.1-1-optional-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_1_OPTIONAL.evaluate { hasConditionUnderOptionalSubsection := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_1_OPTIONAL.evaluate { hasConditionUnderOptionalSubsection := false } == false

-- calaw-cc-732.1-2-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2.evaluate { p1 := false } == false

-- calaw-cc-732.1-2-a-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2_A.evaluate { p1 := false } == false

-- calaw-cc-732.1-2-b-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2_B.evaluate { p1 := false } == false

-- calaw-cc-732.1-2-c-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2_C.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_2_C.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-3-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3.evaluate { p1 := false } == false

-- calaw-cc-732.1-3-a-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A.evaluate { p1 := false } == false

-- calaw-cc-732.1-3-a-i-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A_I.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A_I.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-3-a-ii-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A_II.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A_II.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-3-a1-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_A1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-732.1-3-b-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-3-c-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_C.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_C.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-3-c1-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_C1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_C1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-732.1-3-c2-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_C2.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_C2.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-732.1-3-d-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_D.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_D.evaluate { p1 := false } == false

-- calaw-cc-732.1-3-e-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_E.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_E.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-3-f-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_F.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_F.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-3-g-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_G.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_G.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-3-g1-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_G1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_G1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-732.1-3-g2-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_G2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_G2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-732.1-3-h-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_H.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_H.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-732.1-3.1-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1.evaluate { p1 := false } == false

-- calaw-cc-732.1-3.1-a-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-3.1-b-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_B.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_B.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-732.1-3.1-c-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_C.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_C.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-3.1-d-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_D.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_D.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-3.1-e-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_E.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_E.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-3.1-f-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_F.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_F.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-732.1-3.1-g-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_G.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_1_G.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-3.2-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_3_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-4-a-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_4_A.evaluate { hasProbationOrder := true, hasProposedForm46 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_4_A.evaluate { hasProbationOrder := false, hasProposedForm46 := false } == false

-- calaw-cc-732.1-4-b-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_4_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_4_B.evaluate { p1 := false } == false

-- calaw-cc-732.1-5-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5.evaluate { p1 := false } == false

-- calaw-cc-732.1-5-a-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-5-b-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_B.evaluate { p1 := false } == false

-- calaw-cc-732.1-5-c-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_C.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_C.evaluate { p1 := false } == false

-- calaw-cc-732.1-5-d-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_D.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_5_D.evaluate { p1 := false } == false

-- calaw-cc-732.1-6-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_6.evaluate { p1 := false } == false

-- calaw-cc-732.1-7-a-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_7_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_7_A.evaluate { p1 := false } == false

-- calaw-cc-732.1-7-b-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_7_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_7_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-7-c-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_7_C.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_7_C.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-8-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-8-a-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_A.evaluate { p1 := false } == false

-- calaw-cc-732.1-8-b-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_B.evaluate { p1 := false } == false

-- calaw-cc-732.1-8-c-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_C.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_C.evaluate { p1 := false } == false

-- calaw-cc-732.1-8-d-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_D.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_D.evaluate { p1 := false } == false

-- calaw-cc-732.1-8-e-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_E.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_E.evaluate { p1 := false } == false

-- calaw-cc-732.1-8-f-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_F.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_F.evaluate { p1 := false } == false

-- calaw-cc-732.1-8-g-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_G.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_G.evaluate { p1 := false } == false

-- calaw-cc-732.1-8-h-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_H.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_8_H.evaluate { p1 := false } == false

-- calaw-cc-732.1-9-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_9.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_9.evaluate { p1 := false } == false

-- calaw-cc-732.1-10-a-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_10_A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_10_A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-10-b-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_10_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_10_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-732.1-11-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_11.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_11.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-732.1-12-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12.evaluate { hasGovernorInCouncil := true, hasPrescribedSubjectWithinSubsectionTwelve := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12.evaluate { hasGovernorInCouncil := false, hasPrescribedSubjectWithinSubsectionTwelve := false } == false

-- calaw-cc-732.1-12-a-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_A.evaluate { hasGovernorInCouncil := true, hasBodilySubstanceSubject := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_A.evaluate { hasGovernorInCouncil := false, hasBodilySubstanceSubject := false } == false

-- calaw-cc-732.1-12-b-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_B.evaluate { hasGovernorInCouncil := true, hasDesignationsOrSpecifications := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_B.evaluate { hasGovernorInCouncil := false, hasDesignationsOrSpecifications := false } == false

-- calaw-cc-732.1-12-c-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_C.evaluate { hasGovernorInCouncil := true, hasDestructionPeriods := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_C.evaluate { hasGovernorInCouncil := false, hasDestructionPeriods := false } == false

-- calaw-cc-732.1-12-d-gate
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_D.evaluate { hasGovernorInCouncil := true, hasOtherSampleMatter := true } == true
#guard CaLaw.Semantics.ProbationConditionsMeaning.r_CC_732_1_12_D.evaluate { hasGovernorInCouncil := false, hasOtherSampleMatter := false } == false

-- calaw-cc-738-1-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_738_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_738_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-738-1-a-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_738_1_A.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true, p6 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_738_1_A.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false, p6 := false } == false

-- calaw-cc-738-1-b-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_738_1_B.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_738_1_B.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-738-1-c-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_738_1_C.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true, p6 := true, p7 := true, p8 := true, p9 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_738_1_C.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false, p6 := false, p7 := false, p8 := false, p9 := false } == false

-- calaw-cc-738-1-d-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_738_1_D.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_738_1_D.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-738-1-e-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_738_1_E.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_738_1_E.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-738-2-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_738_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_738_2.evaluate { p1 := false } == false

-- calaw-cc-739-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_739.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_739.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-739-a-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_A.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true, p6 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_A.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false, p6 := false } == false

-- calaw-cc-739-b-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_B.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_B.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-739.1-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-739.2-full-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_2_FULL.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_2_FULL.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-739.2-periodic-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_2_PERIODIC.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_2_PERIODIC.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-739.3-multiple-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_3_MULTIPLE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_3_MULTIPLE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-739.3-amounts-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_3_AMOUNTS.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_3_AMOUNTS.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-739.3-priority-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_3_PRIORITY.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_3_PRIORITY.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-739.4-1-order-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_4_1_ORDER.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_4_1_ORDER.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-739.4-1-enforce-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_4_1_ENFORCE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_4_1_ENFORCE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-739.4-1-remit-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_4_1_REMIT.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_4_1_REMIT.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-739.4-2-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_4_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_739_4_2.evaluate { p1 := false } == false

-- calaw-cc-740-a-first-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_740_A_FIRST.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_740_A_FIRST.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-740-b-first-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_740_B_FIRST.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_740_B_FIRST.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-740-then-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_740_THEN.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_740_THEN.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-740.1-deem-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_740_1_DEEM.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_740_1_DEEM.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-740.1-duration-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_740_1_DURATION.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_740_1_DURATION.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-741-1-default-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_741_1_DEFAULT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_741_1_DEFAULT.evaluate { p1 := false } == false

-- calaw-cc-741-1-register-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_741_1_REGISTER.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_741_1_REGISTER.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-741-1-effect-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_741_1_EFFECT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_741_1_EFFECT.evaluate { p1 := false } == false

-- calaw-cc-741-2-funds-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_741_2_FUNDS.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_741_2_FUNDS.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-741.1-direct-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_741_1_DIRECT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_741_1_DIRECT.evaluate { p1 := false } == false

-- calaw-cc-741.1-public-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_741_1_PUBLIC.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_741_1_PUBLIC.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-741.2-gate
#guard CaLaw.Semantics.RestitutionMeaning.CC_741_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.RestitutionMeaning.CC_741_2.evaluate { p1 := false } == false

-- calaw-cc-735-1-a-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_1_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_1_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-735-1-b-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_1_b.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_1_b.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-735-1.1-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_1_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_1_1.evaluate { p1 := false } == false

-- calaw-cc-735-2-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_735_2.evaluate { p1 := false } == false

-- calaw-cc-736-1-a-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_1_a.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_1_a.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-736-1-b-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_1_b.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_1_b.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-736-2-rate-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_2_RATE.evaluate { hasFineOptionProgram := true, hasRateForCredits := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_2_RATE.evaluate { hasFineOptionProgram := false, hasRateForCredits := false } == false

-- calaw-cc-736-2-other-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_2_OTHER.evaluate { hasFineOptionProgram := true, hasAdministrationMatter := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_2_OTHER.evaluate { hasFineOptionProgram := false, hasAdministrationMatter := false } == false

-- calaw-cc-736-3-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_3.evaluate { p1 := false } == false

-- calaw-cc-736-4-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_4.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_736_4.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-737-1-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1.evaluate { p1 := false } == false

-- calaw-cc-737-2-a-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_a.evaluate { p1 := false } == false

-- calaw-cc-737-2-b-i-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_b_i.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_b_i.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-737-2-b-ii-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_b_ii.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_b_ii.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-737-2.1-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-737-2.2-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_2.evaluate { p1 := false } == false

-- calaw-cc-737-2.3-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_3.evaluate { p1 := false } == false

-- calaw-cc-737-2.4-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_2_4.evaluate { p1 := false } == false

-- calaw-cc-737-3-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-737-4-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-737-5-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_5.evaluate { hasVictimSurcharge := true, hasVictimAssistancePurpose := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_5.evaluate { hasVictimSurcharge := false, hasVictimAssistancePurpose := false } == false

-- calaw-cc-737-5-direct-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_5_DIRECT.evaluate { hasProvincialExecutive := true, hasSurchargeInProvince := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_5_DIRECT.evaluate { hasProvincialExecutive := false, hasSurchargeInProvince := false } == false

-- calaw-cc-737-6-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_6.evaluate { p1 := false } == false

-- calaw-cc-737-7-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_7.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_7.evaluate { p1 := false } == false

-- calaw-cc-737-7-a-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_7_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_7_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-737-7-b-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_7_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_7_b.evaluate { p1 := false } == false

-- calaw-cc-737-8-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_8.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_8.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-737.1-1-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_1.evaluate { p1 := false } == false

-- calaw-cc-737.1-2-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-737.1-3-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-737.1-4-a-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_4_a.evaluate { hasVictimOrOtherPerson := true, hasIndicationOfRestitutionInterest := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_4_a.evaluate { hasVictimOrOtherPerson := false, hasIndicationOfRestitutionInterest := false } == false

-- calaw-cc-737.1-4-b-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_4_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_4_b.evaluate { p1 := false } == false

-- calaw-cc-737.1-5-gate
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_5.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingSurchargesMeaning.CC_737_1_5.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-2-org-gate-cc-sentencing-principles
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_2_ORG.evaluate { hasListedEntity := false, hasCommonPurpose := true, hasOperationalStructure := true, hasHoldsItselfOut := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_2_ORG.evaluate { hasListedEntity := false, hasCommonPurpose := false, hasOperationalStructure := false, hasHoldsItselfOut := false } == false

-- calaw-cc-467.1-co-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_467_1_CO.evaluate { hasThreeOrMorePersons := true, hasSeriousOffenceObjective := true, hasMaterialBenefit := true, hasRandomImmediateOffenceGroup := false } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_467_1_CO.evaluate { hasThreeOrMorePersons := false, hasSeriousOffenceObjective := false, hasMaterialBenefit := false, hasRandomImmediateOffenceGroup := false } == false

-- calaw-cc-718.01-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_01.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_01.evaluate { p1 := false } == false

-- calaw-cc-718.02-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_02.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_02.evaluate { p1 := false } == false

-- calaw-cc-718.03-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_03.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_03.evaluate { p1 := false } == false

-- calaw-cc-718.04-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_04.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_04.evaluate { p1 := false } == false

-- calaw-cc-718.05-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_05.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_05.evaluate { p1 := false } == false

-- calaw-cc-718.06-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_06.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_06.evaluate { p1 := false } == false

-- calaw-cc-718.07-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_07.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_07.evaluate { p1 := false } == false

-- calaw-cc-718.1-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_1.evaluate { hasSentence := true, hasGravityOfOffence := true, hasResponsibilityOfOffender := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_1.evaluate { hasSentence := false, hasGravityOfOffence := false, hasResponsibilityOfOffender := false } == false

-- calaw-cc-718.2-a-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A.evaluate { hasSentencing := true, hasRelevantAggravation := false, hasRelevantMitigation := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A.evaluate { hasSentencing := false, hasRelevantAggravation := false, hasRelevantMitigation := false } == false

-- calaw-cc-718.2-a-i-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_I.evaluate { hasEvidenceOfBiasPrejudiceOrHate := true, hasQualifyingGround := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_I.evaluate { hasEvidenceOfBiasPrejudiceOrHate := false, hasQualifyingGround := false } == false

-- calaw-cc-718.2-a-ii-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_II.evaluate { hasEvidenceOfAbuse := true, hasIntimatePartner := false, hasVictimFamily := false, hasOffenderFamily := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_II.evaluate { hasEvidenceOfAbuse := false, hasIntimatePartner := false, hasVictimFamily := false, hasOffenderFamily := false } == false

-- calaw-cc-718.2-a-ii1-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_II1.evaluate { hasEvidenceOfAbuse := true, hasVictimUnderEighteen := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_II1.evaluate { hasEvidenceOfAbuse := false, hasVictimUnderEighteen := false } == false

-- calaw-cc-718.2-a-ii2-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_II2.evaluate { hasEvidenceOfCounsellingOrInvolvingMinor := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_II2.evaluate { hasEvidenceOfCounsellingOrInvolvingMinor := false } == false

-- calaw-cc-718.2-a-iii-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_III.evaluate { hasEvidenceOfBreachOfTrustOrAuthority := true, hasVictimNexus := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_III.evaluate { hasEvidenceOfBreachOfTrustOrAuthority := false, hasVictimNexus := false } == false

-- calaw-cc-718.2-a-iii1-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_III1.evaluate { hasEvidenceOfSignificantVictimImpact := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_III1.evaluate { hasEvidenceOfSignificantVictimImpact := false } == false

-- calaw-cc-718.2-a-iii2-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_III2.evaluate { hasOffenceAgainstOnDutyProvider := true, hasHealthServices := false, hasFirstResponse := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_III2.evaluate { hasOffenceAgainstOnDutyProvider := false, hasHealthServices := false, hasFirstResponse := false } == false

-- calaw-cc-718.2-a-iv-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_IV.evaluate { hasEvidenceOfOrganizedCrimeNexus := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_IV.evaluate { hasEvidenceOfOrganizedCrimeNexus := false } == false

-- calaw-cc-718.2-a-v-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_V.evaluate { hasEvidenceOfTerrorismOffence := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_V.evaluate { hasEvidenceOfTerrorismOffence := false } == false

-- calaw-cc-718.2-a-vi-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_VI.evaluate { hasOffenceDuringOrderOrRelease := true, hasConditionalSentence := false, hasParole := false, hasStatutoryRelease := false, hasUnescortedTemporaryAbsence := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_VI.evaluate { hasOffenceDuringOrderOrRelease := false, hasConditionalSentence := false, hasParole := false, hasStatutoryRelease := false, hasUnescortedTemporaryAbsence := false } == false

-- calaw-cc-718.2-a-vii-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_VII.evaluate { hasEvidenceOfImpedimentToHealthServices := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_VII.evaluate { hasEvidenceOfImpedimentToHealthServices := false } == false

-- calaw-cc-718.2-a-viii-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_VIII.evaluate { hasViolenceThreatOrAttemptAgainstOther := true, hasSimilarConvictionWithinFiveYears := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_A_VIII.evaluate { hasViolenceThreatOrAttemptAgainstOther := false, hasSimilarConvictionWithinFiveYears := false } == false

-- calaw-cc-718.2-b-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_B.evaluate { hasSentencing := true, hasComparableOffenders := true, hasSimilarOffences := true, hasSimilarCircumstances := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_B.evaluate { hasSentencing := false, hasComparableOffenders := false, hasSimilarOffences := false, hasSimilarCircumstances := false } == false

-- calaw-cc-718.2-c-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_C.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_C.evaluate { p1 := false } == false

-- calaw-cc-718.2-d-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_D.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_D.evaluate { p1 := false } == false

-- calaw-cc-718.2-e-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_E.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_2_E.evaluate { p1 := false } == false

-- calaw-cc-718.201-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_201.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_201.evaluate { p1 := false } == false

-- calaw-cc-718.21-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21.evaluate { p1 := false } == false

-- calaw-cc-718.21-a-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_A.evaluate { p1 := false } == false

-- calaw-cc-718.21-b-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_B.evaluate { p1 := false } == false

-- calaw-cc-718.21-c-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_C.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_C.evaluate { p1 := false } == false

-- calaw-cc-718.21-d-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_D.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_D.evaluate { p1 := false } == false

-- calaw-cc-718.21-e-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_E.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_E.evaluate { p1 := false } == false

-- calaw-cc-718.21-f-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_F.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_F.evaluate { p1 := false } == false

-- calaw-cc-718.21-g-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_G.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_G.evaluate { p1 := false } == false

-- calaw-cc-718.21-h-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_H.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_H.evaluate { p1 := false } == false

-- calaw-cc-718.21-i-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_I.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_I.evaluate { p1 := false } == false

-- calaw-cc-718.21-j-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_J.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_21_J.evaluate { p1 := false } == false

-- calaw-cc-718.3-1-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_1.evaluate { p1 := false } == false

-- calaw-cc-718.3-2-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_2.evaluate { p1 := false } == false

-- calaw-cc-718.3-3-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-718.3-4-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_4.evaluate { p1 := false } == false

-- calaw-cc-718.3-5-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_5.evaluate { hasConsecutiveTermsInquiry := true, hasFineDefaultImprisonment := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_5.evaluate { hasConsecutiveTermsInquiry := false, hasFineDefaultImprisonment := false } == false

-- calaw-cc-718.3-6-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_6.evaluate { hasConsecutiveTermsInquiry := true, hasListedYouthDisposition := false, hasListedYouthSentence := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_6.evaluate { hasConsecutiveTermsInquiry := false, hasListedYouthDisposition := false, hasListedYouthSentence := false } == false

-- calaw-cc-718.3-7-gate
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_7.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingPrinciplesMeaning.CC_718_3_7.evaluate { p1 := false } == false

-- calaw-cc-716-accused-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_ACCUSED.evaluate { hasPartXXIII := true, hasDefendant := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_ACCUSED.evaluate { hasPartXXIII := false, hasDefendant := false } == false

-- calaw-cc-716-court-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_COURT.evaluate { hasPartXXIII := true, hasSuperiorCriminalCourt := false, hasCriminalJurisdictionCourt := false, hasProvincialCourtJudge := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_COURT.evaluate { hasPartXXIII := false, hasSuperiorCriminalCourt := false, hasCriminalJurisdictionCourt := false, hasProvincialCourtJudge := false } == false

-- calaw-cc-716-fine-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_FINE.evaluate { hasPartXXIII := true, hasPecuniaryPenalty := false, hasOtherIncludedAmount := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_FINE.evaluate { hasPartXXIII := false, hasPecuniaryPenalty := false, hasOtherIncludedAmount := false } == false

-- calaw-cc-716-mandat-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_MANDAT.evaluate { hasPartXXIII := true, hasFrenchCommittalWarrantTerm := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_716_MANDAT.evaluate { hasPartXXIII := false, hasFrenchCommittalWarrantTerm := false } == false

-- calaw-cc-718.4-1-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-718.4-2-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_2.evaluate { p1 := false } == false

-- calaw-cc-718.4-3-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_3.evaluate { hasShorterTermInquiry := true, hasListedSaving := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_3.evaluate { hasShorterTermInquiry := false, hasListedSaving := false } == false

-- calaw-cc-718.4-4-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_4.evaluate { p1 := false } == false

-- calaw-cc-718.4-5-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_718_4_5.evaluate { p1 := false } == false

-- calaw-cc-719-1-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_1.evaluate { p1 := false } == false

-- calaw-cc-719-2-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-719-3a-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-719-3b-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-719-3.1-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-719-3.2-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_2.evaluate { p1 := false } == false

-- calaw-cc-719-3.3-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_3.evaluate { hasSentence := true, hasCreditForPreSentenceCustody := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_3.evaluate { hasSentence := false, hasCreditForPreSentenceCustody := false } == false

-- calaw-cc-719-3.4-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_3_4.evaluate { p1 := false } == false

-- calaw-cc-719-4-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-719-5-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_5.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_5.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-719-6-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_6.evaluate { hasSection719 := true, hasLeaveToAppealApplication := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_719_6.evaluate { hasSection719 := false, hasLeaveToAppealApplication := false } == false

-- calaw-cc-720-1-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_720_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_720_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-720-2-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_720_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_720_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-721-1-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-721-2-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_2.evaluate { hasProvincialExecutive := true, hasPreSentenceReportMatter := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_2.evaluate { hasProvincialExecutive := false, hasPreSentenceReportMatter := false } == false

-- calaw-cc-721-3a-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-721-3b-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-721-3c-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3C.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3C.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-721-3d-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3D.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_3D.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-721-4-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-721-5-gate
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_5.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProcedureCommencementMeaning.CC_721_5.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-723-1-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_723_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_723_1.evaluate { p1 := false } == false

-- calaw-cc-723-2-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_723_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_723_2.evaluate { p1 := false } == false

-- calaw-cc-723-3-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_723_3.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_723_3.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-723-4-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_723_4.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_723_4.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-723-5-hearsay-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_723_5_HEARSAY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_723_5_HEARSAY.evaluate { p1 := false } == false

-- calaw-cc-723-5-compel-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_723_5_COMPEL.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_723_5_COMPEL.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-724-1-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-724-2a-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_2A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_2A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-724-2b-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_2B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_2B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-724-3a-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-724-3b-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-724-3c-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3C.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3C.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-724-3d-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3D.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3D.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-724-3e-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3E.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_724_3E.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-725-1a-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1A.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1A.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-725-1a-sentence-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1A_SENTENCE.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1A_SENTENCE.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-725-1b-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1B.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1B.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-725-1b-sentence-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1B_SENTENCE.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1B_SENTENCE.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-725-1b.1-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1B_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true, p6 := true, p7 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1B_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false, p6 := false, p7 := false } == false

-- calaw-cc-725-1c-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1C.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1C.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-725-1.1-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_1_1.evaluate { p1 := false } == false

-- calaw-cc-725-2a-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_2A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_2A.evaluate { p1 := false } == false

-- calaw-cc-725-2b-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_2B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_2B.evaluate { p1 := false } == false

-- calaw-cc-725-2-bar-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_2_BAR.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_725_2_BAR.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-726-allocution-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_ALLOCUTION.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_ALLOCUTION.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-726.1-consider-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_1_CONSIDER.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_1_CONSIDER.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-726.11-endorse-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_11_ENDORSE.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_11_ENDORSE.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-726.11-proof-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_11_PROOF.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_11_PROOF.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-726.2-state-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_2_STATE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_2_STATE.evaluate { p1 := false } == false

-- calaw-cc-726.2-record-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_2_RECORD.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_2_RECORD.evaluate { p1 := false } == false

-- calaw-cc-726.21-endorse-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_21_ENDORSE.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_21_ENDORSE.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-726.21-proof-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_21_PROOF.evaluate { p1 := true, p2 := true, p3 := true, p4 := true, p5 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_21_PROOF.evaluate { p1 := false, p2 := false, p3 := false, p4 := false, p5 := false } == false

-- calaw-cc-726.22-endorse-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_22_ENDORSE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_22_ENDORSE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-726.22-proof-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_22_PROOF.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_22_PROOF.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-726.3-inquire-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_3_INQUIRE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_3_INQUIRE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-726.3-record-gate
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_3_RECORD.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingHearingsMeaning.CC_726_3_RECORD.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-722-1-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-722-2-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2.evaluate { p1 := false } == false

-- calaw-cc-722-3-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_3.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_3.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-722-4-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_4.evaluate { hasVictimStatement := true, hasWritten := true, hasForm34_2 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_4.evaluate { hasVictimStatement := false, hasWritten := false, hasForm34_2 := false } == false

-- calaw-cc-722-5a-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5A.evaluate { p1 := false } == false

-- calaw-cc-722-5b-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5B.evaluate { p1 := false } == false

-- calaw-cc-722-5c-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5C.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5C.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-722-5d-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5D.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_5D.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-722-6a-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_6A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_6A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-722-6b-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_6B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_6B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-722-7-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_7.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_7.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-722-8-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_8.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_8.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-722-9-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_9.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_9.evaluate { p1 := false } == false

-- calaw-cc-722.1-copy-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_1_COPY.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_1_COPY.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-722.2-1-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-722.2-1.1-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_1_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_1_1.evaluate { p1 := false } == false

-- calaw-cc-722.2-1.2-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_1_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_1_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-722.2-2-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_2.evaluate { hasCommunityStatement := true, hasWritten := true, hasForm34_3 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_2.evaluate { hasCommunityStatement := false, hasWritten := false, hasForm34_3 := false } == false

-- calaw-cc-722.2-3a-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3A.evaluate { p1 := false } == false

-- calaw-cc-722.2-3b-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3B.evaluate { p1 := false } == false

-- calaw-cc-722.2-3c-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3C.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3C.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-722.2-3d-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3D.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_3D.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-722.2-4-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_4.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_4.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-722.2-5-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_5.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_5.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-722.2-6-gate
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingImpactStatementsMeaning.CC_722_2_6.evaluate { p1 := false } == false

-- calaw-cc-727-1-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-727-2-ask-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_2_ASK.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_2_ASK.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-727-2-evidence-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_2_EVIDENCE.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_2_EVIDENCE.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-727-3-inquire-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_3_INQUIRE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_3_INQUIRE.evaluate { p1 := false } == false

-- calaw-cc-727-3-increase-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_3_INCREASE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_3_INCREASE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-727-4-inquire-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_4_INQUIRE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_4_INQUIRE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-727-4-increase-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_4_INCREASE.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_4_INCREASE.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-727-5-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_727_5.evaluate { p1 := false } == false

-- calaw-cc-728-valid-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_728_VALID.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_728_VALID.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-729-1-admit-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_ADMIT.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_ADMIT.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-729-1-proof-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_PROOF.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_PROOF.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-729-2-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2.evaluate { hasSection729 := true, hasDesignatedAnalyst := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2.evaluate { hasSection729 := false, hasDesignatedAnalyst := false } == false

-- calaw-cc-729-3-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_3.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_3.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-729-6-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_6.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_6.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-729.1-1-admit-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_1_ADMIT.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_1_ADMIT.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-729.1-1-proof-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_1_PROOF.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_1_PROOF.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-729.1-2-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_2.evaluate { hasSection729_1 := true, hasAnalystUnder320_11 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_2.evaluate { hasSection729_1 := false, hasAnalystUnder320_11 := false } == false

-- calaw-cc-729.1-3-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-729.1-4-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_1_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-729.2-1-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-729.2-2-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_2.evaluate { p1 := false } == false

-- calaw-cc-729.2-3-appear-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_3_APPEAR.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_3_APPEAR.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-729.2-3-vary-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_3_VARY.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_3_VARY.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-729.2-4a-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_4A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_4A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-729.2-4b-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_4B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_4B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-729.2-5a-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_5A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_5A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-729.2-5b-gate
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_5B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SentencingProofOrdersMeaning.CC_729_2_5B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-276-1-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-276-2-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-276-3-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_3.evaluate { p1 := false } == false

-- calaw-cc-276-4-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_4.evaluate { hasSection276 := true, hasSexualCommunication := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_4.evaluate { hasSection276 := false, hasSexualCommunication := false } == false

-- calaw-cc-276-5-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_5.evaluate { hasSection276 := true, hasEvidenceOfInactivity := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_5.evaluate { hasSection276 := false, hasEvidenceOfInactivity := false } == false

-- calaw-cc-276.01-1-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_1.evaluate { hasAdmissibilityApplication := true, hasCompetentJudge := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_1.evaluate { hasAdmissibilityApplication := false, hasCompetentJudge := false } == false

-- calaw-cc-276.01-2-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_2.evaluate { p1 := false } == false

-- calaw-cc-276.01-3-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_3.evaluate { p1 := false } == false

-- calaw-cc-276.01-4-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_4.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_4.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-276.01-5-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_01_5.evaluate { p1 := false } == false

-- calaw-cc-276.02-1-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_1.evaluate { p1 := false } == false

-- calaw-cc-276.02-2-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_2.evaluate { p1 := false } == false

-- calaw-cc-276.02-3-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_3.evaluate { p1 := false } == false

-- calaw-cc-276.02-4-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_4.evaluate { p1 := false } == false

-- calaw-cc-276.02-5-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_02_5.evaluate { p1 := false } == false

-- calaw-cc-276.03-1-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_03_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_03_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-276.03-1.1-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_03_1_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_03_1_1.evaluate { p1 := false } == false

-- calaw-cc-276.03-2-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_03_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_03_2.evaluate { p1 := false } == false

-- calaw-cc-276.04-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_04.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_04.evaluate { p1 := false } == false

-- calaw-cc-276.05-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_05.evaluate { hasAppeal675Or676 := true, hasQualifyingDeterminationUnder276_05 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_05.evaluate { hasAppeal675Or676 := false, hasQualifyingDeterminationUnder276_05 := false } == false

-- calaw-cc-276.06-1-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_1.evaluate { hasApplicationUnder276_06 := true, hasCompetentJudge := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_1.evaluate { hasApplicationUnder276_06 := false, hasCompetentJudge := false } == false

-- calaw-cc-276.06-2-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_2.evaluate { p1 := false } == false

-- calaw-cc-276.06-3-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_3.evaluate { p1 := false } == false

-- calaw-cc-276.06-4-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_4.evaluate { p1 := false } == false

-- calaw-cc-276.06-5-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_5.evaluate { p1 := false } == false

-- calaw-cc-276.06-6-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_6.evaluate { p1 := false } == false

-- calaw-cc-276.06-7-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_7.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_7.evaluate { p1 := false } == false

-- calaw-cc-276.06-8-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_8.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_06_8.evaluate { p1 := false } == false

-- calaw-cc-276.07-1-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_07_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_07_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-276.07-1.1-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_07_1_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_07_1_1.evaluate { p1 := false } == false

-- calaw-cc-276.07-2-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_07_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_07_2.evaluate { p1 := false } == false

-- calaw-cc-276.08-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_08.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_08.evaluate { p1 := false } == false

-- calaw-cc-276.09-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_09.evaluate { hasAppeal675Or676 := true, hasQualifyingDeterminationUnder276_09 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_09.evaluate { hasAppeal675Or676 := false, hasQualifyingDeterminationUnder276_09 := false } == false

-- calaw-cc-276.1-1-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_1.evaluate { hasProsecutorJoins := true, hasAccusedJoins := true, hasComplainantJoins := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_1.evaluate { hasProsecutorJoins := false, hasAccusedJoins := false, hasComplainantJoins := false } == false

-- calaw-cc-276.1-2-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_2.evaluate { p1 := false } == false

-- calaw-cc-276.1-3-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_3.evaluate { p1 := false } == false

-- calaw-cc-276.1-4-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_4.evaluate { p1 := false } == false

-- calaw-cc-276.1-5-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_5.evaluate { p1 := false } == false

-- calaw-cc-276.1-6-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_6.evaluate { p1 := false } == false

-- calaw-cc-276.1-7-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_7.evaluate { hasJointApplication := true, hasComplainant := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_1_7.evaluate { hasJointApplication := false, hasComplainant := false } == false

-- calaw-cc-276.11-1-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_11_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_11_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-276.11-1.1-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_11_1_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_11_1_1.evaluate { p1 := false } == false

-- calaw-cc-276.11-2-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_11_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_11_2.evaluate { p1 := false } == false

-- calaw-cc-276.12-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_12.evaluate { p1 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_12.evaluate { p1 := false } == false

-- calaw-cc-276.13-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_13.evaluate { hasAppeal675Or676 := true, hasQualifyingDeterminationUnder276_13 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_276_13.evaluate { hasAppeal675Or676 := false, hasQualifyingDeterminationUnder276_13 := false } == false

-- calaw-cc-277-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_277.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_277.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-278-gate
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_278.evaluate { hasSpouse := true, hasListedSexualAssaultOffence := true } == true
#guard CaLaw.Semantics.SexualActivityEvidenceMeaning.CC_278.evaluate { hasSpouse := false, hasListedSexualAssaultOffence := false } == false

-- calaw-cc-286.1-1-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_1 { facts := [.communicatesToObtainSexualServicesForConsideration] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_1 { facts := [] } == false

-- calaw-cc-286.1-1-a-i-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_a_i { facts := [.prosecutedByIndictment, .inPublicPlaceOrOpenToPublicView, .placeIsOrNextToProtectedPlace] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_a_i { facts := [] } == false

-- calaw-cc-286.1-1-a-ii-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_a_ii { facts := [.prosecutedByIndictment] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_a_ii { facts := [] } == false

-- calaw-cc-286.1-1-b-i-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_b_i { facts := [.prosecutedBySummaryConviction, .caseUnder286_1_1_a_i] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_b_i { facts := [] } == false

-- calaw-cc-286.1-1-b-ii-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_b_ii { facts := [.prosecutedBySummaryConviction] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_1_b_ii { facts := [] } == false

-- calaw-cc-286.1-2-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_2 { facts := [.communicatesToObtainSexualServicesForConsideration], providerAge := 17 } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_2 { facts := [], providerAge := 18 } == false

-- calaw-cc-286.1-3-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_3 { facts := [.earlierConvictionFormer212_4] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_1_3 { facts := [] } == false

-- calaw-cc-286.1-4-gate
#guard CaLaw.Semantics.SexualCommodificationMeaning.CC_286_1_4.evaluate { hasRepeatOffenceInquiry := true, hasConvictionSequenceMet := true } == true
#guard CaLaw.Semantics.SexualCommodificationMeaning.CC_286_1_4.evaluate { hasRepeatOffenceInquiry := false, hasConvictionSequenceMet := false } == false

-- calaw-cc-286.1-5-gate
#guard CaLaw.Semantics.SexualCommodificationMeaning.CC_286_1_5.evaluate { hasSection286_1 := true, hasPlaceUnder197 := false, hasPublicPlaceUnder197 := true } == true
#guard CaLaw.Semantics.SexualCommodificationMeaning.CC_286_1_5.evaluate { hasSection286_1 := false, hasPlaceUnder197 := false, hasPublicPlaceUnder197 := false } == false

-- calaw-cc-286.2-1-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_1 { facts := [.receivesMaterialBenefit, .knowsBenefitDerivedFrom286_1_1] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_1 { facts := [] } == false

-- calaw-cc-286.2-2-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_2 { facts := [.receivesMaterialBenefit, .knowsBenefitDerivedFrom286_1_2] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_2 { facts := [] } == false

-- calaw-cc-286.2-3-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_3 { facts := [.evidenceLivesWithOrHabituallyInCompanyOfProvider] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_3 { facts := [] } == false

-- calaw-cc-286.2-4-a-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_a { facts := [.benefitInLegitimateLivingArrangement] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_a { facts := [] } == false

-- calaw-cc-286.2-4-b-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_b { facts := [.benefitFromLegalOrMoralObligation] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_b { facts := [] } == false

-- calaw-cc-286.2-4-c-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_c { facts := [.benefitForServiceOrGoodOfferedToGeneralPublicOnSameTerms] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_c { facts := [] } == false

-- calaw-cc-286.2-4-d-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_d { facts := [.benefitForServiceOrGoodNotOfferedToGeneralPublic, .benefitProportionateToValue] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_4_d { facts := [] } == false

-- calaw-cc-286.2-5-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_5 { facts := [.commitsOffence286_2_1Or2, .benefitInCommercialEnterprise] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_5 { facts := [] } == false

-- calaw-cc-286.2-6-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_6 { facts := [.convictedOf286_2Offence, .benefitInCommercialEnterprise] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_2_6 { facts := [] } == false

-- calaw-cc-286.3-1-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_3_1 { facts := [.facilitates286_1_1ByRecruitingHoldingOrControl] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_3_1 { facts := [] } == false

-- calaw-cc-286.3-2-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_3_2 { facts := [.facilitates286_1_2ByRecruitingHoldingOrControl], providerAge := 17 } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_3_2 { facts := [], providerAge := 18 } == false

-- calaw-cc-286.4-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_4 { facts := [.knowinglyAdvertisesSexualServicesOffer] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_4 { facts := [] } == false

-- calaw-cc-286.5-1-a-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_5_1_a { facts := [.benefitDerivedFromOwnSexualServices] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_5_1_a { facts := [] } == false

-- calaw-cc-286.5-1-b-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_5_1_b { facts := [.advertisementRelatesToOwnSexualServices] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_5_1_b { facts := [] } == false

-- calaw-cc-286.5-2-gate
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_5_2 { facts := [.prosecutedAsPartyNotPrincipal, .offenceRelatesToOwnSexualServices] } == true
#guard CaLaw.Rules.evalRuleCcScCond CaLaw.Rules.SexualCommodification.rule_CC_286_5_2 { facts := [] } == false

-- calaw-cc-271-a-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_271_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_271_A.evaluate { p1 := false } == false

-- calaw-cc-271-a-youth-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_271_A_YOUTH.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_271_A_YOUTH.evaluate { p1 := false } == false

-- calaw-cc-271-b-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_271_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_271_B.evaluate { p1 := false } == false

-- calaw-cc-272-1-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_1.evaluate { p1 := false } == false

-- calaw-cc-273-1-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1.evaluate { p1 := false } == false

-- calaw-cc-272-2-a-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_A.evaluate { p1 := false } == false

-- calaw-cc-272-2-a1-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_A1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_A1.evaluate { p1 := false } == false

-- calaw-cc-272-2-a2-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_A2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_A2.evaluate { p1 := false } == false

-- calaw-cc-272-2-b-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_2_B.evaluate { p1 := false } == false

-- calaw-cc-272-3-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_3.evaluate { p1 := false } == false

-- calaw-cc-272-4-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_4.evaluate { hasSubsectionThree := true, hasPriorConvictionSequence := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_272_4.evaluate { hasSubsectionThree := false, hasPriorConvictionSequence := false } == false

-- calaw-cc-273-2-a-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_A.evaluate { p1 := false } == false

-- calaw-cc-273-2-a1-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_A1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_A1.evaluate { p1 := false } == false

-- calaw-cc-273-2-a2-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_A2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_A2.evaluate { p1 := false } == false

-- calaw-cc-273-2-b-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2_B.evaluate { p1 := false } == false

-- calaw-cc-273-3-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3.evaluate { p1 := false } == false

-- calaw-cc-273-4-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_4.evaluate { hasSubsectionThree := true, hasPriorConvictionSequence := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_4.evaluate { hasSubsectionThree := false, hasPriorConvictionSequence := false } == false

-- calaw-cc-273.1-1-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_1.evaluate { hasListedAssault := true, hasVoluntaryAgreement := true, hasSpecificActivity := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_1.evaluate { hasListedAssault := false, hasVoluntaryAgreement := false, hasSpecificActivity := false } == false

-- calaw-cc-273.1-1.1-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_1_1.evaluate { hasAgreement := true, hasContemporaneousWithActivity := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_1_1.evaluate { hasAgreement := false, hasContemporaneousWithActivity := false } == false

-- calaw-cc-273.1-1.2-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_1_2.evaluate { hasConsentInquiry := true, hasListedNonConsentProvision := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_1_2.evaluate { hasConsentInquiry := false, hasListedNonConsentProvision := false } == false

-- calaw-cc-273.1-2-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_2.evaluate { p1 := false } == false

-- calaw-cc-273.1-3-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_3.evaluate { hasNonConsentInquiry := true, hasOtherCircumstances := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_1_3.evaluate { hasNonConsentInquiry := false, hasOtherCircumstances := false } == false

-- calaw-cc-273.2-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_2.evaluate { p1 := false } == false

-- calaw-cc-273.3-1-a-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_A.evaluate { p1 := false } == false

-- calaw-cc-273.3-1-b-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_B.evaluate { p1 := false } == false

-- calaw-cc-273.3-1-c-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_C.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_C.evaluate { p1 := false } == false

-- calaw-cc-273.3-1-d-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_D.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_1_D.evaluate { p1 := false } == false

-- calaw-cc-273.3-2-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_273_3_2.evaluate { p1 := false } == false

-- calaw-cc-274-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_274.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_274.evaluate { p1 := false } == false

-- calaw-cc-275-gate
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_275.evaluate { hasRecentComplaintRule := true, hasListedOffence := true } == true
#guard CaLaw.Semantics.CcSexualOffencesMeaning.CC_275.evaluate { hasRecentComplaintRule := false, hasListedOffence := false } == false

-- calaw-cc-323-1-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_323_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_323_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-323-2-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_323_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_323_2.evaluate { p1 := false } == false

-- calaw-cc-324-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_324.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_324.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-324-ex-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_324_EX.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_324_EX.evaluate { p1 := false } == false

-- calaw-cc-325-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_325.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_325.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-326-1-a-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_326_1_A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_326_1_A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-326-1-b-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_326_1_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_326_1_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-327-1-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-327-1-a-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_1_A.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_1_A.evaluate { p1 := false } == false

-- calaw-cc-327-1-b-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_1_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_1_B.evaluate { p1 := false } == false

-- calaw-cc-327-2-forfeit-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_2_FORFEIT.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_2_FORFEIT.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-327-2-dispose-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_2_DISPOSE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_2_DISPOSE.evaluate { p1 := false } == false

-- calaw-cc-327-3-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_3.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_3.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-327-4-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_4.evaluate { hasSection327 := true, hasComponent := false, hasComputerProgram := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_327_4.evaluate { hasSection327 := false, hasComponent := false, hasComputerProgram := false } == false

-- calaw-cc-328-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_328.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_328.evaluate { p1 := false } == false

-- calaw-cc-330-1-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_330_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_330_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-330-2-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_330_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_330_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-331-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_331.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_331.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-332-1-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_332_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_332_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-332-2-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_332_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_332_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-333-gate
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_333.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcSpecialTheftRulesMeaning.CC_333.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-333.11-1-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_11_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_11_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-333.11-2-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_11_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_11_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-333.2-1-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-333.2-2-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-333.2-3-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_3.evaluate { p1 := false } == false

-- calaw-cc-333.2-4-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-333.2-5-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_333_2_5.evaluate { p1 := false } == false

-- calaw-cc-335-1-take-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_1_TAKE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_1_TAKE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-335-1-occ-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_1_OCC.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_1_OCC.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-335-1.1-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_1_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_1_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-335-2-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_2.evaluate { hasTakingInquiry := true, hasVesselUnder320_11 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_335_2.evaluate { hasTakingInquiry := false, hasVesselUnder320_11 := false } == false

-- calaw-cc-336-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_336.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_336.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-338-1-a-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_1_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_1_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-338-1-b-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-338-2-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_2.evaluate { p1 := false } == false

-- calaw-cc-338-3-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_3.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_3.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-338-4-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_4.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_338_4.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-339-1-a-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_1_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_1_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-339-1-b-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-339-1-c-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_1_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_1_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-339-2-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-339-3-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-339-4-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_4.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_4.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-339-5-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_5.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_5.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-339-6-cw-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_6_CW.evaluate { hasQueenCharlotteSound := false, hasStraitOfGeorgia := false, hasSpecifiedCanadianWaters := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_6_CW.evaluate { hasQueenCharlotteSound := false, hasStraitOfGeorgia := false, hasSpecifiedCanadianWaters := false } == false

-- calaw-cc-339-6-lum-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_6_LUM.evaluate { hasTimber := false, hasMast := false, hasSpar := false, hasShingleBolt := false, hasSawlog := false, hasOtherLumber := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_6_LUM.evaluate { hasTimber := false, hasMast := false, hasSpar := false, hasShingleBolt := false, hasSawlog := false, hasOtherLumber := false } == false

-- calaw-cc-339-6-le-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_6_LE.evaluate { hasBoomChain := false, hasChain := false, hasLine := false, hasShackle := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_339_6_LE.evaluate { hasBoomChain := false, hasChain := false, hasLine := false, hasShackle := false } == false

-- calaw-cc-340-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_340.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_340.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-341-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_341.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_341.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-342-1-a-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_a.evaluate { p1 := false } == false

-- calaw-cc-342-1-b-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_b.evaluate { p1 := false } == false

-- calaw-cc-342-1-c-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-342-1-d-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_d.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_d.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-342-1-pen-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_PEN.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_PEN.evaluate { p1 := false } == false

-- calaw-cc-342-2-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-342-2-consent-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_CONSENT.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_CONSENT.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-342-3-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_3.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_3.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-342-4-pai-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_4_PAI.evaluate { hasPin := false, hasOtherAuthenticationPasswordOrInformation := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_4_PAI.evaluate { hasPin := false, hasOtherAuthenticationPasswordOrInformation := false } == false

-- calaw-cc-342-4-traffic-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_4_TRAFFIC.evaluate { hasCardOrData := true, hasListedTraffickingConduct := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_4_TRAFFIC.evaluate { hasCardOrData := false, hasListedTraffickingConduct := false } == false

-- calaw-cc-342.01-1-a-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_1_a.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_1_a.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-342.01-1-b-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_1_b.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_1_b.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-342.01-2-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-342.01-3-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_01_3.evaluate { p1 := false } == false

-- calaw-cc-342.1-1-a-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-342.1-1-b-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-342.1-1-c-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_c.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_c.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-342.1-1-d-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_d.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_1_d.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-342.1-2-cdata-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CDATA.evaluate { hasRepresentation := true, hasSuitableForComputerProcessing := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CDATA.evaluate { hasRepresentation := false, hasSuitableForComputerProcessing := false } == false

-- calaw-cc-342.1-2-cpass-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CPASS.evaluate { hasComputerData := true, hasEnablesComputerServiceOrSystemAccess := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CPASS.evaluate { hasComputerData := false, hasEnablesComputerServiceOrSystemAccess := false } == false

-- calaw-cc-342.1-2-cprog-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CPROG.evaluate { hasComputerData := true, hasExecutableInstructionsOrStatements := true, hasDirectedFunction := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CPROG.evaluate { hasComputerData := false, hasExecutableInstructionsOrStatements := false, hasDirectedFunction := false } == false

-- calaw-cc-342.1-2-cserv-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CSERV.evaluate { hasProcessing := false, hasStorage := false, hasRetrieval := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CSERV.evaluate { hasProcessing := false, hasStorage := false, hasRetrieval := false } == false

-- calaw-cc-342.1-2-csys-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CSYS.evaluate { hasDeviceOrConnectedGroup := true, hasContainsProgramsOrData := true, hasPerformsLogicAndControl := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_CSYS.evaluate { hasDeviceOrConnectedGroup := false, hasContainsProgramsOrData := false, hasPerformsLogicAndControl := false } == false

-- calaw-cc-342.1-2-emad-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_EMAD.evaluate { hasApparatus := true, hasUsedOrCapableOfInterception := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_EMAD.evaluate { hasApparatus := false, hasUsedOrCapableOfInterception := false } == false

-- calaw-cc-342.1-2-function-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_FUNCTION.evaluate { hasLogic := false, hasControl := false, hasArithmetic := false, hasDeletion := false, hasStorage := false, hasRetrieval := false, hasCommunication := false, hasTelecommunication := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_FUNCTION.evaluate { hasLogic := false, hasControl := false, hasArithmetic := false, hasDeletion := false, hasStorage := false, hasRetrieval := false, hasCommunication := false, hasTelecommunication := false } == false

-- calaw-cc-342.1-2-intercept-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_INTERCEPT.evaluate { hasListenToFunction := false, hasRecordFunction := false, hasAcquireSubstanceMeaningOrPurport := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_INTERCEPT.evaluate { hasListenToFunction := false, hasRecordFunction := false, hasAcquireSubstanceMeaningOrPurport := false } == false

-- calaw-cc-342.1-2-traffic-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_TRAFFIC.evaluate { hasComputerPassword := true, hasListedTraffickingConduct := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_1_2_TRAFFIC.evaluate { hasComputerPassword := false, hasListedTraffickingConduct := false } == false

-- calaw-cc-342.2-1-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-342.2-2-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-342.2-3-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_3.evaluate { p1 := false } == false

-- calaw-cc-342.2-4-gate
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_4.evaluate { hasComponent := false, hasProgramUnder342_1 := true } == true
#guard CaLaw.Semantics.TheftDevicesMisappropriationMeaning.CC_342_2_4.evaluate { hasComponent := false, hasProgramUnder342_1 := false } == false

-- calaw-cc-321-break-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_321_BREAK.evaluate { hasBreakPart := false, hasOpenClosure := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_321_BREAK.evaluate { hasBreakPart := false, hasOpenClosure := false } == false

-- calaw-cc-321-credit-card-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_321_CREDIT_CARD.evaluate { hasCardOrOtherDevice := true, hasIssuedOrDistributed := true, hasQualifyingCreditPurpose := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_321_CREDIT_CARD.evaluate { hasCardOrOtherDevice := false, hasIssuedOrDistributed := false, hasQualifyingCreditPurpose := false } == false

-- calaw-cc-321-document-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_321_DOCUMENT.evaluate { hasMarkedMaterial := true, hasCapableOfEvidentiaryUse := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_321_DOCUMENT.evaluate { hasMarkedMaterial := false, hasCapableOfEvidentiaryUse := false } == false

-- calaw-cc-321-exchequer-bill-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_321_EXCHEQUER_BILL.evaluate { hasListedSecurity := true, hasIssuedOrGuaranteedByCrown := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_321_EXCHEQUER_BILL.evaluate { hasListedSecurity := false, hasIssuedOrGuaranteedByCrown := false } == false

-- calaw-cc-321-exchequer-bill-paper-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_321_EXCHEQUER_BILL_PAPER.evaluate { hasPaper := true, hasUsedForExchequerBills := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_321_EXCHEQUER_BILL_PAPER.evaluate { hasPaper := false, hasUsedForExchequerBills := false } == false

-- calaw-cc-321-false-document-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_321_FALSE_DOCUMENT.evaluate { hasDocument := true, hasFalseAttribution := false, hasFalseTimeOrPlace := false, hasUnauthorizedMaterialAlteration := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_321_FALSE_DOCUMENT.evaluate { hasDocument := false, hasFalseAttribution := false, hasFalseTimeOrPlace := false, hasUnauthorizedMaterialAlteration := false } == false

-- calaw-cc-321-revenue-paper-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_321_REVENUE_PAPER.evaluate { hasPaper := true, hasStampLicenceOrPermitUse := false, hasRevenuePurpose := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_321_REVENUE_PAPER.evaluate { hasPaper := false, hasStampLicenceOrPermitUse := false, hasRevenuePurpose := false } == false

-- calaw-cc-322-1-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_322_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_322_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-322-2-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_322_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_322_2.evaluate { p1 := false } == false

-- calaw-cc-322-3-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_322_3.evaluate { hasTakingOrConversion := true, hasSecrecy := false, hasAttemptedConcealment := false } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_322_3.evaluate { hasTakingOrConversion := false, hasSecrecy := false, hasAttemptedConcealment := false } == false

-- calaw-cc-322-4-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_322_4.evaluate { hasConversion := true, hasPurposeOfTakingQuestion := false, hasLawfulPossessionQuestion := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_322_4.evaluate { hasConversion := false, hasPurposeOfTakingQuestion := false, hasLawfulPossessionQuestion := false } == false

-- calaw-cc-322-5-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_322_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_322_5.evaluate { p1 := false } == false

-- calaw-cc-333-1-1-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-333-1-2-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_2.evaluate { hasThirdOrSubsequentInquiry := true, hasPriorQualifyingConviction := true, hasIndictment := false, hasSummary := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_2.evaluate { hasThirdOrSubsequentInquiry := false, hasPriorQualifyingConviction := false, hasIndictment := false, hasSummary := false } == false

-- calaw-cc-333-1-3-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-333-1-4-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_333_1_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-334-a-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_334_A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_334_A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-334-b-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_334_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_334_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-343-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_343.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_343.evaluate { p1 := false } == false

-- calaw-cc-344-1-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_344_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_344_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-344-2-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_344_2.evaluate { hasRepeatRobberyInquiry := true, hasListedPriorOffence := true, hasWithinApplicableWindow := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_344_2.evaluate { hasRepeatRobberyInquiry := false, hasListedPriorOffence := false, hasWithinApplicableWindow := false } == false

-- calaw-cc-344-3-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_344_3.evaluate { hasRepeatRobberyInquiry := true, hasSequenceOfConvictions := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_344_3.evaluate { hasRepeatRobberyInquiry := false, hasSequenceOfConvictions := false } == false

-- calaw-cc-346-1-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_346_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_346_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-346-1-1-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-346-1-2-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_2.evaluate { hasRepeatExtortionInquiry := true, hasListedPriorOffence := true, hasWithinApplicableWindow := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_2.evaluate { hasRepeatExtortionInquiry := false, hasListedPriorOffence := false, hasWithinApplicableWindow := false } == false

-- calaw-cc-346-1-3-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_3.evaluate { hasRepeatExtortionInquiry := true, hasSequenceOfConvictions := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_3.evaluate { hasRepeatExtortionInquiry := false, hasSequenceOfConvictions := false } == false

-- calaw-cc-346-1-4-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_346_1_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-346-2-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_346_2.evaluate { hasExtortionInquiry := true, hasThreatOfCivilProceedings := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_346_2.evaluate { hasExtortionInquiry := false, hasThreatOfCivilProceedings := false } == false

-- calaw-cc-348-1-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_348_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_348_1.evaluate { p1 := false } == false

-- calaw-cc-348-1d-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_348_1D.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_348_1D.evaluate { p1 := false } == false

-- calaw-cc-348-1e-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_348_1E.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_348_1E.evaluate { p1 := false } == false

-- calaw-cc-348-2-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_348_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_348_2.evaluate { p1 := false } == false

-- calaw-cc-348-3-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_348_3.evaluate { hasDwelling := false, hasStructureOrPart := false, hasListedTransport := false, hasListedEnclosure := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_348_3.evaluate { hasDwelling := false, hasStructureOrPart := false, hasListedTransport := false, hasListedEnclosure := false } == false

-- calaw-cc-349-1-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_349_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_349_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-349-2-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_349_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_349_2.evaluate { p1 := false } == false

-- calaw-cc-350-a-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_350_A.evaluate { hasBodyPartEnters := false, hasQualifyingInstrumentEnters := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_350_A.evaluate { hasBodyPartEnters := false, hasQualifyingInstrumentEnters := false } == false

-- calaw-cc-350-b-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_350_B.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_350_B.evaluate { p1 := false } == false

-- calaw-cc-354-1-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_354_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_354_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-354-2-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_354_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_354_2.evaluate { p1 := false } == false

-- calaw-cc-354-3-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_354_3.evaluate { hasVehicleMark := true, hasIdentificationPurpose := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_354_3.evaluate { hasVehicleMark := false, hasIdentificationPurpose := false } == false

-- calaw-cc-354-4-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_354_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_354_4.evaluate { p1 := false } == false

-- calaw-cc-355-a-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_355_A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_355_A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-355-b-gate
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_355_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.TheftRobberyMeaning.CC_355_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-762-1-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_762_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_762_1.evaluate { p1 := false } == false

-- calaw-cc-762-2-clerk-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_762_2_CLERK.evaluate { hasPartXXV := true, hasOfficerInApplicableColumn := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_762_2_CLERK.evaluate { hasPartXXV := false, hasOfficerInApplicableColumn := false } == false

-- calaw-cc-762-2-schedule-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_762_2_SCHEDULE.evaluate { hasPartXXV := true, hasScheduleToThatPart := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_762_2_SCHEDULE.evaluate { hasPartXXV := false, hasScheduleToThatPart := false } == false

-- calaw-cc-763-1-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_763_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_763_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-763-2-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_763_2.evaluate { hasUndertaking := false, hasReleaseOrder := false, hasRecognizance := true, hasSummaryOf763 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_763_2.evaluate { hasUndertaking := false, hasReleaseOrder := false, hasRecognizance := false, hasSummaryOf763 := false } == false

-- calaw-cc-764-1-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-764-2-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_2.evaluate { p1 := false } == false

-- calaw-cc-764-3-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-764-4-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_4.evaluate { hasUndertaking := false, hasReleaseOrder := false, hasRecognizance := true, hasSummaryOf764FirstThree := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_764_4.evaluate { hasUndertaking := false, hasReleaseOrder := false, hasRecognizance := false, hasSummaryOf764FirstThree := false } == false

-- calaw-cc-765-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_765.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_765.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-766-1-application-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_1_APPLICATION.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_1_APPLICATION.evaluate { p1 := false } == false

-- calaw-cc-766-1-order-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_1_ORDER.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_1_ORDER.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-766-2-delivery-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_2_DELIVERY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_2_DELIVERY.evaluate { p1 := false } == false

-- calaw-cc-766-2-arrest-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_2_ARREST.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_2_ARREST.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-766-2-keeper-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_2_KEEPER.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_2_KEEPER.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-766-3-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-766-4-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_766_4.evaluate { p1 := false } == false

-- calaw-cc-767-render-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_RENDER.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_RENDER.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-767-commit-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_COMMIT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_COMMIT.evaluate { p1 := false } == false

-- calaw-cc-767.1-1-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_dot_1_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_dot_1_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-767.1-2-discharge-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_dot_1_2_DISCHARGE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_dot_1_2_DISCHARGE.evaluate { p1 := false } == false

-- calaw-cc-767.1-2-preserve-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_dot_1_2_PRESERVE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_767_dot_1_2_PRESERVE.evaluate { p1 := false } == false

-- calaw-cc-768-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_768.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_768.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-769-interim-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_769_INTERIM.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_769_INTERIM.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-769-appearance-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_769_APPEARANCE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_769_APPEARANCE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-sch-xxv-on-appeal-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_ON_APPEAL.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_ON_APPEAL.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-sch-xxv-on-superior-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_ON_SUPERIOR.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_ON_SUPERIOR.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-sch-xxv-qc-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_QC.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_QC.evaluate { p1 := false } == false

-- calaw-cc-sch-xxv-ns-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NS.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NS.evaluate { p1 := false } == false

-- calaw-cc-sch-xxv-nb-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NB.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NB.evaluate { p1 := false } == false

-- calaw-cc-sch-xxv-bc-superior-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_BC_SUPERIOR.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_BC_SUPERIOR.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-sch-xxv-bc-provincial-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_BC_PROVINCIAL.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_BC_PROVINCIAL.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-sch-xxv-pe-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_PE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_PE.evaluate { p1 := false } == false

-- calaw-cc-sch-xxv-mb-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_MB.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_MB.evaluate { p1 := false } == false

-- calaw-cc-sch-xxv-sk-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_SK.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_SK.evaluate { p1 := false } == false

-- calaw-cc-sch-xxv-ab-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_AB.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_AB.evaluate { p1 := false } == false

-- calaw-cc-sch-xxv-nl-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NL.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NL.evaluate { p1 := false } == false

-- calaw-cc-sch-xxv-yt-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_YT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_YT.evaluate { p1 := false } == false

-- calaw-cc-sch-xxv-nt-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NT.evaluate { p1 := false } == false

-- calaw-cc-sch-xxv-nu-gate
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NU.evaluate { p1 := true } == true
#guard CaLaw.Semantics.UndertakingsContinuityMeaning.CC_SCH_XXV_NU.evaluate { p1 := false } == false

-- calaw-cc-696.8-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_8.evaluate { hasCommission := true, hasApplicant := false, hasPotentialApplicant := true, hasAnywhereInCanada := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_8.evaluate { hasCommission := false, hasApplicant := false, hasPotentialApplicant := false, hasAnywhereInCanada := false } == false

-- calaw-cc-696.81-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_81.evaluate { hasCommission := true, hasWebsiteMandate := true, hasPublicMandateAndMiscarriageInformation := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_81.evaluate { hasCommission := false, hasWebsiteMandate := false, hasPublicMandateAndMiscarriageInformation := false } == false

-- calaw-cc-696.82-1-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_82_1.evaluate { hasCommission := true, hasCarryingOutMandate := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_82_1.evaluate { hasCommission := false, hasCarryingOutMandate := false } == false

-- calaw-cc-696.82-2-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_82_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_82_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-696.83-1-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_1.evaluate { hasCommission := true, hasPolicyForWorkOrManagement := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_1.evaluate { hasCommission := false, hasPolicyForWorkOrManagement := false } == false

-- calaw-cc-696.83-2-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_2.evaluate { p1 := false } == false

-- calaw-cc-696.83-3-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_3.evaluate { hasCommission := true, hasAdoptedPolicy := true, hasWebsitePublication := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_3.evaluate { hasCommission := false, hasAdoptedPolicy := false, hasWebsitePublication := false } == false

-- calaw-cc-696.83-4-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_4.evaluate { hasCommissionPolicy := true, hasStatutoryInstrumentsActInquiry := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_83_4.evaluate { hasCommissionPolicy := false, hasStatutoryInstrumentsActInquiry := false } == false

-- calaw-cc-696.84-1-a-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_a.evaluate { p1 := false } == false

-- calaw-cc-696.84-1-a.1-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_a_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_a_1.evaluate { p1 := false } == false

-- calaw-cc-696.84-1-b-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_b.evaluate { p1 := false } == false

-- calaw-cc-696.84-1-c-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-696.84-1-d-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_d.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_1_d.evaluate { p1 := false } == false

-- calaw-cc-696.84-2-a-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_a.evaluate { hasApplicantInNeed := true, hasCommunityServiceReferral := false, hasCommunityServiceAccessAssistance := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_a.evaluate { hasApplicantInNeed := false, hasCommunityServiceReferral := false, hasCommunityServiceAccessAssistance := false } == false

-- calaw-cc-696.84-2-b-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_b.evaluate { hasApplicantInNeed := true, hasTranslation := false, hasInterpretation := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_b.evaluate { hasApplicantInNeed := false, hasTranslation := false, hasInterpretation := false } == false

-- calaw-cc-696.84-2-c-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_c.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_c.evaluate { p1 := false } == false

-- calaw-cc-696.84-2-d-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_d.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_84_2_d.evaluate { p1 := false } == false

-- calaw-cc-696.85-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_85.evaluate { hasCommissionOrEmployee := true, hasHandlesInformationOrDocuments := true, hasApplicableSecurityProcedures := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_85.evaluate { hasCommissionOrEmployee := false, hasHandlesInformationOrDocuments := false, hasApplicableSecurityProcedures := false } == false

-- calaw-cc-696.86-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_86.evaluate { hasNecessaryStaff := true, hasAppointmentUnderPublicServiceEmploymentAct := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_86.evaluate { hasNecessaryStaff := false, hasAppointmentUnderPublicServiceEmploymentAct := false } == false

-- calaw-cc-696.87-1-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_87_1.evaluate { hasFiscalYearEnded := true, hasChiefCommissioner := true, hasReportToMinisterWithinFiveMonths := true, hasRequiredContents := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_87_1.evaluate { hasFiscalYearEnded := false, hasChiefCommissioner := false, hasReportToMinisterWithinFiveMonths := false, hasRequiredContents := false } == false

-- calaw-cc-696.87-2-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_87_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_87_2.evaluate { p1 := false } == false

-- calaw-cc-696.87-3-gate
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_87_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAppealsCommissionOperationsMeaning.CC_696_87_3.evaluate { p1 := false } == false

-- calaw-cc-433-a-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_433_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_433_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-433-b-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_433_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_433_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-433-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_433.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_433.evaluate { p1 := false } == false

-- calaw-cc-434-offence-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_OFFENCE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_OFFENCE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-434-penalty-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_PENALTY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_PENALTY.evaluate { p1 := false } == false

-- calaw-cc-434.1-offence-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_dot_1_OFFENCE.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_dot_1_OFFENCE.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-434.1-penalty-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_dot_1_PENALTY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_434_dot_1_PENALTY.evaluate { p1 := false } == false

-- calaw-cc-435-1-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-435-1-a-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_1_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_1_a.evaluate { p1 := false } == false

-- calaw-cc-435-1-b-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_1_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_1_b.evaluate { p1 := false } == false

-- calaw-cc-435-2-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_435_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-436-1-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-436-1-a-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_1_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_1_a.evaluate { p1 := false } == false

-- calaw-cc-436-1-b-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_1_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_1_b.evaluate { p1 := false } == false

-- calaw-cc-436-2-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-436.1-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_dot_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_dot_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-436.1-a-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_dot_1_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_dot_1_a.evaluate { p1 := false } == false

-- calaw-cc-436.1-b-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_dot_1_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_436_dot_1_b.evaluate { p1 := false } == false

-- calaw-cc-437-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_437.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_437.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-437-a-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_437_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_437_a.evaluate { p1 := false } == false

-- calaw-cc-437-b-gate
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_437_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcArsonFalseAlarmsMeaning.CC_437_b.evaluate { p1 := false } == false

-- calaw-aea-709-1-gate
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_709_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_709_1.evaluate { p1 := false, p2 := false } == false

-- calaw-aea-709-2-gate
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_709_2.evaluate { hasDecisionUnder709_1 := true, hasRelatedTrial := true } == true
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_709_2.evaluate { hasDecisionUnder709_1 := false, hasRelatedTrial := false } == false

-- calaw-aea-710-1-gate
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_710_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_710_1.evaluate { p1 := false } == false

-- calaw-aea-710-2-gate
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_710_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_710_2.evaluate { p1 := false, p2 := false } == false

-- calaw-aea-711-gate
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_711.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_711.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-aea-712-1-gate
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_712_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_712_1.evaluate { p1 := false } == false

-- calaw-aea-712-2-gate
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_712_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_712_2.evaluate { p1 := false } == false

-- calaw-aea-713-1-gate
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713_1.evaluate { p1 := false } == false

-- calaw-aea-713-1-saving-gate
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713_1_saving.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713_1_saving.evaluate { p1 := false, p2 := false } == false

-- calaw-aea-713-2-gate
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713_2.evaluate { hasCommissionOrder := true, hasReturnOfficerSpecified := true } == true
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713_2.evaluate { hasCommissionOrder := false, hasReturnOfficerSpecified := false } == false

-- calaw-aea-713.1-gate
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713p1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcAttendanceEvidenceAMeaning.aea_713p1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-745.6-1-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.6-1-a-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_a.evaluate { p1 := false } == false

-- calaw-cc-745.6-1-a.1-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_a_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_a_1.evaluate { p1 := false } == false

-- calaw-cc-745.6-1-b-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_b.evaluate { p1 := false } == false

-- calaw-cc-745.6-1-c-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_c.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_1_c.evaluate { p1 := false } == false

-- calaw-cc-745.6-2-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.6-2.1-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.6-2.2-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.6-2.2-a-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_2_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_2_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.6-2.2-b-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_2_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_2_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.6-2.3-saving-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_3_SAVING.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_3_SAVING.evaluate { p1 := false } == false

-- calaw-cc-745.6-2.3-window-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_3_WINDOW.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_3_WINDOW.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.6-2.4-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_4.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_4.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-745.6-2.5-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_5.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_5.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.6-2.5-a-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_5_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_5_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.6-2.5-b-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_5_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_5_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.6-2.6-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_6.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_6.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-745.6-2.7-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_7.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_7.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.6-2.8-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_8.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_2_8.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.6-3-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3.evaluate { hasCoveredReviewSection := true, hasDesignatedRegionalAuthority := true, hasRepealedParagraphC := false } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3.evaluate { hasCoveredReviewSection := false, hasDesignatedRegionalAuthority := false, hasRepealedParagraphC := false } == false

-- calaw-cc-745.6-3-a-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_a.evaluate { p1 := false } == false

-- calaw-cc-745.6-3-b-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_b.evaluate { p1 := false } == false

-- calaw-cc-745.6-3-d-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_d.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_d.evaluate { p1 := false } == false

-- calaw-cc-745.6-3-e-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_e.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_e.evaluate { p1 := false } == false

-- calaw-cc-745.6-3-f-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_f.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_6_3_f.evaluate { p1 := false } == false

-- calaw-cc-745.61-1-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.61-1-a-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.61-1-b-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.61-1-c-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_1_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.61-2-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745.61-3-a-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_3_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_3_a.evaluate { p1 := false } == false

-- calaw-cc-745.61-3-b-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_3_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_3_b.evaluate { p1 := false } == false

-- calaw-cc-745.61-4-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_4.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_4.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-745.61-5-gate
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcParoleIneligibilityReviewApplicationMeaning.CC_745_61_5.evaluate { p1 := false } == false

-- calaw-cc-742.3-1-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_1.evaluate { p1 := false } == false

-- calaw-cc-742.3-2-a-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_a.evaluate { p1 := false } == false

-- calaw-cc-742.3-2-a.1-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_ap1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_ap1.evaluate { p1 := false } == false

-- calaw-cc-742.3-2-a.2-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_ap2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_ap2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.3-2-a.3-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_ap3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_ap3.evaluate { p1 := false } == false

-- calaw-cc-742.3-2-b-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_b.evaluate { p1 := false } == false

-- calaw-cc-742.3-2-c-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_c.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_c.evaluate { p1 := false } == false

-- calaw-cc-742.3-2-d-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_d.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_d.evaluate { p1 := false } == false

-- calaw-cc-742.3-2-e-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_e.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_e.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.3-2-f-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_f.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_2_f.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.3-3-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_3.evaluate { p1 := false } == false

-- calaw-cc-742.3-4-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_4.evaluate { p1 := false } == false

-- calaw-cc-742.3-5-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_5.evaluate { p1 := false } == false

-- calaw-cc-742.3-6-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_6.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_6.evaluate { p1 := false } == false

-- calaw-cc-742.3-7-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_7.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_7.evaluate { p1 := false } == false

-- calaw-cc-742.3-8-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_8.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_8.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.3-9-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_9.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_9.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.3-10-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_10.evaluate { hasGovernorInCouncil := true, hasBodilySubstancePrescription := false, hasDesignationsOrSpecifications := false, hasDestructionPeriod := false, hasOtherAuthorizedSamplingMatter := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p3_10.evaluate { hasGovernorInCouncil := false, hasBodilySubstancePrescription := false, hasDesignationsOrSpecifications := false, hasDestructionPeriod := false, hasOtherAuthorizedSamplingMatter := false } == false

-- calaw-cc-742.31-1-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.31-2-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_2.evaluate { p1 := false } == false

-- calaw-cc-742.31-3-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-742.31-4-gate
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_4.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcConditionalSentenceConditionsMeaning.CC_742p31_4.evaluate { p1 := false } == false

-- calaw-cc-743-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-743.1-1-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-743.1-2-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-743.1-3-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_3.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_3.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-743.1-3.1-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_3_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_3_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-743.1-4-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-743.1-5-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_5.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_5.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-743.1-5-reduced-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_5_REDUCED.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_5_REDUCED.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-743.1-6-penitentiary-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_6_PENITENTIARY.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_1_6_PENITENTIARY.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-743.2-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_2.evaluate { p1 := false } == false

-- calaw-cc-743.21-1-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_21_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_21_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-743.21-2-a-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_21_2_A.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_21_2_A.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-743.21-2-b-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_21_2_B.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_21_2_B.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-743.3-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_3.evaluate { hasSentenceOfImprisonment := true, hasInstitutionOfSentence := true, hasApplicableEnactmentsAndRules := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_3.evaluate { hasSentenceOfImprisonment := false, hasInstitutionOfSentence := false, hasApplicableEnactmentsAndRules := false } == false

-- calaw-cc-743.5-1-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_1.evaluate { p1 := false } == false

-- calaw-cc-743.5-2-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-743.5-3-a-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_3_A.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_3_A.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-743.5-3-b-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_3_B.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_5_3_B.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-743.6-1-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-743.6-1.1-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_1_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_1_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-743.6-1.2-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_1_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_1_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-743.6-2-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_743_6_2.evaluate { p1 := false } == false

-- calaw-cc-744-arrest-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_ARREST.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_ARREST.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-744-convey-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_CONVEY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_CONVEY.evaluate { p1 := false } == false

-- calaw-cc-744-deliver-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_DELIVER.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_DELIVER.evaluate { p1 := false } == false

-- calaw-cc-744-receipt-gate
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_RECEIPT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CustodySentenceCalculationMeaning.CC_744_RECEIPT.evaluate { p1 := false } == false

-- calaw-cc-574-1-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1.evaluate { p1 := false } == false

-- calaw-cc-574-1-a-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-574-1-b-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-574-1.1-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_1.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_1.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-574-1.2-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_1_2.evaluate { p1 := false } == false

-- calaw-cc-574-2-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-574-2-other-province-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_2_OTHER_PROVINCE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_2_OTHER_PROVINCE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-574-3-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_574_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-576-1-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_1.evaluate { hasIndictment := true, hasProposedPreferral := true, hasAuthorizedUnderCode := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_1.evaluate { hasIndictment := false, hasProposedPreferral := false, hasAuthorizedUnderCode := false } == false

-- calaw-cc-576-2-criminal-information-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_2_CRIMINAL_INFORMATION.evaluate { hasHistoricalCriminalInformation := true, hasLaying := false, hasGranting := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_2_CRIMINAL_INFORMATION.evaluate { hasHistoricalCriminalInformation := false, hasLaying := false, hasGranting := false } == false

-- calaw-cc-576-2-grand-jury-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_2_GRAND_JURY.evaluate { hasBillOfIndictment := true, hasPreferralBeforeGrandJury := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_2_GRAND_JURY.evaluate { hasBillOfIndictment := false, hasPreferralBeforeGrandJury := false } == false

-- calaw-cc-576-3-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_3.evaluate { hasTrialOnCoronersInquisition := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_576_3.evaluate { hasTrialOnCoronersInquisition := false } == false

-- calaw-cc-577-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_577.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_577.evaluate { p1 := false } == false

-- calaw-cc-577-a-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_577_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_577_a.evaluate { p1 := false } == false

-- calaw-cc-577-b-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_577_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_577_b.evaluate { p1 := false } == false

-- calaw-cc-578-1-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-578-1-a-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_1_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_1_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-578-1-b-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_1_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_1_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-578-2-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_578_2.evaluate { p1 := false } == false

-- calaw-cc-579-1-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1.evaluate { p1 := false } == false

-- calaw-cc-579-1-entry-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_ENTRY.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_ENTRY.evaluate { p1 := false } == false

-- calaw-cc-579-1-effect-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_EFFECT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_EFFECT.evaluate { p1 := false } == false

-- calaw-cc-579-2-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-579-2-late-notice-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_2_LATE_NOTICE.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_2_LATE_NOTICE.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-579.001-1-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-579.001-2-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_2.evaluate { p1 := false } == false

-- calaw-cc-579.001-2-effect-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_2_EFFECT.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_2_EFFECT.evaluate { p1 := false } == false

-- calaw-cc-579.001-3-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_3.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_3.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-579.001-3-a-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_3_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_3_a.evaluate { p1 := false } == false

-- calaw-cc-579.001-3-b-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_3_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_3_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-579.001-4-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_4.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_4.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-579.001-5-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_5.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_001_5.evaluate { p1 := false } == false

-- calaw-cc-579.01-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_01.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_01.evaluate { p1 := false } == false

-- calaw-cc-579.1-1-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_1.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_1.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-579.1-2-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_579_1_2.evaluate { p1 := false } == false

-- calaw-cc-580-gate
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_580.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcJuryIndictmentPreferralMeaning.CC_580.evaluate { p1 := false } == false

-- calaw-cc-745-62-1-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_62_1.evaluate { hasApplicant := false, hasAttorneyGeneral := true, hasDeterminationOrDecisionUnder745_61 := true, hasQuestionOfLaw := false, hasQuestionOfFact := false, hasMixedQuestion := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_62_1.evaluate { hasApplicant := false, hasAttorneyGeneral := false, hasDeterminationOrDecisionUnder745_61 := false, hasQuestionOfLaw := false, hasQuestionOfFact := false, hasMixedQuestion := false } == false

-- calaw-cc-745-62-2-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_62_2.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_62_2.evaluate { p1 := false } == false

-- calaw-cc-745-62-3-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_62_3.evaluate { hasAppealFrom745_61 := true, hasProvisions673Through696 := true, hasWithRequiredModifications := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_62_3.evaluate { hasAppealFrom745_61 := false, hasProvisions673Through696 := false, hasWithRequiredModifications := false } == false

-- calaw-cc-745-63-1-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_1.evaluate { p1 := false } == false

-- calaw-cc-745-63-1-1-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_1_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_1_1.evaluate { p1 := false } == false

-- calaw-cc-745-63-3-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_3.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_3.evaluate { p1 := false } == false

-- calaw-cc-745-63-4-a-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_4_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_4_a.evaluate { p1 := false } == false

-- calaw-cc-745-63-4-b-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_4_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_4_b.evaluate { p1 := false } == false

-- calaw-cc-745-63-4-c-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_4_c.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_4_c.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745-63-5-a-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_5_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_5_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745-63-5-b-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_5_b.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_5_b.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745-63-6-a-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_6_a.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_6_a.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-745-63-6-b-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_6_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_6_b.evaluate { p1 := false } == false

-- calaw-cc-745-63-7-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_7.evaluate { p1 := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_7.evaluate { p1 := false } == false

-- calaw-cc-745-63-8-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_8.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_63_8.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-745-64-1-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_64_1.evaluate { hasAppropriateChiefJustice := true, hasRulesRequiredUnder745_6To745_63 := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_64_1.evaluate { hasAppropriateChiefJustice := false, hasRulesRequiredUnder745_6To745_63 := false } == false

-- calaw-cc-745-64-1-1-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_64_1_1.evaluate { hasRulesUnderSubsectionOne := true, hasStatutoryInstrumentsActInquiry := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_64_1_1.evaluate { hasRulesUnderSubsectionOne := false, hasStatutoryInstrumentsActInquiry := false } == false

-- calaw-cc-745-64-2-gate
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_64_2.evaluate { p1 := true, p2 := true, p3 := true } == true
#guard CaLaw.Semantics.ParoleIneligibilityReviewHearingMeaning.CC_745_64_2.evaluate { p1 := false, p2 := false, p3 := false } == false

-- calaw-cc-785-clerk-of-appeal-court-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_CLERK_OF_APPEAL_COURT.evaluate { hasPartXXVII := true, hasLocalClerkOfAppealCourt := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_CLERK_OF_APPEAL_COURT.evaluate { hasPartXXVII := false, hasLocalClerkOfAppealCourt := false } == false

-- calaw-cc-785-informant-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_INFORMANT.evaluate { hasPartXXVII := true, hasLaysInformation := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_INFORMANT.evaluate { hasPartXXVII := false, hasLaysInformation := false } == false

-- calaw-cc-785-information-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_INFORMATION.evaluate { hasPartXXVII := true, hasCountInInformation := false, hasComplaint := true, hasJusticeAuthorizedToOrderUnderFederalLaw := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_INFORMATION.evaluate { hasPartXXVII := false, hasCountInInformation := false, hasComplaint := false, hasJusticeAuthorizedToOrderUnderFederalLaw := false } == false

-- calaw-cc-785-order-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_ORDER.evaluate { hasPartXXVII := true, hasMoneyOrder := false, hasOtherOrder := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_ORDER.evaluate { hasPartXXVII := false, hasMoneyOrder := false, hasOtherOrder := false } == false

-- calaw-cc-785-proceedings-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_PROCEEDINGS.evaluate { hasPartXXVII := true, hasPunishableSummarilyUnderFederalLaw := false, hasJusticeAuthorizedToMakeOrderUnderFederalLaw := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_PROCEEDINGS.evaluate { hasPartXXVII := false, hasPunishableSummarilyUnderFederalLaw := false, hasJusticeAuthorizedToMakeOrderUnderFederalLaw := false } == false

-- calaw-cc-785-prosecutor-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_PROSECUTOR.evaluate { hasPartXXVII := true, hasAttorneyGeneral := false, hasRepresentativeOfAttorneyGeneral := false, hasAttorneyGeneralIntervenes := false, hasInformant := false, hasRepresentativeOfInformant := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_PROSECUTOR.evaluate { hasPartXXVII := false, hasAttorneyGeneral := false, hasRepresentativeOfAttorneyGeneral := false, hasAttorneyGeneralIntervenes := false, hasInformant := false, hasRepresentativeOfInformant := false } == false

-- calaw-cc-785-sentence-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_SENTENCE.evaluate { hasPartXXVII := true, hasListedDeclaration := false, hasListedOrder := false, hasListedDisposition := false, hasOtherListedSentenceCategory := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_SENTENCE.evaluate { hasPartXXVII := false, hasListedDeclaration := false, hasListedOrder := false, hasListedDisposition := false, hasOtherListedSentenceCategory := false } == false

-- calaw-cc-785-summary-conviction-court-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_SUMMARY_CONVICTION_COURT.evaluate { hasTerritorialJurisdiction := true, hasExpressGrantToPerson := false, hasExpressGrantToAnyone := false, hasJustice := false, hasProvincialCourtJudge := true, hasGrantToMultipleJustices := false } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_SUMMARY_CONVICTION_COURT.evaluate { hasTerritorialJurisdiction := false, hasExpressGrantToPerson := false, hasExpressGrantToAnyone := false, hasJustice := false, hasProvincialCourtJudge := false, hasGrantToMultipleJustices := false } == false

-- calaw-cc-785-trial-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_TRIAL.evaluate { hasPartXXVII := true, hasComplaintHearing := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_785_TRIAL.evaluate { hasPartXXVII := false, hasComplaintHearing := false } == false

-- calaw-cc-786-1-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_786_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_786_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-786-2-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_786_2.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_786_2.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-786-2-legacy-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_786_2_LEGACY.evaluate { p1 := true, p2 := true, p3 := true, p4 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_786_2_LEGACY.evaluate { p1 := false, p2 := false, p3 := false, p4 := false } == false

-- calaw-cc-787-1-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_787_1.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_787_1.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-787-2-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_787_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_787_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-788-1-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_1.evaluate { p1 := false } == false

-- calaw-cc-788-2-a-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_2_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_2_a.evaluate { p1 := false } == false

-- calaw-cc-788-2-b-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_2_b.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_2_b.evaluate { p1 := false } == false

-- calaw-cc-788-2-c-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_2_c.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_788_2_c.evaluate { p1 := false } == false

-- calaw-cc-789-1-a-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_1_a.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_1_a.evaluate { p1 := false } == false

-- calaw-cc-789-1-b-multiple-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_1_b_MULTIPLE.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_1_b_MULTIPLE.evaluate { p1 := false } == false

-- calaw-cc-789-1-b-counts-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_1_b_COUNTS.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_1_b_COUNTS.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-789-2-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_2.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_789_2.evaluate { p1 := false, p2 := false } == false

-- calaw-cc-790-1-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_790_1.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_790_1.evaluate { p1 := false } == false

-- calaw-cc-790-2-trial-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_790_2_TRIAL.evaluate { p1 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_790_2_TRIAL.evaluate { p1 := false } == false

-- calaw-cc-790-2-after-gate
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_790_2_AFTER.evaluate { p1 := true, p2 := true } == true
#guard CaLaw.Semantics.CcSummaryConvictionCommencementMeaning.CC_790_2_AFTER.evaluate { p1 := false, p2 := false } == false
