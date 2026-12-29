class RS8WeaponParamsTactical extends RS8WeaponParams;

static simulated function SetAttachmentParams(BallisticAttachment BWA)
{
	BWA.ModeInfos[0].TracerChance = 0;
}

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//.40
	Begin Object Class=RS8Params_PrimaryEffect Name=TacticalPrimaryEffectParams
		TraceRange=(Min=4000.000000,Max=4000.000000)
        DecayRange=(Min=788,Max=2363) // 15-45m
		Inaccuracy=(X=128,Y=128)
		Damage=30 // .40
        HeadMult=3.5
        LimbMult=0.75
        PenetrationEnergy=16
		Recoil=360.000000
		Chaos=0.250000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.Pistol.RSP-Fire',Volume=1.100000)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=0.140000 //.2
		FireEndAnim=
		//AimedFireAnim='SightFire'
		FireAnimRate=1	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams'
	End Object
	
	//10mm Auto
	Begin Object Class=RS8Params_PrimaryEffect Name=TacticalPrimaryEffectParams_Heavy
		TraceRange=(Min=4000.000000,Max=4000.000000)
        DecayRange=(Min=1050,Max=3150) // 20-60m
		Inaccuracy=(X=128,Y=128)
		Damage=40 // 10mm
        HeadMult=3.5
        LimbMult=0.75
        PenetrationEnergy=16
		Recoil=666.000000
		Chaos=0.350000
		FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.Pistol.RS8-HFire',Volume=1.500000)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_Heavy
		FireInterval=0.18000 //.28
		FireEndAnim=
		//AimedFireAnim='SightFire'
		FireAnimRate=1	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams_Heavy'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=FireEffectParams Name=TacticalSecondaryEffectParams
		BotRefireRate=0.300000
        EffectString="Laser sight"
	End Object
	
	Begin Object Class=FireParams Name=TacticalSecondaryFireParams
		TargetState="Laser"
		FireInterval=0.700000
		AmmoPerFire=0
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
	
	//Stab
	Begin Object Class=RS8Params_SecondaryEffect_melee Name=TacticalSecondaryEffectParams_TacKnife
		Damage=80.0
	End Object
	
	Begin Object Class=FireParams Name=TacticalSecondaryFireParams_TacKnife
		AmmoPerFire=0
		BurstFireRateFactor=1.00
		FireAnim="Stab"
		FireEffectParams(0)=MeleeEffectParams'TacticalSecondaryEffectParams_TacKnife'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.15
		ADSViewBindFactor=0.5
		EscapeMultiplier=1
		XRandFactor=0.1
		YRandFactor=0.1
		ClimbTime=0.05
		DeclineDelay=0.240000
		DeclineTime=0.75
		CrouchMultiplier=1
		HipMultiplier=1
		MaxMoveMultiplier=1.25
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		ADSViewBindFactor=0
		ADSMultiplier=0.35
		AimAdjustTime=0.5
        AimSpread=(Min=128,Max=512)
		SprintOffset=(Pitch=-2048,Yaw=-1024)
		ChaosDeclineTime=0.450000
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=RS8Params_Layout Name=TacticalParams
		//Layout core
		LayoutName="10mm Suppressable"
		Weight=30
		AllowedCamos(3)=3
		AllowedCamos(4)=4
		//ADS
		SightingTime=0.17
        SightMoveSpeedFactor=0.6
		SightOffset=(X=-43,Y=-1.4,Z=13.4)
		SightPivot=(Pitch=-200,Roll=-1050)
		//Functions
		ViewOffset=(X=20.000000,Y=7.000000,Z=-8.000000)
		bDualBlocked=True
		DisplaceDurationMult=0.33
		MagAmmo=9
        InventorySize=2
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 	

	Begin Object Class=RS8Params_Layout Name=TacticalParams_TacKnife
		//Layout core
		LayoutName="10mm Tac Knife"
		AltFireHint="Stab"
		SpecialHint="Laser sight on/off"
		LayoutTags="tacknife"
		AllowedCamos(3)=3
		AllowedCamos(4)=4
		//Attachments
		LayoutMesh=SkeletalMesh'BW_Core_WeaponAnim.RS8Melee_FPm'
		ViewOffset=(X=20.000000,Y=7.000000,Z=-8.000000)
		//ADS
		SightingTime=0.17
        SightMoveSpeedFactor=0.6
		SightOffset=(X=-30,Y=0.26,Z=3.5)
		SightPivot=(Pitch=0,Roll=0)
		bAdjustHands=false
		RootAdjust=(Yaw=0,Pitch=0)
		WristAdjust=(Yaw=0,Pitch=0)
		//Functions
		bDualBlocked=true
		DisplaceDurationMult=0.33
		MagAmmo=9
        InventorySize=2
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_TacKnife'
    End Object 
	
	Begin Object Class=RS8Params_Layout Name=TacticalParams_Heavy
		//Layout core
		LayoutName="HV Ammo + RDS"
		SpecialHint="-"
		LayoutTags="comp"
		//Attachments
		LayoutMesh=SkeletalMesh'BW_Core_WeaponAnim.RS8Heavy_FPm'
		ViewOffset=(X=0.000000,Y=10.000000,Z=-10.000000)
		AllowedCamos(0)=5
		AllowedCamos(1)=6
		AllowedCamos(2)=7
		//ADS
		SightMoveSpeedFactor=0.600000
		SightingTime=0.17
		SightOffset=(X=0,Y=-2,Z=21.8)
		SightPivot=(Pitch=0,Roll=-1050)
		//Functions
		bDualBlocked=True
		DisplaceDurationMult=0.33
		MagAmmo=7
        InventorySize=2
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_Heavy'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Scope'
    End Object 	
	
    Layouts(0)=WeaponParams'TacticalParams'
    Layouts(1)=WeaponParams'TacticalParams_TacKnife'
    Layouts(2)=WeaponParams'TacticalParams_Heavy'
	
//Camos =====================================
}