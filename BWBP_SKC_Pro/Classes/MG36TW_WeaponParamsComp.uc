class MG36TW_WeaponParamsComp extends MG36TW_WeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=InstantEffectParams Name=ProPrimaryEffectParams
		TraceRange=(Min=12000.000000,Max=15000.000000)
		WaterTraceRange=12000.0
		DecayRange=(Min=0.0,Max=0.0)
		Damage=28
		HeadMult=3.0
		LimbMult=0.625
		DamageType=Class'BWBP_SKC_Pro.DT_MG36Assault'
		DamageTypeHead=Class'BWBP_SKC_Pro.DT_MG36AssaultHead'
		DamageTypeArm=Class'BWBP_SKC_Pro.DT_MG36Assault'
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter'
		FlashScaleFactor=0.650000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.JSOC.JSOC-Fire',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=80.000000
		Chaos=-1.0
		Inaccuracy=(X=3,Y=3)
		WarnTargetPct=0.200000
	End Object

	Begin Object Class=FireParams Name=ProPrimaryFireParams
		FireInterval=0.085000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'ProPrimaryEffectParams'
	End Object
	
	Begin Object Class=InstantEffectParams Name=ProPrimaryEffectParams_AR
		TraceRange=(Min=12000.000000,Max=15000.000000)
		WaterTraceRange=12000.0
		DecayRange=(Min=0.0,Max=0.0)
		Damage=28
		HeadMult=3.0
		LimbMult=0.625
		DamageType=Class'BWBP_SKC_Pro.DT_MG36Assault'
		DamageTypeHead=Class'BWBP_SKC_Pro.DT_MG36AssaultHead'
		DamageTypeArm=Class'BWBP_SKC_Pro.DT_MG36Assault'
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter'
		FlashScaleFactor=0.650000
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.JSOC.JSOC-FireAR',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=80.000000
		Chaos=-1.0
		Inaccuracy=(X=3,Y=3)
		WarnTargetPct=0.200000
	End Object

	Begin Object Class=FireParams Name=ProPrimaryFireParams_AR
		FireInterval=0.085000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'ProPrimaryEffectParams_AR'
	End Object
	
	//Gauss
	Begin Object Class=InstantEffectParams Name=ProPrimaryEffectParams_Gauss
		TraceRange=(Min=12000.000000,Max=15000.000000)
		WaterTraceRange=12000.0
		DecayRange=(Min=0.0,Max=0.0)
		Damage=68
		HeadMult=3.0
		LimbMult=0.625
		PenetrationEnergy=150
		PenetrateForce=600
		DamageType=Class'BWBP_SKC_Pro.DT_MG36Assault'
		DamageTypeHead=Class'BWBP_SKC_Pro.DT_MG36AssaultHead'
		DamageTypeArm=Class'BWBP_SKC_Pro.DT_MG36Assault'
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter'
		FlashScaleFactor=0.600000
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.JSOC.JSOC-FireGauss',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=240.000000
		Chaos=-1.0
		Inaccuracy=(X=3,Y=3)
		WarnTargetPct=0.200000
	End Object

	Begin Object Class=FireParams Name=ProPrimaryFireParams_Gauss
		FireInterval=0.285000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'ProPrimaryEffectParams_Gauss'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ProRecoilParams
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000,OutVal=0.300000),(InVal=0.800000,OutVal=-0.400000),(InVal=1.000000,OutVal=-0.200000)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000,OutVal=0.350000),(InVal=0.600000,OutVal=0.800000),(InVal=0.800000,OutVal=0.900000),(InVal=1.000000,OutVal=1.000000)))
		YawFactor=0.300000
		XRandFactor=0.150000
		YRandFactor=0.150000
		MaxRecoil=3200
		DeclineTime=0.9
		DeclineDelay=0.3
		ViewBindFactor=1.000000
		HipMultiplier=1.000000
		CrouchMultiplier=0.500000
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ProAimParams //Heavy Rifle
		// Deployed: fully stable like the other turrets in this style (was a copy of the handheld aim, which swayed)
		AimSpread=(Min=0,Max=0)
		AimAdjustTime=0.800000
		ADSMultiplier=0.350000
		ViewBindFactor=1.000000
		AimDamageThreshold=2000.000000
		ChaosDeclineTime=0.320000
		ChaosSpeedThreshold=300
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=ProParams_LMG
		//Layout
		Weight=30
		LayoutName="LMG"
		LayoutTags="lmg"
		//Visual
		WeaponBoneScales(0)=(BoneName="MagSmall",Slot=30,Scale=0f)
		WeaponBoneScales(1)=(BoneName="mag",Slot=31,Scale=1f)
		WeaponBoneScales(2)=(BoneName="Reciever",Slot=32,Scale=0f)
		//Stats
		PlayerSpeedFactor=0.900000
		InventorySize=9
		SightMoveSpeedFactor=0.500000
		MagAmmo=100
		//SightOffset=(X=-15.000000,Y=-0.350000,Z=12.300000)
		ZoomType=ZT_Logarithmic
		RecoilParams(0)=RecoilParams'ProRecoilParams'
		AimParams(0)=AimParams'ProAimParams'
		FireParams(0)=FireParams'ProPrimaryFireParams'
	End Object
	
	Begin Object Class=WeaponParams Name=ProParams_AR
		//Layout
		Weight=10
		LayoutName="Assault Rifle"
		SpecialHint="Suppressor on/off"
		LayoutTags="ar"
		//Visual
		WeaponBoneScales(0)=(BoneName="MagSmall",Slot=30,Scale=1f)
		WeaponBoneScales(1)=(BoneName="mag",Slot=31,Scale=0f)
		WeaponBoneScales(2)=(BoneName="Reciever",Slot=32,Scale=0f)
		WeaponBoneScales(3)=(BoneName="Scope",Slot=33,Scale=0f)
		//Stats
		PlayerSpeedFactor=0.900000
		InventorySize=9
		SightMoveSpeedFactor=0.500000
		MagAmmo=30
		//SightOffset=(X=-15.000000,Y=-0.350000,Z=12.300000)
		ZoomType=ZT_Irons
		ScopeViewTex=None
		RecoilParams(0)=RecoilParams'ProRecoilParams'
		AimParams(0)=AimParams'ProAimParams'
		FireParams(0)=FireParams'ProPrimaryFireParams_AR'
	End Object
	End Object
	
	Begin Object Class=WeaponParams Name=ProParams_Gauss
		//Layout
		Weight=10
		LayoutName="Gauss Rifle"
		LayoutTags="gauss"
		//Visual
		WeaponBoneScales(0)=(BoneName="MagSmall",Slot=30,Scale=1f)
		WeaponBoneScales(1)=(BoneName="mag",Slot=31,Scale=0f)
		WeaponBoneScales(2)=(BoneName="Reciever",Slot=32,Scale=1f)
		//Stats
		PlayerSpeedFactor=0.900000
		InventorySize=9
		SightMoveSpeedFactor=0.500000
		MagAmmo=20
		//SightOffset=(X=-15.000000,Y=-0.350000,Z=12.300000)
		ZoomType=ZT_Logarithmic
		RecoilParams(0)=RecoilParams'ProRecoilParams'
		AimParams(0)=AimParams'ProAimParams'
		FireParams(0)=FireParams'ProPrimaryFireParams_Gauss'
	End Object
	
	Layouts(0)=WeaponParams'ProParams_LMG'
	Layouts(1)=WeaponParams'ProParams_AR'
	Layouts(2)=WeaponParams'ProParams_Gauss'

	//Camos ===================================
}