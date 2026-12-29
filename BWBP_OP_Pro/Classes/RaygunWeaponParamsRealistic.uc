class RaygunWeaponParamsRealistic extends RaygunWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//Blast-o
	Begin Object Class=RaygunParams_PrimaryEffect Name=RealisticPrimaryEffectParams
		ProjectileClass=Class'BWBP_OP_Pro.RaygunBlastProjectile'
		SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
		DamageRadius=100
		Speed=2300.000000
		MaxSpeed=8000.000000
		AccelSpeed=20000.000000
		Damage=80
		MomentumTransfer=65000.000000
		Recoil=500.000000
		FireSound=(Sound=Sound'BWBP_OP_Sounds.Raygun.Raygun-BlastFireHeavy',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=RaygunParams_PrimaryFire Name=RealisticPrimaryFireParams
		FireInterval=0.330000
		FireEffectParams(0)=ProjectileEffectParams'RealisticPrimaryEffectParams'
	End Object
	
	//Zappo
	Begin Object Class=RaygunParams_PrimaryEffect Name=RealisticPrimaryEffectParams_Rapid
		ProjectileClass=Class'BWBP_OP_Pro.RaygunProjectile'
		SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
		Speed=4500.000000
		Damage=45
		MaxDamageGainFactor=0.5
		DamageGainStartTime=0.05
		DamageGainEndTime=0.2
		Recoil=250.000000
		FireSound=(Sound=Sound'BWBP_OP_Sounds.Raygun.Raygun-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=RaygunParams_PrimaryFire Name=RealisticPrimaryFireParams_Rapid
		FireInterval=0.185000
		FireEffectParams(0)=ProjectileEffectParams'RealisticPrimaryEffectParams_Rapid'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=RaygunParams_SecondaryEffect Name=RealisticSecondaryEffectParams
		Damage=100
	End Object

	Begin Object Class=FireParams Name=RealisticSecondaryFireParams
		FireInterval=1.200000
		AmmoPerFire=8
		MaxHoldTime=2.50000
		FireAnim="ChargedFire"
		FireEndAnim=
		AimedFireAnim="Fire"	
		FireEffectParams(0)=InstantEffectParams'RealisticSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		XCurve=(Points=(,(InVal=0.200000,OutVal=-0.100000),(InVal=0.700000,OutVal=0.200000),(InVal=1.000000,OutVal=0.100000)))
		YCurve=(Points=(,(InVal=0.400000,OutVal=0.200000),(InVal=0.600000,OutVal=0.300000),(InVal=1.000000,OutVal=0.300000)))
		XRandFactor=0.550000
		YRandFactor=0.550000
		MaxRecoil=1536.000000
		DeclineTime=0.500000
		DeclineDelay=0.100000
		ViewBindFactor=0.100000
		ADSViewBindFactor=0.100000
		HipMultiplier=1.000000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object
	 
	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=600,Max=1280)
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.050000
		ChaosSpeedThreshold=600.000000
		SprintChaos=0.300000
		SprintOffset=(Pitch=-3000,Yaw=-4000)
		JumpChaos=0.750000
		JumpOffSet=(Pitch=1000,Yaw=-500)
		FallingChaos=0.400000
		ChaosDeclineTime=1.400000
		ChaosTurnThreshold=185000.000000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=RaygunParams_Layout Name=RealisticParams
		//Layout core
		LayoutName="Explo-Ray"
		//Stats
		ViewOffset=(X=10.000000,Y=6,Z=-1.500000)
		PlayerSpeedFactor=1
		PlayerJumpFactor=1
		WeaponName="E58 Government Raygun Mk2"
        RecoilParams(0)=RecoilParams'RealisticRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
    End Object 

	Begin Object Class=RaygunParams_Layout Name=RealisticParams_Rapid
		//Layout core
		LayoutName="Rapid-Ray"
		//Stats
		ViewOffset=(X=10.000000,Y=6,Z=-1.500000)
		PlayerSpeedFactor=1
		PlayerJumpFactor=1
		WeaponName="E58 Government Raygun Mk1"
        RecoilParams(0)=RecoilParams'RealisticRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams_Rapid'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'RealisticParams'
    Layouts(1)=WeaponParams'RealisticParams_Rapid'
	
	//Camos =====================================
}