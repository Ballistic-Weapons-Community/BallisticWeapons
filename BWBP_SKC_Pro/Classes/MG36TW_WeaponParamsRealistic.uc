class MG36TW_WeaponParamsRealistic extends MG36TW_WeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//LMG
	Begin Object Class=MG36TW_Params_PrimaryEffect Name=RealisticPrimaryEffectParams
		TraceRange=(Min=1600.000000,Max=8000.000000)
		WaterTraceRange=5000.0
		Damage=45.0
		HeadMult=2.25
		LimbMult=0.65
		PenetrationEnergy=18.000000
		PenetrateForce=55
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.JSOC.JSOC-Fire',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=64.000000
		Chaos=0.09
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams
		FireInterval=0.080000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams'
	End Object
	
	//AR
	Begin Object Class=MG36TW_Params_PrimaryEffect Name=RealisticPrimaryEffectParams_AR
		TraceRange=(Min=1600.000000,Max=8000.000000)
		WaterTraceRange=5000.0
		Damage=45.0
		HeadMult=2.25
		LimbMult=0.65
		PenetrationEnergy=18.000000
		PenetrateForce=55
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.JSOC.JSOC-FireAR',Volume=1.750000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=84.000000
		Chaos=0.09
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams_AR
		FireInterval=0.080000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams_AR'
	End Object
	
	//Gauss
	Begin Object Class=MG36TW_Params_PrimaryEffect Name=RealisticPrimaryEffectParams_Gauss
		TraceRange=(Min=1600.000000,Max=8000.000000)
		WaterTraceRange=5000.0
		Damage=145.0
		HeadMult=2.25
		LimbMult=0.65
		PenetrationEnergy=150.000000
		PenetrateForce=300
		PDamageFactor=0.8
		WallPDamageFactor=0.6
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.JSOC.JSOC-FireGauss',Volume=1.750000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=184.000000
		Chaos=0.09
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams_Gauss
		FireInterval=0.280000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams_Gauss'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		XCurve=(Points=(,(InVal=0.300000,OutVal=-0.100000),(InVal=0.600000,OutVal=0.200000),(InVal=1.000000,OutVal=-0.200000)))
		YCurve=(Points=(,(InVal=0.500000,OutVal=0.200000),(InVal=0.800000,OutVal=0.500000),(InVal=1.000000,OutVal=0.400000)))
		PitchFactor=0.250000
		YawFactor=0.300000
		XRandFactor=0.250000
		YRandFactor=0.250000
		MaxRecoil=3200.000000
		DeclineTime=0.550000
		DeclineDelay=0.145000
		ViewBindFactor=1.000000
		ADSViewBindFactor=1.000000
		HipMultiplier=1.000000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=32,Max=2872)
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=1.000000
		SprintChaos=0.450000
		SprintOffset=(Pitch=-3000,Yaw=-5000)
		JumpChaos=0.450000
		JumpOffset=(Pitch=-4000,Yaw=-3000)
		FallingChaos=0.450000
		ChaosDeclineTime=1.500000
		ChaosSpeedThreshold=400
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=MG36TW_Params_Layout Name=RealisticParams
		//Layout
		Weight=30
		LayoutName="LMG"
		LayoutTags="lmg"
		//Visual
		WeaponBoneScales(0)=(BoneName="MagSmall",Slot=30,Scale=0f)
		WeaponBoneScales(1)=(BoneName="mag",Slot=31,Scale=1f)
		InventorySize=15
		SightingTime=0.3
		MagAmmo=100
		bMagPlusOne=True
		//ViewOffset=(X=5.000000,Y=4.000000,Z=-12.000000)
		//SightOffset=(X=-15.000000,Y=-0.350000,Z=12.300000)
		WeaponName="Mk 88 5.56mm Squad Automatic Weapon"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
	End Object
	
	Begin Object Class=MG36TW_Params_Layout Name=RealisticParams_AR
		//Layout
		LayoutName="Assault Rifle"
		SpecialHint="Suppressor on/off"
		LayoutTags="ar"
		//Visual
		WeaponBoneScales(3)=(BoneName="Scope",Slot=33,Scale=0f)
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_Holo',BoneName="tip",Scale=0.06,AugmentOffset=(x=-48,y=-2,z=-0.125),AugmentRot=(Pitch=32768,Roll=-16384,Yaw=0))

		InventorySize=15
		SightingTime=0.3
		MagAmmo=30
		bMagPlusOne=True
		//ViewOffset=(X=5.000000,Y=4.000000,Z=-12.000000)
		//SightOffset=(X=-15.000000,Y=-0.350000,Z=12.300000)
		ZoomType=ZT_Irons
		ScopeViewTex=None
		WeaponName="Mk 88 5.56mm Assault Rifle"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams_AR'
	End Object
	
	Begin Object Class=MG36TW_Params_Layout Name=RealisticParams_Gauss
		//Layout
		LayoutName="Gauss Rifle"
		LayoutTags="gauss"
		//Visual
		WeaponBoneScales(2)=(BoneName="Reciever",Slot=32,Scale=1f)
		//Stats
		WeaponModes(0)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Full-Auto",ModeID="WM_FullAuto",Value=1.000000)
		WeaponModes(2)=(ModeName="Fart-Auto",ModeID="WM_FullAuto",Value=1.000000,bUnavailable=True)
		InitialWeaponMode=0
		InventorySize=15
		SightingTime=0.3
		MagAmmo=30
		bMagPlusOne=True
		//ViewOffset=(X=5.000000,Y=4.000000,Z=-12.000000)
		//SightOffset=(X=-15.000000,Y=-0.350000,Z=12.300000)
		WeaponName="Mk 88 5.56mm Gauss Rifle"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams_Gauss'
	End Object
	
	Layouts(0)=WeaponParams'RealisticParams'
	Layouts(1)=WeaponParams'RealisticParams_AR'
	Layouts(2)=WeaponParams'RealisticParams_Gauss'

	//Camos ===================================
}