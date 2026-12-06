class MX32WeaponParamsComp extends MX32WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=MX32Params_PrimaryEffect Name=ArenaPrimaryEffectParams
		TraceRange=(Min=12000.000000,Max=15000.000000)
        DecayRange=(Min=1575,Max=3675)
		RangeAtten=0.67
		Damage=23
		FlashScaleFactor=0.700000
		Recoil=100
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.M51.M51-Fire444',Volume=1.800000,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.113000
		FireEndAnim=
		AimedFireAnim="SightFire"	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=MX32Params_FastRocketEffect Name=ArenaFastRocketEffectParams
		Speed=500.000000
		MaxSpeed=30000.000000
		AccelSpeed=10000.000000
		Damage=40
		DamageRadius=256.000000
		Recoil=192
	End Object

	Begin Object Class=FireParams Name=ArenaFastRocketFireParams
		FireInterval=0.125000
		FireAnim="RocketFire"
		AimedFireAnim="SightFire"	
		FireEffectParams(0)=ProjectileEffectParams'ArenaFastRocketEffectParams'
	End Object

	Begin Object Class=MX32Params_GuidedRocketEffect Name=ArenaGuidedRocketEffectParams
		Speed=500.000000
		MaxSpeed=30000.000000
		AccelSpeed=10000.000000
		Damage=40
		DamageRadius=256.000000
		Recoil=96
	End Object

	Begin Object Class=FireParams Name=ArenaGuidedRocketFireParams
		FireInterval=0.125000
		FireAnim="RocketFire"
		AimedFireAnim="SightFire"	
		FireEffectParams(0)=ProjectileEffectParams'ArenaGuidedRocketEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.200000
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.04),(InVal=0.200000,OutVal=-0.02),(InVal=0.300000,OutVal=-0.04),(InVal=0.40000,OutVal=0.06000),(InVal=0.600000,OutVal=0.08000),(InVal=0.800000,OutVal=0.040000),(InVal=1.00000,OutVal=-0.020000)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.210000),(InVal=0.400000,OutVal=0.350000),(InVal=0.600000,OutVal=0.600000),(InVal=0.800000,OutVal=0.7500000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.100000
		YRandFactor=0.100000
		MaxRecoil=8192.000000
		ClimbTime=0.04
		DeclineDelay=0.16
		DeclineTime=1.5
		HipMultiplier=1.25
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		ADSMultiplier=0.500000
		CrouchMultiplier=0.750000
		AimSpread=(Min=64,Max=1024)
		AimAdjustTime=0.550000
		SprintOffset=(Pitch=-3048,Yaw=-5048)
		JumpOffset=(Pitch=-4000,Yaw=1500)
		ChaosDeclineTime=0.800000
		ChaosDeclineDelay=0.600000
		ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

    Begin Object Class=WeaponParams Name=ArenaParams
		ReloadAnimRate=1.25
		CockAnimRate=1.25
		//SightOffset=(X=16.000000,Y=-0.340000,Z=22.720000)
		PlayerSpeedFactor=0.95
        SightMoveSpeedFactor=0.7
		MagAmmo=50
		SightingTime=0.55
		DisplaceDurationMult=1.4
        InventorySize=6
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaFastRocketFireParams'
		AltFireParams(1)=FireParams'ArenaGuidedRocketFireParams'
    End Object 
    Layouts(0)=WeaponParams'ArenaParams'
	
	//Camos =====================================
}