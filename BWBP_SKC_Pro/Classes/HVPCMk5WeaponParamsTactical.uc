class HVPCMk5WeaponParamsTactical extends HVPCMk5WeaponParams;

defaultproperties
{

	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	//Single
	Begin Object Class=HVPCMk5Params_PrimaryEffect Name=TacticalPrimaryEffectParams
		ProjectileClass=Class'BWBP_SKC_Pro.HVPCMk5Projectile'
		SpawnOffset=(X=25.000000,Y=3.000000,Z=-6.000000)
		Speed=3000.000000
		MaxSpeed=9000.000000
		Damage=100
		HeadMult=1.75
		LimbMult=0.85
		DamageRadius=256.000000
		Recoil=700.000000
		Chaos=0.400000
		Inaccuracy=(X=6,Y=6)
		Heat=1.5
	End Object

	Begin Object Class=HVPCMk5Params_PrimaryFire Name=TacticalPrimaryFireParams
		TargetState="SingleShot"
		FireInterval=0.700000
	FireEffectParams(0)=ProjectileEffectParams'TacticalPrimaryEffectParams'
	End Object
	
	//Triple
	Begin Object Class=HVPCMk5Params_PrimaryEffect Name=TacticalPrimaryEffectParams_Triple
		ProjectileClass=Class'BWBP_SKC_Pro.HVPCMk5ProjectileTriple'
		SpawnOffset=(X=25.000000,Y=3.000000,Z=-6.000000)
		Speed=3000.000000
		MaxSpeed=9000.000000
		Damage=70
		HeadMult=1.75
		LimbMult=0.85
		DamageRadius=200.000000
		Recoil=700.000000
		Chaos=0.400000
		Inaccuracy=(X=256,Y=256)
		Heat=3.0
	End Object

	Begin Object Class=HVPCMk5Params_PrimaryFire Name=TacticalPrimaryFireParams_Triple
		FireInterval=0.700000
	FireEffectParams(0)=ProjectileEffectParams'TacticalPrimaryEffectParams_Triple'
	End Object
		
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	//Red
	Begin Object Class=HVPCMk5Params_SecondaryEffect Name=TacticalSecondaryEffectParams
		ProjectileClass=Class'BWBP_SKC_Pro.HVPCMk5ProjectileSmall'
		SpawnOffset=(X=25.000000,Y=3.000000,Z=-6.000000)
		Speed=6500.000000
		MaxSpeed=20000.000000
		Damage=50
		HeadMult=3.25
		LimbMult=0.75
		FlashScaleFactor=0.400000
		Recoil=200.000000
		Chaos=0.025000
	End Object

	Begin Object Class=HVPCMk5Params_SecondaryFire Name=TacticalSecondaryFireParams
		FireInterval=0.15000
	FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryEffectParams'
	End Object
	
	//Green
	Begin Object Class=HVPCMk5Params_SecondaryEffect Name=TacticalSecondaryEffectParams_Green
		ProjectileClass=Class'BWBP_SKC_Pro.HVPCMk5ProjectileSmall_Green'
		SpawnOffset=(X=25.000000,Y=3.000000,Z=-6.000000)
		Speed=6500.000000
		MaxSpeed=20000.000000
		Damage=50
		HeadMult=3.25
		LimbMult=0.75
		FlashScaleFactor=0.400000
		Recoil=200.000000
		Chaos=0.025000
	End Object

	Begin Object Class=HVPCMk5Params_SecondaryFire Name=TacticalSecondaryFireParams_Green
		FireInterval=0.18000
	FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryEffectParams_Green'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.3
		ADSViewBindFactor=0.7
		YawFactor=0.100000
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.010000),(InVal=0.200000,OutVal=0.050000),(InVal=0.300000,OutVal=0.070000),(InVal=0.600000,OutVal=-0.060000),(InVal=0.700000,OutVal=-0.060000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.180000),(InVal=0.200000,OutVal=0.300000),(InVal=0.300000,OutVal=0.350000),(InVal=0.450000,OutVal=0.550000),(InVal=0.600000,OutVal=0.700000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.200000
		YRandFactor=0.200000
		ClimbTime=0.05
		DeclineDelay=0.300000
		DeclineTime=0.600000
		CrouchMultiplier=0.85
		HipMultiplier=1.25
		MaxMoveMultiplier=2.5
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		ADSViewBindFactor=0
		ADSMultiplier=0.35
		AimAdjustTime=0.8
		AimSpread=(Min=512,Max=2048)
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		JumpOffset=(Pitch=-4000,Yaw=-3000)
		ChaosDeclineTime=1.250000
		ChaosSpeedThreshold=300
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=HVPCMk5Params_Layout Name=TacticalParams_Triple
		//Layout Core
		LayoutName="MK3 Tripleshot"
		AllowedCamos(0)=1
		//Stats
		InventorySize=6
		SightMoveSpeedFactor=0.45
		SightingTime=0.55
		DisplaceDurationMult=1
		MagAmmo=200
		PlayerSpeedFactor=0.90000
		PlayerJumpFactor=0.90000
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_Triple'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Green'
	End Object
	Begin Object Class=HVPCMk5Params_Layout Name=TacticalParams
		//Layout Core
		LayoutName="MK5 Supershot"
		AllowedCamos(0)=2
		//Stats
		InventorySize=6
		SightMoveSpeedFactor=0.45
		SightingTime=0.55
		DisplaceDurationMult=1
		MagAmmo=200
		PlayerSpeedFactor=0.90000
		PlayerJumpFactor=0.90000
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
	End Object
	
	Begin Object Class=HVPCMk5Params_Layout Name=TacticalParams_Military
		LayoutName="E55 Plasma Cannon"
		AltFireHint="Rapid plasma"
		LayoutTags="milspec"
		Weight=10
		AllowedCamos(0)=3
		//Stats
		InventorySize=6
		SightMoveSpeedFactor=0.45
		SightingTime=0.50 //
		DisplaceDurationMult=1
		MagAmmo=25 //
		PlayerSpeedFactor=0.95000 //
		PlayerJumpFactor=0.95000 //
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
	End Object
	
	Layouts(0)=WeaponParams'TacticalParams_Triple'
	Layouts(1)=WeaponParams'TacticalParams'
	Layouts(2)=WeaponParams'TacticalParams_Military'
	
	//Camos =====================================
}