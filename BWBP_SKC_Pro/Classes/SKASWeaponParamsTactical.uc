class SKASWeaponParamsTactical extends SKASWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//10ga Auto
    Begin Object Class=SKASParams_AutoEffect Name=TacticalAutoEffectParams
        DecayRange=(Min=788,Max=2363) // 15-45m
        TraceCount=10
        Damage=17
        HeadMult=1.75
        LimbMult=0.85
        Recoil=550.000000
        FireSound=(Sound=Sound'BWBP_SKC_Sounds.SKAS.SKAS-Single',Volume=1.300000)
    End Object

    Begin Object Class=FireParams Name=TacticalAutoFireParams
        FireInterval=0.300000
		FireAnim="FireRot"
        FireEndAnim=
        FireAnimRate=1.500000	
        FireEffectParams(0)=ShotgunEffectParams'TacticalAutoEffectParams'
    End Object

	//10ga Manual
    Begin Object Class=ShotgunEffectParams Name=TacticalManualEffectParams
        TraceRange=(Min=2048.000000,Max=4096.000000)
        DecayRange=(Min=2100,Max=6200)
        RangeAtten=0.25
        TraceCount=10
        TracerClass=Class'BallisticProV55.TraceEmitter_Shotgun'
        ImpactManager=Class'BallisticProV55.IM_Shell'
        Damage=20
        HeadMult=1.75
        LimbMult=0.85
        DamageType=Class'BWBP_SKC_Pro.DTSKASShotgun'
        DamageTypeHead=Class'BWBP_SKC_Pro.DTSKASShotgunHead'
        DamageTypeArm=Class'BWBP_SKC_Pro.DTSKASShotgun'
        PushbackForce=180.000000
		PenetrateForce=100
        bPenetrate=True
        MuzzleFlashClass=Class'BallisticProV55.MRT6FlashEmitter'
        FlashScaleFactor=1.5
        Recoil=128.000000
        Chaos=0.200000
        BotRefireRate=0.800000
        WarnTargetPct=0.400000
		Inaccuracy=(X=35,Y=35)
        FireSound=(Sound=Sound'BWBP_SKC_Sounds.SKAS.SKAS-Power',Volume=1.300000)	
    End Object

    Begin Object Class=FireParams Name=TacticalManualFireParams
        FireInterval=1.750000
        FireAnim="SemiFire"
        FireEndAnim=
        FireAnimRate=1.450000	
        FireEffectParams(0)=ShotgunEffectParams'TacticalManualEffectParams'
    End Object
	
	//12ga Gatling
    Begin Object Class=SKASParams_AutoEffect Name=TacticalAutoEffectParams_Gatling
        DecayRange=(Min=788,Max=2363) // 15-45m
        TraceCount=5
        Damage=30
        HeadMult=1.75
        LimbMult=0.85
        Recoil=350.000000
        FireSound=(Sound=Sound'BWBP_SKC_Sounds.SKAS.SKAS-Rapid',Volume=1.300000)
    End Object

    Begin Object Class=FireParams Name=TacticalAutoFireParams_Gatling
		TargetState="SpinUpFire"
		FireInterval=0.130000
		BurstFireRateFactor=1.00
        FireAnimRate=2.000000	
		FireAnim="Fire"
		FireEndAnim=	
        FireEffectParams(0)=ShotgunEffectParams'TacticalAutoEffectParams_Gatling'
    End Object
	
	//FRAG-10 Auto
	Begin Object Class=SKASParams_PrimaryEffect_projectile Name=TacticalPrimaryEffectParams_Frag
		Speed=150.000000
		MaxSpeed=50000.000000
		AccelSpeed=25000.000000
		Damage=105
		DamageRadius=130.000000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.Misc.SRAC-Fire2',Volume=1.450000)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_Frag
		TargetState="Projectile"
		FireInterval=0.400000
		BurstFireRateFactor=1.00
		FireAnim="FireRot"
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'TacticalPrimaryEffectParams_Frag'
	End Object
	
	//FRAG-10 Manual
	Begin Object Class=SKASParams_PrimaryEffect_projectile Name=TacticalPrimaryEffectParams_FragManual
		Speed=200.000000
		MaxSpeed=100000.000000
		AccelSpeed=50000.000000
		Damage=110
		DamageRadius=180.000000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.Misc.SRAC-Fire',Volume=1.450000)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_FragManual
		TargetState="Projectile"
        FireInterval=1.750000
        FireAnim="SemiFire"
        FireEndAnim=
        FireAnimRate=1.000000	
        FireEffectParams(0)=ProjectileEffectParams'TacticalPrimaryEffectParams_FragManual'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
    Begin Object Class=SKASParams_SecondaryEffect_shotgun Name=TacticalSecondaryEffectParams
        TraceRange=(Min=2560.000000,Max=2560.000000)
        DecayRange=(Min=788,Max=2363) // 15-45m
        RangeAtten=0.2
        Damage=45
        HeadMult=1.75
        LimbMult=0.85
        PushbackForce=850.000000
        Recoil=1500.000000
        Chaos=1.000000
		Inaccuracy=(X=378,Y=378)
    End Object

    Begin Object Class=FireParams Name=TacticalSecondaryFireParams
        FireInterval=1.700000
        AmmoPerFire=3
        FireAnim="FireBig"
        FireEndAnim=	
        FireEffectParams(0)=ShotgunEffectParams'TacticalSecondaryEffectParams'
    End Object

    Begin Object Class=FireParams Name=TacticalSecondaryFireParams_Gatling
		TargetState="SpinUpFire"
        FireInterval=1.000000
        AmmoPerFire=3
        FireAnim="FireBig"
        FireEndAnim=	
        FireEffectParams(0)=ShotgunEffectParams'TacticalSecondaryEffectParams'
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
		EscapeMultiplier=1.3
        XCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.600000,OutVal=-0.050000),(InVal=1.000000,OutVal=0.000000)))
        YCurve=(Points=(,(InVal=0.300000,OutVal=0.5),(InVal=1.000000,OutVal=1.000000)))
        XRandFactor=0.15
        YRandFactor=0.15
		ClimbTime=0.05
		DeclineDelay=0.450000
        DeclineTime=0.75
		CrouchMultiplier=0.85
		HipMultiplier=1.25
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

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=SKASParams_Layout Name=TacticalParams
		//Layout core
		LayoutName="10ga Rotary"
		Weight=30
		//ADS
		SightMoveSpeedFactor=0.6
		SightingTime=0.3
		//Function
		InventorySize=8
		DisplaceDurationMult=1
		MagAmmo=24
		ViewOffset=(X=10.00,Y=5.00,Z=-4.50)
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalAutoFireParams'
        FireParams(1)=FireParams'TacticalManualFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 

	Begin Object Class=SKASParams_Layout Name=TacticalParams_Gatling
		//Layout core
		LayoutName="10ga Gatling"
		LayoutTags="spinup"
		Weight=30
		//ADS
		SightMoveSpeedFactor=0.6
		SightingTime=0.3
		//Function
		InventorySize=8
		DisplaceDurationMult=1
		MagAmmo=30
		ViewOffset=(X=10.00,Y=5.00,Z=-4.50)
		WeaponModes(1)=(ModeName="Manual",bUnavailable=true,ModeID="WM_SemiAuto",Value=1.000000)
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalAutoFireParams_Gatling'
        FireParams(1)=FireParams'TacticalManualFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Gatling'
    End Object 

	Begin Object Class=SKASParams_Layout Name=TacticalParams_Frag
		//Layout core
		LayoutName="SRAC HE"
		AllowedCamos(0)=7
		AllowedCamos(1)=8
		AllowedCamos(2)=9
		AllowedCamos(3)=10
		AllowedCamos(4)=11
		AllowedCamos(5)=12
		AllowedCamos(6)=13
		AllowedCamos(7)=14
		//ADS
		SightMoveSpeedFactor=0.6
		SightingTime=0.3
		//Function
		InventorySize=8
		DisplaceDurationMult=1
		MagAmmo=24
		ViewOffset=(X=5,Y=6,Z=-2)
		WeaponModes(1)=(ModeName="Manual",bUnavailable=true,ModeID="WM_SemiAuto",Value=1.000000)
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_Frag'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Scope'
    End Object 
	
    Layouts(0)=WeaponParams'TacticalParams'
    Layouts(1)=WeaponParams'TacticalParams_Gatling'
    Layouts(2)=WeaponParams'TacticalParams_Frag'
	
	//Camos =====================================
	//SKAS
	//SRAC
}