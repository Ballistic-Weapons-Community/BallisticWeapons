class RS04WeaponParamsClassic extends RS04WeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=RS04Params_PrimaryEffect Name=ClassicPrimaryEffectParams
		TraceRange=(Max=5000.000000)
		WaterTraceRange=3300.0
		DecayRange=(Min=0.0,Max=0.0)
		RangeAtten=0.800000
		Damage=32
		HeadMult=2.65
		LimbMult=0.375
		PenetrationEnergy=32.000000
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter_C'
		Recoil=840.000000
		Chaos=0.050000
		Inaccuracy=(X=16,Y=16)
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.070000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object
		
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	//Light
	Begin Object Class=FireEffectParams Name=ClassicSecondaryEffectParams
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
		
	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		TargetState="Light"
		FireInterval=0.200000
		AmmoPerFire=0
	FireEffectParams(0)=FireEffectParams'ClassicSecondaryEffectParams'
	End Object
	
	//Flashbang Light
	Begin Object Class=FireEffectParams Name=ClassicSecondaryEffectParams_Blind
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.AM67FlashEmitter'
		FireSound=(Sound=Sound'BW_Core_WeaponSound.AM67.AM67-SecFire',Volume=0.600000)
		Recoil=0.0
		Chaos=-1.0
		BotRefireRate=0.300000
		EffectString="Blinding flash"
	End Object
	
	Begin Object Class=FireParams Name=ClassicSecondaryFireParams_Blind
		TargetState="FlashbangLight"
		FireInterval=4.000000
		AmmoPerFire=0
		BurstFireRateFactor=1.00
		FireAnim="SecFire"
		FireEndAnim=
		FireEffectParams(0)=FireEffectParams'ClassicSecondaryEffectParams_Blind'
	End Object
	
	//Sensor
	Begin Object Class=RS04Params_SecondaryEffect_projectile Name=ClassicSecondaryEffectParams_Sensor
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams_Sensor
		TargetState="Projectile"
		FireInterval=1.000000
		AmmoPerFire=1
		PreFireAnim=
		FireAnim="FlashLightToggle"
		FireEffectParams(0)=ProjectileEffectParams'ClassicSecondaryEffectParams_Sensor'
	End Object
	
	//Stab
	Begin Object Class=RS04Params_SecondaryEffect_melee Name=ClassicSecondaryEffectParams_TacKnife
	End Object
	
	Begin Object Class=FireParams Name=ClassicSecondaryFireParams_TacKnife
		AmmoPerFire=0
		BurstFireRateFactor=1.00
		FireAnim="Stab"
		FireEffectParams(0)=MeleeEffectParams'ClassicSecondaryEffectParams_TacKnife'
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
	
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		XCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		YawFactor=0.100000
		XRandFactor=0.350000
		YRandFactor=0.350000
		MaxRecoil=2048.000000
		DeclineTime=0.600000
		DeclineDelay=0.100000
		ViewBindFactor=0.500000
		ADSViewBindFactor=0.300000
		HipMultiplier=1.500000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams //Light Pistol
		AimSpread=(Min=36,Max=2048)
		AimAdjustTime=0.550000
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.050000
		SprintChaos=0.050000
		JumpChaos=0.050000
		JumpOffSet=(Pitch=1000,Yaw=-500)
		FallingChaos=0.050000
		ChaosDeclineTime=0.500000
		ChaosSpeedThreshold=1200.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=RS04Params_Layout Name=ClassicParams
		//Layout core
		Weight=30
		LayoutName="Tac Light"
		LayoutTags="flash,light"
		//ADS
		SightOffset=(X=-3.50,Y=0.2,Z=1.07)
		SightMoveSpeedFactor=0.500000
		SightingTime=0.200000
		//Function
		bNeedCock=True
		MagAmmo=8
		ReloadAnimRate=1.2
		ViewOffset=(X=0.000000,Y=6.000000,Z=-3.000000)
		bDualMixing=true
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_Blind'
	End Object
	
	Begin Object Class=RS04Params_Layout Name=ClassicParams_RDS
		//Layout core
		LayoutName="RDS"
		SpecialHint="-"
		//Attachments
		WeaponBoneScales(0)=(BoneName="LightModule",Slot=4,Scale=0f)
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_RMR',BoneName="Slide",AugmentOffset=(x=1.4,y=-1,z=0),Scale=0.075,AugmentRot=(Pitch=32768,Roll=-16384,Yaw=0))
		//ADS
		SightOffset=(X=-3.50,Y=0.2,Z=1.9)
		SightMoveSpeedFactor=0.500000
		SightingTime=0.200000
		//Stats
		bNeedCock=True
		MagAmmo=8
		ReloadAnimRate=1.2
		ViewOffset=(X=0.000000,Y=6.000000,Z=-3.000000)
		bDualMixing=true
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_Scope'
	End Object
	
	Begin Object Class=RS04Params_Layout Name=ClassicParams_TacKnife
		//Layout core
		LayoutName="Tac Knife"
		LayoutTags="tacknife,light"
		//Attachments
		LayoutMesh=SkeletalMesh'BWBP_SKC_Anim.RS04Melee_FPm'
		//ADS
		SightOffset=(X=-3.50,Y=-0.03,Z=1.07)
		SightPivot=(Roll=0)
		SightMoveSpeedFactor=0.500000
		SightingTime=0.200000
		//Function
		bDualBlocked=true
		bNeedCock=True
		MagAmmo=8
		ReloadAnimRate=1.2
		ViewOffset=(X=0.000000,Y=6.000000,Z=-3.000000)
		bDualMixing=true
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_TacKnife'
	End Object
	
	Begin Object Class=RS04Params_Layout Name=ClassicParams_Sensor
		//Layout core
		LayoutName="Sensor"
		SpecialHint="Sensor ping"
		LayoutTags="sensor"
		//Attachments
		WeaponBoneScales(0)=(BoneName="LightModule",Slot=4,Scale=0f)
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_Tazer',BoneName="Muzzle",Scale=0.03,AugmentOffset=(x=-2.5,y=1.5,z=0),AugmentRot=(Pitch=0,Roll=-16384,Yaw=0))
		//ADS
		SightOffset=(X=-3.50,Y=0.2,Z=1.07)
		SightMoveSpeedFactor=0.500000
		SightingTime=0.200000
		//Function
		bNeedCock=True
		MagAmmo=8
		ReloadAnimRate=1.2
		ViewOffset=(X=0.000000,Y=6.000000,Z=-3.000000)
		bDualMixing=true
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_Sensor'
	End Object
	
	Layouts(0)=WeaponParams'ClassicParams'
	Layouts(1)=WeaponParams'ClassicParams_TacKnife'
	Layouts(2)=WeaponParams'ClassicParams_RDS'
	Layouts(3)=WeaponParams'ClassicParams_Sensor'
	
	//Camos =====================================
	//Camos(7)=WeaponCamo'RS04_Gold'
}