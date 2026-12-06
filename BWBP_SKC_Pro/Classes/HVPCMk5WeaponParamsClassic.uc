class HVPCMk5WeaponParamsClassic extends HVPCMk5WeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//Triple spread
	Begin Object Class=HVPCMk5Params_PrimaryEffect Name=ClassicPrimaryEffectParams_Triple
		ProjectileClass=Class'BWBP_SKC_Pro.HVPCMk5ProjectileTriple'
		SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
		Speed=50.000000
		MaxSpeed=8000.000000
		Damage=65
		DamageRadius=200.000000
		HeadMult=2.0
		LimbMult=0.5
		SpreadMode=FSM_Rectangle
		RadiusFallOffType=RFO_Linear
		Recoil=270.000000
		Chaos=0.150000
		Inaccuracy=(X=256,Y=256)
		Heat=3.0
	End Object

	Begin Object Class=HVPCMk5Params_PrimaryFire Name=ClassicPrimaryFireParams_Triple
		FireInterval=0.720000
		BurstFireRateFactor=1.00
	FireEffectParams(0)=ProjectileEffectParams'ClassicPrimaryEffectParams_Triple'
	End Object

	//Single power shot
	Begin Object Class=HVPCMk5Params_PrimaryEffect Name=ClassicPrimaryEffectParams
		ProjectileClass=Class'BWBP_SKC_Pro.HVPCMk5Projectile'
		SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
		Speed=50.000000
		MaxSpeed=8000.000000
		Damage=75
		DamageRadius=265.000000
		HeadMult=2.0
		LimbMult=0.5
		SpreadMode=FSM_Rectangle
		RadiusFallOffType=RFO_Linear
		Recoil=270.000000
		Chaos=0.150000
		Inaccuracy=(X=6,Y=6)
		Heat=1.5
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParamsSingle
		TargetState="SingleShot"
		FireInterval=0.720000
		AmmoPerFire=5
		BurstFireRateFactor=1.00
		FireAnim="FireAlt"
		AimedFireAnim="SightFire"
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'ClassicPrimaryEffectParams'
	End Object
	
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=HVPCMk5Params_SecondaryEffect Name=ClassicSecondaryEffectParams
		ProjectileClass=Class'BWBP_SKC_Pro.HVPCMk5ProjectileSmall'
		SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
		Speed=200.000000
		MaxSpeed=2000000.000000
		Damage=30
		HeadMult=2.0
		LimbMult=0.65
		SpreadMode=FSM_Rectangle
		RadiusFallOffType=RFO_Linear
		Recoil=100.000000
		Chaos=0.050000
		Inaccuracy=(X=12,Y=6)
	End Object

	Begin Object Class=HVPCMk5Params_SecondaryFire Name=ClassicSecondaryFireParams
		FireInterval=0.160000
		BurstFireRateFactor=1.00
	FireEffectParams(0)=ProjectileEffectParams'ClassicSecondaryEffectParams'
	End Object
		
	Begin Object Class=HVPCMk5Params_SecondaryEffect Name=ClassicSecondaryEffectParams_Green
		ProjectileClass=Class'BWBP_SKC_Pro.HVPCMk5ProjectileSmall_Green'
		SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
		Speed=200.000000
		MaxSpeed=2000000.000000
		Damage=30
		HeadMult=2.0
		LimbMult=0.65
		SpreadMode=FSM_Rectangle
		RadiusFallOffType=RFO_Linear
		Recoil=100.000000
		Chaos=0.050000
		Inaccuracy=(X=12,Y=6)
	End Object

	Begin Object Class=HVPCMk5Params_SecondaryFire Name=ClassicSecondaryFireParams_Green
		FireInterval=0.180000
		BurstFireRateFactor=1.00
	FireEffectParams(0)=ProjectileEffectParams'ClassicSecondaryEffectParams_Green'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		XCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		YawFactor=0.100000
		XRandFactor=0.300000
		YRandFactor=0.300000
		MaxRecoil=256.000000
		DeclineTime=0.750000
		ViewBindFactor=0.450000
		HipMultiplier=1.000000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=150,Max=1900)
		AimAdjustTime=0.400000
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.250000
		SprintChaos=0.400000
		SprintOffset=(Pitch=-3000,Yaw=-5000)
		JumpChaos=0.400000
		JumpOffset=(Pitch=-4000,Yaw=-3000)
		FallingChaos=0.400000
		ChaosDeclineTime=2.000000
		ChaosSpeedThreshold=380.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=HVPCMk5Params_Layout Name=ClassicParams_Proto
		//Layout
		LayoutName="MK1 Testbed"
		AllowedCamos(0)=0
		Weight=10
		//Stats
		PlayerSpeedFactor=0.800000
		PlayerJumpFactor=0.700000
		InventorySize=11
		SightingTime=0.65000
		//SightOffset=(X=-12.000000,Y=-0.200000,Z=17.300000)
		SightPivot=(Pitch=1024)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams_Triple'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_Green'
	End Object

	Begin Object Class=HVPCMk5Params_Layout Name=ClassicParams_DX
		//Layout
		LayoutName="MK3 Tripleshot"
		AllowedCamos(0)=1
		//Stats
		PlayerSpeedFactor=0.800000
		PlayerJumpFactor=0.700000
		InventorySize=11
		SightingTime=0.65000
		//SightOffset=(X=-12.000000,Y=-0.200000,Z=17.300000)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams_Triple'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_Green'
	End Object

	Begin Object Class=HVPCMk5Params_Layout Name=ClassicParams
		//Layout
		LayoutName="MK5 Focused"
		AllowedCamos(0)=2
		Weight=10
		//Stats
		PlayerSpeedFactor=0.800000
		PlayerJumpFactor=0.700000
		InventorySize=11
		SightingTime=0.65000
		//SightOffset=(X=-12.000000,Y=-0.200000,Z=17.300000)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParamsSingle'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object

	Begin Object Class=HVPCMk5Params_Layout Name=ClassicParams_Military
		//Layout
		LayoutName="E55 Plasma Cannon"
		AltFireHint="Rapid plasma"
		LayoutTags="milspec"
		AllowedCamos(0)=3
		Weight=10
		//Stats
		MagAmmo=50 //
		PlayerSpeedFactor=0.850000 //
		PlayerJumpFactor=0.850000 //
		InventorySize=11
		SightingTime=0.55000 //
		//SightOffset=(X=-12.000000,Y=-0.200000,Z=17.300000)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParamsSingle'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	
	Layouts(0)=WeaponParams'ClassicParams_Proto' //Mk1 - Prototype, green spread shot
	Layouts(1)=WeaponParams'ClassicParams_DX' //Mk2 - Green spread shot
	Layouts(2)=WeaponParams'ClassicParams' //Mk5 - Red single shot
	Layouts(3)=WeaponParams'ClassicParams_Military' //Military - Black, clip, red single shot
	
	//Camos =====================================
}