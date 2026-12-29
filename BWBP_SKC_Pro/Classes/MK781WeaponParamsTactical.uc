class MK781WeaponParamsTactical extends MK781WeaponParams;

defaultproperties
{
	
	//=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//12ga Flechette
	Begin Object Class=MK781Params_PrimaryEffect Name=TacticalPrimaryEffectParams
		TraceRange=(Min=2560.000000,Max=2560.000000)
        DecayRange=(Min=788,Max=2363) // 15-45m
		RangeAtten=0.45
		TraceCount=10
		TracerClass=Class'BWBP_SKC_Pro.TraceEmitter_Flechette'
		ImpactManager=Class'BallisticProV55.IM_Shell'
		Damage=17
        HeadMult=1.75
        LimbMult=0.85
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.MK781.Mk781-Fire',Volume=1.300000)
		Recoil=768.000000
		Inaccuracy=(X=256,Y=256)
		BotRefireRate=0.800000
		WarnTargetPct=0.400000	
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		AimedFireAnim="SightFire"
		FireInterval=0.325000
		FireAnimRate=1.150000
		FireEndAnim=	
		FireEffectParams(0)=ShotgunEffectParams'TacticalPrimaryEffectParams'
	End Object

	//12ga Flechette - Suppressed
	Begin Object Class=MK781Params_PrimarySilEffect Name=TacticalPrimarySilEffectParams
		DecayRange=(Min=788,Max=2363) // 15-45m
		Damage=17
        HeadMult=1.75
        LimbMult=0.85
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.Mk781.Mk781-FireSupp',Volume=1.45,Radius=256.000000,batten=false)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimarySilFireParams
		AimedFireAnim="SightFire"
		FireInterval=0.32500
		FireAnimRate=1.150000
		FireEndAnim=	
		FireEffectParams(0)=ShotgunEffectParams'TacticalPrimarySilEffectParams'
	End Object
	
	//12ga Sabot
	Begin Object Class=MK781Params_PrimaryEffect Name=TacticalPrimaryEffectParams_Dart
		TraceRange=(Min=9000.000000,Max=9000.000000)
		WaterTraceRange=3400.0
		DecayRange=(Min=3500.0,Max=7000.0) //70-140m
		RangeAtten=0.45
		Damage=105.0
		HeadMult=2.25
		LimbMult=0.6
		PenetrationEnergy=32.000000
		PenetrateForce=200
		MuzzleFlashClass=Class'BallisticProV55.XK2SilencedFlash'
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.MK781.Mk781-FireDart',Volume=1.500000)
		Recoil=2048.000000 //+1280
		Inaccuracy=(X=32,Y=32)
		HipSpreadFactor=1.000000
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_Dart
		AimedFireAnim="SightFire"
		FireInterval=0.455000
		FireAnimRate=1.150000
		FireEndAnim=	
	FireEffectParams(0)=ShotgunEffectParams'TacticalPrimaryEffectParams_Dart'
	End Object
	
	//12ga Sabot - Suppressed
	Begin Object Class=MK781Params_PrimaryEffect Name=TacticalPrimaryEffectParams_DartSil
		TraceRange=(Min=9000.000000,Max=9000.000000)
		WaterTraceRange=3400.0
		DecayRange=(Min=3500.0,Max=7000.0) //70-140m
		RangeAtten=0.45
		Damage=105.0
		HeadMult=2.25
		LimbMult=0.6
		PenetrationEnergy=32.000000
		PenetrateForce=200
		MuzzleFlashClass=Class'BallisticProV55.XK2SilencedFlash'
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.Mk781.Mk781-FireSil',Volume=2.05,Radius=386.000000,batten=false)
		Recoil=1800.000000 //
		Inaccuracy=(X=32,Y=32)
		HipSpreadFactor=1.000000
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_DartSil
		AimedFireAnim="SightFire"
		FireInterval=0.455000
		FireAnimRate=1.150000
		FireEndAnim=	
	FireEffectParams(0)=ShotgunEffectParams'TacticalPrimaryEffectParams_DartSil'
	End Object
	
	//=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	//Zaps
	Begin Object Class=MK781Params_SecondaryEffect_shotgun Name=TacticalSecondaryEffectParams
		TraceCount=10
		Damage=5
        HeadMult=1
        LimbMult=1
		Inaccuracy=(X=150,Y=150)
		WarnTargetPct=0.010000	
	End Object

	Begin Object Class=FireParams Name=TacticalSecondaryFireParams
		FireInterval=0.800000
		AmmoPerFire=0
		FireEndAnim=
        AimedFireAnim="SightFire"
		TargetState="ElektroShot"
		FireEffectParams(0)=ShotgunEffectParams'TacticalSecondaryEffectParams'
	End Object
	
	//Electrobolt
	Begin Object Class=MK781Params_SecondaryBoltEffect Name=TacticalSecondaryBoltEffectParams
		Speed=4200.000000
		MaxSpeed=4200.000000
		Damage=50
		DamageRadius=768.000000
		MomentumTransfer=70000.000000
		RadiusFallOffType=RFO_Linear
		WarnTargetPct=0.100000	
	End Object

	Begin Object Class=FireParams Name=TacticalSecondaryBoltFireParams
		FireInterval=0.800000
		AmmoPerFire=0
		FireEndAnim=
        AimedFireAnim="SightFire"
        TargetState="ElektroSlug"
	FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryBoltEffectParams'
	End Object
	
	//Scope
	Begin Object Class=FireEffectParams Name=TacticalSecondaryEffectParams_Scope
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=TacticalSecondaryFireParams_Scope
		TargetState="Scope"
		FireInterval=0.200000
		AmmoPerFire=0
		FireEffectParams(0)=FireEffectParams'TacticalSecondaryEffectParams_Scope'
	End Object	
	
	//=================================================================
	// RECOIL
	//=================================================================
	
	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.25
		ADSViewBindFactor=0.7
		EscapeMultiplier=1.4
		XCurve=(Points=(,(InVal=0.100000),(InVal=0.250000,OutVal=0.040000),(InVal=0.400000,OutVal=0.020000),(InVal=0.600000,OutVal=-0.050000),(InVal=0.750000,OutVal=-0.0500),(InVal=1.000000,OutVal=0.000000)))
		YCurve=(Points=(,(InVal=0.300000,OutVal=0.5),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.1
		YRandFactor=0.1
		ClimbTime=0.06
		DeclineDelay=0.30000
		DeclineTime=0.75
		CrouchMultiplier=0.85
		HipMultiplier=1.5
		MaxMoveMultiplier=2.5
	End Object
	
	Begin Object Class=RecoilParams Name=TacticalRecoilParams_Scope
		ViewBindFactor=0.25
		ADSViewBindFactor=1.0 //
		EscapeMultiplier=1.0 //
		XCurve=(Points=(,(InVal=0.100000),(InVal=0.250000,OutVal=0.040000),(InVal=0.400000,OutVal=0.020000),(InVal=0.600000,OutVal=-0.050000),(InVal=0.750000,OutVal=-0.0500),(InVal=1.000000,OutVal=0.000000)))
		YCurve=(Points=(,(InVal=0.300000,OutVal=0.5),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.1
		YRandFactor=0.1
		ClimbTime=0.1 //
		MaxRecoil=8192.000000
		DeclineDelay=0.35000 //
		DeclineTime=0.75
		CrouchMultiplier=0.85
		HipMultiplier=1.5
		MaxMoveMultiplier=2.5
	End Object

	//=================================================================
	// AIM
	//=================================================================
	
	Begin Object Class=AimParams Name=TacticalAimParams		
		ADSViewBindFactor=0
		SprintOffset=(Pitch=-2048,Yaw=-2048)
        ChaosSpeedThreshold=300
	End Object
	
	Begin Object Class=AimParams Name=TacticalAimParams_Scope
		ADSViewBindFactor=1
		SprintOffset=(Pitch=-2048,Yaw=-2048)
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=TacticalParams_RDS
		//Layout core
		Weight=10
		LayoutName="Holo + LAM"
		LayoutTags="lam,no_suppressor"
		//Attachments
		SightOffset=(X=4.20,Y=0.01,Z=6.97)
		SightPivot=(Pitch=0,Yaw=0)
		//Function
		InventorySize=6
		SightMoveSpeedFactor=0.6
		SightingTime=0.3
		DisplaceDurationMult=1
		MagAmmo=8
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 
	
	Begin Object Class=WeaponParams Name=TacticalParams
		//Layout core
		Weight=30
		LayoutName="Suppressed"
		SpecialHint="Suppressor on/off"
		LayoutTags="start_suppressed"
		//Attachments
        WeaponBoneScales(0)=(BoneName="RDS",Slot=7,Scale=0f)
		SightOffset=(X=-5.00,Y=0.01,Z=2.65)
		SightPivot=(Pitch=-64,Yaw=10)
		//Function
		InventorySize=6
		SightMoveSpeedFactor=0.6
		SightingTime=0.3
		DisplaceDurationMult=1
		MagAmmo=8
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		FireParams(1)=FireParams'TacticalPrimaryFireParams'
		FireParams(2)=FireParams'TacticalPrimaryFireParams'
		FireParams(3)=FireParams'TacticalPrimarySilFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
		AltFireParams(1)=FireParams'TacticalSecondaryFireParams'
		AltFireParams(2)=FireParams'TacticalSecondaryFireParams'
		AltFireParams(3)=FireParams'TacticalSecondaryBoltFireParams'
    End Object 
	
	Begin Object Class=WeaponParams Name=TacticalParams_Dart
		//Layout core
		Weight=10
		LayoutName="Supp + 3X Scope Sabot"
		SpecialHint="Suppressor on/off"
		LayoutTags="no_alt, slug"
		//Attachments
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_3XScope',BoneName="tip",Scale=0.15,AugmentOffset=(x=-28,y=0,z=-0.3),AugmentRot=(Pitch=0,Roll=16384,Yaw=32678))
        WeaponBoneScales(0)=(BoneName="RDS",Slot=7,Scale=0f)
        WeaponBoneScales(1)=(BoneName="ShellHolder",Slot=8,Scale=0f)
        WeaponBoneScales(2)=(BoneName="HShells",Slot=9,Scale=0f)
		//Zoom
		ScopeViewTex=Texture'BW_Core_WeaponTex.Attachment.SKAR-Scope'
        ZoomType=ZT_Fixed
		MaxZoom=3
		//ADS
		SightMoveSpeedFactor=0.350000
		SightingTime=0.450000
		SightOffset=(X=4.00,Y=0.00,Z=8.6)
		SightPivot=(Pitch=0,Roll=0,Yaw=1)
		//Function
		InventorySize=6
		DisplaceDurationMult=1
		MagAmmo=8
        RecoilParams(0)=RecoilParams'TacticalRecoilParams_Scope'
        AimParams(0)=AimParams'TacticalAimParams_Scope'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_Dart'
		FireParams(1)=FireParams'TacticalPrimaryFireParams_Dart'
		FireParams(2)=FireParams'TacticalPrimaryFireParams_Dart'
		FireParams(3)=FireParams'TacticalPrimaryFireParams_DartSil'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Scope'
    End Object 
	
    Layouts(0)=WeaponParams'TacticalParams_RDS'
    Layouts(1)=WeaponParams'TacticalParams'
    Layouts(2)=WeaponParams'TacticalParams_Dart'
	
	//Camos =====================================
}