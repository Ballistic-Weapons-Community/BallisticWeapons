class FG50WeaponParamsClassic extends FG50WeaponParams;

static simulated function OnInitialize(BallisticWeapon BW)
{
	FG50Machinegun(BW).HeatDecayRate=0.1;
}

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=InstantEffectParams Name=ClassicPrimaryEffectParams
		TraceRange=(Min=15000.000000,Max=15000.000000)
		WaterTraceRange=6000.0
		DecayRange=(Min=0.0,Max=0.0)
		Damage=65
		HeadMult=2.0
		LimbMult=0.5
		DamageType=Class'BWBP_SKC_Pro.DT_FG50Torso'
		DamageTypeHead=Class'BWBP_SKC_Pro.DT_FG50Head'
		DamageTypeArm=Class'BWBP_SKC_Pro.DT_FG50Limb'
		PenetrationEnergy=72.000000
		PenetrateForce=350
		bPenetrate=True
		PDamageFactor=0.800000
		WallPDamageFactor=0.800000
		MuzzleFlashClass=Class'BWBP_SKC_Pro.FG50FlashEmitter_C'
		FlashScaleFactor=1.500000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.AS50.FG50-Fire',Volume=7.100000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=512.000000
		Chaos=-1.0
		Inaccuracy=(X=3,Y=3)
		WarnTargetPct=0.200000
		PushBackForce=125.000000
		Heat=0.25
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		TargetState="IncAmmo"
		FireInterval=0.200000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object
	
	Begin Object Class=FG50Params_PriControlledEffect Name=ClassicPriControlledEffectParams
		Damage=65
		HeadMult=1.5f
		LimbMult=0.85f
		PenetrationEnergy=72.000000
		PenetrateForce=350
		bPenetrate=True
		MuzzleFlashClass=Class'BWBP_SKC_Pro.FG50FlashEmitter_C'
		Recoil=384.000000
		PushbackForce=64.000000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.X82.X82-Fire2',Volume=7.100000,Pitch=1.000000,Slot=SLOT_Interact,bNoOverride=False)
		Heat=0.25
	End Object

	Begin Object Class=FireParams Name=ClassicPriControlledFireParams
		TargetState="IncAmmo"
		FireInterval=0.600000
		FireEndAnim=
		AimedFireAnim="SGCFireAimed"
		FireAnimRate=2.400000	
		FireEffectParams(0)=InstantEffectParams'ClassicPriControlledEffectParams'
	End Object
	
	//=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=InstantEffectParams Name=ClassicSecondaryEffectParams
		TraceRange=(Min=15000.000000,Max=15000.000000)
		WaterTraceRange=6000.0
		DecayRange=(Min=0.0,Max=0.0)
		Damage=65
		HeadMult=2.0
		LimbMult=0.5
		DamageType=Class'BWBP_SKC_Pro.DT_FG50Torso'
		DamageTypeHead=Class'BWBP_SKC_Pro.DT_FG50Head'
		DamageTypeArm=Class'BWBP_SKC_Pro.DT_FG50Limb'
		PenetrationEnergy=72.000000
		PenetrateForce=200
		bPenetrate=True
		PDamageFactor=0.800000
		WallPDamageFactor=0.800000
		MuzzleFlashClass=Class'BWBP_SKC_Pro.FG50FlashEmitter_C'
		FlashScaleFactor=1.500000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.AS50.FG50-Fire',Volume=7.100000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=512.000000
		Chaos=-1.0
		Inaccuracy=(X=3,Y=3)
		WarnTargetPct=0.200000
		PushbackForce=125.000000
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=0.165000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'ClassicSecondaryEffectParams'
	End Object
	
	Begin Object Class=FG50Params_SecControlledEffect Name=ClassicSecControlledEffectParams
		Damage=65
		Recoil=384.000000
	End Object

	Begin Object Class=FireParams Name=ClassicSecControlledFireParams
		FireInterval=0.600000
		FireAnim="CFire"
		FireEndAnim=
		AimedFireAnim="SGCFireAimed"
		FireAnimRate=2.400000	
		FireEffectParams(0)=InstantEffectParams'ClassicSecControlledEffectParams'
	End Object
	
	//Scope
	Begin Object Class=FireEffectParams Name=ClassicSecondaryEffectParams_Scope
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=ClassicSecondaryFireParams_Scope
		TargetState="Scope"
		FireInterval=0.200000
		AmmoPerFire=0
		FireEffectParams(0)=FireEffectParams'ClassicSecondaryEffectParams_Scope'
	End Object	
	
	//Mount
	Begin Object Class=FireEffectParams Name=ClassicSecondaryEffectParams_Mount
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=ClassicSecondaryFireParams_Mount
		TargetState="Mount"
		FireInterval=0.200000
		AmmoPerFire=0
		FireEffectParams(0)=FireEffectParams'ClassicSecondaryEffectParams_Mount'
	End Object	
	
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		XCurve=(Points=(,(InVal=0.200000,OutVal=-0.100000),(InVal=0.300000,OutVal=-0.200000),(InVal=1.000000,OutVal=-0.300000)))
		YCurve=(Points=(,(InVal=0.250000,OutVal=0.500000),(InVal=1.000000,OutVal=1.000000)))
		YawFactor=0.300000
		XRandFactor=0.300000
		YRandFactor=0.300000
		MaxRecoil=2800
		DeclineTime=2.2
		DeclineDelay=0.3
		ViewBindFactor=0.700000
		HipMultiplier=1.000000
		CrouchMultiplier=0.100000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams //Super Heavy
		AimAdjustTime=1.000000
		AimSpread=(Min=32,Max=2560)
		CrouchMultiplier=0.100000
		ADSMultiplier=0.700000
		ViewBindFactor=0.300000
		SprintChaos=0.500000
		SprintOffSet=(Pitch=-1000,Yaw=-2048)
		JumpChaos=0.500000
		JumpOffset=(Pitch=-6000,Yaw=2000)
		FallingChaos=0.500000
		ChaosDeclineTime=1.500000
		ChaosSpeedThreshold=300.000000
	End Object

	Begin Object Class=AimParams Name=ClassicControlledAimParams
		AimAdjustTime=1.1
		ADSMultiplier=0.4
		AimSpread=(Min=64,Max=768)
		ChaosDeclineTime=1.25
		ChaosSpeedThreshold=350
		SprintChaos=0.500000
		SprintOffset=(Pitch=-3072,Yaw=-4096)
		JumpChaos=0.500000
		JumpOffset=(Pitch=-6000,Yaw=2000)
		FallingChaos=0.500000
	End Object 
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=FG50Params_Layout Name=ClassicParams_Holo
		//Layout core
		Weight=30
		LayoutName="Holosight"
		//Attachments
		//ADS
		SightMoveSpeedFactor=0.500000
		SightingTime=0.55000
		//Function
		PlayerSpeedFactor=0.890000
		PlayerJumpFactor=0.750000
		InventorySize=10
		bNeedCock=True
		InitialWeaponMode=0
		WeaponName="FG-50 .50 Heavy Machinegun"
		ViewOffset=(X=5,Y=5,Z=-3)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		AimParams(1)=AimParams'ClassicControlledAimParams'
		FireParams(0)=FireParams'ClassicPriControlledFireParams'
		FireParams(1)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_Scope'
	End Object
	
	Begin Object Class=FG50Params_Layout Name=ClassicParams_Bipod
		//Layout core
		Weight=20
		LayoutName="Bipod"
		AltFireHint="Deploy turret"
		//Attachments
		WeaponBoneScales(0)=(BoneName="Scope",Slot=50,Scale=0f)
		WeaponBoneScales(1)=(BoneName="Holosight",Slot=51,Scale=0f)
		WeaponBoneScales(2)=(BoneName="Support",Slot=52,Scale=1f)
		WeaponBoneScales(3)=(BoneName="LegLeft",Slot=53,Scale=1f)
		WeaponBoneScales(4)=(BoneName="LegRight",Slot=54,Scale=1f)
		//ADS
		SightMoveSpeedFactor=0.500000
		SightingTime=0.55000
		SightOffset=(X=0.00,Y=0.05,Z=2.00)
		//Function
		PlayerSpeedFactor=0.890000
		PlayerJumpFactor=0.750000
		InventorySize=10
		bNeedCock=True
		WeaponName="FG-50 .50 Heavy Machinegun"
		//WeaponModes(0)=(ModeName="Controlled",ModeID="WM_FullAuto")
		//WeaponModes(1)=(ModeName="Auto",ModeID="WM_FullAuto")
		InitialWeaponMode=0
		ViewOffset=(X=5,Y=5,Z=-3)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		AimParams(1)=AimParams'ClassicControlledAimParams'
		FireParams(0)=FireParams'ClassicPriControlledFireParams'
		FireParams(1)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_Mount'
	End Object

	Layouts(0)=WeaponParams'ClassicParams_Holo'
	Layouts(1)=WeaponParams'ClassicParams_Bipod'

	//Camos ===================================
}