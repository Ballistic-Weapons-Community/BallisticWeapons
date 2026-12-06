class HVPCMk5WeaponParamsComp extends HVPCMk5WeaponParams;

defaultproperties
{

	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	//Single
	Begin Object Class=HVPCMk5Params_PrimaryEffect Name=ArenaPrimaryEffectParams
		ProjectileClass=Class'BWBP_SKC_Pro.HVPCMk5Projectile'
		SpawnOffset=(X=25.000000,Y=3.000000,Z=-6.000000)
		Speed=5000.000000
		MaxSpeed=8000.000000
		Damage=120
		DamageRadius=512.000000
		Recoil=700.000000
		Chaos=0.400000
		Inaccuracy=(X=6,Y=6)
		Heat=1.5
	End Object

	Begin Object Class=HVPCMk5Params_PrimaryFire Name=ArenaPrimaryFireParams
		TargetState="SingleShot"
		FireInterval=0.800000
	FireEffectParams(0)=ProjectileEffectParams'ArenaPrimaryEffectParams'
	End Object
	
	//Triple
	Begin Object Class=HVPCMk5Params_PrimaryEffect Name=ArenaPrimaryEffectParams_Triple
		ProjectileClass=Class'BWBP_SKC_Pro.HVPCMk5ProjectileTriple'
		SpawnOffset=(X=25.000000,Y=3.000000,Z=-6.000000)
		Speed=5000.000000
		MaxSpeed=8000.000000
		Damage=80
		DamageRadius=200.000000
		Recoil=700.000000
		Chaos=0.400000
		Inaccuracy=(X=256,Y=256)
		Heat=3.0
	End Object

	Begin Object Class=HVPCMk5Params_PrimaryFire Name=ArenaPrimaryFireParams_Triple
		FireInterval=0.800000
	FireEffectParams(0)=ProjectileEffectParams'ArenaPrimaryEffectParams_Triple'
	End Object
		
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	//Red
	Begin Object Class=HVPCMk5Params_SecondaryEffect Name=ArenaSecondaryEffectParams
		ProjectileClass=Class'BWBP_SKC_Pro.HVPCMk5ProjectileSmall'
		SpawnOffset=(X=25.000000,Y=3.000000,Z=-6.000000)
		Speed=4000.000000
		MaxSpeed=11000.000000
		Damage=60
		FlashScaleFactor=0.400000
		Recoil=200.000000
		Chaos=0.025000
	End Object

	Begin Object Class=HVPCMk5Params_SecondaryFire Name=ArenaSecondaryFireParams
		FireInterval=0.175000
	FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams'
	End Object
	
	//Green
	Begin Object Class=HVPCMk5Params_SecondaryEffect Name=ArenaSecondaryEffectParams_Green
		ProjectileClass=Class'BWBP_SKC_Pro.HVPCMk5ProjectileSmall_Green'
		SpawnOffset=(X=25.000000,Y=3.000000,Z=-6.000000)
		Speed=4000.000000
		MaxSpeed=11000.000000
		Damage=60
		FlashScaleFactor=0.400000
		Recoil=200.000000
		Chaos=0.025000
	End Object

	Begin Object Class=HVPCMk5Params_SecondaryFire Name=ArenaSecondaryFireParams_Green
		FireInterval=0.195000
	FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams_Green'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.3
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
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		AimSpread=(Min=32,Max=896)
		SprintOffset=(Pitch=-3072,Yaw=-5000)
		JumpOffset=(Pitch=-4000,Yaw=-3000)
		AimAdjustTime=0.400000
		ChaosDeclineTime=1.250000
		ChaosSpeedThreshold=3000.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=HVPCMk5Params_Layout Name=ArenaParams_Triple
		//Layout Core
		LayoutName="MK3 Tripleshot"
		AllowedCamos(0)=1
		//Stats
		InventorySize=6
		SightMoveSpeedFactor=0.7
		SightingTime=0.350000
		DisplaceDurationMult=1
		MagAmmo=200
		PlayerSpeedFactor=0.90000
		PlayerJumpFactor=0.90000
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_Triple'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams_Green'
	End Object
	
	Begin Object Class=HVPCMk5Params_Layout Name=ArenaParams
		//Layout Core
		LayoutName="MK5 Supershot"
		AllowedCamos(0)=2
		//Stats
		InventorySize=6
		SightMoveSpeedFactor=0.7
		SightingTime=0.350000
		DisplaceDurationMult=1
		MagAmmo=200
		PlayerSpeedFactor=0.90000
		PlayerJumpFactor=0.90000
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
	End Object

	
	Begin Object Class=HVPCMk5Params_Layout Name=ArenaParams_Military
		LayoutName="E55 Plasma Cannon"
		AltFireHint="Rapid plasma"
		LayoutTags="milspec"
		AllowedCamos(0)=3
		Weight=10
		//Stats
		MagAmmo=25 //
		InventorySize=6
		SightMoveSpeedFactor=0.7
		SightingTime=0.320000 //
		DisplaceDurationMult=1
		PlayerSpeedFactor=0.95000 //
		PlayerJumpFactor=0.95000 //
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
	End Object
	
	Layouts(0)=WeaponParams'ArenaParams_Triple'
	Layouts(1)=WeaponParams'ArenaParams'
	Layouts(2)=WeaponParams'ArenaParams_Military'
	
	//Camos =====================================
}