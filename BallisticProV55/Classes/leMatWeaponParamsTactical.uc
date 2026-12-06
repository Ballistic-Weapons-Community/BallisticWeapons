class leMatWeaponParamsTactical extends leMatWeaponParams;

static simulated function SetAttachmentParams(BallisticAttachment BWA)
{
	BWA.ModeInfos[0].TracerChance = 0;
}

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	
	Begin Object Class=leMatParams_PrimaryEffect Name=TacticalPrimaryEffectParams
        DecayRange=(Min=1050,Max=3150) // 20-60m
		Inaccuracy=(X=128,Y=128)
		RangeAtten=0.5
		Damage=38  // .42
        HeadMult=3.5
        LimbMult=0.75
		Recoil=650.000000
		Chaos=0.0400000
		WarnTargetPct=0.35
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=0.3
		FireEndAnim=
		//AimedFireAnim="SightFire"
		FireAnimRate=1.5	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=leMatParams_SecondaryEffect Name=TacticalSecondaryEffectParams
		TraceRange=(Min=2500.000000,Max=2500.000000)
        DecayRange=(Min=1050,Max=3150) // 20-60m
		RangeAtten=0.5
		TraceCount=10
		Damage=7
        HeadMult=1.75
        LimbMult=0.85
		Recoil=1536.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.leMat.LM-SecFire',Volume=1.300000)
	End Object

	Begin Object Class=leMatParams_SecondaryFire Name=TacticalSecondaryFireParams
		FireInterval=None
		FireEffectParams(0)=ShotgunEffectParams'TacticalSecondaryEffectParams'
	End Object
	
	//Slug
	Begin Object Class=leMatParams_SecondaryEffect Name=TacticalSecondaryEffectParams_Slug
		TraceRange=(Min=2500.000000,Max=2500.000000)
        DecayRange=(Min=1050,Max=3150) // 20-60m
		RangeAtten=0.5
		Damage=75
        HeadMult=3.25
        LimbMult=0.75
		Recoil=2036.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.leMat.LM-SecFireSlug',Volume=1.500000)
	End Object

	Begin Object Class=leMatParams_SecondaryFire Name=TacticalSecondaryFireParams_Slug
		FireInterval=None
		FireEffectParams(0)=ShotgunEffectParams'TacticalSecondaryEffectParams_Slug'
	End Object
	
	//Decoy
	Begin Object Class=leMatParams_SecondaryEffect Name=TacticalSecondaryEffectParams_Decoy
		TraceRange=(Min=3150.000000,Max=3150.000000)
        DecayRange=(Min=1050,Max=3150) // 20-60m
		RangeAtten=0.5
		TracerClass=None //
		ImpactManager=Class'BallisticProV55.IM_Decoy' //
		Damage=35
        HeadMult=3.25
        LimbMult=0.75
		Recoil=256.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.OA-SMG.OA-SMG_FireDart',Volume=0.700000,Radius=48.000000,batten=false)
	End Object

	Begin Object Class=leMatParams_SecondaryFire Name=TacticalSecondaryFireParams_Decoy
		FireInterval=None
		FireEffectParams(0)=ShotgunEffectParams'TacticalSecondaryEffectParams_Decoy'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.15
		ADSViewBindFactor=0.5
		EscapeMultiplier=1.5
		XCurve=(Points=((InVal=0.0,OutVal=0.0),(InVal=0.2,OutVal=0.03),(InVal=0.36,OutVal=0.07),(InVal=0.62,OutVal=0.09),(InVal=0.6,OutVal=0.11),(InVal=1,OutVal=0.15)))
		XRandFactor=0.150000
		YRandFactor=0.150000
		ClimbTime=0.08
		DeclineTime=0.5
		DeclineDelay=0.25
		CrouchMultiplier=1
		HipMultiplier=1
		MaxMoveMultiplier=1.5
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

    Begin Object Class=leMatParams_Layout Name=TacticalParams
		LayoutName="20ga Shot"
		Weight=30
		
        DisplaceDurationMult=0.5
        SightingTime=0.20
        SightMoveSpeedFactor=0.6
        InventorySize=2
		bDualBlocked=True
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
        FireParams(0)=FireParams'TacticalPrimaryFireParams'
        AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 

    Begin Object Class=leMatParams_Layout Name=TacticalParams_Slug
		LayoutName="20ga Slug"
		AltFireHint="Shotgun slug"
		LayoutTags="slug"
		Weight=10
		
		
        DisplaceDurationMult=0.5
        SightingTime=0.20
        SightMoveSpeedFactor=0.6
        InventorySize=2
		bDualBlocked=True
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
        FireParams(0)=FireParams'TacticalPrimaryFireParams'
        AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Slug'
    End Object 

    Begin Object Class=leMatParams_Layout Name=TacticalParams_Decoy
		LayoutName="Noisemaker"
		AltFireHint="Decoy shell"
		LayoutTags="decoy"
		Weight=5
		
		
        DisplaceDurationMult=0.5
        SightingTime=0.20
        SightMoveSpeedFactor=0.6
        InventorySize=2
		bDualBlocked=True
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
        FireParams(0)=FireParams'TacticalPrimaryFireParams'
        AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Decoy'
    End Object 
	
    Layouts(0)=WeaponParams'TacticalParams'
    Layouts(1)=WeaponParams'TacticalParams_Slug'
    Layouts(2)=WeaponParams'TacticalParams_Decoy'
	
	//Camos =====================================
}