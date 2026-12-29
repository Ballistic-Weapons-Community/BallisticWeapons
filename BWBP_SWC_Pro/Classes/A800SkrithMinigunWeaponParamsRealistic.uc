class A800SkrithMinigunWeaponParamsRealistic extends BallisticWeaponParams;

defaultproperties
{

	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	Begin Object Class=A800SkrithMinigunParams_PrimaryEffect_projectile Name=RealisticPrimaryEffectParams
		Damage=60
		FlashScaleFactor=0.500000
		Recoil=120.000000
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams
		FireInterval=0.075000
		FireLoopAnim="FireLoop"
		FireEndAnim="FireEnd"
		AimedFireAnim="SightFire"	
	FireEffectParams(0)=ProjectileEffectParams'RealisticPrimaryEffectParams'
	End Object
		
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	Begin Object Class=A800SkrithMinigunParams_SecondaryEffect Name=RealisticSecondaryEffectParams
		Damage=150
		FlashScaleFactor=2.000000
	End Object

	Begin Object Class=FireParams Name=RealisticSecondaryFireParams
		FireInterval=0.850000
		AmmoPerFire=20
		AimedFireAnim="SightFire"	
	FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		XCurve=(Points=(,(InVal=0.05000,OutVal=-0.200000),(InVal=0.20000,OutVal=-0.100000),(InVal=0.500000,OutVal=0.350000),(InVal=0.600000,OutVal=0.450000),(InVal=0.700000,OutVal=0.500000),(InVal=0.8500000,OutVal=0.650000),(InVal=1.000000,OutVal=0.700000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=-0.200000),(InVal=0.300000,OutVal=0.050000),(InVal=0.475000,OutVal=0.250000),(InVal=0.575000,OutVal=0.500000),(InVal=0.675000,OutVal=0.400000),(InVal=0.825000,OutVal=0.500000),(InVal=1.000000,OutVal=0.350000)))
		XRandFactor=0.250000
		YRandFactor=0.250000
		DeclineTime=1.700000
		DeclineDelay=0.40000
		ViewBindFactor=0.150000
		MaxRecoil=2096
		HipMultiplier=1.000000
		CrouchMultiplier=0.900000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		ViewBindFactor=0.2
		ADSMultiplier=1
		AimSpread=(Min=128,Max=2048)
		AimAdjustTime=1.000000
		OffsetAdjustTime=0.650000
		AimDamageThreshold=75.000000
		SprintChaos=0.500000
		SprintOffSet=(Pitch=-7000,Yaw=-3500)
		JumpChaos=0.500000
		JumpOffSet=(Pitch=-7000)
		FallingChaos=0.500000
		ChaosDeclineTime=5.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=A800SkrithMinigunParams_Layout Name=RealisticParams
		//Layout core
		LayoutName="Replacable Cells"
		//ADS
		SightMoveSpeedFactor=0.500000
		SightingTime=1.000000
		//Stats
        MagAmmo=80
        InventorySize=9
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
	End Object
	
	Begin Object Class=A800SkrithMinigunParams_Layout Name=RealisticParams_BigBattery
		//Layout core
		LayoutName="Integrated Cells"
		LayoutTags="no_reload"
		//ADS
		SightMoveSpeedFactor=0.500000
		SightingTime=1.000000
		//Stats
        MagAmmo=200
        InventorySize=9
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
	End Object
	
	Layouts(0)=WeaponParams'RealisticParams'
	Layouts(1)=WeaponParams'RealisticParams_BigBattery'


}