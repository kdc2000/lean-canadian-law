import CaLaw.Semantics.Adapters

-- CC-222-2
#guard CaLaw.Semantics.HomicideCausationGates.CC_222_2.evaluate ⟨true, false, false⟩ == true
#guard CaLaw.Semantics.HomicideCausationGates.CC_222_2.evaluate ⟨false, false, false⟩ == false

-- CC-222-3
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_222_3 { facts := [.causesDeathOfHumanBeing] } == true
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_222_3 {} == false

-- CC-222-4
#guard CaLaw.Semantics.HomicideCausationGates.CC_222_4.evaluate ⟨true, false, false⟩ == true
#guard CaLaw.Semantics.HomicideCausationGates.CC_222_4.evaluate ⟨false, false, false⟩ == false

-- CC-223-1
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_223_1 { facts := [.childCompletelyProceededLivingFromMother] } == true
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_223_1 {} == false

-- CC-223-2
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_223_2 { facts := [.causesPreOrDuringBirthInjuryToChild, .childDiesAfterBecomingHumanBeingFromInjury] } == true
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_223_2 {} == false

-- CC-224
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_224 { facts := [.actOrOmissionResultsInDeathOfHumanBeing] } == true
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_224 {} == false

-- CC-225
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_225 { facts := [.causesDangerousBodilyInjury, .deathResultsFromBodilyInjury] } == true
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_225 {} == false

-- CC-226
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_226 { facts := [.causesBodilyInjury, .deathResultsFromBodilyInjury] } == true
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_226 {} == false

-- CC-227-1
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_227_1 { facts := [.isNursePractitioner, .providesMaidInAccordanceWithS241_2] } == true
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_227_1 {} == false

-- CC-227-2
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_227_2 { facts := [.aidsPractitionerProvidingMaidUnderS241_2] } == true
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_227_2 {} == false

-- CC-227-3
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_227_3 { facts := [.invokesS227_1Or2Exemption, .hasReasonableMistakenBeliefOfExemptionFact] } == true
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_227_3 {} == false

-- CC-227-4
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_227_4 { facts := [.consentsToMaidProvidedUnderS241_2] } == true
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_227_4 {} == false

-- CC-227-5-MAID
#guard CaLaw.Semantics.HomicideCausationGates.CC_227_5_MAID.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.HomicideCausationGates.CC_227_5_MAID.evaluate ⟨false, false⟩ == false

-- CC-227-5-MP
#guard CaLaw.Semantics.HomicideCausationGates.CC_227_5_MP.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.HomicideCausationGates.CC_227_5_MP.evaluate ⟨false, false⟩ == false

-- CC-227-5-NP
#guard CaLaw.Semantics.HomicideCausationGates.CC_227_5_NP.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.HomicideCausationGates.CC_227_5_NP.evaluate ⟨false, false⟩ == false

-- CC-228
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_228 { facts := [.causesDeathOfHumanBeing, .byDisorderOrDiseaseFromMindAlone] } == true
#guard CaLaw.Rules.evalRuleHomicideCond CaLaw.Rules.HomicideCausation.rule_CC_228 {} == false

-- CC-2-ORG
#guard CaLaw.Semantics.PartiesDefencesGates.CC_2_ORG.evaluate ⟨false, true, true, true, true⟩ == true
#guard CaLaw.Semantics.PartiesDefencesGates.CC_2_ORG.evaluate ⟨false, false, false, false, false⟩ == false

-- CC-2-REP
#guard CaLaw.Semantics.PartiesDefencesGates.CC_2_REP.evaluate ⟨false, false, false, false, false, true⟩ == true
#guard CaLaw.Semantics.PartiesDefencesGates.CC_2_REP.evaluate ⟨false, false, false, false, false, false⟩ == false

-- CC-2-SO
#guard CaLaw.Semantics.PartiesDefencesGates.CC_2_SO.evaluate ⟨true, false, false, true⟩ == true
#guard CaLaw.Semantics.PartiesDefencesGates.CC_2_SO.evaluate ⟨false, false, false, false⟩ == false

-- CC-2-WPN
#guard CaLaw.Semantics.PartiesDefencesGates.CC_2_WPN.evaluate ⟨false, false, false, false, false, false, true⟩ == true
#guard CaLaw.Semantics.PartiesDefencesGates.CC_2_WPN.evaluate ⟨false, false, false, false, false, false, false⟩ == false

