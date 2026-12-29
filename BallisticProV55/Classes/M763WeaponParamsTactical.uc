class M763WeaponParamsTactical extends M763WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//12ga Shot
	Begin Object Class=M763Params_PrimaryEffect Name=TacticalPrimaryEffectParams
		TraceRange=(Min=3072.000000,Max=3072.000000)
        DecayRange=(Min=1050,Max=3150) // 20-60m
		RangeAtten=0.15
		TraceCount=10
		TracerClass=Class'BallisticProV55.TraceEmitter_Shotgun'
		ImpactManager=Class'BallisticProV55.IM_Shell'
		Damage=17
        HeadMult=1.75
        LimbMult=0.85
		FlashScaleFactor=1.000000
		Recoil=2048.000000
		Chaos=0.30000
		BotRefireRate=0.7
		WarnTargetPct=0.5
		Inaccuracy=(X=200,Y=200)
		FireSound=(Sound=Sound'BW_Core_WeaponSound.M763.M763Fire1',Volume=1.300000)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=0.85
		FireAnim="FireCombined"
		FireEndAnim=
		AimedFireAnim="FireCombinedSight"
		bCockAfterFire=True
		FireAnimRate=0.9	
		FireEffectParams(0)=ShotgunEffectParams'TacticalPrimaryEffectParams'
	End Object
	
	//12ga Slug
	Begin Object Class=M763Params_PrimaryEffect Name=TacticalPrimaryEffectParams_Slug
		TraceRange=(Min=9000.000000,Max=9000.000000) //
        DecayRange=(Min=500,Max=2150) // 10-40m
		RangeAtten=0.2
		TraceCount=1
		TracerClass=Class'BallisticProV55.TraceEmitter_Default'
		ImpactManager=Class'BallisticProV55.IM_BigBulletHMG'
		Damage=150
        HeadMult=2.5
        LimbMult=0.75
		PushbackForce=250.000000
		FlashScaleFactor=1.000000
		Recoil=3192.000000 //x1.5
		Chaos=0.40000 //+.1
		BotRefireRate=0.7
		WarnTargetPct=0.5
		Inaccuracy=(X=32,Y=32)
		FireSound=(Sound=Sound'BW_Core_WeaponSound.M763.M763Fire2',Volume=1.600000)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_Slug
		FireInterval=0.85
		FireAnim="FireCombined"
		FireEndAnim=
		AimedFireAnim="FireCombinedSight"
		bCockAfterFire=True
		FireAnimRate=0.9	
		FireEffectParams(0)=ShotgunEffectParams'TacticalPrimaryEffectParams_Slug'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	

	Begin Object Class=M763Params_SecondaryEffect_instant Name=TacticalSecondaryEffectParams
	End Object

	Begin Object Class=M763Params_SecondaryFire Name=TacticalSecondaryFireParams
		FireEffectParams(0)=InstantEffectParams'TacticalSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.25
		ADSViewBindFactor=0.7
		EscapeMultiplier=1.4
		XCurve=(Points=(,(InVal=1.000000,OutVal=0.100000)))
		YCurve=(Points=(,(InVal=0.150000,OutVal=0.150000),(InVal=0.40000,OutVal=0.50000),(InVal=0.600000,OutVal=0.700000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.2
		YRandFactor=0.2
		MaxRecoil=8192
		DeclineTime=0.75
		DeclineDelay=0.55
		ClimbTime=0.075
		CrouchMultiplier=0.85
		HipMultiplier=1.5
		MaxMoveMultiplier=2.5
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		ADSViewBindFactor=0
		ADSMultiplier=0.35
		AimAdjustTime=0.6
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		AimSpread=(Min=128,Max=1024)
        ChaosSpeedThreshold=300
		ChaosDeclineTime=0.750000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=WeaponParams Name=TacticalParams
		//Layout
		LayoutName="Buckshot"
		Weight=30
		//ADS
        SightingTime=0.35
        SightMoveSpeedFactor=0.6
		//Stats
		MagAmmo=6
        InventorySize=6
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 

	Begin Object Class=WeaponParams Name=TacticalParams_Slug
		//Layout
		LayoutName="Slug"
		LayoutTags="slug"
		Weight=10
		//Attachments
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_Reflex',BoneName="M763",Scale=0.045,AugmentOffset=(x=0,y=0.6,z=-0.25),AugmentRot=(Pitch=32800,Roll=0,Yaw=-16400))
		//ADS
        SightingTime=0.35
        SightMoveSpeedFactor=0.6
		//Stats
		SightOffset=(X=0.000000,Y=-0.050000,Z=2.0000)
		MagAmmo=6
        InventorySize=6
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_Slug'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'TacticalParams'
    Layouts(1)=WeaponParams'TacticalParams_Slug'
	
	//Camos =====================================
}