class M2020WeaponParamsRealistic extends M2020WeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
		
	Begin Object Class=M2020Params_PrimaryEffect Name=RealisticPrimaryEffectParams
		Damage=100
		HeadMult=2.2
		LimbMult=0.7
		PenetrationEnergy=150.000000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.M2020.M2020-FireGaussAlt',Volume=1.750000)
		Recoil=2048.000000
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams
		FireInterval=0.650000
		BurstFireRateFactor=1.00
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams'
	End Object	
		
	//Suppressed
	Begin Object Class=M2020Params_PrimaryEffect Name=RealisticPrimaryEffectParams_Supp
		Damage=100
		HeadMult=2.2
		LimbMult=0.7
		PenetrationEnergy=150.000000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.M2020.M2020-FireGaussAlt',Volume=1.250000)
		Recoil=2000.000000
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams_Supp
		FireInterval=0.600000
		BurstFireRateFactor=1.00
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams_Supp'
	End Object	
	
	//Gauss Offline
	Begin Object Class=M2020Params_PrimaryEffectOffline Name=RealisticPrimaryEffectParamsOffline
		TraceRange=(Min=1800.000000,Max=9000.000000) //7.62x51mm
		WaterTraceRange=5000.0
		RangeAtten=0.1
		Damage=55.0
		LimbMult=0.7
		PenetrationEnergy=24.000000
		PenetrateForce=125
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter'
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.M2020.M2020-FireAlt',Volume=1.800000)
		Recoil=600.000000
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParamsOffline
		FireInterval=0.110000
		BurstFireRateFactor=1.00
		FireAnim="FireUnPowered"
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParamsOffline'
	End Object	
	
	//Gauss Offline Supp
	Begin Object Class=M2020Params_PrimaryEffectOffline Name=RealisticPrimaryEffectParamsOffline_Supp
		TraceRange=(Min=1800.000000,Max=9000.000000) //7.62x51mm
		WaterTraceRange=5000.0
		RangeAtten=0.1
		Damage=55.0
		LimbMult=0.7
		PenetrationEnergy=24.000000
		PenetrateForce=125
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BWBP_SKC_Pro.VSKSilencedFlash'
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.Mk781.Mk781-FireSupp',Volume=0.800000,Radius=192.000000,batten=false)
		Recoil=570.000000
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParamsOffline_Supp
		FireInterval=0.110000
		BurstFireRateFactor=1.00
		FireAnim="FireUnPowered"
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParamsOffline_Supp'
	End Object	
	
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		XCurve=(Points=(,(InVal=1.000000,OutVal=0.000000)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000,OutVal=0.350000),(InVal=0.600000,OutVal=0.500000),(InVal=1.000000,OutVal=0.400000)))
		YawFactor=0.100000
		XRandFactor=1.000000
		YRandFactor=1.000000
		MaxRecoil=3096
		DeclineDelay=0.250000
		DeclineTime=1.25
		ViewBindFactor=0.200000
		ADSViewBindFactor=1.000000
		HipMultiplier=1.000000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object

	Begin Object Class=RecoilParams Name=RealisticRecoilParams_RDS
		XCurve=(Points=(,(InVal=1.000000,OutVal=0.000000)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000,OutVal=0.350000),(InVal=0.600000,OutVal=0.500000),(InVal=1.000000,OutVal=0.400000)))
		YawFactor=0.100000
		XRandFactor=1.000000
		YRandFactor=1.000000
		MaxRecoil=3096
		DeclineDelay=0.250000
		DeclineTime=1.25
		ViewBindFactor=0.200000
		ADSViewBindFactor=0.200000 //
		HipMultiplier=1.000000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=820,Max=2136)
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.075000
		SprintChaos=0.400000
		SprintOffSet=(Pitch=-1000,Yaw=-2048)
		JumpChaos=0.400000
		JumpOffSet=(Pitch=-5000,Yaw=-1000)
		FallingChaos=0.400000
		ChaosDeclineTime=1.600000
		ChaosSpeedThreshold=475.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=M2020Params_Layout Name=RealisticParams
		//Layout core
		Weight=30
		LayoutName="Scoped"
		//Attachments
		//ADS
		InventorySize=8
		SightMoveSpeedFactor=0.500000
		SightingTime=0.35
		ZoomType=ZT_Logarithmic
		//Function
		bMagPlusOne=True
		WeaponModes(0)=(ModeName="Gauss: Online",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Gauss: Full Charge",ModeID="WM_SemiAuto",Value=1.000000,bUnavailable=True)
		WeaponModes(2)=(ModeName="Gauss: Offline",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(3)=(ModeName="Gauss: Deflecting",bUnavailable=True,ModeID="WM_SemiAuto",Value=1.000000)
		InitialWeaponMode=0
		WeaponName="M2020 7.92mm Gauss Rifle"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		FireParams(1)=FireParams'RealisticPrimaryFireParams'
		FireParams(2)=FireParams'RealisticPrimaryFireParamsOffline'
		FireParams(3)=FireParams'RealisticPrimaryFireParamsOffline'
	End Object
	
	Begin Object Class=M2020Params_Layout Name=RealisticParams_Holo
		//Layout core
		LayoutName="Holosight"
		//Attachments
		LayoutMesh=SkeletalMesh'BWBP_SKC_Anim.M2020Tac_FPm'
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_Holo',BoneName="tip",Scale=0.06,AugmentOffset=(x=-40,y=-1,z=0.0),AugmentRot=(Pitch=0,Roll=16384,Yaw=32768))
		//ADS
		SightMoveSpeedFactor=0.500000
		SightingTime=0.35000
		SightOffset=(X=4.00,Y=-0.10,Z=0.75)
		ScopeViewTex=None
		//Function
		InventorySize=8
		bMagPlusOne=True
		WeaponModes(0)=(ModeName="Gauss: Online",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Gauss: Full Charge",ModeID="WM_SemiAuto",Value=1.000000,bUnavailable=True)
		WeaponModes(2)=(ModeName="Gauss: Offline",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(3)=(ModeName="Gauss: Deflecting",bUnavailable=True,ModeID="WM_SemiAuto",Value=1.000000)
		InitialWeaponMode=0
		WeaponName="M2020 7.92mm Gauss Rifle"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams_RDS'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		FireParams(1)=FireParams'RealisticPrimaryFireParams'
		FireParams(2)=FireParams'RealisticPrimaryFireParamsOffline'
		FireParams(3)=FireParams'RealisticPrimaryFireParamsOffline'
	End Object
	
	Begin Object Class=M2020Params_Layout Name=RealisticParams_Supp
		//Layout core
		LayoutName="Suppressor"
		LayoutTags="supp"
		//Attachments
		LayoutMesh=SkeletalMesh'BWBP_SKC_Anim.M2020Tac_FPm'
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_ReflexRU',BoneName="tip",Scale=0.08,AugmentOffset=(x=-40,y=-1,z=0.0),AugmentRot=(Pitch=0,Roll=16384,Yaw=32768))
		GunAugments(1)=(GunAugmentClass=class'BallisticProV55.Augment_SuppressorOsprey',BoneName="tip",Scale=0.2,AugmentOffset=(x=-15,y=1,z=0.0),AugmentRot=(Pitch=0,Roll=16384,Yaw=32768))
		//ADS
		SightMoveSpeedFactor=0.500000
		SightingTime=0.35000
		SightOffset=(X=4.00,Y=-0.08,Z=0.55)
		ScopeViewTex=None
		//Function
		InventorySize=8
		bMagPlusOne=True
		WeaponModes(0)=(ModeName="Gauss: Online",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Gauss: Full Charge",ModeID="WM_SemiAuto",Value=1.000000,bUnavailable=True)
		WeaponModes(2)=(ModeName="Gauss: Offline",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(3)=(ModeName="Gauss: Deflecting",bUnavailable=True,ModeID="WM_SemiAuto",Value=1.000000)
		InitialWeaponMode=0
		WeaponName="M2020 7.92mm Gauss Rifle"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams_RDS'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams_Supp'
		FireParams(1)=FireParams'RealisticPrimaryFireParams_Supp'
		FireParams(2)=FireParams'RealisticPrimaryFireParamsOffline_Supp'
		FireParams(3)=FireParams'RealisticPrimaryFireParamsOffline_Supp'
	End Object
	
	Layouts(0)=WeaponParams'RealisticParams'
	Layouts(1)=WeaponParams'RealisticParams_Holo'
	Layouts(2)=WeaponParams'RealisticParams_Supp'
	
	//Camos ==========================================
}