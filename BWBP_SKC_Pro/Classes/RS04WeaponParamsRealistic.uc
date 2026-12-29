class RS04WeaponParamsRealistic extends RS04WeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=RS04Params_PrimaryEffect Name=RealisticPrimaryEffectParams
	TraceRange=(Min=800.000000,Max=4000.000000)  //.45
		WaterTraceRange=3300.0
		DecayRange=(Min=0.0,Max=0.0)
		RangeAtten=0.900000
		Damage=40
		HeadMult=2.65
		LimbMult=0.6
		PenetrationEnergy=32.000000
		PenetrateForce=30
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		SpreadMode=FSM_Rectangle
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.M1911.M1911-Fire2',Volume=1.200000)
		Recoil=1200.000000
		Chaos=0.060000
		Inaccuracy=(X=25,Y=25)
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams
		FireInterval=0.070000
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams'
	End Object
	
	Begin Object Class=InstantEffectParams Name=RealisticPrimaryBurstEffectParams
	TraceRange=(Min=800.000000,Max=4000.000000)  //.45
		WaterTraceRange=3300.0
		DecayRange=(Min=0.0,Max=0.0)
		RangeAtten=0.900000
		Damage=45
		HeadMult=2.65
		LimbMult=0.6
		DamageType=Class'BWBP_SKC_Pro.DTRS04Pistol'
		DamageTypeHead=Class'BWBP_SKC_Pro.DTRS04PistolHead'
		DamageTypeArm=Class'BWBP_SKC_Pro.DTRS04Pistol'
		PenetrationEnergy=32.000000
		PenetrateForce=30
		bPenetrate=True
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter'
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.M1911.M1911-Fire2',Volume=1.200000)
		Recoil=1000.000000
		Chaos=0.060000
		Inaccuracy=(X=20,Y=20)
		BotRefireRate=0.300000
		WarnTargetPct=0.100000
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryBurstFireParams
		FireInterval=0.030000
		FireAnim="FireDual"
		AimedFireAnim="Fire"
		BurstFireRateFactor=0.02
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'RealisticPrimaryBurstEffectParams'
	End Object
		
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	Begin Object Class=FireEffectParams Name=RealisticSecondaryEffectParams
		SpreadMode=None
		MuzzleFlashClass=None
		FlashScaleFactor=None
		Recoil=None
		Chaos=None
		PushbackForce=None
		SplashDamage=None
		RecommendSplashDamage=None
		BotRefireRate=0.300000
		WarnTargetPct=None
	End Object
		
	Begin Object Class=FireParams Name=RealisticSecondaryFireParams
		TargetState="Light"
		FireInterval=0.200000
		AmmoPerFire=0
	FireEffectParams(0)=FireEffectParams'RealisticSecondaryEffectParams'
	End Object
	
	//Flashbang Light
	Begin Object Class=FireEffectParams Name=RealisticSecondaryEffectParams_Blind
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.AM67FlashEmitter'
		FireSound=(Sound=Sound'BW_Core_WeaponSound.AM67.AM67-SecFire',Volume=0.600000)
		Recoil=0.0
		Chaos=-1.0
		BotRefireRate=0.300000
		EffectString="Blinding flash"
	End Object
	
	Begin Object Class=FireParams Name=RealisticSecondaryFireParams_Blind
		TargetState="FlashbangLight"
		FireInterval=4.000000
		AmmoPerFire=0
		BurstFireRateFactor=1.00
		FireAnim="SecFire"
		FireEndAnim=
		FireEffectParams(0)=FireEffectParams'RealisticSecondaryEffectParams_Blind'
	End Object
	
	//Sensor
	Begin Object Class=RS04Params_SecondaryEffect_projectile Name=RealisticSecondaryEffectParams_Sensor
	End Object

	Begin Object Class=FireParams Name=RealisticSecondaryFireParams_Sensor
		TargetState="Projectile"
		FireInterval=1.000000
		AmmoPerFire=1
		PreFireAnim=
		FireAnim="FlashLightToggle"
		FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParams_Sensor'
	End Object
	
	//Stab
	Begin Object Class=RS04Params_SecondaryEffect_melee Name=RealisticSecondaryEffectParams_TacKnife
	End Object
	
	Begin Object Class=FireParams Name=RealisticSecondaryFireParams_TacKnife
		AmmoPerFire=0
		BurstFireRateFactor=1.00
		FireAnim="Stab"
		FireEffectParams(0)=MeleeEffectParams'RealisticSecondaryEffectParams_TacKnife'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		XCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		PitchFactor=0.650000
		YawFactor=0.100000
		XRandFactor=0.450000
		YRandFactor=0.450000
		MaxRecoil=1768.000000
		DeclineTime=0.300000
		DeclineDelay=0.100000
		ViewBindFactor=0.050000
		ADSViewBindFactor=0.500000
		HipMultiplier=1.000000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=32,Max=768)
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
		ChaosDeclineTime=0.500000
		ChaosSpeedThreshold=750.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=RS04Params_Layout Name=RealisticParams
		//Layout core
		LayoutName="Tac Light"
		LayoutTags="flash,light"
		Weight=30
		WeaponPrice=700
		//ADS
		SightOffset=(X=-3.50,Y=0.2,Z=1.07)
		SightingTime=0.110000
		SightMoveSpeedFactor=0.500000
		//Function
		bMagPlusOne=True
		ViewOffset=(X=0.00,Y=6.00,Z=-6.00)
		WeaponName="RS4 .45 Compact Handgun"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		FireParams(1)=FireParams'RealisticPrimaryBurstFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_Blind'
	End Object
	
	Begin Object Class=RS04Params_Layout Name=RealisticParams_Sensor
		//Layout core
		LayoutName="Sensor"
		SpecialHint="Sensor ping"
		LayoutTags="sensor"
		//Attachments
		WeaponBoneScales(0)=(BoneName="LightModule",Slot=4,Scale=0f)
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_Tazer',BoneName="Muzzle",Scale=0.03,AugmentOffset=(x=-2.5,y=1.5,z=0),AugmentRot=(Pitch=0,Roll=-16384,Yaw=0))
		//ADS
		SightOffset=(X=-3.50,Y=0.2,Z=1.07)
		SightingTime=0.110000
		SightMoveSpeedFactor=0.500000
		//Function
		bMagPlusOne=True
		ViewOffset=(X=0.00,Y=6.00,Z=-6.00)
		WeaponName="RS4 .45 Compact Handgun"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		FireParams(1)=FireParams'RealisticPrimaryBurstFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_Sensor'
	End Object
	
	Begin Object Class=RS04Params_Layout Name=RealisticParams_RDS
		//Layout core
		LayoutName="RDS"
		LayoutTags="light"
		WeaponPrice=800
		//Attachments
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_RMR',BoneName="Slide",AugmentOffset=(x=1.4,y=-1,z=0),Scale=0.075,AugmentRot=(Pitch=32768,Roll=-16384,Yaw=0))
		//ADS
		SightOffset=(X=-3.50,Y=0.2,Z=1.9)
		SightingTime=0.110000
		SightMoveSpeedFactor=0.500000
		//Function
		bMagPlusOne=True
		ViewOffset=(X=0.00,Y=6.00,Z=-6.00)
		WeaponName="RS4 .45 Compact Handgun (RDS)"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		FireParams(1)=FireParams'RealisticPrimaryBurstFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
	End Object
	
	Begin Object Class=RS04Params_Layout Name=RealisticParams_TacKnife
		//Layout core
		LayoutName="Tac Knife"
		LayoutTags="tacknife,light"
		WeaponPrice=800
		//Attachments
		LayoutMesh=SkeletalMesh'BWBP_SKC_Anim.RS04Melee_FPm'
		//ADS
		SightOffset=(X=-3.50,Y=-0.03,Z=1.07)
		SightPivot=(Roll=0)
		SightingTime=0.110000
		SightMoveSpeedFactor=0.500000
		//Function
		bDualBlocked=true
		bMagPlusOne=True
		ViewOffset=(X=0.00,Y=6.00,Z=-6.00)
		WeaponName="RS4 .45 Compact Handgun (Tac Knife)"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		FireParams(1)=FireParams'RealisticPrimaryBurstFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_TacKnife'
	End Object
	
	Layouts(0)=WeaponParams'RealisticParams'
	Layouts(1)=WeaponParams'RealisticParams_RDS'
	Layouts(2)=WeaponParams'RealisticParams_TacKnife'
	Layouts(3)=WeaponParams'RealisticParams_Sensor'
	
	//Camos =====================================
	//Camos(7)=WeaponCamo'RS04_Gold'
}