class MG36WeaponParamsClassic extends MG36WeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//LMG
	Begin Object Class=MG36Params_PrimaryEffect Name=ClassicPrimaryEffectParams_LMG
		TraceRange=(Min=12000.000000,Max=15000.000000)
		WaterTraceRange=12000.0
		DecayRange=(Min=0.0,Max=0.0)
		Damage=24
		HeadMult=3.0
		LimbMult=0.625
		PenetrationEnergy=32.000000
		PenetrateForce=150
		bPenetrate=True
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter_C'
		FlashScaleFactor=0.500000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.JSOC.JSOC-Fire',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=128.000000
		Chaos=-1.0
		Inaccuracy=(X=3,Y=3)
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams_LMG
		FireInterval=0.085000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams_LMG'
	End Object
	
	//AR
	Begin Object Class=MG36Params_PrimaryEffect Name=ClassicPrimaryEffectParams_AR
		TraceRange=(Min=12000.000000,Max=15000.000000)
		WaterTraceRange=12000.0
		DecayRange=(Min=0.0,Max=0.0)
		Damage=24
		HeadMult=3.0
		LimbMult=0.625
		PenetrationEnergy=32.000000
		PenetrateForce=150
		bPenetrate=True
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter_C'
		FlashScaleFactor=0.500000
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.JSOC.JSOC-FireAR',Volume=1.750000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=182.000000
		Chaos=-1.0
		Inaccuracy=(X=3,Y=3)
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams_AR
		FireInterval=0.087000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams_AR'
	End Object
	
	//Gauss
	Begin Object Class=MG36Params_PrimaryEffect Name=ClassicPrimaryEffectParams_Gauss
		TraceRange=(Min=12000.000000,Max=15000.000000)
		WaterTraceRange=12000.0
		DecayRange=(Min=0.0,Max=0.0)
		Damage=60 //x3
		HeadMult=3.0
		LimbMult=0.625
		PenetrationEnergy=200.000000
		PenetrateForce=600
		bPenetrate=True
		PDamageFactor=0.750000
		WallPDamageFactor=0.750000
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BWBP_SKC_Pro.M2020FlashEmitter'
		FlashScaleFactor=0.500000
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.JSOC.JSOC-FireGauss',Volume=1.750000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=600.000000 //x5
		PushbackForce=150 //
		Chaos=-1.0
		Inaccuracy=(X=1,Y=1) //
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams_Gauss
		FireInterval=0.250000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams_Gauss'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ClassicRecoilParams_LMG
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000,OutVal=0.300000),(InVal=0.800000,OutVal=-0.400000),(InVal=1.000000,OutVal=-0.200000)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000,OutVal=0.350000),(InVal=0.600000,OutVal=0.800000),(InVal=0.800000,OutVal=0.900000),(InVal=1.000000,OutVal=1.000000)))
		YawFactor=0.300000
		XRandFactor=0.200000
		YRandFactor=0.200000
		MaxRecoil=3200
		DeclineTime=2.2
		DeclineDelay=0.3
		ViewBindFactor=0.100000
		ADSViewBindFactor=1.000000
		HipMultiplier=1.000000
		CrouchMultiplier=0.500000
		bViewDecline=True
	End Object

	Begin Object Class=RecoilParams Name=ClassicRecoilParams_AR
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000,OutVal=0.300000),(InVal=0.800000,OutVal=-0.400000),(InVal=1.000000,OutVal=-0.200000)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000,OutVal=0.350000),(InVal=0.600000,OutVal=0.800000),(InVal=0.800000,OutVal=0.900000),(InVal=1.000000,OutVal=1.000000)))
		YawFactor=0.300000
		XRandFactor=0.300000
		YRandFactor=0.300000 //
		MaxRecoil=2400 //
		DeclineTime=2.1 //
		DeclineDelay=0.3
		ViewBindFactor=0.300000 //
		ADSViewBindFactor=1.000000
		HipMultiplier=1.000000
		CrouchMultiplier=0.500000
		bViewDecline=True
	End Object

	Begin Object Class=RecoilParams Name=ClassicRecoilParams_Gauss
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000,OutVal=0.300000),(InVal=0.800000,OutVal=-0.400000),(InVal=1.000000,OutVal=-0.200000)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000,OutVal=0.350000),(InVal=0.600000,OutVal=0.800000),(InVal=0.800000,OutVal=0.900000),(InVal=1.000000,OutVal=1.000000)))
		YawFactor=0.300000
		XRandFactor=0.200000
		YRandFactor=0.200000
		MaxRecoil=3200
		DeclineTime=2.5
		DeclineDelay=0.3
		ViewBindFactor=0.500000
		ADSViewBindFactor=1.000000
		HipMultiplier=1.000000
		CrouchMultiplier=0.500000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams_LMG //Heavy Rifle
		AimSpread=(Min=32,Max=2560)
		CrouchMultiplier=0.500000
		ADSMultiplier=0.700000
		ViewBindFactor=0.300000
		SprintChaos=0.450000
		SprintOffset=(Pitch=-3000,Yaw=-5000)
		JumpChaos=0.450000
		JumpOffset=(Pitch=-4000,Yaw=-3000)
		FallingChaos=0.450000
		ChaosDeclineTime=1.500000
	End Object

	Begin Object Class=AimParams Name=ClassicAimParams_AR //Rifle
		AimSpread=(Min=16,Max=2560) //
		CrouchMultiplier=0.500000
		ADSMultiplier=0.700000
		ViewBindFactor=0.300000
		SprintChaos=0.400000 //
		SprintOffset=(Pitch=-3000,Yaw=-5000)
		JumpChaos=0.400000 //
		JumpOffset=(Pitch=-4000,Yaw=-3000)
		FallingChaos=0.400000 //
		ChaosDeclineTime=1.500000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=MG36Params_Layout Name=ClassicParams_LMG
		//Layout
		Weight=30
		LayoutName="LMG"
		LayoutTags="lmg"
		//Visual
		WeaponBoneScales(0)=(BoneName="MagSmall",Slot=30,Scale=0f)
		WeaponBoneScales(1)=(BoneName="MagDrum",Slot=31,Scale=1f)
		//Stats
		PlayerSpeedFactor=0.900000
		InventorySize=9
		SightingTime=0.450000
		SightMoveSpeedFactor=0.500000
		bNeedCock=True
		MagAmmo=100
		//SightOffset=(X=-15.000000,Y=-0.350000,Z=12.300000)
		ViewOffset=(X=8,Y=8,Z=-4)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams_LMG'
		AimParams(0)=AimParams'ClassicAimParams_LMG'
		FireParams(0)=FireParams'ClassicPrimaryFireParams_LMG'
	End Object
	
	Begin Object Class=MG36Params_Layout Name=ClassicParams_AR
		//Layout
		LayoutName="Assault Rifle"
		SpecialHint="Suppressor on/off"
		LayoutTags="ar"
		//Visual
		WeaponBoneScales(3)=(BoneName="Scope",Slot=33,Scale=0f)
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_Reflex',BoneName="tip",Scale=0.05,AugmentOffset=(x=-49.5,y=-2.8,z=0.100),AugmentRot=(Pitch=32768,Roll=-16384,Yaw=0))
		//Stats
		PlayerSpeedFactor=0.950000
		InventorySize=9
		SightingTime=0.400000
		SightMoveSpeedFactor=0.500000
		bNeedCock=True
		MagAmmo=30
		SightOffset=(X=-3.000000,Y=0.3250,Z=1.430000)
		ViewOffset=(X=8,Y=8,Z=-4)
		ZoomType=ZT_Irons
		RecoilParams(0)=RecoilParams'ClassicRecoilParams_AR'
		AimParams(0)=AimParams'ClassicAimParams_AR'
		FireParams(0)=FireParams'ClassicPrimaryFireParams_AR'
	End Object
	
	Begin Object Class=MG36Params_Layout Name=ClassicParams_Gauss
		//Layout
		LayoutName="Gauss Rifle"
		LayoutTags="gauss"
		//Visual
		WeaponBoneScales(2)=(BoneName="Reciever",Slot=32,Scale=1f)
		//Stats
		PlayerSpeedFactor=0.950000
		InventorySize=9
		SightingTime=0.450000
		SightMoveSpeedFactor=0.500000
		bNeedCock=True
		MagAmmo=20
		//SightOffset=(X=-15.000000,Y=-0.350000,Z=12.300000)
		ViewOffset=(X=8,Y=8,Z=-4)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams_Gauss'
		AimParams(0)=AimParams'ClassicAimParams_LMG'
		FireParams(0)=FireParams'ClassicPrimaryFireParams_Gauss'
	End Object
	
	Layouts(0)=WeaponParams'ClassicParams_LMG'
	Layouts(1)=WeaponParams'ClassicParams_AR'
	Layouts(2)=WeaponParams'ClassicParams_Gauss'

	//Camos ===================================
}