-- CC-22.1-NEGL
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_22_1_NEGL { facts := [.offenceRequiresProofOfNegligence, .representativePartyWithinAuthority, .seniorOfficerMarkedlyDepartsStandardOfCare] } == true
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_22_1_NEGL {} == false

-- CC-22.2-FAULT
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_22_2_FAULT { facts := [.offenceRequiresProofOfFaultOtherThanNegligence, .intentAtLeastInPartToBenefitOrganization, .seniorOfficerFailsToStopRepresentative] } == true
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_22_2_FAULT {} == false

-- CC-23-1
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_23_1 { facts := [.knowsOtherHasBeenPartyToOffence, .receivesComfortsOrAssistsToEnableEscape] } == true
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_23_1 {} == false

-- CC-23.1-FGC
#guard CaLaw.Semantics.PartiesDefencesGates.CC_23_1_FGC.evaluate ⟨true, false⟩ == true
#guard CaLaw.Semantics.PartiesDefencesGates.CC_23_1_FGC.evaluate ⟨false, false⟩ == false

-- CC-24-1
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_24_1 { facts := [.intentToCommitOffence, .actOrOmissionToCarryOutIntention] } == true
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_24_1 {} == false

-- CC-24-2
#guard CaLaw.Semantics.PartiesDefencesGates.CC_24_2.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.PartiesDefencesGates.CC_24_2.evaluate ⟨false, false⟩ == false

-- CC-33.1-1
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_33_1_1 { facts := [.offenceWithin33_1_3, .lacksGeneralIntentOrVoluntarinessByExtremeIntoxication, .allOtherElementsOfOffencePresent, .markedDepartureBeforeExtremeIntoxication] } == true
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_33_1_1 {} == false

-- CC-33.1-2
#guard CaLaw.Semantics.PartiesDefencesGates.CC_33_1_2.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.PartiesDefencesGates.CC_33_1_2.evaluate ⟨false, false⟩ == false

-- CC-33.1-3
#guard CaLaw.Semantics.PartiesDefencesGates.CC_33_1_3.evaluate ⟨true, false, false, true⟩ == true
#guard CaLaw.Semantics.PartiesDefencesGates.CC_33_1_3.evaluate ⟨false, false, false, false⟩ == false

-- CC-33.1-4
#guard CaLaw.Semantics.PartiesDefencesGates.CC_33_1_4.evaluate ⟨true, false, true⟩ == true
#guard CaLaw.Semantics.PartiesDefencesGates.CC_33_1_4.evaluate ⟨false, false, false⟩ == false

-- CC-34-2
#guard CaLaw.Semantics.PartiesDefencesGates.CC_34_2.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.PartiesDefencesGates.CC_34_2.evaluate ⟨false, false⟩ == false

-- CC-35-1
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_35_1 { facts := [.beliefOnReasonableGroundsPeaceablePossession, .beliefOnReasonableGroundsOtherEnteringTakingOrDamaging, .actForPurposeOfPreventingOrRetaking, .actReasonableInCircumstances] } == true
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_35_1 {} == false

-- CC-35-2
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_35_2 { facts := [.possessorHasNoClaimOfRight, .otherEntitledToPossessionByLaw] } == true
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_35_2 {} == false

-- CC-35-3
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_35_3 { facts := [.otherActingUnderLawInAdministrationOrEnforcement] } == true
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_35_3 {} == false

-- CC-43
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_43 { facts := [.forceUsedByWayOfCorrection, .forceTowardPupilOrChildUnderCare, .forceDoesNotExceedReasonable] } == true
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_43 {} == false

-- CC-45
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_45 { facts := [.operationForBenefitOfPerson, .operationWithReasonableCareAndSkill, .reasonableToPerformOperation] } == true
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_45 {} == false

-- CC-46-4
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_46_4 { facts := [.treasonToConspire] } == true
#guard CaLaw.Rules.evalRuleCcPdCond CaLaw.Rules.PartiesDefences.rule_CC_46_4 {} == false

-- CC-2-AG
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_AG.evaluate ⟨true, false, false, false, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_AG.evaluate ⟨false, false, false, false, false⟩ == false

-- CC-2-CF
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_CF.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_CF.evaluate ⟨false, false⟩ == false

