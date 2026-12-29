class SMATWeaponParamsRealistic extends SMATWeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//HEDP
	Begin Object Class=SMATParams_PrimaryEffect Name=RealisticPrimaryEffectParams
		ProjectileClass=Class'BWBP_SKC_Pro.SMATRocket'
		Speed=20000.000000
		MaxSpeed=20000.000000
		AccelSpeed=1.000000
		Damage=600.000000
		DamageRadius=160.000000
		bLimitMomentumZ=False
		HeadMult=1.0
		LimbMult=1.0
		SpreadMode=FSM_Rectangle
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SMAA.SMAT-FireNewLoud2',Volume=9.600000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=1524.000000
		Inaccuracy=(X=5,Y=5)
		SplashDamage=True
		RecommendSplashDamage=True
	End Object

	Begin Object Class=SMATParams_PrimaryFire Name=RealisticPrimaryFireParams
		BurstFireRateFactor=1.00
	FireEffectParams(0)=ProjectileEffectParams'RealisticPrimaryEffectParams'
	End Object
	
	//CRYO
	Begin Object Class=SMATParams_PrimaryEffect Name=RealisticPrimaryEffectParams_Ice
		ProjectileClass=Class'BWBP_SKC_Pro.SMATRocketIce'
		Speed=20000.000000
		MaxSpeed=20000.000000
		AccelSpeed=1.000000
		Damage=100.000000
		DamageRadius=1024.000000
		bLimitMomentumZ=False
		HeadMult=1.0
		LimbMult=1.0
		SpreadMode=FSM_Rectangle
		RadiusFallOffType=RFO_Linear
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SMAA.SMAT-FireIce',Volume=9.600000,Slot=SLOT_Interact,bNoOverride=False)
		Inaccuracy=(X=5,Y=5)
		SplashDamage=True
		RecommendSplashDamage=True
	End Object

	Begin Object Class=SMATParams_PrimaryFire Name=RealisticPrimaryFireParams_Ice
		BurstFireRateFactor=1.00
	FireEffectParams(0)=ProjectileEffectParams'RealisticPrimaryEffectParams_Ice'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=SMATParams_SecondaryEffect Name=RealisticSecondaryEffectParams
		Damage=600.000000
		bLimitMomentumZ=False
		HeadMult=1.0
		LimbMult=1.0
		SpreadMode=FSM_Rectangle
		Inaccuracy=(X=5,Y=5)
		SplashDamage=True
		RecommendSplashDamage=True
	End Object
	
	Begin Object Class=FireParams Name=RealisticSecondaryFireParams
		FireInterval=0.800000
		BurstFireRateFactor=1.00
		bCockAfterFire=True
		FireEndAnim=	
		FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		XCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		YawFactor=0.000000
		XRandFactor=0.500000
		YRandFactor=0.500000
		MaxRecoil=768.000000
		DeclineTime=0.650000
		ViewBindFactor=0.500000
		ADSViewBindFactor=0.500000
		HipMultiplier=1.000000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=900,Max=2560)
		AimAdjustTime=0.550000
		OffsetAdjustTime=0.450000
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.100000
		SprintChaos=0.500000
		SprintOffset=(Pitch=-6000,Yaw=-1000)
		JumpChaos=0.500000
		JumpOffSet=(Pitch=-7000)
		FallingChaos=0.500000
		ChaosDeclineTime=1.300000
		ChaosSpeedThreshold=475.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=RealisticParams
		LayoutName="HEDP Warhead"
		Weight=10
		
		PlayerSpeedFactor=0.805000
		PlayerJumpFactor=0.850000
		InventorySize=10
		SightMoveSpeedFactor=0.500000
		SightingTime=0.400000
		ZoomType=ZT_Logarithmic
		MagAmmo=1
		//ViewOffset=(X=9.000000,Y=9.500000,Z=-3.000000)
		//SightOffset=(X=20.000000,Y=15.000000,Z=-10.000000)
		//ReloadAnimRate=1.000000
		//CockAnimRate=1.000000
		WeaponName="S.M.A.T. 105mm Recoilless Rifle"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
	End Object
	
	Begin Object Class=WeaponParams Name=RealisticParams_Ice
		LayoutName="CRYO Warhead"
		Weight=10
		
		PlayerSpeedFactor=0.805000
		PlayerJumpFactor=0.850000
		InventorySize=10
		SightMoveSpeedFactor=0.500000
		SightingTime=0.400000
		ZoomType=ZT_Logarithmic
		MagAmmo=1
		//ViewOffset=(X=9.000000,Y=9.500000,Z=-3.000000)
		//SightOffset=(X=20.000000,Y=15.000000,Z=-10.000000)
		//ReloadAnimRate=1.000000
		//CockAnimRate=1.000000
		WeaponName="S.M.A.T. 105mm Recoilless Rifle (CRYO)"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams_Ice'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
	End Object
	
	Layouts(0)=WeaponParams'RealisticParams'
	Layouts(1)=WeaponParams'RealisticParams_Ice'
	
	//Camos ====================================
}