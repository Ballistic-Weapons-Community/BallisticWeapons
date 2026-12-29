class RaygunWeaponParamsComp extends RaygunWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//rapidozapido
	Begin Object Class=RaygunParams_PrimaryEffect Name=ArenaPrimaryEffectParams
		ProjectileClass=Class'BWBP_OP_Pro.RaygunProjectile'
		SpawnOffset=(X=40.000000,Y=3.000000,Z=-15.000000)
		Speed=4500.000000
		Damage=50
		MaxDamageGainFactor=0.5
		DamageGainStartTime=0.05
		DamageGainEndTime=0.2
		Recoil=260.000000
		FireSound=(Sound=Sound'BWBP_OP_Sounds.Raygun.Raygun-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=RaygunParams_PrimaryFire Name=ArenaPrimaryFireParams
		FireInterval=0.185000
		FireEffectParams(0)=ProjectileEffectParams'ArenaPrimaryEffectParams'
	End Object
	
	//blasto
	Begin Object Class=RaygunParams_PrimaryEffect Name=ArenaPrimaryEffectParams_Blast
		ProjectileClass=Class'BWBP_OP_Pro.RaygunBlastProjectile'
		SpawnOffset=(X=40.000000,Y=3.000000,Z=-15.000000)
		Speed=2300.000000
		AccelSpeed=20000.000000
		Damage=60
		DamageRadius=100
		MaxDamageGainFactor=0.5
		DamageGainStartTime=0.05
		DamageGainEndTime=0.2
		Recoil=260.000000
		FireSound=(Sound=Sound'BWBP_OP_Sounds.Raygun.Raygun-BlastFireHeavy',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=RaygunParams_PrimaryFire Name=ArenaPrimaryFireParams_Blast
		FireInterval=0.33
		FireEffectParams(0)=ProjectileEffectParams'ArenaPrimaryEffectParams_Blast'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=RaygunParams_SecondaryEffect Name=ArenaSecondaryEffectParams
		Damage=30
	End Object

	Begin Object Class=FireParams Name=ArenaSecondaryFireParams
		FireInterval=1.200000
		AmmoPerFire=8
		MaxHoldTime=2.50000
		FireAnim="ChargedFire"
		FireEndAnim=
		AimedFireAnim="Fire"	
		FireEffectParams(0)=InstantEffectParams'ArenaSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.35
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.050000),(InVal=0.200000,OutVal=0.070000),(InVal=0.300000,OutVal=0.140000),(InVal=0.600000,OutVal=0.120000),(InVal=0.700000,OutVal=0.120000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.150000),(InVal=0.200000,OutVal=0.250000),(InVal=0.300000,OutVal=0.320000),(InVal=0.450000,OutVal=0.40000),(InVal=0.600000,OutVal=0.700000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.050000
		YRandFactor=0.050000
		ClimbTime=0.06
		DeclineDelay=0.180000
		DeclineTime=1
		HipMultiplier=1.25
 	End Object
	 
	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		ADSMultiplier=1
        AimSpread=(Min=64,Max=378)
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		AimAdjustTime=0.600000
		ChaosDeclineTime=1.250000
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=RaygunParams_Layout Name=ArenaParams
		//Layout core
		LayoutName="Rapid-Ray"
		//Stats
		PlayerJumpFactor=1
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 

	Begin Object Class=RaygunParams_Layout Name=ArenaParams_Blast
		//Layout core
		LayoutName="Blast-Ray"
		//Stats
		PlayerJumpFactor=1
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_Blast'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'ArenaParams'
    Layouts(1)=WeaponParams'ArenaParams_Blast'
	
	//Camos =====================================
}