-- CC-2-CLP
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_CLP.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_CLP.evaluate ⟨false, false⟩ == false

-- CC-2-PROP
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_PROP.evaluate ⟨false, false, false, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_PROP.evaluate ⟨false, false, false, false⟩ == false

-- CC-2-VICTIM
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_VICTIM.evaluate ⟨false, true, false, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_VICTIM.evaluate ⟨false, false, false, false⟩ == false

-- CC-2-VS
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_VS.evaluate ⟨false, false, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_VS.evaluate ⟨false, false, false⟩ == false

-- CC-2.1
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_1.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_1.evaluate ⟨false, false⟩ == false

-- CC-2.2-1
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_2_2_1 { facts := [.provisionInListedVictimSections, .victimDeadOrIncapable] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_2_2_1 {} == false

-- CC-2.2-2
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_2_2_2 { facts := [.foundUnfitToStandTrial] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_2_2_2 {} == false

-- CC-2.3-1
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_3_1.evaluate ⟨false, false, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_2_3_1.evaluate ⟨false, false, false⟩ == false

-- CC-2.3-2
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_2_3_2 { facts := [.proceedingArisesFromActThatWouldBeOffenceInCanada] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_2_3_2 {} == false

-- CC-2.3-3
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_2_3_3 { facts := [.subjectToDppAct] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_2_3_3 {} == false

-- CC-3
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_3.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_3.evaluate ⟨false, false⟩ == false

-- CC-3.1-1
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_3_1_1 { facts := [] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_3_1_1 { facts := [.otherwiseProvidedOrOrdered] } == false

-- CC-3.1-2
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_3_1_2 { facts := [.doneFromBenchAndReducedToWriting] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_3_1_2 {} == false

-- CC-4-1
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_4_1.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_4_1.evaluate ⟨false, false⟩ == false

-- CC-4-2
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_4_2 { facts := [.valueOfValuableSecurityIsMaterial] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_4_2 {} == false

-- CC-4-3
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_4_3.evaluate ⟨false, false, false, false, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_4_3.evaluate ⟨false, false, false, false, false⟩ == false

-- CC-4-4
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_4_4 { facts := [.offenceRelatesToSubjectDealtWithInAnotherAct] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_4_4 {} == false

-- CC-4-5
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_4_5.evaluate ⟨true, false⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_4_5.evaluate ⟨false, false⟩ == false

-- CC-4-6
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_4_6.evaluate ⟨true, false, false, false, true, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_4_6.evaluate ⟨false, false, false, false, false, false⟩ == false

-- CC-4-61
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_4_61.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_4_61.evaluate ⟨false, false⟩ == false

-- CC-4-7
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_4_7.evaluate ⟨true, false, false, true, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_4_7.evaluate ⟨false, false, false, false, false⟩ == false

-- CC-4-8
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_4_8.evaluate ⟨false, true, false⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_4_8.evaluate ⟨false, false, false⟩ == false

-- CC-5
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_5.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_5.evaluate ⟨false, false⟩ == false

-- CC-6-1
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_6_1 { facts := [.enactmentCreatesOffenceAndAuthorizesPunishment] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_6_1 {} == false

-- CC-6-1B
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_6_1B { facts := [.enactmentCreatesOffenceAndAuthorizesPunishment] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_6_1B {} == false

-- CC-6-2
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_6_2.evaluate ⟨true, false, false, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_6_2.evaluate ⟨false, false, false, false⟩ == false

-- CC-6-3
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_6_3.evaluate ⟨false, false, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_6_3.evaluate ⟨false, false, false⟩ == false

-- CC-10-1
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_10_1 { facts := [.summaryContemptInFaceOfCourt, .punishmentImposed] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_10_1 {} == false

-- CC-10-2
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_10_2 { facts := [.summaryContemptNotInFaceOfCourt, .punishmentImposed] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_10_2 {} == false

-- CC-10-3
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_10_3.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_10_3.evaluate ⟨false, false⟩ == false

-- CC-11
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_11.evaluate ⟨true, true, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_11.evaluate ⟨false, false, false⟩ == false

-- CC-12
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_12 { facts := [.offenceUnderMoreThanOneAct] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_12 {} == false

-- CC-14
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_14.evaluate ⟨true, false⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_14.evaluate ⟨false, false⟩ == false

-- CC-15
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_15 { facts := [.actInObedienceToDeFactoSovereignLaws] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_15 {} == false

-- CC-16-1
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_16_1 { facts := [.sufferingFromMentalDisorder, .incapableOfKnowingActWasWrong] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_16_1 {} == false

-- CC-16-2
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_16_2.evaluate ⟨true, false⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_16_2.evaluate ⟨false, false⟩ == false

-- CC-16-3
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_16_3.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_16_3.evaluate ⟨false, false⟩ == false

-- CC-17
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_17 { facts := [.compulsionByThreatsFromPresentPerson, .believesThreatsWillBeCarriedOut] } == true
#guard CaLaw.Rules.evalRuleCcFgCond CaLaw.Rules.FoundationsGeneral.rule_CC_17 {} == false

-- CC-18
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_18.evaluate ⟨true, true, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_18.evaluate ⟨false, false, false⟩ == false

-- CC-20
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_20.evaluate ⟨true, true, true⟩ == true
#guard CaLaw.Semantics.FoundationsGeneralGates.CC_20.evaluate ⟨false, false, false⟩ == false

-- CC-7-1
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_1.evaluate ⟨true, true, false, true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_1.evaluate ⟨false, false, false, false, false⟩ == false

-- CC-7-2
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2.evaluate ⟨false, false⟩ == false

-- CC-7-2.01
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_01.evaluate ⟨true, false, false, true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_01.evaluate ⟨false, false, false, false, false⟩ == false

-- CC-7-2.02-CONV
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_02_CONV.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_02_CONV.evaluate ⟨false, false⟩ == false

-- CC-7-2.1
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_1.evaluate ⟨true, false, false, false, false, false, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_1.evaluate ⟨false, false, false, false, false, false, false, false⟩ == false

-- CC-7-2.2
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_2.evaluate ⟨true, true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_2.evaluate ⟨false, false, false⟩ == false

-- CC-7-2.21
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_21.evaluate ⟨true, false, false, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_21.evaluate ⟨false, false, false, false, false⟩ == false

-- CC-7-2.3
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_3.evaluate ⟨true, true, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_3.evaluate ⟨false, false, false, false⟩ == false

-- CC-7-2.31
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_31.evaluate ⟨true, true, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_31.evaluate ⟨false, false, false, false⟩ == false

-- CC-7-2.33
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_33.evaluate ⟨false, true, false⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_33.evaluate ⟨false, false, false⟩ == false

-- CC-7-2.34-AGR
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_AGR.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_AGR.evaluate ⟨false, false⟩ == false

-- CC-7-2.34-CCM
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_CCM.evaluate ⟨true, false, true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_CCM.evaluate ⟨false, false, false, false⟩ == false

-- CC-7-2.34-CMPS
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_CMPS.evaluate ⟨true, false, true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_CMPS.evaluate ⟨false, false, false, false⟩ == false

-- CC-7-2.34-FE
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_FE.evaluate ⟨true, false, true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_FE.evaluate ⟨false, false, false, false⟩ == false

-- CC-7-2.34-PS
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_PS.evaluate ⟨false, true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_PS.evaluate ⟨false, false, false⟩ == false

-- CC-7-2.34-SF
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_SF.evaluate ⟨true, false⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_SF.evaluate ⟨false, false⟩ == false

-- CC-7-2.34-SS
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_SS.evaluate ⟨true, true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_34_SS.evaluate ⟨false, false, false⟩ == false

-- CC-7-2.35
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_35.evaluate ⟨true, true, false, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_35.evaluate ⟨false, false, false, false, false⟩ == false

-- CC-7-2.36
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_36.evaluate ⟨true, true, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_36.evaluate ⟨false, false, false, false⟩ == false

-- CC-7-2.37
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_37.evaluate ⟨false, true, false⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_37.evaluate ⟨false, false, false⟩ == false

-- CC-7-2.38-AGR
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_AGR.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_AGR.evaluate ⟨false, false⟩ == false

-- CC-7-2.38-CCM
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_CCM.evaluate ⟨true, false, true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_CCM.evaluate ⟨false, false, false, false⟩ == false

-- CC-7-2.38-CMPS
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_CMPS.evaluate ⟨true, false, true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_CMPS.evaluate ⟨false, false, false, false⟩ == false

-- CC-7-2.38-FE
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_FE.evaluate ⟨true, false, true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_FE.evaluate ⟨false, false, false, false⟩ == false

-- CC-7-2.38-LG
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_LG.evaluate ⟨true, true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_LG.evaluate ⟨false, false, false⟩ == false

-- CC-7-2.38-PS
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_PS.evaluate ⟨false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_PS.evaluate ⟨false, false⟩ == false

-- CC-7-2.38-SF
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_SF.evaluate ⟨true, false⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_2_38_SF.evaluate ⟨false, false⟩ == false

-- CC-7-3
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3.evaluate ⟨true, false, false, false, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3.evaluate ⟨false, false, false, false, false, false⟩ == false

-- CC-7-3.1
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_1.evaluate ⟨true, false, false, false, false, false, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_1.evaluate ⟨false, false, false, false, false, false, false, false⟩ == false

-- CC-7-3.7
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_7.evaluate ⟨true, false, false, false, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_7.evaluate ⟨false, false, false, false, false, false⟩ == false

-- CC-7-3.71
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_71.evaluate ⟨true, false, false, false, false, false, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_71.evaluate ⟨false, false, false, false, false, false, false, false⟩ == false

-- CC-7-3.72
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_72.evaluate ⟨true, false, false, false, false, false, false, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_72.evaluate ⟨false, false, false, false, false, false, false, false, false⟩ == false

-- CC-7-3.73
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_73.evaluate ⟨true, false, false, false, false, false, false, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_73.evaluate ⟨false, false, false, false, false, false, false, false, false⟩ == false

-- CC-7-3.74
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_74.evaluate ⟨true, false, false, true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_74.evaluate ⟨false, false, false, false, false⟩ == false

-- CC-7-3.75
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_75.evaluate ⟨true, true, false, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_3_75.evaluate ⟨false, false, false, false, false⟩ == false

-- CC-7-4
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4.evaluate ⟨true, true, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4.evaluate ⟨false, false, false⟩ == false

-- CC-7-4.1
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_1.evaluate ⟨true, true, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_1.evaluate ⟨false, false, false, false⟩ == false

-- CC-7-4.11
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_11.evaluate ⟨true, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_11.evaluate ⟨false, false, false⟩ == false

-- CC-7-4.2
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_2.evaluate ⟨true, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_2.evaluate ⟨false, false, false⟩ == false

-- CC-7-4.3
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_3.evaluate ⟨false, true, false⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_4_3.evaluate ⟨false, false, false⟩ == false

-- CC-7-5
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_5.evaluate ⟨true, false⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_5.evaluate ⟨false, false⟩ == false

-- CC-7-5.1
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_5_1.evaluate ⟨true, false, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_5_1.evaluate ⟨false, false, false, false⟩ == false

-- CC-7-6
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_6.evaluate ⟨true, true, false, false, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_6.evaluate ⟨false, false, false, false, false, false⟩ == false

-- CC-7-8-FLIGHT
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_8_FLIGHT.evaluate ⟨true, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_8_FLIGHT.evaluate ⟨false, false, false⟩ == false

-- CC-7-8-INFLIGHT
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_8_INFLIGHT.evaluate ⟨true, false, false⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_8_INFLIGHT.evaluate ⟨false, false, false⟩ == false

-- CC-7-9-INSERVICE
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_9_INSERVICE.evaluate ⟨true, false, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_9_INSERVICE.evaluate ⟨false, false, false, false⟩ == false

-- CC-7-10
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_10.evaluate ⟨true, true, true, false⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_10.evaluate ⟨false, false, false, false⟩ == false

-- CC-7-11
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_11.evaluate ⟨true, false, false, true⟩ == true
#guard CaLaw.Semantics.ExtraterritorialJurisdictionGates.CC_7_11.evaluate ⟨false, false, false, false⟩ == false

-- OASP-2-ALLOWANCE
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_ALLOWANCE.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_ALLOWANCE.evaluate ⟨false, false⟩ == false

-- OASP-2-APPLICANT
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_APPLICANT.evaluate ⟨false, false, true⟩ == true
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_APPLICANT.evaluate ⟨false, false, false⟩ == false

-- OASP-2-APPLICATION
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_APPLICATION.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_APPLICATION.evaluate ⟨false, false⟩ == false

-- OASP-2-BENEFIT
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_BENEFIT.evaluate ⟨false, false, true⟩ == true
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_BENEFIT.evaluate ⟨false, false, false⟩ == false

-- OASP-2-CPI
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_CPI.evaluate ⟨true, true, true, true⟩ == true
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_CPI.evaluate ⟨false, false, false, false⟩ == false

-- OASP-2-FIRST-ADJ-Q
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_FIRST_ADJ_Q { paymentQuarter := .april } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_FIRST_ADJ_Q {} == false

-- OASP-2-MINISTER
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_MINISTER.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_MINISTER.evaluate ⟨false, false⟩ == false

-- OASP-2-PAYMENT-PERIOD
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PAYMENT_PERIOD { yyyymm := 199804 } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_PAYMENT_PERIOD {} == false

-- OASP-2-PAYMENT-QUARTER
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PAYMENT_QUARTER.evaluate ⟨true, true, false, false, false, true, true⟩ == true
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PAYMENT_QUARTER.evaluate ⟨false, false, false, false, false, false, false⟩ == false

-- OASP-2-PENSION
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PENSION.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PENSION.evaluate ⟨false, false⟩ == false

-- OASP-2-PENSIONER
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PENSIONER.evaluate ⟨true, false⟩ == true
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PENSIONER.evaluate ⟨false, false⟩ == false

-- OASP-2-PRESCRIBED
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PRESCRIBED.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_PRESCRIBED.evaluate ⟨false, false⟩ == false

-- OASP-2-SECOND-ADJ-Q
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_SECOND_ADJ_Q { paymentQuarter := .january } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_SECOND_ADJ_Q {} == false

-- OASP-2-SUPPLEMENT
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_SUPPLEMENT.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.OasPensionEligibilityAmountGates.OASP_2_SUPPLEMENT.evaluate ⟨false, false⟩ == false

-- OASP-2.1-1
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_1_1 { facts := [.fullPensionCalculatedUnderSection7, .fullAmountExcludesS7_1DeferralIncrease] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_2_1_1 {} == false

-- OASP-3-1A
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_1A { facts := [.wasPensionerOn19770701] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_1A {} == false

-- OASP-3-1B
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_1B { ageYears := 65, ageYearsOn19770701 := 25, facts := [.residedInCanadaOn19770701,.residedInCanada10YearsPrecedingApproval] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_1B {} == false

-- OASP-3-1C
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_1C { ageYears := 65, canadaResYearsAfter18 := 40 } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_1C {} == false

-- OASP-3-2
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_2 { ageYears := 65, canadaResYearsAfter18 := 20 } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_2 {} == false

-- OASP-3-4
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_4 { canadaResAggregateMonths := 121, facts := [.calculatingPartialPensionUnderS3_3] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_4 {} == false

-- OASP-3-5
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_5 { facts := [.partialPensionApplicationApproved, .increaseBasedOnPostApprovalResidence] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_3_5 {} == false

-- OASP-4-1
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_4_1 { facts := [.legallyResidentInCanadaOnDayPrecedingCeasingResidence] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_4_1 {} == false

-- OASP-4-2
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_4_2 { facts := [.regulationsMadeForS4_1Purposes] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_4_2 {} == false

-- OASP-4.1
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_4_d1 { facts := [.ministerIntendsToWaiveApplicationUnderS5_4, .availableInfoIncludesPrescribedInfo, .noEvidenceToTheContrary] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_4_d1 {} == false

-- OASP-5-1A
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1A {} == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1A { facts := [.qualifiedUnderS3_1OrS3_2,.applicationMadeOrDeemedOrWaived,.applicationApproved] } == false

-- OASP-5-1B
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1B { periodYyyymmdd := 20200101, approvalYyyymmdd := 20200102 } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1B {} == false

-- OASP-5-2
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_2 { facts := [.allowanceCeasedPayableUnderPartIII, .cessationByReasonOfAttaining65] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_2 {} == false

-- OASP-5-3
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_3 { incarcerationPeriodMonth := 2, prisonSentenceDays := 91, facts := [.provincialAgreementUnderDesdaS41] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_3 {} == false

-- OASP-5-4
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_4 { facts := [.waiverExercisedOnDayAttains65, .ministerSatisfiedOnDayAttains65OfQualification] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_4 {} == false

-- OASP-5-5
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_5 { facts := [.ministerIntendsToWaiveApplicationUnderS5_4] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_5 {} == false

-- OASP-5-6
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_6 { facts := [.beforeDayAttains65, .inaccuraciesInMinisterInfoUnderS5_5] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_6 {} == false

-- OASP-5-7
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_7 { facts := [.beforeDayAttains65, .personDeclinesWaiverInWriting] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_7 {} == false

-- OASP-5-8
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_8 { facts := [.beforeDayAttains65] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_8 {} == false

-- OASP-5.1-1
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1_1 { facts := [.writtenWithdrawalNoticeGivenToMinister, .beforePensionPaymentCommences] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1_1 {} == false

-- OASP-5.1-2
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1_2 { facts := [.applicationWithdrawnUnderS5_1_1, .proposedUseAfterWithdrawal, .useIsEligibilityDetermination] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_5_1_2 {} == false

-- OASP-6
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_6 { yearsSinceCensus := 31, facts := [.requestToAscertainAgeOfPensionerOrApplicant,.oasRegulationConditionsSatisfied] } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_6 {} == false

-- OASP-7-4
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_7_4 { cpiFirstAdjQuarterMilli := 100, cpiSecondAdjQuarterMilli := 101 } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_7_4 {} == false

-- OASP-7.1-4
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_7_1_4 { yyyymm := 201306 } == true
#guard CaLaw.Rules.evalRuleOasPensionCond CaLaw.Rules.OasPensionEligibilityAmount.rule_OASP_7_1_4 { yyyymm := 201307 } == false

-- CWB-D-ANI
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_ANI.evaluate ⟨true, false, false, false, false⟩ == true
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_ANI.evaluate ⟨false, false, false, false, false⟩ == false

-- CWB-D-COHAB
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_COHAB.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_COHAB.evaluate ⟨false, false⟩ == false

-- CWB-D-DEI
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_DEI.evaluate ⟨true, true⟩ == true
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_DEI.evaluate ⟨false, false⟩ == false

-- CWB-D-EDEP
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_EDEP.evaluate ⟨true, true, true, false⟩ == true
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_EDEP.evaluate ⟨false, false, false, false⟩ == false

-- CWB-D-ESPOUSE
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_ESPOUSE.evaluate ⟨false, true, true⟩ == true
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_ESPOUSE.evaluate ⟨false, false, false⟩ == false

-- CWB-D-IIND
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_IIND.evaluate ⟨false, false, false, true⟩ == true
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_IIND.evaluate ⟨false, false, false, false⟩ == false

-- CWB-D-WI
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_WI.evaluate ⟨false, false, true, false⟩ == true
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_WI.evaluate ⟨false, false, false, false⟩ == false

-- CWB-D-COHAB-1226
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_COHAB_1226.evaluate ⟨true, false, false⟩ == true
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_COHAB_1226.evaluate ⟨false, false, false⟩ == false

-- CWB-D-DEI-1186
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_DEI_1186.evaluate ⟨false, false, false, false, true⟩ == true
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_DEI_1186.evaluate ⟨false, false, false, false, false⟩ == false

-- CWB-D-QSTUD-1186
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_QSTUD_1186.evaluate ⟨false, true, false, false, true, true⟩ == true
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_QSTUD_1186.evaluate ⟨false, false, false, false, false, false⟩ == false

-- CWB-D-CHILD-252
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_CHILD_252.evaluate ⟨false, false, false, false, true⟩ == true
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_CHILD_252.evaluate ⟨false, false, false, false, false⟩ == false

-- CWB-D-PARENT-252
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_PARENT_252.evaluate ⟨false, false, true⟩ == true
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_D_PARENT_252.evaluate ⟨false, false, false⟩ == false

-- CWB-122.7-1.1
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_122_7_1_1.evaluate ⟨true, false, true⟩ == true
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_122_7_1_1.evaluate ⟨false, false, false⟩ == false

-- CWB-122.7-1.2
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_122_7_1_2.evaluate ⟨true, true, true, false⟩ == true
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_122_7_1_2.evaluate ⟨false, false, false, false⟩ == false

-- CWB-122.71
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_122_71.evaluate ⟨true, true, true, false, true⟩ == true
#guard CaLaw.Semantics.CanadaWorkersBenefitGates.CWB_122_71.evaluate ⟨false, false, false, false, false⟩ == false
