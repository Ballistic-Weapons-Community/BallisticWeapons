class MD24WeaponParamsTactical extends MD24WeaponParams;

static simulated function SetAttachmentParams(BallisticAttachment BWA)
{
	BWA.ModeInfos[0].TracerChance = 0;
}

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//9mm
	Begin Object Class=MD24Params_PrimaryEffect Name=TacticalPrimaryEffectParams
		TraceRange=(Min=4000.000000,Max=4000.000000)
        DecayRange=(Min=788,Max=2363) // 15-45m
		Inaccuracy=(X=128,Y=128)
		Damage=23 // 9mm
        HeadMult=3.5
        LimbMult=0.75
		Recoil=256.000000
		Chaos=0.200000
		WarnTargetPct=0.300000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.MD24.MD24_Fire',Volume=4.000000)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=0.1000 //.13
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1.450000	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams'
	End Object
	
	//9mm Supp
	Begin Object Class=MD24Params_PrimaryEffect Name=TacticalPrimaryEffectParams_Supp
		TraceRange=(Min=4000.000000,Max=4000.000000)
        DecayRange=(Min=788,Max=2363) // 15-45m
		Inaccuracy=(X=128,Y=128)
		Damage=23 // 9mm
        HeadMult=3.5
        LimbMult=0.75
		MuzzleFlashClass=Class'BallisticProV55.XK2SilencedFlash'
		FlashScaleFactor=0.650000
		FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.MD24.MD24_FireSil',Volume=0.800000,Radius=48.000000,batten=false)
		Recoil=230.000000 //
		Chaos=0.350000 //
		WarnTargetPct=0.300000
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_Supp
		FireInterval=0.1000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1.450000	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams_Supp'
	End Object
	
	//9mm Tac Knife
	Begin Object Class=MD24Params_PrimaryEffect Name=TacticalPrimaryEffectParams_TacKnife
		TraceRange=(Min=4000.000000,Max=4000.000000)
        DecayRange=(Min=788,Max=2363) // 15-45m
		Inaccuracy=(X=256,Y=256) //x2
		Damage=23 // 9mm
        HeadMult=3.5
        LimbMult=0.75
		Recoil=512.000000 //x2
		Chaos=1.200000 //x5
		WarnTargetPct=0.300000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.MD24.MD24_Fire',Volume=4.000000)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_TacKnife
		FireInterval=0.1000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1.450000	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams_TacKnife'
	End Object
	
	//10mm
	Begin Object Class=MD24Params_PrimaryEffect Name=TacticalPrimaryEffectParams_10mm
		TraceRange=(Min=4000.000000,Max=4000.000000)
        DecayRange=(Min=1050,Max=3150) // 20-60m
		Inaccuracy=(X=128,Y=128)
		Damage=40 // 10mm
        HeadMult=3.5
        LimbMult=0.75
		Recoil=762.000000
		Chaos=0.200000
		WarnTargetPct=0.300000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.MD24.MD24_FireHeavy',Volume=4.000000)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_10mm
		FireInterval=0.14000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1.000000	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams_10mm'
	End Object

    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	//Scope
	Begin Object Class=FireEffectParams Name=TacticalSecondaryEffectParams
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=TacticalSecondaryFireParams
		TargetState="Scope"
		FireInterval=0.200000
		AmmoPerFire=0
		FireEffectParams(0)=FireEffectParams'TacticalSecondaryEffectParams'
	End Object	
	
	//Stab
	Begin Object Class=MD24Params_SecondaryEffect_melee Name=TacticalSecondaryEffectParams_TacKnife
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
		EscapeMultiplier=1.1
		XRandFactor=0.1
		YRandFactor=0.1
		ClimbTime=0.06
		DeclineDelay=0.250000
		DeclineTime=0.35
		CrouchMultiplier=1
		HipMultiplier=1
		MaxMoveMultiplier=1.25
	End Object

	Begin Object Class=RecoilParams Name=TacticalRecoilParams_TacKnife
		ViewBindFactor=0.15
		ADSViewBindFactor=0.5
		EscapeMultiplier=1.1
		XRandFactor=0.2 //x2
		YRandFactor=0.2 //x2
		ClimbTime=0.06
		DeclineDelay=0.250000
		DeclineTime=0.35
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
        ChaosSpeedThreshold=300
	End Object

	Begin Object Class=AimParams Name=TacticalAimParams_TacKnife
		ADSViewBindFactor=0
		ADSMultiplier=0.7 //x2
		AimAdjustTime=0.5
        AimSpread=(Min=256,Max=512) //x2
		SprintOffset=(Pitch=-2048,Yaw=-1024)
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=MD24Params_Layout Name=TacticalParams
		//Layout core
		LayoutName="9mm RDS"
		Weight=10
		//Attachments
		WeaponBoneScales(0)=(BoneName="IronSights",Slot=50,Scale=0f)
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_RMR',BoneName="Slide",AugmentOffset=(x=5,y=0,z=4),Scale=0.05,AugmentRot=(Pitch=0,Roll=0,Yaw=-32768))
		//ADS
		SightOffset=(X=-7.00000,Y=-0.01,Z=1.82)
        SightMoveSpeedFactor=0.6
		SightingTime=0.15
		//Function
		bDualBlocked=True
        DisplaceDurationMult=0.33
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 

	Begin Object Class=MD24Params_Layout Name=TacticalParams_Supp
		//Layout core
		LayoutName="9mm Suppressed"
		Weight=10
		//Attachments
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_SuppressorSOCOM',BoneName="Muzzle",Scale=0.04,AugmentRot=(Pitch=0,Roll=0,Yaw=-32768))
		//ADS
		SightOffset=(X=-7.00000,Y=-0.01,Z=1.82)
        SightMoveSpeedFactor=0.6
		SightingTime=0.15
		//Function
		bDualBlocked=True
        DisplaceDurationMult=0.33
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_Supp'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 

	Begin Object Class=MD24Params_Layout Name=TacticalParams_TacKnife
		//Layout core
		LayoutName="9mm Tac Knife"
		AltFireHint="Stab"
		LayoutTags="tacknife"
		Weight=10
		//Attachments
		LayoutMesh=SkeletalMesh'BW_Core_WeaponAnim.MD24Melee_FPm'
		//ADS
		SightOffset=(X=-7.00000,Y=-0.01,Z=2.5)
        SightMoveSpeedFactor=0.6
		SightingTime=0.15
		//Function
		bDualBlocked=True
        DisplaceDurationMult=0.33
        RecoilParams(0)=RecoilParams'TacticalRecoilParams_TacKnife'
        AimParams(0)=AimParams'TacticalAimParams_TacKnife'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_TacKnife'
    End Object 

	Begin Object Class=MD24Params_Layout Name=TacticalParams_10mm
		//Layout core
		LayoutName="10mm Super"
		Weight=30
		//Attachments
		//ADS
		SightOffset=(X=-7.00000,Y=0,Z=1.7)
		SightingTime=0.15
        SightMoveSpeedFactor=0.6
		//Function
		bDualBlocked=True
        DisplaceDurationMult=0.33
		MagAmmo=12
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_10mm'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'TacticalParams'
    Layouts(1)=WeaponParams'TacticalParams_Supp'
    Layouts(2)=WeaponParams'TacticalParams_TacKnife'
    Layouts(3)=WeaponParams'TacticalParams_10mm'
	
	//Camos ==========================================
}