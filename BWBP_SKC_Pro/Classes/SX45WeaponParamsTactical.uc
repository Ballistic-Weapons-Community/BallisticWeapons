class SX45WeaponParamsTactical extends SX45WeaponParams;

static simulated function SetAttachmentParams(BallisticAttachment BWA)
{
	// BWA.ModeInfos[0].TracerChance = 0; needs complex fix
}

defaultproperties
{

	//=================================================================
	// FIRE PARAMS WEAPON MODE 0 - STANDARD
	//=================================================================	
	
	Begin Object Class=SX45Params_StandardPrimaryEffect Name=TacticalStandardPrimaryEffectParams
		DecayRange=(Min=788,Max=2363) // 15-45m
		RangeAtten=0.5
		Damage=32 // .45
		HeadMult=3.5
		PenetrationEnergy=16
		Inaccuracy=(X=100,Y=100)
		MuzzleFlashClass=Class'BWBP_SKC_Pro.SX45FlashEmitter'
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SX45.SX45-HeavyFire',Volume=1.300000)
		Recoil=512.000000
	End Object

	Begin Object Class=FireParams Name=TacticalStandardPrimaryFireParams
		FireInterval=0.1500
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1	
	FireEffectParams(0)=InstantEffectParams'TacticalStandardPrimaryEffectParams'
	End Object
	
	//Supp
	Begin Object Class=SX45Params_StandardPrimaryEffect Name=TacticalStandardPrimaryEffectParams_Supp
		DecayRange=(Min=788,Max=2363) // 15-45m
		RangeAtten=0.5
		Damage=32 // .45
		HeadMult=3.5
		PenetrationEnergy=16
		Inaccuracy=(X=90,Y=90) //
		MuzzleFlashClass=Class'BallisticProV55.XK2SilencedFlash' //
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SX45.SX45-FireSupp',Volume=2.300000,Radius=64.000000,batten=false) //
		Recoil=400.000000 //
		Chaos=0.3 //
	End Object

	Begin Object Class=FireParams Name=TacticalStandardPrimaryFireParams_Supp
		FireInterval=0.15000 //.2
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1	
	FireEffectParams(0)=InstantEffectParams'TacticalStandardPrimaryEffectParams_Supp'
	End Object
		
	//=================================================================
	// FIRE PARAMS WEAPON MODE 1 - CRYOGENIC
	//=================================================================	
	
	Begin Object Class=SX45Params_CryoPrimaryEffect Name=TacticalCryoPrimaryEffectParams
		DecayRange=(Min=788,Max=2363) // 15-45m
		RangeAtten=0.5
		Damage=40
		HeadMult=3
		LimbMult=0.75
		Inaccuracy=(X=128,Y=128)
		FlashScaleFactor=0.06
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SX45.SX45-HeavyFrostFire',Volume=2.800000)
		Recoil=256.000000
	End Object

	Begin Object Class=FireParams Name=TacticalCryoPrimaryFireParams
		FireInterval=0.175 //.275
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1	
	FireEffectParams(0)=InstantEffectParams'TacticalCryoPrimaryEffectParams'
	End Object
	
	//=================================================================
	// FIRE PARAMS WEAPON MODE 2 - RADIATION
	//=================================================================	
	
	Begin Object Class=SX45Params_RadPrimaryEffect Name=TacticalRadPrimaryEffectParams
		DecayRange=(Min=788,Max=2363) // 15-45m
		RangeAtten=0.5
		Damage=34
		HeadMult=1
		LimbMult=1
		Inaccuracy=(X=128,Y=128)
		FlashScaleFactor=2.5
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SX45.SX45-HeavyRadFire',Volume=2.200000)
		Recoil=256.000000
	End Object

	Begin Object Class=FireParams Name=TacticalRadPrimaryFireParams
		FireInterval=0.175
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1	
	FireEffectParams(0)=InstantEffectParams'TacticalRadPrimaryEffectParams'
	End Object

    //=================================================================
    // SECONDARY FIRE
    //=================================================================		
	
	//Amp
	Begin Object Class=FireEffectParams Name=TacticalSecondaryEffectParams
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=TacticalSecondaryFireParams
		FireInterval=0.200000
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

	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.15
		ADSViewBindFactor=0.5
		EscapeMultiplier=1.1
		XRandFactor=0.1
		YRandFactor=0.1
		ClimbTime=0.05
		DeclineDelay=0.200000
		DeclineTime=0.500000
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
		ChaosDeclineTime=0.400000
        ChaosSpeedThreshold=300
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=SX45Params_Layout Name=TacticalParams_Irons
		//Layout core
		LayoutName="Iron Sights"
		//Attachments
		WeaponMaterialSwaps(0)=(Material=Texture'BW_Core_WeaponTex.Misc.Invisible',Index=2,PIndex=1)
		WeaponMaterialSwaps(1)=(Material=Texture'BW_Core_WeaponTex.Misc.Invisible',Index=3,PIndex=2)
		//Functions
		DisplaceDurationMult=0.33
		SightMoveSpeedFactor=0.6
		SightingTime=0.17
		bDualBlocked=True
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalStandardPrimaryFireParams'
		FireParams(1)=FireParams'TacticalCryoPrimaryFireParams'
		FireParams(2)=FireParams'TacticalRadPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
	End Object

	Begin Object Class=SX45Params_Layout Name=TacticalParams_RDS
		//Layout core
		LayoutName="RDS"
		Weight=30
		//Attachments
		//Functions
		DisplaceDurationMult=0.33
		SightMoveSpeedFactor=0.6
		SightingTime=0.17
		bDualBlocked=True
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalStandardPrimaryFireParams'
		FireParams(1)=FireParams'TacticalCryoPrimaryFireParams'
		FireParams(2)=FireParams'TacticalRadPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
	End Object

	Begin Object Class=SX45Params_Layout Name=TacticalParams_Supp
		//Layout core
		LayoutName="Suppressed"
		LayoutTags="no_amp"
		//Attachments
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_SuppressorOsprey',BoneName="tip",Scale=0.08,AugmentOffset=(X=-2,Y=0.2),AugmentRot=(Pitch=0,Roll=16384,Yaw=32768))
		//ADS
		SightMoveSpeedFactor=0.6
		SightingTime=0.17
		//Functions
		DisplaceDurationMult=0.33
		bDualBlocked=True
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalStandardPrimaryFireParams_Supp'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Scope'
	End Object
	
	Layouts(0)=WeaponParams'TacticalParams_Irons'
	Layouts(1)=WeaponParams'TacticalParams_Supp'
	//Layouts(1)=WeaponParams'TacticalParams_RDS' // downgrade
	
	//Camos =====================================
}