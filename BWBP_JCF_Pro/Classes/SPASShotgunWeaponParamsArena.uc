class SPASShotgunWeaponParamsArena extends SPASShotgunWeaponParams;

defaultproperties
{

	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	//12ga shot
	Begin Object Class=SPASShotgunParams_PrimaryEffect Name=ArenaPrimaryEffectParams
		TraceRange=(Min=7500.000000,Max=7500.000000)
		RangeAtten=0.30000
		TraceCount=8
		TracerClass=Class'BallisticProV55.TraceEmitter_Shotgun'
		ImpactManager=Class'BallisticProV55.IM_Shell'
		Damage=9
		HeadMult=2.5f
		LimbMult=0.75f
		PenetrateForce=100
		bPenetrate=True
		FireSound=(Sound=SoundGroup'BWBP_JCF_Sounds.SPAS.SPAS-FireOld',Volume=1.300000)
		Recoil=650.000000
		Chaos=0.3
		Inaccuracy=(X=190,Y=270)
		WarnTargetPct=0.500000	
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.450000
		FireEndAnim=
		AimedFireAnim="SightFire"	
	FireEffectParams(0)=ShotgunEffectParams'ArenaPrimaryEffectParams'
	End Object
	
	//12ga slug
	Begin Object Class=SPASShotgunParams_PrimaryEffect Name=ArenaPrimaryEffectParams_Slug
		TraceRange=(Min=6000.000000,Max=6000.000000)
        DecayRange=(Min=750,Max=3000)
		RangeAtten=0.15
		TraceCount=1
		TracerClass=Class'BallisticProV55.TraceEmitter_Default'
		ImpactManager=Class'BallisticProV55.IM_BigBulletHMG'
		Damage=100
		FlashScaleFactor=0.650000
		Recoil=2048.000000 //x1.5
		Chaos=0.30000
		BotRefireRate=0.7
		WarnTargetPct=0.5
		Inaccuracy=(X=32,Y=32)
		FireSound=(Sound=SoundGroup'BWBP_JCF_Sounds.SPAS.SPAS-HFire',Volume=1.800000)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams_Slug
		FireInterval=0.500000
		BurstFireRateFactor=1.00
		AimedFireAnim="SightFire"
		FireEndAnim=	
		FireEffectParams(0)=ShotgunEffectParams'ArenaPrimaryEffectParams_Slug'
	End Object
		
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	Begin Object Class=SPASShotgunParams_SecondaryEffect_shotgun Name=ArenaSecondaryEffectParams
		TraceRange=(Min=4000.000000,Max=6000.000000)
		RangeAtten=0.300000
		TraceCount=14
		Damage=9
		HeadMult=2.5f
		LimbMult=0.75f
		FireSound=(Sound=Sound'BWBP_JCF_Sounds.SPAS.SPAS-FireDouble',Volume=1.800000)
		Inaccuracy=(X=190,Y=540)
		Recoil=900.000000
	End Object

	Begin Object Class=FireParams Name=ArenaSecondaryFireParams
		FireInterval=0.80000
		AmmoPerFire=2
		FireAnim="FireCock"
		FireEndAnim=
		AimedFireAnim="SightFireCock"	
	FireEffectParams(0)=ShotgunEffectParams'ArenaSecondaryEffectParams'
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
		CrouchMultiplier=0.800000
		ViewBindFactor=0.4
        XCurve=(Points=(,(InVal=0.200000,OutVal=0.10000),(InVal=0.350000,OutVal=0.13000),(InVal=0.550000,OutVal=0.230000),(InVal=0.800000,OutVal=0.35000),(InVal=1.000000,OutVal=0.45)))
		YCurve=(Points=(,(InVal=0.150000,OutVal=0.150000),(InVal=0.40000,OutVal=0.50000),(InVal=0.600000,OutVal=0.700000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.100000
        YRandFactor=0.100000
        DeclineTime=0.500000
        DeclineDelay=0.750000
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
	ViewBindFactor=0.15
        ADSMultiplier=0.350000
        SprintOffSet=(Pitch=-1000,Yaw=-2048)
        JumpChaos=1.000000
        ChaosDeclineTime=0.750000	
		ChaosSpeedThreshold=550.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=ArenaParams_Slug
		//Layout core
		LayoutName="12 Gauge Slug"
		LayoutTags="slug"
		Weight=30
		//ADS
		SightMoveSpeedFactor=0.9
		SightingTime=0.35
		//Stats
		ReloadAnimRate=1.500000
		MagAmmo=5
        InventorySize=4
		ViewOffset=(X=-1.000000,Y=4.000000,Z=-10.000000)
		SightOffset=(X=7.000000,Y=-0.050000,Z=10.200000)
		bNoaltfire=true
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_Slug'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams_Scope'
	End Object
	
	Begin Object Class=WeaponParams Name=ArenaParams
		//Layout core
		LayoutName="12 Gauge Shot"
		Weight=30
		//ADS
		SightMoveSpeedFactor=0.9
		SightingTime=0.35
		//Stats
		ReloadAnimRate=1.500000
		MagAmmo=5
        InventorySize=4
		ViewOffset=(X=-1.000000,Y=4.000000,Z=-10.000000)
		SightOffset=(X=7.000000,Y=-0.050000,Z=10.200000)
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
	End Object
	
	Layouts(0)=WeaponParams'ArenaParams_Slug'
	Layouts(1)=WeaponParams'ArenaParams'
	
	//Camos =====================================
}