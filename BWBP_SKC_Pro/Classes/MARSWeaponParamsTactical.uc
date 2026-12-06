class MARSWeaponParamsTactical extends MARSWeaponParams;

static simulated function OnInitialize(BallisticWeapon BW)
{
	MARSAssaultRifle(BW).MaxTrackTime = 3;
}

static simulated function SetAttachmentParams(BallisticAttachment BWA)
{
	BWA.ModeInfos[0].TracerChance = 0;
}

defaultproperties
{
   //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=MARSParams_PrimaryEffect Name=TacticalPrimaryEffectParams
        DecayRange=(Min=1838,Max=5250) // 35-100m
		Damage=34 // 5.56mm
        HeadMult=3.25
        LimbMult=0.75
		Inaccuracy=(X=16,Y=16)
		FlashScaleFactor=0.66
		Recoil=180.000000
		Chaos=0.032000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.MARS.MARS-Fire',Pitch=1.250000,Volume=1.100000,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=0.08
		BurstFireRateFactor=0.55
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams'
	End Object
	
	Begin Object Class=MARSParams_PrimaryEffect Name=TacticalPrimaryEffectParams_CQC
        DecayRange=(Min=1838,Max=5250) // 35-100m
		Damage=34
        HeadMult=3.25
        LimbMult=0.75
		Inaccuracy=(X=32,Y=32)
		FlashScaleFactor=0.66
		Recoil=180.000000
		Chaos=0.02000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.MARS.MARS-Fire',Pitch=1.250000,Volume=1.100000,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_CQC
		FireInterval=0.080000
		FireEndAnim=
		AimedFireAnim="SightFire"	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams_CQC'
	End Object		
	
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	//Smoke GL
	Begin Object Class=MARSParams_SecondaryEffect_grenade Name=TacticalSecondaryEffectParams_Smoke
		ProjectileClass=Class'BWBP_SKC_Pro.MARSGrenade_Chaff'
		DamageRadius=256.000000
	End Object

	Begin Object Class=FireParams Name=TacticalSecondaryFireParams_Smoke
		FireInterval=0.800000
		PreFireAnim="GLPrepFire"
		FireAnim="GLFire"
		AimedFireAnim="GLSightFireFromPrep"	
		FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryEffectParams_Smoke'
	End Object
	
	//Sensor GL
	Begin Object Class=MARSParams_SecondaryEffect_grenade Name=TacticalSecondaryEffectParams_Sensor
		ProjectileClass=Class'BWBP_SKC_Pro.MARSGrenade_Sensor'
		Damage=10
		DamageRadius=16.000000
	End Object

	Begin Object Class=FireParams Name=TacticalSecondaryFireParams_Sensor
		FireInterval=0.800000
		PreFireAnim="GLPrepFire"
		FireAnim="GLFire"
		AimedFireAnim="GLSightFireFromPrep"	
		FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryEffectParams_Sensor'
	End Object
	
	//Ice GL
	Begin Object Class=MARSParams_SecondaryEffect_grenade Name=TacticalSecondaryEffectParams_Ice
		ProjectileClass=Class'BWBP_SKC_Pro.MARSGrenade_Ice'
		DamageRadius=512.000000
		MomentumTransfer=0.000000
		WarnTargetPct=0.600000	
	End Object

	Begin Object Class=FireParams Name=TacticalSecondaryFireParams_Ice
		FireInterval=0.800000
		PreFireAnim="GLPrepFire"
		FireAnim="GLFire"
		AimedFireAnim="GLSightFireFromPrep"	
	FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryEffectParams_Ice'
	End Object	
	
	//Scope
	Begin Object Class=FireEffectParams Name=TacticalSecondaryEffectParams_Scope
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=TacticalSecondaryFireParams_Scope
		FireInterval=0.200000
		AmmoPerFire=0
		TargetState=Scope
		FireEffectParams(0)=FireEffectParams'TacticalSecondaryEffectParams_Scope'
	End Object	
	
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.25000,OutVal=0.0800),(InVal=0.3500000,OutVal=0.070000),(InVal=0.4800000,OutVal=0.0900),(InVal=0.600000,OutVal=-0.020000),(InVal=0.750000,OutVal=0.030000),(InVal=0.900000,OutVal=0.06),(InVal=1.000000,OutVal=0.1)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.250000),(InVal=0.400000,OutVal=0.5),(InVal=0.600000,OutVal=0.800000),(InVal=0.800000,OutVal=0.900000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.1
		YRandFactor=0.1
		ClimbTime=0.04
		DeclineTime=0.75
		DeclineDelay=0.130000
		CrouchMultiplier=0.85
		HipMultiplier=1.25
		MaxMoveMultiplier=2.5
		ViewBindFactor=0.4
	End Object
	
	Begin Object Class=RecoilParams Name=TacticalRecoilParams_CQC
		ViewBindFactor=0.2
		ADSViewBindFactor=0.7
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.25000,OutVal=0.0800),(InVal=0.3500000,OutVal=0.070000),(InVal=0.4800000,OutVal=0.0900),(InVal=0.600000,OutVal=-0.020000),(InVal=0.750000,OutVal=0.030000),(InVal=0.900000,OutVal=0.06),(InVal=1.000000,OutVal=0.1)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.250000),(InVal=0.400000,OutVal=0.5),(InVal=0.600000,OutVal=0.800000),(InVal=0.800000,OutVal=0.900000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.1
		YRandFactor=0.1
		ClimbTime=0.04
		DeclineTime=0.75
		DeclineDelay=0.130000
		CrouchMultiplier=0.85
		HipMultiplier=1.25
		MaxMoveMultiplier=2.5
	End Object
	
	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		AimSpread=(Min=256,Max=1024)
		ADSMultiplier=0.65
		AimAdjustTime=0.600000
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=0.75
        ChaosSpeedThreshold=300
	End Object

	Begin Object Class=AimParams Name=TacticalAimParams_CQC
		ADSViewBindFactor=0
		ADSMultiplier=0.35
		AimAdjustTime=0.6
		AimSpread=(Min=256,Max=1024)
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=0.75
        ChaosSpeedThreshold=300
	End Object
	
	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=MARSParams_Layout Name=TacticalParams_Smoker
		//Layout core
		LayoutName="NV + Smoke"
		LayoutTags="NV,tracker"
		//Attachments
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,PIndex=-1,AIndex=-1)
		WeaponMaterialSwaps(1)=(Material=Shader'BWBP_SKC_Tex.MARS.F2000-LensShineAltGreen',Index=3,PIndex=2,AIndex=3)
		//Function
		DisplaceDurationMult=1
		// ADS handling
		SightMoveSpeedFactor=0.35
		SightingTime=0.4	
		// Zoom
        ZoomType=ZT_Fixed
		MaxZoom=3
		ScopeScale=0.7
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Smoke'
    End Object 

	Begin Object Class=MARSParams_Layout Name=TacticalParams_Sensor
		//Layout core
		LayoutName="Sensor"
		LayoutTags="always_track_sensor"
		//Attachments
		//Function
		DisplaceDurationMult=1
		// ADS handling
		SightMoveSpeedFactor=0.35
		SightingTime=0.4	
		// Zoom
        ZoomType=ZT_Fixed
		MaxZoom=3
		ScopeScale=0.6
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Sensor'
    End Object 
	
	Begin Object Class=MARSParams_Layout Name=TacticalParams_Holosight
		//Layout core
		LayoutName="Holo + Ice"
		AltFireHint="Ice grenade"
		SpecialHint="-"
		//Attachments
		LayoutMesh=SkeletalMesh'BWBP_SKC_Anim.MARS3_FPm'
		PickupMesh=StaticMesh'BWBP_SKC_Static.MARS.MARS3PickupHi'
		SightOffset=(X=6.50,Y=0.01,Z=3.65)
		//Function
		InventorySize=7
		SightMoveSpeedFactor=0.6
		SightingTime=0.32
		DisplaceDurationMult=1
        RecoilParams(0)=RecoilParams'TacticalRecoilParams_CQC'
        AimParams(0)=AimParams'TacticalAimParams_CQC'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_CQC'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Ice'
    End Object 	

	//Layouts(0)=TacticalParams_Smoker
	//Layouts(1)=TacticalParams_Sensor
    Layouts(0)=TacticalParams_Holosight
	
	
	//Camos =========================================
	//Camos(7)=WeaponCamos'MARS_Gold'
}