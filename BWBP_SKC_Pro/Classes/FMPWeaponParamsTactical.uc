class FMPWeaponParamsTactical extends FMPWeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE - Automatic
    //=================================================================	
	
	Begin Object Class=FMPParams_PrimaryEffect Name=TacticalPrimaryEffectParams
		TraceRange=(Min=4096.000000,Max=4096.000000)
        DecayRange=(Min=788,Max=2363) // 15-45m
		Inaccuracy=(X=72,Y=72)
		RangeAtten=0.5
		Damage=30 // .40 SMG
        HeadMult=3.25
        LimbMult=0.75
		PenetrateForce=135
		MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter'
		Recoil=140.000000
		Chaos=0.06
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.MP40.MP40-Fire',Volume=1.000000)

	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=0.120000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams'
	End Object
	
	//Suppressed
	Begin Object Class=FMPParams_PrimaryEffect Name=TacticalPrimaryEffectParams_Supp
		TraceRange=(Min=4096.000000,Max=4096.000000)
        DecayRange=(Min=788,Max=2363) // 15-45m
		Inaccuracy=(X=72,Y=72)
		RangeAtten=0.5
		Damage=30 // .40 SMG
        HeadMult=3.25
        LimbMult=0.75
		PenetrateForce=135
		MuzzleFlashClass=Class'BallisticProV55.XK2SilencedFlash' //
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.AK47.AK490-SilFire',Pitch=1.5,Volume=0.800000,Radius=256.000000,batten=false) //
		Recoil=120.000000 //
		Chaos=0.08 //

	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_Supp
		FireInterval=0.130000 //
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams_Supp'
	End Object
		
	//=================================================================
    // FIRE PARAMS WEAPON MODE 1 - INCENDIARY AMP
    //=================================================================	
	
	Begin Object Class=FMPParams_IncPrimaryEffect Name=TacticalIncPrimaryEffectParams
     	TraceRange=(Min=3072,Max=3072)
        DecayRange=(Min=788,Max=2363) // 15-45m
		Inaccuracy=(X=28,Y=28)
		RangeAtten=0.5
     	PenetrationEnergy=16
		PenetrateForce=135
		Damage=60
        HeadMult=3.25
        LimbMult=0.75
		FlashScaleFactor=0.400000
	End Object

	Begin Object Class=FireParams Name=TacticalIncPrimaryFireParams
		FireInterval=0.235000
		FireEndAnim=
		AimedFireAnim="SightFire"
	FireEffectParams(0)=InstantEffectParams'TacticalIncPrimaryEffectParams'
	End Object
		
	//=================================================================
    // FIRE PARAMS WEAPON MODE 2 - CORROSIVE AMP
    //=================================================================	
	
	Begin Object Class=FMPParams_CorrosivePrimaryEffect Name=TacticalCorrosivePrimaryEffectParams
     	TraceRange=(Min=3072,Max=3072)
        DecayRange=(Min=788,Max=2363) // 15-45m
		Inaccuracy=(X=72,Y=72)
		RangeAtten=0.5
		Damage=35
        HeadMult=3.25
        LimbMult=0.75
	End Object

	Begin Object Class=FireParams Name=TacticalCorrosivePrimaryFireParams
		FireInterval=0.090000
		FireEndAnim=
		AimedFireAnim="SightFire"
	FireEffectParams(0)=InstantEffectParams'TacticalCorrosivePrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	//Amp
	Begin Object Class=FireEffectParams Name=TacticalSecondaryEffectParams
		FireSound=(Volume=1.000000,Radius=255.000000,Pitch=1.000000,bNoOverride=True)
		Recoil=0.0
		Chaos=-1.0
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=TacticalSecondaryFireParams
		FireInterval=0.200000
		AmmoPerFire=0
		BurstFireRateFactor=1.00
		FireEffectParams(0)=FireEffectParams'TacticalSecondaryEffectParams'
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
	// RECOIL - Automatic
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.35
		ADSViewBindFactor=0.7
		EscapeMultiplier=1.5
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.030000),(InVal=0.400000,OutVal=0.050000),(InVal=0.500000,OutVal=0.100000),(InVal=0.800000,OutVal=0.120000),(InVal=1.000000,OutVal=0.160000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.100000),(InVal=0.200000,OutVal=0.250000),(InVal=0.400000,OutVal=0.350000),(InVal=1.000000,OutVal=0.350000)))
		XRandFactor=0.05000
		YRandFactor=0.05000
		ClimbTime=0.04
		DeclineTime=0.75
		DeclineDelay=0.14
		CrouchMultiplier=0.85
		HipMultiplier=1.25
		MaxMoveMultiplier=1.25
	End Object
	
	//=================================================================
	// RECOIL PARAMS WEAPON MODE 1 - INCENDIARY AMP
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalIncRecoilParams
		ViewBindFactor=0.35
		ADSViewBindFactor=0.7
		EscapeMultiplier=1.5
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.030000),(InVal=0.400000,OutVal=0.050000),(InVal=0.600000,OutVal=0.10000),(InVal=0.800000,OutVal=0.120000),(InVal=1.000000,OutVal=0.16)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.100000),(InVal=0.200000,OutVal=0.25),(InVal=0.400000,OutVal=0.500000),(InVal=0.600000,OutVal=0.600000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.05000
		YRandFactor=0.05000
		ClimbTime=0.04
		DeclineTime=0.75
		DeclineDelay=0.14
		CrouchMultiplier=0.85
		HipMultiplier=1.25
		MaxMoveMultiplier=2
	End Object
	
	//=================================================================
	// RECOIL PARAMS WEAPON MODE 2 - CORROSIVE AMP
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalCorrosiveRecoilParams
		ViewBindFactor=0.35
		ADSViewBindFactor=0.7
		EscapeMultiplier=1.5
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.030000),(InVal=0.400000,OutVal=0.050000),(InVal=0.600000,OutVal=0.10000),(InVal=0.800000,OutVal=0.120000),(InVal=1.000000,OutVal=0.16)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.100000),(InVal=0.200000,OutVal=0.25),(InVal=0.400000,OutVal=0.500000),(InVal=0.600000,OutVal=0.600000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.05000
		YRandFactor=0.05000
		ClimbTime=0.04
		DeclineTime=0.75
		DeclineDelay=0.14
		CrouchMultiplier=0.85
		HipMultiplier=1.25
		MaxMoveMultiplier=2
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		ADSViewBindFactor=0
		ADSMultiplier=0.35
		AimAdjustTime=0.6
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		AimSpread=(Min=256,Max=1024)
		ChaosDeclineTime=0.800000
		ChaosSpeedThreshold=300
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=TacticalParams
		//Layout Core
		LayoutName="Amplifier"
		Weight=10
		//ADS
		SightingTime=0.25
        SightMoveSpeedFactor=0.6
		//Stats
		MagAmmo=28
		DisplaceDurationMult=0.75
		InventorySize=4
		bDualBlocked=True
		WeaponName="FMP-2012 .40 Machine Pistol"
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		RecoilParams(1)=RecoilParams'TacticalIncRecoilParams'
		RecoilParams(2)=RecoilParams'TacticalCorrosiveRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		FireParams(1)=FireParams'TacticalIncPrimaryFireParams'
		FireParams(2)=FireParams'TacticalCorrosivePrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
	End Object
	
	Begin Object Class=WeaponParams Name=TacticalParams_Supp
		//Layout Core
		LayoutName="Suppressed"
		LayoutTags="no_amp"
		Weight=5
		//Visual
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_SuppressorAK',BoneName="tip",AugmentOffset=(x=0,y=0.0,z=0.1),Scale=0.075,AugmentRot=(Pitch=32768,Roll=-16384,Yaw=0))
		//ADS
		SightingTime=0.25
        SightMoveSpeedFactor=0.6
		//Stats
		MagAmmo=28
		DisplaceDurationMult=0.75
		InventorySize=4
		bDualBlocked=True
		WeaponName="FMP-2012 .40 Machine Pistol"
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_Supp'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Scope'
	End Object
	
	Begin Object Class=WeaponParams Name=TacticalParams_Holo
		//Layout Core
		LayoutName="Holosight"
		LayoutTags="no_amp"
		Weight=5
		//Visual
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_RifleRail',BoneName="tip",AugmentOffset=(x=-25,y=1,z=0),Scale=0.05,AugmentRot=(Pitch=32768,Roll=16384,Yaw=32768))
		GunAugments(1)=(GunAugmentClass=class'BallisticProV55.Augment_ReflexCircle',BoneName="tip",AugmentOffset=(x=-25,y=-1.75,z=-0.15),Scale=0.035,AugmentRot=(Pitch=32768,Roll=-16384,Yaw=0))
		//ADS
		SightingTime=0.25
        SightMoveSpeedFactor=0.6
		SightOffset=(X=-3.5,Y=-0.05,Z=4.45)
		SightPivot=(YAW=10)
		//Stats
		MagAmmo=28
		DisplaceDurationMult=0.75
		InventorySize=4
		bDualBlocked=True
		WeaponName="FMP-2012 .40 Machine Pistol"
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Scope'
	End Object
	
	Layouts(0)=WeaponParams'TacticalParams'
	Layouts(1)=WeaponParams'TacticalParams_Supp'
	Layouts(2)=WeaponParams'TacticalParams_Holo'
	
	//Camos =====================================
}