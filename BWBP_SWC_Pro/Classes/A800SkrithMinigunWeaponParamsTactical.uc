class A800SkrithMinigunWeaponParamsTactical extends BallisticWeaponParams;

defaultproperties
{

	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	Begin Object Class=A800SkrithMinigunParams_PrimaryEffect_projectile Name=TacticalPrimaryEffectParams
		Damage=45
		FlashScaleFactor=0.100000
		Recoil=100.000000
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=0.075000
		FireLoopAnim="FireLoop"
		FireEndAnim="FireEnd"
		AimedFireAnim="SightFire"	
	FireEffectParams(0)=ProjectileEffectParams'TacticalPrimaryEffectParams'
	End Object
		
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	Begin Object Class=A800SkrithMinigunParams_SecondaryEffect Name=TacticalSecondaryEffectParams
		Damage=75
		FlashScaleFactor=0.400000
	End Object

	Begin Object Class=FireParams Name=TacticalSecondaryFireParams
		FireInterval=0.850000
		AmmoPerFire=15
		AimedFireAnim="SightFire"	
	FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.25
		ADSViewBindFactor=1
		XCurve=(Points=(,(InVal=0.070000,OutVal=0.050000),(InVal=0.100000,OutVal=0.085000),(InVal=0.180000,OutVal=0.060000),(InVal=0.300000,OutVal=0.100000),(InVal=0.500000,OutVal=0.200000),(InVal=0.650000,OutVal=0.300000),(InVal=0.700000,OutVal=0.4500000),(InVal=0.850000,OutVal=0.400000),(InVal=1.000000,OutVal=0.55)))
		YCurve=(Points=(,(InVal=0.050000,OutVal=0.070000),(InVal=0.100000,OutVal=0.120000),(InVal=0.200000,OutVal=0.200000),(InVal=0.400000,OutVal=0.400000),(InVal=0.550000,OutVal=0.650000),(InVal=0.650000,OutVal=0.750000),(InVal=0.800000,OutVal=0.820000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.1
		YRandFactor=0.1
		ClimbTime=0.04
		DeclineTime=1
		DeclineDelay=0.130000
		MaxRecoil=10240
		CrouchMultiplier=0.85
		HipMultiplier=1.25
		MaxMoveMultiplier=3
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		ViewBindFactor=0.2
		ADSMultiplier=1
		AimAdjustTime=0.7
		SprintOffset=(Pitch=-5000,Yaw=-2000)
		AimSpread=(Min=768,Max=3072)
		AimDamageThreshold=75.000000
		ChaosDeclineTime=1.600000
        ChaosSpeedThreshold=300
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=A800SkrithMinigunParams_Layout Name=TacticalParams
		//Layout core
		LayoutName="Reloadable Cells"
		//ADS
		SightMoveSpeedFactor=0.35
		//Stats
        MagAmmo=100
        InventorySize=10
		DisplaceDurationMult=1.5
		SightOffset=(X=-15.000000,Y=-25.000000,Z=6.500000)
		ViewOffset=(X=30.000000,Y=20.000000,Z=-16.000000)
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
	End Object
	
	Begin Object Class=A800SkrithMinigunParams_Layout Name=TacticalParams_BigBattery
		//Layout core
		LayoutName="Integrated Cells"
		LayoutTags="no_reload"
		//ADS
		SightMoveSpeedFactor=0.35
		//Stats
        MagAmmo=250
        InventorySize=10
		DisplaceDurationMult=1.5
		SightOffset=(X=-15.000000,Y=-25.000000,Z=6.500000)
		ViewOffset=(X=30.000000,Y=20.000000,Z=-16.000000)
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'TacticalParams'
	Layouts(1)=WeaponParams'TacticalParams_BigBattery'
}