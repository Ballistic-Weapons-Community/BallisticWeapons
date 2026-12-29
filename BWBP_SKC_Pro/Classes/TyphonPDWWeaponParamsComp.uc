class TyphonPDWWeaponParamsComp extends TyphonPDWWeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE - Rapid Fire
    //=================================================================	
	
	Begin Object Class=TyphonPDWParams_PrimaryEffect Name=ArenaPrimaryEffectParams
		DecayRange=(Min=1050,Max=2100)
		PenetrationEnergy=32
		Damage=38.000000
		RangeAtten=0.75f
		MuzzleFlashClass=Class'BWBP_SKC_Pro.TyphonPDWFlashEmitter'
		Recoil=200.000000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.Typhon.Typhon-Fire',Volume=9.500000,Slot=SLOT_Interact,bNoOverride=False)
	End Object
		
	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.125000
		FireAnim="SightFire"
		AimedFireAnim="SightFire"
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object
	
	//=================================================================
    // PRIMARY FIRE - Charged Fire
    //=================================================================	
	
	Begin Object Class=TyphonPDWParams_PrimaryEffectCharged Name=ArenaPrimaryEffectParamsCharged
		DecayRange=(Min=1575,Max=3675)
		PenetrationEnergy=64
		Damage=54.000000
		RangeAtten=0.75f
		FlashScaleFactor=0.50000
		Recoil=384.000000
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParamsCharged
		FireInterval=0.225000
		FireAnim="Fire"
		AimedFireAnim="SightFire"
		AmmoPerFire=2
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParamsCharged'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.45
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.030000),(InVal=0.400000,OutVal=0.050000),(InVal=0.600000,OutVal=0.10000),(InVal=0.800000,OutVal=0.120000),(InVal=1.000000,OutVal=0.16)))
        YCurve=(Points=(,(InVal=0.100000,OutVal=0.100000),(InVal=0.200000,OutVal=0.25),(InVal=0.400000,OutVal=0.500000),(InVal=0.600000,OutVal=0.600000),(InVal=1.000000,OutVal=1.000000)))
        XRandFactor=0.15000
		YRandFactor=0.15000
		ClimbTime=0.04
		DeclineDelay=0.185000
		DeclineTime=0.75
		CrouchMultiplier=0.85
		HipMultiplier=1.25
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		AimSpread=(Min=64,Max=384)
		ADSMultiplier=0.50000
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		AimAdjustTime=0.450000
		ChaosDeclineTime=0.90000
        ChaosSpeedThreshold=300.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=ArenaParams
		WeaponBoneScales(0)=(BoneName="Ladder",Slot=52,Scale=0f)
		SightingTime=0.250000
		InventorySize=4
		SightMoveSpeedFactor=0.9
		DisplaceDurationMult=1
		MagAmmo=20
		ReloadAnimRate=1.25
		CockAnimRate=1.25
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		FireParams(1)=FireParams'ArenaPrimaryFireParamsCharged'
	End Object
	Layouts(0)=WeaponParams'ArenaParams'
	
	//Camos =====================================
}