class SMATWeaponParamsTactical extends SMATWeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//HEDP
	Begin Object Class=SMATParams_PrimaryEffect Name=TacticalPrimaryEffectParams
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

	Begin Object Class=SMATParams_PrimaryFire Name=TacticalPrimaryFireParams
		BurstFireRateFactor=1.00
	FireEffectParams(0)=ProjectileEffectParams'TacticalPrimaryEffectParams'
	End Object
	
	//CRYO
	Begin Object Class=SMATParams_PrimaryEffect Name=TacticalPrimaryEffectParams_Ice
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

	Begin Object Class=SMATParams_PrimaryFire Name=TacticalPrimaryFireParams_Ice
		BurstFireRateFactor=1.00
	FireEffectParams(0)=ProjectileEffectParams'TacticalPrimaryEffectParams_Ice'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=SMATParams_SecondaryEffect Name=TacticalSecondaryEffectParams
		Damage=600.000000
		bLimitMomentumZ=False
		HeadMult=1.0
		LimbMult=1.0
		SpreadMode=FSM_Rectangle
		Inaccuracy=(X=5,Y=5)
		SplashDamage=True
		RecommendSplashDamage=True
	End Object
	
	Begin Object Class=FireParams Name=TacticalSecondaryFireParams
		FireInterval=0.800000
		BurstFireRateFactor=1.00
		bCockAfterFire=True
		FireEndAnim=	
		FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
     	YawFactor=0.000000
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		ADSMultiplier=0.7
		SprintOffset=(Pitch=-6000,Yaw=-1000)
		JumpOffset=(Pitch=-6000,Yaw=-1500)
		AimAdjustTime=0.8
		AimSpread=(Min=512,Max=2048)
		ChaosSpeedThreshold=300
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=TacticalParams
		LayoutName="HEDP Warhead"
		Weight=30
		
		SightingTime=0.5	
		ScopeScale=0.7
        DisplaceDurationMult=1.25
        MagAmmo=1      
		InventorySize=8
		PlayerSpeedFactor=0.9
        PlayerJumpFactor=0.9
		SightMoveSpeedFactor=0.35
        ZoomType=ZT_Logarithmic
		MinZoom=2
		MaxZoom=8
		ZoomStages=2
		WeaponName="S.M.A.T. 105mm Recoilless Rifle"
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
	End Object
	
	Begin Object Class=WeaponParams Name=TacticalParams_Ice
		LayoutName="CRYO Warhead"
		Weight=10
		
		SightingTime=0.5	
		ScopeScale=0.7
        DisplaceDurationMult=1.25
        MagAmmo=1      
		InventorySize=8
		PlayerSpeedFactor=0.9
        PlayerJumpFactor=0.9
		SightMoveSpeedFactor=0.35
        ZoomType=ZT_Logarithmic
		MinZoom=2
		MaxZoom=8
		ZoomStages=2
		WeaponName="S.M.A.T. 105mm Recoilless Rifle (CRYO)"
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_Ice'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
	End Object
	
	Layouts(0)=WeaponParams'TacticalParams'
	Layouts(1)=WeaponParams'TacticalParams_Ice'
	
	//Camos ====================================
}