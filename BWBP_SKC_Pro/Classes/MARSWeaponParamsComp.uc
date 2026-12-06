class MARSWeaponParamsComp extends MARSWeaponParams;

defaultproperties
{
   //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=MARSParams_PrimaryEffect Name=ArenaPrimaryEffectParams
        DecayRange=(Min=1575,Max=3675)
		Damage=23
		FlashScaleFactor=0.500000
		Recoil=150.000000
		Chaos=0.032000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.MARS.MARS-RapidFire',Volume=1.100000,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.08
		BurstFireRateFactor=0.55
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object
	
	Begin Object Class=MARSParams_PrimaryEffect Name=ArenaPrimaryEffectParams_CQC
        DecayRange=(Min=1575,Max=3675)
		Damage=23
		FlashScaleFactor=0.500000
		Recoil=150.000000
		Chaos=0.02000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.MARS.MARS-RapidFire',Volume=1.100000,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams_CQC
		FireInterval=0.080000
		FireEndAnim=
		AimedFireAnim="SightFire"	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams_CQC'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	//Smoke GL
	Begin Object Class=MARSParams_SecondaryEffect_projectile Name=ArenaSecondaryEffectParams_Smoke
		ProjectileClass=Class'BWBP_SKC_Pro.MARSGrenade_Chaff'
		SpawnOffset=(X=35.000000,Y=5.000000,Z=-15.000000)
		Speed=4200.000000
		MaxSpeed=4200.000000
		Damage=65
		DamageRadius=512.000000
		MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
	End Object

	Begin Object Class=FireParams Name=ArenaSecondaryFireParams_Smoke
		FireInterval=0.800000
		PreFireAnim="GLPrepFire"
		FireAnim="GLFire"
		AimedFireAnim="GLSightFireFromPrep"	
		FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams_Smoke'
	End Object
	
	//Sensor GL
	Begin Object Class=MARSParams_SecondaryEffect_projectile Name=ArenaSecondaryEffectParams_Sensor
		ProjectileClass=Class'BWBP_SKC_Pro.MARSGrenade_Sensor'
		SpawnOffset=(X=35.000000,Y=5.000000,Z=-15.000000)
		Speed=4200.000000
		MaxSpeed=4200.000000
		Damage=15
		DamageRadius=16.000000
		MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
	End Object

	Begin Object Class=FireParams Name=ArenaSecondaryFireParams_Sensor
		FireInterval=0.800000
		PreFireAnim="GLPrepFire"
		FireAnim="GLFire"
		AimedFireAnim="GLSightFireFromPrep"	
		FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams_Sensor'
	End Object
	
	//Ice GL
	Begin Object Class=MARSParams_SecondaryEffect_projectile Name=ArenaSecondaryEffectParams_Ice
		ProjectileClass=Class'BWBP_SKC_Pro.MARSGrenade_Ice'
		SpawnOffset=(X=35.000000,Y=5.000000,Z=-15.000000)
		Speed=4200.000000
		MaxSpeed=4200.000000
		Damage=50
		DamageRadius=768.000000
		MomentumTransfer=0.000000
		MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
		WarnTargetPct=0.600000	
	End Object

	Begin Object Class=FireParams Name=ArenaSecondaryFireParams_Ice
		FireInterval=0.800000
		PreFireAnim="GLPrepFire"
		FireAnim="GLFire"
		AimedFireAnim="GLSightFireFromPrep"	
	FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams_Ice'
	End Object
	
	//Scope
	Begin Object Class=FireEffectParams Name=ArenaSecondaryEffectParams_Scope
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=ArenaSecondaryFireParams_Scope
		FireInterval=0.200000
		AmmoPerFire=0
		TargetState=Scope
		FireEffectParams(0)=FireEffectParams'ArenaSecondaryEffectParams_Scope'
	End Object
	
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.25000,OutVal=0.0800),(InVal=0.3500000,OutVal=0.070000),(InVal=0.4800000,OutVal=0.0900),(InVal=0.600000,OutVal=-0.020000),(InVal=0.750000,OutVal=0.030000),(InVal=0.900000,OutVal=0.06),(InVal=1.000000,OutVal=0.1)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.250000),(InVal=0.400000,OutVal=0.500000),(InVal=0.600000,OutVal=0.800000),(InVal=0.800000,OutVal=0.900000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.050000
		YRandFactor=0.050000
		ClimbTime=0.04
		DeclineTime=0.75
		DeclineDelay=0.130000
		CrouchMultiplier=0.85
		ViewBindFactor=0.4
		HipMultiplier=1.25
	End Object
	
	Begin Object Class=RecoilParams Name=ArenaRecoilParams_CQC
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.25000,OutVal=0.0800),(InVal=0.3500000,OutVal=0.070000),(InVal=0.4800000,OutVal=0.0900),(InVal=0.600000,OutVal=-0.020000),(InVal=0.750000,OutVal=0.030000),(InVal=0.900000,OutVal=0.06),(InVal=1.000000,OutVal=0.1)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.250000),(InVal=0.400000,OutVal=0.500000),(InVal=0.600000,OutVal=0.800000),(InVal=0.800000,OutVal=0.900000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.050000
		YRandFactor=0.050000
		ClimbTime=0.04
		DeclineTime=0.75
		DeclineDelay=0.130000
		CrouchMultiplier=0.85
		ViewBindFactor=0.4
		HipMultiplier=1.25
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		AimSpread=(Min=64,Max=768)
		ADSMultiplier=0.5
		SprintOffset=(Pitch=-2048,Yaw=-2048))
		ChaosDeclineTime=0.5
        ChaosSpeedThreshold=300
	End Object
	
	Begin Object Class=AimParams Name=ArenaAimParams_CQC
		AimSpread=(Min=64,Max=512)
        ADSMultiplier=0.35
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=0.5
        ChaosSpeedThreshold=300
	End Object
	
	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=MARSParams_Layout Name=ArenaParams_Smoke
		//Layout core
		LayoutName="Smoker"
		LayoutTags="NV,tracker"
		//Attachments
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,PIndex=-1,AIndex=-1)
		WeaponMaterialSwaps(1)=(Material=Shader'BWBP_SKC_Tex.MARS.F2000-LensShineAltGreen',Index=3,PIndex=2,AIndex=3)
		//Function
		ReloadAnimRate=1.25
		CockAnimRate=1.25
		PlayerJumpFactor=1
		DisplaceDurationMult=1
		// ADS handling
		SightMoveSpeedFactor=0.6
		SightingTime=0.4	
		// Zoom
        ZoomType=ZT_Fixed
		MaxZoom=3
		ScopeScale=0.6
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams_Smoke'
    End Object 

	Begin Object Class=MARSParams_Layout Name=ArenaParams_Sensor
		//Layout core
		LayoutName="Tracker"
		AltFireHint="Sensor grenade"
		SpecialHint="Targeting on/off"
		LayoutTags="tracker"
		//Attachments
		//Function
		ReloadAnimRate=1.25
		CockAnimRate=1.25
		PlayerJumpFactor=1
		DisplaceDurationMult=1
		// ADS handling
		SightMoveSpeedFactor=0.6
		SightingTime=0.4	
		// Zoom
        ZoomType=ZT_Fixed
		MaxZoom=3
		ScopeScale=0.6
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams_Sensor'
    End Object 
	
	Begin Object Class=MARSParams_Layout Name=ArenaParams_Holo
		//Layout core
		LayoutName="CQC Icestorm"
		AltFireHint="Ice grenade"
		SpecialHint="-"
		//Attachments
		LayoutMesh=SkeletalMesh'BWBP_SKC_Anim.MARS3_FPm'
		PickupMesh=StaticMesh'BWBP_SKC_Static.MARS.MARS3PickupHi'
		//SightOffset=(X=6.000000,Y=-6.350000,Z=23.150000)
		SightOffset=(X=6.50,Y=0.01,Z=3.65)
		//Function
		ReloadAnimRate=1.25
		CockAnimRate=1.25
		SightMoveSpeedFactor=0.8
		SightingTime=0.350000		
		DisplaceDurationMult=1
        RecoilParams(0)=RecoilParams'ArenaRecoilParams_CQC'
        AimParams(0)=AimParams'ArenaAimParams_CQC'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_CQC'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams_Ice'
    End Object 
	
    Layouts(0)=WeaponParams'ArenaParams_Smoke'
    Layouts(1)=WeaponParams'ArenaParams_Sensor'
    Layouts(2)=WeaponParams'ArenaParams_Holo'
	
	
	//Camos =========================================
	//Camos(7)=WeaponCamos'MARS_Gold'
}