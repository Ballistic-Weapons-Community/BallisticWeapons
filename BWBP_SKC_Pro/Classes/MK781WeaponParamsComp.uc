class MK781WeaponParamsComp extends MK781WeaponParams;

defaultproperties
{
	
	//=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//Darts
	Begin Object Class=MK781Params_PrimaryEffect Name=ArenaPrimaryEffectParams
		TraceRange=(Min=2560.000000,Max=2560.000000)
        DecayRange=(Min=1050,Max=2100)
		RangeAtten=0.45
		TraceCount=8
		TracerClass=Class'BWBP_SKC_Pro.TraceEmitter_Flechette'
		ImpactManager=Class'BallisticProV55.IM_Shell'
		Damage=12
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.MK781.Mk781-Fire',Volume=1.300000)
		Recoil=768.000000
		Inaccuracy=(X=256,Y=256)
		BotRefireRate=0.800000
		WarnTargetPct=0.400000	
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		AimedFireAnim="SightFire"
		FireInterval=0.325000
		FireAnimRate=1.150000
		FireEndAnim=	
		FireEffectParams(0)=ShotgunEffectParams'ArenaPrimaryEffectParams'
	End Object

	//Darts Suppressed
	Begin Object Class=MK781Params_PrimarySilEffect Name=ArenaPrimarySilEffectParams
		Damage=10
		//FireSound=(Sound=Sound'BWBP_SKC_Sounds.Mk781.Mk781-FireSil',Volume=1.25,Radius=256.000000,batten=false)
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.Mk781.Mk781-FireSupp',Volume=2.05,Radius=256.000000,batten=false)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimarySilFireParams
		AimedFireAnim="SightFire"
		FireInterval=0.32500
		FireAnimRate=1.150000
		FireEndAnim=	
		FireEffectParams(0)=ShotgunEffectParams'ArenaPrimarySilEffectParams'
	End Object
	
	//12ga Sabot
	Begin Object Class=MK781Params_PrimaryEffect Name=ArenaPrimaryEffectParams_Dart
		TraceRange=(Min=9000.000000,Max=9000.000000)
		WaterTraceRange=3400.0
		DecayRange=(Min=3400.0,Max=9000.0)
		RangeAtten=0.45
		Damage=85
		HeadMult=2.25
		LimbMult=0.6
		PenetrationEnergy=32.000000
		PenetrateForce=200
		MuzzleFlashClass=Class'BallisticProV55.XK2SilencedFlash'
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.MK781.Mk781-FireDart',Volume=1.500000)
		Recoil=1400.000000
		Chaos=0.120000
		Inaccuracy=(X=32,Y=32)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams_Dart
		AimedFireAnim="SightFire"
		FireInterval=0.325000
		FireAnimRate=1.150000
		FireEndAnim=	
	FireEffectParams(0)=ShotgunEffectParams'ArenaPrimaryEffectParams_Dart'
	End Object
	
	//=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	//Zaps
	Begin Object Class=MK781Params_SecondaryEffect_shotgun Name=ArenaSecondaryEffectParams
		TraceCount=7
		Damage=12
		Inaccuracy=(X=150,Y=150)
		WarnTargetPct=0.010000	
	End Object

	Begin Object Class=FireParams Name=ArenaSecondaryFireParams
		FireInterval=0.800000
		AmmoPerFire=0
		FireEndAnim=
        AimedFireAnim="SightFire"
		TargetState="ElektroShot"
		FireEffectParams(0)=ShotgunEffectParams'ArenaSecondaryEffectParams'
	End Object
	
	//Electrobolt
	Begin Object Class=MK781Params_SecondaryBoltEffect Name=ArenaSecondaryBoltEffectParams
		Speed=2500.000000
		MaxSpeed=5000.000000
		Damage=125.000000
		DamageRadius=256.000000
		MomentumTransfer=70000.000000
		RadiusFallOffType=RFO_Linear
		WarnTargetPct=0.100000	
	End Object

	Begin Object Class=FireParams Name=ArenaSecondaryBoltFireParams
		FireInterval=0.800000
		AmmoPerFire=0
		FireEndAnim=
        AimedFireAnim="SightFire"
        TargetState="ElektroSlug"
	FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryBoltEffectParams'
	End Object
	
	//Scope
	Begin Object Class=FireEffectParams Name=ArenaSecondaryEffectParams_Scope
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=ArenaSecondaryFireParams_Scope
		TargetState="Scope"
		FireInterval=0.200000
		AmmoPerFire=0
		FireEffectParams(0)=FireEffectParams'ArenaSecondaryEffectParams_Scope'
	End Object	
	
	//=================================================================
	// RECOIL
	//=================================================================
	
	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.45
		XCurve=(Points=(,(InVal=0.100000),(InVal=0.250000,OutVal=0.040000),(InVal=0.400000,OutVal=0.020000),(InVal=0.600000,OutVal=-0.050000),(InVal=0.750000,OutVal=-0.0500),(InVal=1.000000,OutVal=0.000000)))
		YCurve=(Points=(,(InVal=0.300000,OutVal=0.500000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.05000
		YRandFactor=0.050000
		ClimbTime=0.06
		DeclineDelay=0.300000
		DeclineTime=0.75
		CrouchMultiplier=0.85
		HipMultiplier=1.5
	End Object

	//=================================================================
	// AIM
	//=================================================================
	
	Begin Object Class=AimParams Name=ArenaAimParams		
		SprintOffset=(Pitch=-2048,Yaw=-2048)
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=ArenaParams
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
		ReloadAnimRate=1.5
		CockAnimRate=1.25
		PlayerJumpFactor=1.000000
		InventorySize=5
		SightMoveSpeedFactor=0.9
		SightingTime=0.30000
		DisplaceDurationMult=1
		MagAmmo=8
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		FireParams(1)=FireParams'ArenaPrimaryFireParams'
		FireParams(2)=FireParams'ArenaPrimaryFireParams'
		FireParams(3)=FireParams'ArenaPrimarySilFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
		AltFireParams(1)=FireParams'ArenaSecondaryFireParams'
		AltFireParams(2)=FireParams'ArenaSecondaryFireParams'
		AltFireParams(3)=FireParams'ArenaSecondaryBoltFireParams'
    End Object 
	
	Begin Object Class=WeaponParams Name=ArenaParams_Holo
		//Layout core
		Weight=10
		LayoutName="Holo + LAM"
		LayoutTags="lam,no_suppressor"
		//Attachments
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_LAM',BoneName="tip",Scale=0.06,AugmentOffset=(x=-12,y=0,z=-1.1),AugmentRot=(Pitch=0,Roll=32768,Yaw=0))
		SightOffset=(X=4.20,Y=0.02,Z=6.97)
		SightPivot=(Pitch=0,Roll=0,Yaw=0)
		//Function
		ReloadAnimRate=1.5
		CockAnimRate=1.25
		
		PlayerJumpFactor=1.000000
		InventorySize=5
		SightMoveSpeedFactor=0.8
		SightingTime=0.30000
		DisplaceDurationMult=1
		MagAmmo=8
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		FireParams(1)=FireParams'ArenaPrimaryFireParams'
		FireParams(2)=FireParams'ArenaPrimaryFireParams'
		FireParams(3)=FireParams'ArenaPrimarySilFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
		AltFireParams(1)=FireParams'ArenaSecondaryFireParams'
		AltFireParams(2)=FireParams'ArenaSecondaryFireParams'
		AltFireParams(3)=FireParams'ArenaSecondaryBoltFireParams'
    End Object 
	
	Begin Object Class=WeaponParams Name=ArenaParams_ScopeDart
		//Layout core
		Weight=10
		LayoutName="3X Scope + Sabot"
		LayoutTags="lam,no_suppressor,no_alt,slug"
		//Attachments
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_LAM',BoneName="tip",Scale=0.06,AugmentOffset=(x=-12,y=0,z=-1.1),AugmentRot=(Pitch=0,Roll=32768,Yaw=0))
		GunAugments(1)=(GunAugmentClass=class'BallisticProV55.Augment_3XScope',BoneName="tip",Scale=0.15,AugmentOffset=(x=-28,y=0,z=-0.3),AugmentRot=(Pitch=0,Roll=16384,Yaw=32678))
		WeaponBoneScales(0)=(BoneName="RDS",Slot=7,Scale=0f)
        WeaponBoneScales(1)=(BoneName="ShellHolder",Slot=8,Scale=0f)
        WeaponBoneScales(2)=(BoneName="HShells",Slot=9,Scale=0f)
		//Zoom
		ScopeViewTex=Texture'BW_Core_WeaponTex.Attachment.SKAR-Scope'
        ZoomType=ZT_Fixed
		MaxZoom=3
		//ADS
		SightMoveSpeedFactor=0.35
		SightingTime=0.400000
		SightOffset=(X=4.00,Y=0.00,Z=8.6)
		SightPivot=(Pitch=0,Roll=0,Yaw=0)
		//Function
		ReloadAnimRate=1.5
		CockAnimRate=1.25
		PlayerJumpFactor=1.000000
		InventorySize=5
		DisplaceDurationMult=1
		MagAmmo=8
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_Dart'
		FireParams(1)=FireParams'ArenaPrimaryFireParams_Dart'
		FireParams(2)=FireParams'ArenaPrimaryFireParams_Dart'
		FireParams(3)=FireParams'ArenaPrimaryFireParams_Dart'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams_Scope'
		AltFireParams(1)=FireParams'ArenaSecondaryFireParams_Scope'
		AltFireParams(2)=FireParams'ArenaSecondaryFireParams_Scope'
		AltFireParams(3)=FireParams'ArenaSecondaryFireParams_Scope'
    End Object 
	
    Layouts(0)=WeaponParams'ArenaParams_Holo'
    Layouts(1)=WeaponParams'ArenaParams'
    Layouts(2)=WeaponParams'ArenaParams_ScopeDart'
	
	//Camos =====================================
}