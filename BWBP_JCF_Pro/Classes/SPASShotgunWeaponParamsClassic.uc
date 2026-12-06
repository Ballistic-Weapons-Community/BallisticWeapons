class SPASShotgunWeaponParamsClassic extends SPASShotgunWeaponParams;

defaultproperties
{

	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	//12 Gauge Slug
	Begin Object Class=SPASShotgunParams_PrimaryEffect Name=ClassicPrimaryEffectParams
		TraceRange=(Min=5500.000000,Max=7000.000000)
		WaterTraceRange=5000.0
		RangeAtten=0.150000
		TraceCount=1
		TracerClass=Class'BallisticProV55.TraceEmitter_Default'
		ImpactManager=Class'BallisticProV55.IM_BigBulletHMG'
		Damage=100.0
		HeadMult=1.35
		LimbMult=0.3
		PenetrationEnergy=16.000000
		PenetrateForce=100
		bPenetrate=True
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		FireSound=(Sound=SoundGroup'BWBP_JCF_Sounds.SPAS.SPAS-HFire',Volume=1.800000)
		Recoil=728.000000
		Chaos=-1.0
		Inaccuracy=(X=32,Y=32)
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.500000
		BurstFireRateFactor=1.00
		AimedFireAnim="SightFire"
		FireEndAnim=	
	FireEffectParams(0)=ShotgunEffectParams'ClassicPrimaryEffectParams'
	End Object
	
	//12 Gauge Shot
	Begin Object Class=SPASShotgunParams_PrimaryEffect Name=ClassicPrimaryEffectParams_Shot
		TraceRange=(Min=1500.000000,Max=4000.000000)
		WaterTraceRange=5000.0
		RangeAtten=0.200000
		TraceCount=12
		TracerClass=Class'BallisticProV55.TraceEmitter_Shotgun'
		ImpactManager=Class'BallisticProV55.IM_Shell'
		Damage=20.0
		HeadMult=1.35
		LimbMult=0.3
		PenetrationEnergy=16.000000
		PenetrateForce=100
		bPenetrate=True
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		FlashScaleFactor=2.000000
		FireSound=(Sound=SoundGroup'BWBP_JCF_Sounds.SPAS.SPAS-Fire',Volume=1.500000)
		Recoil=512.000000
		Chaos=-1.0
		Inaccuracy=(X=700,Y=700)
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams_Shot
		FireInterval=0.850000
		BurstFireRateFactor=1.00
		//FireAnim="FireCock"
		FireEndAnim=
		//AimedFireAnim="SightFireCock"	
	FireEffectParams(0)=ShotgunEffectParams'ClassicPrimaryEffectParams_Shot'
	End Object
		
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	//alt shot
	Begin Object Class=SPASShotgunParams_SecondaryEffect_shotgun Name=ClassicSecondaryEffectParams
		TraceRange=(Min=1500.000000,Max=4000.000000)
		WaterTraceRange=5000.0
		RangeAtten=0.200000
		TraceCount=12
		Damage=20.0
		HeadMult=1.35
		LimbMult=0.3
		PenetrationEnergy=16.000000
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		FlashScaleFactor=2.000000
		FireSound=(Sound=Sound'BWBP_JCF_Sounds.SPAS.SPAS-FireCock',Volume=1.200000)
		Recoil=512.000000
		Chaos=-1.0
		Inaccuracy=(X=32,Y=32)
		WarnTargetPct=0.100000	
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=0.850000
		BurstFireRateFactor=1.00
		//FireAnim="FireCock"
		FireEndAnim=
		//AimedFireAnim="SightFireCock"	
	FireEffectParams(0)=ShotgunEffectParams'ClassicSecondaryEffectParams'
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
		XCurve=(Points=(,(InVal=0.200000,OutVal=-0.100000),(InVal=0.300000,OutVal=-0.200000),(InVal=1.000000,OutVal=-0.300000)))
		YCurve=(Points=(,(InVal=0.300000,OutVal=0.500000),(InVal=1.000000,OutVal=1.000000)))
		YawFactor=0.100000
		XRandFactor=0.300000
		YRandFactor=0.300000
		MaxRecoil=3196.000000
		DeclineTime=1.400000
		ViewBindFactor=0.900000
		ADSViewBindFactor=0.900000
		HipMultiplier=1.000000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=16,Max=768)
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.150000
		SprintChaos=0.400000
		ChaosDeclineTime=2.000000
		ChaosSpeedThreshold=550.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=ClassicParams
		//Layout core
		LayoutName="12 Gauge Slug"
		LayoutTags="slug"
		Weight=30
		//ADS
		SightMoveSpeedFactor=0.5
		SightingTime=0.45
		//Stats
		InventorySize=5
		bNeedCock=True
		MagAmmo=5
		ReloadAnimRate=1.0
		CockAnimRate=1.0
		SightOffset=(X=5.000000,Y=-0.050000,Z=10.200000)
		bNoaltfire=true
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_Scope'
	End Object
	
	Begin Object Class=WeaponParams Name=ClassicParams_Shot
		//Layout core
		LayoutName="12 Gauge Shot"
		Weight=30
		//ADS
		SightMoveSpeedFactor=0.5
		SightingTime=0.45
		//Stats
		InventorySize=5
		bNeedCock=True
		MagAmmo=5
		ReloadAnimRate=1.0
		CockAnimRate=1.0
		SightOffset=(X=5.000000,Y=-0.050000,Z=10.200000)
		bNoaltfire=true
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams_Shot'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_Scope'
	End Object
	
	Layouts(0)=WeaponParams'ClassicParams'
	Layouts(1)=WeaponParams'ClassicParams_Shot'
	
	//Camos =====================================
}