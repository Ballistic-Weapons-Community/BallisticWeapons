class M763WeaponParamsRealistic extends M763WeaponParams;

defaultproperties
{

	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	//12ga Shot
	Begin Object Class=M763Params_PrimaryEffect Name=RealisticPrimaryEffectParams
		TraceRange=(Min=4800.000000,Max=4800.000000)
		WaterTraceRange=4800.0
		DecayRange=(Min=1200.0,Max=4800.0)
		TracerClass=Class'BallisticProV55.TraceEmitter_Shotgun'
		ImpactManager=Class'BallisticProV55.IM_Shell'
		TraceCount=8
		Damage=18.0
		HeadMult=2.25
		LimbMult=0.666
		PenetrationEnergy=7.000000
		PenetrateForce=24
		bPenetrate=True
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		SpreadMode=FSM_Rectangle
		FlashScaleFactor=1.500000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.M763.M763Fire1',Volume=1.300000)
		Recoil=920.000000
		Chaos=0.120000
		Inaccuracy=(X=300,Y=300)
		HipSpreadFactor=1.000000
		BotRefireRate=0.900000
		WarnTargetPct=0.100000
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams
		FireInterval=0.360000
		FireAnim="Fire"
		AimedFireAnim="Fire"
		BurstFireRateFactor=1.00
		FireEndAnim=
		FireAnimRate=1.500000	
	FireEffectParams(0)=ShotgunEffectParams'RealisticPrimaryEffectParams'
	End Object
	
	//12ga Slug
	Begin Object Class=M763Params_PrimaryEffect Name=RealisticPrimaryEffectParams_Slug
		TraceRange=(Min=7000.000000,Max=7000.000000)
		WaterTraceRange=1200.0
		DecayRange=(Min=1200.0,Max=7000.0)
		RangeAtten=0.15
		TracerClass=Class'BallisticProV55.TraceEmitter_Default'
		ImpactManager=Class'BallisticProV55.IM_BigBulletHMG'
		TraceCount=1
		Damage=150.0
		HeadMult=2.25
		LimbMult=0.666
		PenetrationEnergy=32.000000
		PenetrateForce=100
		bPenetrate=True
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		SpreadMode=FSM_Rectangle
		FlashScaleFactor=1.500000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.M763.M763Fire2',Volume=1.600000)
		Recoil=1400.000000
		Chaos=0.120000
		Inaccuracy=(X=32,Y=32)
		HipSpreadFactor=1.000000
		BotRefireRate=0.900000
		WarnTargetPct=0.100000
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams_Slug
		FireInterval=0.360000
		FireAnim="Fire"
		AimedFireAnim="Fire"
		BurstFireRateFactor=1.00
		FireEndAnim=
		FireAnimRate=1.500000	
	FireEffectParams(0)=ShotgunEffectParams'RealisticPrimaryEffectParams_Slug'
	End Object
		
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	//Gas Slug
	Begin Object Class=ProjectileEffectParams Name=RealisticSecondaryEffectParams_Slug
		ProjectileClass=Class'BallisticProV55.M763GasSlug'
		SpawnOffset=(X=20.000000,Y=9.000000,Z=-9.000000)
		Speed=3600.000000
		MaxSpeed=1000000.000000
		AccelSpeed=1200.000000
		Damage=100.000000
		DamageRadius=300.000000
		MomentumTransfer=10000.000000
		HeadMult=1.0
		LimbMult=1.0
		RadiusFallOffType=RFO_Linear
		MuzzleFlashClass=Class'BallisticProV55.M763FlashEmitter'
		FireSound=(Sound=Sound'BW_Core_WeaponSound.M763.M763Fire1',Volume=1.300000)
		Recoil=768.000000
		Chaos=-1.0
		Inaccuracy=(X=2,Y=2)
		SplashDamage=True
		RecommendSplashDamage=True
		BotRefireRate=0.300000
		WarnTargetPct=0.300000	
	End Object

	Begin Object Class=M763Params_SecondaryFire Name=RealisticSecondaryFireParams_Slug
		TargetState="GasSlug"
	FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParams_Slug'
	End Object
	
	//Gas Spray
	Begin Object Class=M763Params_SecondaryEffect_instant Name=RealisticSecondaryEffectParams_Spray
	End Object

	Begin Object Class=M763Params_SecondaryFire Name=RealisticSecondaryFireParams_Spray
		FireEffectParams(0)=InstantEffectParams'RealisticSecondaryEffectParams_Spray'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		XCurve=(Points=(,(InVal=0.100000,OutVal=-0.300000),(InVal=1.000000,OutVal=0.100000)))
		YawFactor=0.100000
		XRandFactor=0.280000
		YRandFactor=0.280000
		MaxRecoil=2560.000000
		DeclineTime=0.800000
		DeclineDelay=0.190000
		ViewBindFactor=0.800000
		ADSViewBindFactor=0.800000
		HipMultiplier=1.000000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=16,Max=1536)
		CrouchMultiplier=0.700000
		ADSMultiplier=0.800000
		ViewBindFactor=0.100000
		SprintChaos=0.400000
		SprintOffSet=(Pitch=-3072,Yaw=-3072)
		JumpChaos=0.700000
		JumpOffSet=(Pitch=1000,Yaw=-3000)
		FallingChaos=0.400000
		ChaosDeclineTime=1.000000
		ChaosSpeedThreshold=600.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=RealisticParams
		//Layout
		LayoutName="12ga Shot"
		Weight=30
		//ADS
		SightMoveSpeedFactor=0.500000
		SightingTime=0.25
		//Stats
		InventorySize=7
		MagAmmo=8
		bMagPlusOne=True
		InitialWeaponMode=0
		WeaponModes(0)=(ModeName="Single Fire",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(bUnavailable=true)
		WeaponName="M763-CS 12ga Combat Shotgun"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_Spray'
	End Object
	
	Begin Object Class=WeaponParams Name=RealisticParams_Slug
		//Layout
		LayoutName="12ga Slug"
		LayoutTags="slug"
		Weight=10
		//Attachments
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_Reflex',BoneName="M763",Scale=0.045,AugmentOffset=(x=0,y=0.6,z=-0.25),AugmentRot=(Pitch=32800,Roll=0,Yaw=-16400))
		//ADS
		SightMoveSpeedFactor=0.500000
		SightingTime=0.25
		//Stats
		SightOffset=(X=0.000000,Y=-0.050000,Z=2.0000)
		InventorySize=7
		MagAmmo=8
		bMagPlusOne=True
		InitialWeaponMode=0
		WeaponModes(0)=(ModeName="Single Fire",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(bUnavailable=true)
		WeaponName="M763-CS 12ga Combat Shotgun (Slug)"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams_Slug'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_Spray'
	End Object
	
	Layouts(0)=WeaponParams'RealisticParams'
	Layouts(1)=WeaponParams'RealisticParams_Slug'
	
	//Camos =====================================
}