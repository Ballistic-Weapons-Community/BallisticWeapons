class FM13WeaponParamsRealistic extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=FM13Params_PrimaryEffect Name=RealisticPrimaryEffectParams_Flame
		TraceRange=(Min=2572.000000,Max=2572.000000)
		RangeAtten=0.150000
		TraceCount=7
		TracerClass=Class'BWBP_OP_Pro.TraceEmitter_ShotgunFlame'
		ImpactManager=Class'BWBP_SKC_Pro.IM_ShellHE'
		Damage=10
		MuzzleFlashClass=Class'BWBP_OP_Pro.FM13FlashEmitter'
		FlashScaleFactor=1.500000
		FireSound=(Sound=Sound'BWBP_OP_Sounds.FM13.FM13-Fire',Volume=1.300000)
		Recoil=1792.000000
		SpreadMode=FSM_Rectangle
		Inaccuracy=(X=450,Y=450)
		PushbackForce=1200.000000
		BotRefireRate=0.60000
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams_Flame
		FireInterval=0.750000
		MaxHoldTime=0.0
		FireAnim="FireCombined"
		AimedFireAnim="FireCombinedSight"
		FireAnimRate=1.000000	
		TargetState="FireFromFireControl"
	FireEffectParams(0)=ShotgunEffectParams'RealisticPrimaryEffectParams_Flame'
	End Object	
	
	//8Ga Shot
	Begin Object Class=FM13Params_PrimaryEffect Name=RealisticPrimaryEffectParams
		TraceRange=(Min=3500.000000,Max=3500.000000)
		WaterTraceRange=5000.0
		DecayRange=(Min=1500.0,Max=3500.0)
		TraceCount=10
		TracerClass=Class'BallisticProV55.TraceEmitter_Shotgun'
		ImpactManager=Class'BallisticProV55.IM_BigBullet'
		Damage=25.0
		HeadMult=2.15
		LimbMult=0.6
		PenetrateForce=10
		bPenetrate=True
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.MRS138FlashEmitter_C'
		FireSound=(Sound=Sound'BWBP_OP_Sounds.FM13.FM13-FireStrong',Volume=3.300000)
		Recoil=2492.000000
		PushbackForce=1200.000000
		Inaccuracy=(X=800,Y=800)
		HipSpreadFactor=1.000000
		BotRefireRate=0.900000
		WarnTargetPct=0.100000
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams
		FireInterval=1.250000
		FireAnim="Fire"
		AimedFireAnim="SightFire"
		BurstFireRateFactor=1.00
		bCockAfterFire=True
		FireEndAnim=
		FireAnimRate=0.650000	
		FireEffectParams(0)=ShotgunEffectParams'RealisticPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	//Fuel
	Begin Object Class=FM13Params_SecondaryEffect Name=RealisticSecondaryEffectParams
		ProjectileClass=Class'BWBP_OP_Pro.FM13Grenade'
	End Object

	Begin Object Class=FM13Params_SecondaryFire Name=RealisticSecondaryFireParams
	FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParams'
	End Object
	
	//Cluster
	Begin Object Class=FM13Params_SecondaryEffect Name=RealisticSecondaryEffectParams_Cluster
		ProjectileClass=Class'BWBP_OP_Pro.FM13FlakGrenade'
	End Object

	Begin Object Class=FM13Params_SecondaryFire Name=RealisticSecondaryFireParams_Cluster
	FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParams_Cluster'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		XCurve=(Points=(,(InVal=0.200000,OutVal=-0.100000),(InVal=0.300000,OutVal=-0.200000),(InVal=1.000000,OutVal=-0.300000)))
		YCurve=(Points=(,(InVal=0.300000,OutVal=0.500000),(InVal=1.000000,OutVal=1.000000)))
		YawFactor=0.200000
		XRandFactor=0.400000
		YRandFactor=0.200000
		MaxRecoil=2492
		DeclineTime=0.350000
		DeclineDelay=0.250000
		ViewBindFactor=0.700000
		ADSViewBindFactor=0.700000
		HipMultiplier=1.000000
		CrouchMultiplier=0.875000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=740,Max=1480)
		AimAdjustTime=0.400000
		CrouchMultiplier=0.875000
		ADSMultiplier=0.875000
		ViewBindFactor=0.100000
		SprintChaos=0.400000
		SprintOffSet=(Pitch=-1000,Yaw=-2048)
		JumpOffSet=(Pitch=1000,Yaw=-3000)
		ChaosDeclineTime=0.700000
		ChaosSpeedThreshold=600.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=FM13Params_Layout Name=RealisticParams_Flame
		//Layout core
		LayoutName="Dragon's Breath"
		//ADS
		//Stats
		MagAmmo=5
		bMagPlusOne=True
		WeaponName="FM-13 Dragon's Breath Shotgun"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams_Flame'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
	End Object
	
	Begin Object Class=FM13Params_Layout Name=RealisticParams
		//Layout core
		LayoutName="8 Gauge Shot"
		AltFireHint="Load/fire flak shell"
		LayoutTags="8Gauge"
		//Model
		WeaponMaterialSwaps(0)=(Material=Texture'BWBP_OP_Tex.FM13.FM13-ShellHeavy',Index=3,AIndex=-1)
		WeaponMaterialSwaps(1)=(Material=Texture'BWBP_OP_Tex.FM13.FM13-ShellFlak',Index=4,AIndex=-1)
		//ADS
		//Stats
		MagAmmo=4
		bMagPlusOne=True
		WeaponName="FM-13 8 Guage Shotgun"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_Cluster'
	End Object
	
	Layouts(0)=WeaponParams'RealisticParams_Flame'
	Layouts(1)=WeaponParams'RealisticParams'


}