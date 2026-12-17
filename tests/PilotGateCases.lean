import CaLaw.Semantics.CriminalPilot

-- CC-2-MD
#guard CaLaw.Semantics.CriminalCodeGates.CC_2_MD.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.CriminalCodeGates.CC_2_MD.evaluate ⟨false, false⟩ == false

-- CC-2-MV
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_2_MV { actusReus := { drawnByNonMuscularPower := true } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_2_MV {} == false

-- CC-2-IND
#guard CaLaw.Semantics.CriminalCodeGates.CC_2_IND.evaluate ⟨false, false, false, true⟩ == true
#guard CaLaw.Semantics.CriminalCodeGates.CC_2_IND.evaluate ⟨false, false, false, false⟩ == false

-- CC-8-1
#guard CaLaw.Semantics.CriminalCodeGates.CC_8_1.evaluate ⟨true, false, false⟩ == true
#guard CaLaw.Semantics.CriminalCodeGates.CC_8_1.evaluate ⟨false, false, false⟩ == false

-- CC-8-2
#guard CaLaw.Semantics.CriminalCodeGates.CC_8_2.evaluate ⟨true, false⟩ == true
#guard CaLaw.Semantics.CriminalCodeGates.CC_8_2.evaluate ⟨false, false⟩ == false

-- CC-8-3
#guard CaLaw.Semantics.CriminalCodeGates.CC_8_3.evaluate ⟨true, false, false, true, false, false⟩ == true
#guard CaLaw.Semantics.CriminalCodeGates.CC_8_3.evaluate ⟨false, false, false, false, false, false⟩ == false

-- CC-9
#guard CaLaw.Semantics.CriminalCodeGates.CC_9.evaluate ⟨false, true, false, false, true, false⟩ == true
#guard CaLaw.Semantics.CriminalCodeGates.CC_9.evaluate ⟨false, false, false, false, false, false⟩ == false

-- CC-21-1
#guard CaLaw.Semantics.CriminalCodeGates.CC_21_1.evaluate ⟨false, false, true⟩ == true
#guard CaLaw.Semantics.CriminalCodeGates.CC_21_1.evaluate ⟨false, false, false⟩ == false

-- CC-21-2
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_21_2 { mensRea := { commonUnlawfulIntention := true, knewOrOughtToKnowProbableConsequence := true }, actusReus := { offenceCommittedInCommonPurpose := true } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_21_2 {} == false

-- CC-22-1
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_22_1 { actusReus := { counselledOtherToBeParty := true, personCounselledIsParty := true } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_22_1 {} == false

-- CC-22-3
#guard CaLaw.Semantics.CriminalCodeGates.CC_22_3.evaluate ⟨false, false, true⟩ == true
#guard CaLaw.Semantics.CriminalCodeGates.CC_22_3.evaluate ⟨false, false, false⟩ == false

-- CC-25-1
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_25_1 { accused := { requiredOrAuthorizedByLaw := true }, mensRea := { actsOnReasonableGrounds := true }, actusReus := { forceNoMoreThanNecessary := true } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_25_1 {} == false

-- CC-25-3
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_25_3 { actusReus := { forceIntendedOrLikelyDeathOrGBH := true } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_25_3 {} == false

-- CC-25-4
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_25_4 { accused := { isLawfullyAssistingPeaceOfficer := true }, actusReus := { proceedingLawfullyToArrest := true, offenceArrestableWithoutWarrant := true, personTakesFlightToAvoidArrest := true, lessViolentMeansUnavailable := true }, mensRea := { believesForceNecessaryFromImminentOrFutureGBH := true } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_25_4 {} == false

-- CC-25-5
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_25_5 { accused := { isPeaceOfficer := true }, actusReus := { inmateEscapingPenitentiary := true, lessViolentMeansUnavailable := true }, mensRea := { believesInmatePosesDeathOrGBHThreat := true } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_25_5 {} == false

-- CC-34-1
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_34_1 { mensRea := { believesForceUsedOrThreatened := true, purposeToDefendOrProtect := true }, actusReus := { actReasonableInCircumstances := true } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_34_1 {} == false

-- CC-34-3
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_34_3 { actusReus := { otherPersonLawEnforcementAct := true } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_34_3 {} == false

-- CC-46-1
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_46_1 { actusReus := { doneInCanada := true, highTreasonAct := true } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_46_1 {} == false

-- CC-46-2
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_46_2 { actusReus := { doneInCanada := true, treasonAct := true } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_46_2 {} == false

-- CC-46-3
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_46_3 { accused := { owesAllegianceToCrown := true }, actusReus := { treasonAct := true } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_46_3 {} == false

-- CC-47-1
#guard CaLaw.Semantics.CriminalCodeGates.CC_47_1.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.CriminalCodeGates.CC_47_1.evaluate ⟨false, false⟩ == false

-- CC-47-3
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_47_3 { actusReus := { singleWitnessOnly := true } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_47_3 {} == false

-- CC-235-1
#guard CaLaw.Semantics.CriminalCodeGates.CC_235_1.evaluate ⟨false, true, true⟩ == true
#guard CaLaw.Semantics.CriminalCodeGates.CC_235_1.evaluate ⟨false, false, false⟩ == false

-- CC-264-1
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_264_1 { mensRea := { recklessAsToHarassment := true }, actusReus := { prohibitedHarassmentConduct := true, conductReasonablyExpectedToCauseSafetyBelief := true } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_264_1 {} == false

-- CC-264-3
#guard CaLaw.Semantics.CriminalCodeGates.CC_264_3.evaluate ⟨true, false, true, true⟩ == true
#guard CaLaw.Semantics.CriminalCodeGates.CC_264_3.evaluate ⟨false, false, false, false⟩ == false

-- CC-264-6
#guard CaLaw.Semantics.CriminalCodeGates.CC_264_6.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.CriminalCodeGates.CC_264_6.evaluate ⟨false, false⟩ == false

-- CC-380-1
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_380_1 { actusReus := { byFraudulentMeans := true, defraudsOfCoveredSubjectMatter := true } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_380_1 {} == false

-- CC-380-1A
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_380_1A { actusReus := { subjectMatterValueDollars := 5001 } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_380_1A {} == false

-- CC-380-1B
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_380_1B { actusReus := { subjectMatterValueDollars := 5000 } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_380_1B { actusReus := { subjectMatterValueDollars := 5001 } } == false

-- CC-380-11
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_380_11 { actusReus := { prosecutedOnIndictment := true, totalSubjectMatterValueDollars := 1000001 } } == true
#guard CaLaw.Semantics.CriminalCodeGates.evaluate rule_CC_380_11 {} == false

-- CC-718
#guard CaLaw.Semantics.CriminalCodeGates.CC_718.evaluate ⟨true, false, false, false, false, false, true⟩ == true
#guard CaLaw.Semantics.CriminalCodeGates.CC_718.evaluate ⟨false, false, false, false, false, false, false⟩ == false
