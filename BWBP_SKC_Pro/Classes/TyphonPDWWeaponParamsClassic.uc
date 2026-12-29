class TyphonPDWWeaponParamsClassic extends TyphonPDWWeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=TyphonPDWParams_PrimaryEffect Name=ClassicPrimaryEffectParams
		DecayRange=(Min=1800,Max=3600)
		Damage=26.000000
		RangeAtten=0.30000
		MuzzleFlashClass=Class'BWBP_SKC_Pro.LS14FlashEmitter'
		Recoil=70.000000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.Typhon.Typhon-Fire',Volume=7.500000,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	//Charged
	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.125000
		FireAnim="SightFire"
		AimedFireAnim="SightFire"
		FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object
		
		Begin Object Class=TyphonPDWParams_PrimaryEffectCharged Name=ClassicPrimaryEffectParamsCharged
		DecayRange=(Min=1800,Max=3600)
		Damage=51.000000
		RangeAtten=0.30000
		FlashScaleFactor=0.050000
		Recoil=140.000000
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParamsCharged
		FireInterval=1.500000
		FireAnim="Fire"
		AimedFireAnim="Fire"
		AmmoPerFire=5
		FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParamsCharged'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		ViewBindFactor=0.45
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.030000),(InVal=0.400000,OutVal=0.050000),(InVal=0.600000,OutVal=0.10000),(InVal=0.800000,OutVal=0.120000),(InVal=1.000000,OutVal=0.16)))
        YCurve=(Points=(,(InVal=0.100000,OutVal=0.100000),(InVal=0.200000,OutVal=0.25),(InVal=0.400000,OutVal=0.500000),(InVal=0.600000,OutVal=0.600000),(InVal=1.000000,OutVal=1.000000)))
        XRandFactor=0.15000
		YRandFactor=0.15000
		DeclineTime=0.9
		DeclineDelay=0.4000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams //heavy smg handling
		AimSpread=(Min=32,Max=512)
		ADSMultiplier=0.200000
		AimAdjustTime=0.450000
		SprintChaos=0.400000
		SprintOffset=(Pitch=-3000,Yaw=-4000)
		JumpChaos=0.350000
		JumpOffSet=(Pitch=1000,Yaw=-500)
		FallingChaos=0.400000
		ChaosDeclineTime=0.90000
		ChaosSpeedThreshold=15000.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=ClassicParams
		InventorySize=4
		WeaponBoneScales(0)=(BoneName="Ladder",Slot=52,Scale=0f)
		Weight=30
		SightingTime=0.250000
		//SightOffset=(X=-4.000000,Y=0.200000,Z=14.800000)
		SightPivot=(Pitch=0)
		PlayerSpeedFactor=1
		PlayerJumpFactor=1
		SightMoveSpeedFactor=0.9
		DisplaceDurationMult=1
		bNeedCock=True
		MagAmmo=25
		ViewOffset=(X=5.000000,Y=4.000000,Z=-2.500000)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		FireParams(1)=FireParams'ClassicPrimaryFireParamsCharged'
	End Object
	
	Layouts(0)=WeaponParams'ClassicParams'
	
	//Camos =====================================
}