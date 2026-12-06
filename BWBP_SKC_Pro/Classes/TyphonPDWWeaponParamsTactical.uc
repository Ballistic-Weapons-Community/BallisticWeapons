class TyphonPDWWeaponParamsTactical extends TyphonPDWWeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE - Rapid Fire
    //=================================================================	
	
	Begin Object Class=TyphonPDWParams_PrimaryEffect Name=TacticalPrimaryEffectParams
		DecayRange=(Min=1050,Max=3150) // 20-60m
		Damage=27.000000
        HeadMult=3.25
        LimbMult=0.75
		RangeAtten=0.5
		PenetrationEnergy=32
		Inaccuracy=(X=64,Y=64)
		MuzzleFlashClass=Class'BWBP_SKC_Pro.TyphonPDWFlashEmitter'
		Recoil=200.000000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.Typhon.Typhon-Fire',Volume=9.500000,Slot=SLOT_Interact,bNoOverride=False)
	End Object
		
	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=0.085000
		AimedFireAnim="SightFire"
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams'
	End Object
	
	//=================================================================
    // PRIMARY FIRE - Charged Fire
    //=================================================================	
	
	Begin Object Class=TyphonPDWParams_PrimaryEffectCharged Name=TacticalPrimaryEffectParamsCharged
		DecayRange=(Min=1050,Max=3150) // 20-60m
		PenetrationEnergy=64
		Damage=40.000000
        HeadMult=3.25
        LimbMult=0.75
		RangeAtten=0.5
		Inaccuracy=(X=128,Y=128)
		FlashScaleFactor=0.50000
		Recoil=384.000000
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParamsCharged
		FireInterval=0.225000
		FireAnim="Fire"
		AimedFireAnim="Fire"
		AmmoPerFire=2
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParamsCharged'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.25
		ADSViewBindFactor=0.7
		EscapeMultiplier=1.1
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.030000),(InVal=0.400000,OutVal=0.050000),(InVal=0.600000,OutVal=0.10000),(InVal=0.800000,OutVal=0.120000),(InVal=1.000000,OutVal=0.16)))
        YCurve=(Points=(,(InVal=0.100000,OutVal=0.100000),(InVal=0.200000,OutVal=0.25),(InVal=0.400000,OutVal=0.5),(InVal=0.600000,OutVal=0.600000),(InVal=1.000000,OutVal=1.000000)))
        XRandFactor=0.1
		YRandFactor=0.1
		ClimbTime=0.04
		DeclineDelay=0.185000
		DeclineTime=0.75
		CrouchMultiplier=0.85
		HipMultiplier=1.25
		MaxMoveMultiplier=1.5 //stock
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		ADSViewBindFactor=0
		ADSMultiplier=0.35
		AimAdjustTime=0.6
		AimSpread=(Min=256,Max=768)
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=0.90000
        ChaosSpeedThreshold=300.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=TacticalParams
		WeaponBoneScales(0)=(BoneName="Ladder",Slot=52,Scale=0f)
		SightingTime=0.25
		InventorySize=4
		SightMoveSpeedFactor=0.6
		DisplaceDurationMult=1
		MagAmmo=20
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		FireParams(1)=FireParams'TacticalPrimaryFireParamsCharged'
	End Object
	Layouts(0)=WeaponParams'TacticalParams'
	
	//Camos =====================================
}