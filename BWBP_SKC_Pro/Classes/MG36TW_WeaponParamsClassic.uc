class MG36TW_WeaponParamsClassic extends MG36TW_WeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=MG36TW_Params_PrimaryEffect Name=ClassicPrimaryEffectParams
		TraceRange=(Min=12000.000000,Max=15000.000000)
		WaterTraceRange=12000.0
		Damage=24
		HeadMult=3.0
		LimbMult=0.625
		PenetrationEnergy=32.000000
		PenetrateForce=150
		MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter_C'
		FlashScaleFactor=0.500000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.JSOC.JSOC-Fire',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=80.000000
		Chaos=-1.0
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.085000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object
	
	//AR
	Begin Object Class=MG36TW_Params_PrimaryEffect Name=ClassicPrimaryEffectParams_AR
		TraceRange=(Min=12000.000000,Max=15000.000000)
		WaterTraceRange=12000.0
		Damage=24
		HeadMult=3.0
		LimbMult=0.625
		PenetrationEnergy=32.000000
		PenetrateForce=150
		MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter_C'
		FlashScaleFactor=0.500000
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.JSOC.JSOC-FireAR',Volume=1.750000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=90.000000
		Chaos=-1.0
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams_AR
		FireInterval=0.085000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams_AR'
	End Object
	
	//Gauss
	Begin Object Class=MG36TW_Params_PrimaryEffect Name=ClassicPrimaryEffectParams_Gauss
		TraceRange=(Min=12000.000000,Max=15000.000000)
		WaterTraceRange=12000.0
		Damage=60 //x3
		HeadMult=3.0
		LimbMult=0.625
		PenetrationEnergy=200.000000
		PenetrateForce=600
		PDamageFactor=0.750000
		WallPDamageFactor=0.750000
		MuzzleFlashClass=Class'BWBP_SKC_Pro.M2020FlashEmitter'
		FlashScaleFactor=0.500000
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.JSOC.JSOC-FireGauss',Volume=1.750000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=240.000000
		Chaos=-1.0
		Inaccuracy=(X=1,Y=1)
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams_Gauss
		FireInterval=0.285000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams_Gauss'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000,OutVal=0.300000),(InVal=0.800000,OutVal=-0.400000),(InVal=1.000000,OutVal=-0.200000)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000,OutVal=0.150000),(InVal=0.600000,OutVal=0.300000),(InVal=0.800000,OutVal=0.500000),(InVal=1.000000,OutVal=0.300000)))
		YawFactor=0.100000
		PitchFactor=0.05
		XRandFactor=0.150000
		YRandFactor=0.150000
		MaxRecoil=1200
		DeclineTime=0.9
		DeclineDelay=0.3
		ViewBindFactor=1.000000
		ADSViewBindFactor=1.000000
		HipMultiplier=1.000000
		CrouchMultiplier=0.500000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams //Heavy Rifle
		AimSpread=(Min=32,Max=2560)
		CrouchMultiplier=0.500000
		ADSMultiplier=0.700000
		ViewBindFactor=1.000000
		SprintChaos=0.450000
		SprintOffset=(Pitch=-3000,Yaw=-5000)
		JumpChaos=0.450000
		JumpOffset=(Pitch=-4000,Yaw=-3000)
		FallingChaos=0.450000
		ChaosDeclineTime=1.500000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=MG36TW_Params_Layout Name=ClassicParams
		//Layout
		Weight=30
		LayoutName="LMG"
		LayoutTags="lmg"
		//Visual
		WeaponBoneScales(0)=(BoneName="MagSmall",Slot=30,Scale=0f)
		WeaponBoneScales(1)=(BoneName="mag",Slot=31,Scale=1f)
		//Stats
		InventorySize=9
		MagAmmo=100
		//SightOffset=(X=-15.000000,Y=-0.350000,Z=12.300000)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
	End Object
	
	Begin Object Class=MG36TW_Params_Layout Name=ClassicParams_AR
		//Layout
		LayoutName="Assault Rifle"
		SpecialHint="Suppressor on/off"
		LayoutTags="ar"
		//Visual
		WeaponBoneScales(3)=(BoneName="Scope",Slot=33,Scale=0f)
		//Stats
		InventorySize=9
		MagAmmo=30
		//SightOffset=(X=-15.000000,Y=-0.350000,Z=12.300000)
		ZoomType=ZT_Irons
		ScopeViewTex=None
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams_AR'
	End Object
	
	Begin Object Class=MG36TW_Params_Layout Name=ClassicParams_Gauss
		//Layout
		LayoutName="Gauss Rifle"
		LayoutTags="gauss"
		//Visual
		WeaponBoneScales(2)=(BoneName="Reciever",Slot=32,Scale=1f)
		//Stats
		InventorySize=9
		MagAmmo=20
		//SightOffset=(X=-15.000000,Y=-0.350000,Z=12.300000)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams_Gauss'
	End Object
	
	Layouts(0)=WeaponParams'ClassicParams'
	Layouts(1)=WeaponParams'ClassicParams_AR'
	Layouts(2)=WeaponParams'ClassicParams_Gauss'

	//Camos ===================================
}