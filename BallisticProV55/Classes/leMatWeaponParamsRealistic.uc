class leMatWeaponParamsRealistic extends leMatWeaponParams;

defaultproperties
{

	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	Begin Object Class=leMatParams_PrimaryEffect Name=RealisticPrimaryEffectParams
		TraceRange=(Min=1000.000000,Max=5000.000000)
		WaterTraceRange=5000.0
		DecayRange=(Min=0.0,Max=0.0)
		Damage=51.0
		HeadMult=2.254901
		LimbMult=0.647058
		PenetrationEnergy=11.000000
		PenetrateForce=40
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		SpreadMode=FSM_Rectangle
		Recoil=800.000000
		Chaos=0.080000
		Inaccuracy=(X=8,Y=8)
		WarnTargetPct=0.100000
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams
		FireInterval=0.240000
		BurstFireRateFactor=1.00
		FireEndAnim=
		FireAnimRate=1.900000	
	FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams'
	End Object
		
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	//Shot
	Begin Object Class=leMatParams_SecondaryEffect Name=RealisticSecondaryEffectParams
		TraceRange=(Min=600.000000,Max=3000.000000)
		WaterTraceRange=5000.0
		TraceCount=9
		Damage=20.0
		HeadMult=2.05
		LimbMult=0.6
		PenetrationEnergy=5.000000
		PenetrateForce=8
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		FireSound=(Sound=Sound'BW_Core_WeaponSound.leMat.LM-SecFire',Volume=1.300000)
		Recoil=1536.000000
		Chaos=0.240000
		Inaccuracy=(X=1100,Y=1100)
		BotRefireRate=0.900000
		WarnTargetPct=0.100000	
	End Object

	Begin Object Class=leMatParams_SecondaryFire Name=RealisticSecondaryFireParams
		BurstFireRateFactor=1.00
	FireEffectParams(0)=ShotgunEffectParams'RealisticSecondaryEffectParams'
	End Object
	
	//Slug
	Begin Object Class=leMatParams_SecondaryEffect Name=RealisticSecondaryEffectParams_Slug
		TraceRange=(Min=3150.000000,Max=3150.000000)
        DecayRange=(Min=1050,Max=3150) // 20-60m
		RangeAtten=0.5
		Damage=75
        HeadMult=3.25
        LimbMult=0.75
		Recoil=2036.000000
		Inaccuracy=(X=64,Y=64)
		FireSound=(Sound=Sound'BW_Core_WeaponSound.leMat.LM-SecFireSlug',Volume=1.500000)
	End Object

	Begin Object Class=leMatParams_SecondaryFire Name=RealisticSecondaryFireParams_Slug
		FireInterval=None
		FireEffectParams(0)=ShotgunEffectParams'RealisticSecondaryEffectParams_Slug'
	End Object
	
	//Decoy
	Begin Object Class=leMatParams_SecondaryEffect Name=RealisticSecondaryEffectParams_Decoy
		TraceRange=(Min=2500.000000,Max=2500.000000)
        DecayRange=(Min=1050,Max=3150) // 20-60m
		RangeAtten=0.5
		TracerClass=None //
		ImpactManager=Class'BallisticProV55.IM_Decoy' //
		Damage=35
        HeadMult=3.25
        LimbMult=0.75
		Recoil=256.000000
		Inaccuracy=(X=64,Y=64)
		FireSound=(Sound=Sound'BW_Core_WeaponSound.OA-SMG.OA-SMG_FireDart',Volume=0.700000,Radius=48.000000,batten=false)
	End Object

	Begin Object Class=leMatParams_SecondaryFire Name=RealisticSecondaryFireParams_Decoy
		FireInterval=None
		FireEffectParams(0)=ShotgunEffectParams'RealisticSecondaryEffectParams_Decoy'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		XCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		YCurve=(Points=(,(InVal=0.60000,OutVal=0.40000),(InVal=7.00000,OutVal=0.50000),(InVal=1.00000,OutVal=0.50000)))
		PitchFactor=0.600000
		YawFactor=0.200000
		XRandFactor=0.500000
		YRandFactor=0.500000
		MaxRecoil=1840.000000
		DeclineTime=0.500000
		DeclineDelay=0.145000
		ViewBindFactor=0.300000
		ADSViewBindFactor=0.300000
		HipMultiplier=1.000000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=512,Max=1024)
		AimAdjustTime=0.400000
		CrouchMultiplier=0.820000
		ADSMultiplier=0.770000
		AimDamageThreshold=300
		ViewBindFactor=0.050000
		SprintChaos=0.400000
		SprintOffSet=(Pitch=-4608,Yaw=-512)
		JumpChaos=0.200000
		JumpOffSet=(Pitch=1000,Yaw=-500)
		FallingChaos=0.400000
		ChaosDeclineTime=0.700000
		ChaosSpeedThreshold=675.000000
		ChaosTurnThreshold=200000.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=leMatParams_Layout Name=RealisticParams
		LayoutName="20ga Shot"
		Weight=30
		PlayerSpeedFactor=1.100000
		InventorySize=3
		WeaponPrice=9000
		SightMoveSpeedFactor=0.500000
		SightingTime=0.14
		ViewPivot=(Pitch=512)
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
	End Object
	
	Begin Object Class=leMatParams_Layout Name=RealisticParams_Slug
		LayoutName="20ga Slug"
		AltFireHint="Shotgun slug"
		LayoutTags="slug"
		Weight=10
		
		PlayerSpeedFactor=1.100000
		InventorySize=3
		WeaponPrice=9000
		SightMoveSpeedFactor=0.500000
		SightingTime=0.14
		ViewPivot=(Pitch=512)
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_Slug'
	End Object
	
	Begin Object Class=leMatParams_Layout Name=RealisticParams_Decoy
		LayoutName="Noisemaker"
		AltFireHint="Decoy shell"
		LayoutTags="decoy"
		Weight=5
		
		PlayerSpeedFactor=1.100000
		InventorySize=3
		WeaponPrice=9000
		SightMoveSpeedFactor=0.500000
		SightingTime=0.14
		ViewPivot=(Pitch=512)
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_Decoy'
	End Object
	
	Layouts(0)=WeaponParams'RealisticParams'
	Layouts(1)=WeaponParams'RealisticParams_Slug'
	Layouts(2)=WeaponParams'RealisticParams_Decoy'
	
	//Camos =====================================
}