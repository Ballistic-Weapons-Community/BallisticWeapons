class SX45WeaponParamsClassic extends SX45WeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE - STANDARD
    //=================================================================	
	
	Begin Object Class=SX45Params_PrimaryEffect Name=ClassicPrimaryEffectParams
		TraceRange=(Max=5500.000000)
		WaterTraceRange=3300.0
		DecayRange=(Min=0.0,Max=0.0)
		RangeAtten=0.900000
		Damage=32
		HeadMult=2.65
		LimbMult=0.375
		PenetrationEnergy=32.000000
		PenetrateForce=150
		MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter_C'
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.SX45.SX45-Fire',Volume=2.300000)
		Recoil=1240.000000
		Chaos=0.050000
		Inaccuracy=(X=11,Y=11)
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.300000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object

	//Supp
	Begin Object Class=SX45Params_PrimaryEffect Name=ClassicPrimaryEffectParams_Supp
		TraceRange=(Max=5500.000000)
		WaterTraceRange=3300.0
		DecayRange=(Min=0.0,Max=0.0)
		RangeAtten=0.900000
		Damage=32
		HeadMult=2.65
		LimbMult=0.375
		PenetrationEnergy=32.000000
		PenetrateForce=150
		MuzzleFlashClass=Class'BallisticProV55.XK2SilencedFlash' //
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SX45.SX45-FireSupp',Volume=2.300000,Radius=64.000000,batten=false) //
		Recoil=1024.000000 //
		Chaos=0.10000 //
		Inaccuracy=(X=11,Y=11)
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams_Supp
		FireInterval=0.300000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams_Supp'
	End Object
		
				
	//=================================================================
	// FIRE PARAMS WEAPON MODE 1 - CRYOGENIC
	//=================================================================	
	
	Begin Object Class=SX45Params_CryoPrimaryEffect Name=ClassicCryoPrimaryEffectParams
		RangeAtten=0.3
		Damage=70
		HeadMult=1.5f
		LimbMult=0.5f
		FlashScaleFactor=1.10
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SX45.SX45-FrostFire',Volume=1.200000)
		Recoil=512.000000
	End Object

	Begin Object Class=FireParams Name=ClassicCryoPrimaryFireParams
		FireInterval=0.400000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1	
	FireEffectParams(0)=InstantEffectParams'ClassicCryoPrimaryEffectParams'
	End Object
	
	//=================================================================
	// FIRE PARAMS WEAPON MODE 2 - RADIATION
	//=================================================================	
	
	Begin Object Class=SX45Params_RadPrimaryEffect Name=ClassicRadPrimaryEffectParams
		RangeAtten=0.3
		Damage=22
		HeadMult=1.5f
		LimbMult=0.5f
		FlashScaleFactor=5.0
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SX45.SX45-RadFire',Volume=1.200000)
		Recoil=512.000000
	End Object

	Begin Object Class=FireParams Name=ClassicRadPrimaryFireParams
		FireInterval=0.500000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1	
	FireEffectParams(0)=InstantEffectParams'ClassicRadPrimaryEffectParams'
	End Object

    //=================================================================
    // SECONDARY FIRE
    //=================================================================		
	
	//Amp
	Begin Object Class=FireEffectParams Name=ClassicSecondaryEffectParams
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=0.200000
		AmmoPerFire=0
		FireEffectParams(0)=FireEffectParams'ClassicSecondaryEffectParams'
	End Object		
	
	//Scope
	Begin Object Class=FireEffectParams Name=ClassicSecondaryEffectParams_Scope
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=ClassicSecondaryFireParams_Scope
		TargetState="Scope"
		FireInterval=0.200000
		AmmoPerFire=0
		FireEffectParams(0)=FireEffectParams'ClassicSecondaryEffectParams_Scope'
	End Object	
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		XCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		YawFactor=0.100000
		XRandFactor=0.350000
		YRandFactor=0.350000
		MaxRecoil=2048.000000
		DeclineTime=0.500000
		DeclineDelay=0.100000
		ViewBindFactor=0.200000
		ADSViewBindFactor=0.200000
		HipMultiplier=1.500000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=48,Max=2048)
		AimAdjustTime=0.550000
		CrouchMultiplier=0.700000
		ADSMultiplier=0.200000
		ViewBindFactor=0.050000
		ChaosDeclineTime=0.500000
		ChaosSpeedThreshold=1200.000000
		SprintChaos=0.400000
		JumpChaos=0.200000
		JumpOffSet=(Pitch=1000,Yaw=-500)
		FallingChaos=0.400000
		ChaosTurnThreshold=196608.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=SX45Params_Layout Name=ClassicParams_RDS
		//Layout core
		LayoutName="RDS"
		Weight=30
		//Attachments
		//Functions
		SightMoveSpeedFactor=0.500000
		SightingTime=0.250000
		bNeedCock=True
		ViewOffset=(X=4,Y=6.00,Z=-4.5)
		bDualMixing=true
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		FireParams(1)=FireParams'ClassicCryoPrimaryFireParams'
		FireParams(2)=FireParams'ClassicRadPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
		
	Begin Object Class=SX45Params_Layout Name=ClassicParams_Irons
		//Layout core
		LayoutName="Iron Sights"
		//Attachments
		WeaponMaterialSwaps(0)=(Material=Texture'BW_Core_WeaponTex.Misc.Invisible',Index=2,PIndex=1)
		WeaponMaterialSwaps(1)=(Material=Texture'BW_Core_WeaponTex.Misc.Invisible',Index=3,PIndex=2)
		//ADS
		SightMoveSpeedFactor=0.500000
		SightingTime=0.250000
		//Functions
		InventorySize=4
		bNeedCock=True
		ViewOffset=(X=4,Y=6.00,Z=-4.5)
		bDualMixing=true
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		FireParams(1)=FireParams'ClassicCryoPrimaryFireParams'
		FireParams(2)=FireParams'ClassicRadPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
		
	Begin Object Class=SX45Params_Layout Name=ClassicParams_Supp
		//Layout core
		LayoutName="Suppressed"
		LayoutTags="no_amp"
		//Attachments
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_SuppressorOsprey',BoneName="tip",Scale=0.08,AugmentOffset=(X=-2,Y=0.2),AugmentRot=(Pitch=0,Roll=16384,Yaw=32768))
		WeaponMaterialSwaps(0)=(Material=Texture'BW_Core_WeaponTex.Misc.Invisible',Index=2,PIndex=1)
		WeaponMaterialSwaps(1)=(Material=Texture'BW_Core_WeaponTex.Misc.Invisible',Index=3,PIndex=2)
		//ADS
		SightMoveSpeedFactor=0.500000
		SightingTime=0.250000
		//Functions
		InventorySize=4
		bNeedCock=True
		ViewOffset=(X=4,Y=6.00,Z=-4.5)
		bDualMixing=true
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams_Supp'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_Scope'
	End Object
	
	Layouts(0)=WeaponParams'ClassicParams_Irons'
	Layouts(1)=WeaponParams'ClassicParams_RDS'
	Layouts(2)=WeaponParams'ClassicParams_Supp'

	//Camos =====================================
}