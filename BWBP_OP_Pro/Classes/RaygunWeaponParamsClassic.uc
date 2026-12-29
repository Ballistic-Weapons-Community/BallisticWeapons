class RaygunWeaponParamsClassic extends RaygunWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//Blasty
	Begin Object Class=RaygunParams_PrimaryEffect Name=ClassicPrimaryEffectParams
		ProjectileClass=Class'BWBP_OP_Pro.RaygunBlastProjectile'
		SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
		Speed=100.000000
		AccelSpeed=20000.000000
		Damage=50
		DamageRadius=150
		MomentumTransfer=65000.000000
		MaxDamageGainFactor=0.5
		DamageGainStartTime=0.05
		DamageGainEndTime=0.2
		Recoil=108.000000
		FireSound=(Sound=Sound'BWBP_OP_Sounds.Raygun.Raygun-BlastFireHeavy',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=RaygunParams_PrimaryFire Name=ClassicPrimaryFireParams
		FireInterval=0.330000
		FireEffectParams(0)=ProjectileEffectParams'ClassicPrimaryEffectParams'
	End Object
	
	//Rapid
	Begin Object Class=RaygunParams_PrimaryEffect Name=ClassicPrimaryEffectParams_Rapid
		ProjectileClass=Class'BWBP_OP_Pro.RaygunProjectile'
		SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
		Speed=4500.000000
		Damage=30
		MaxDamageGainFactor=0.5
		DamageGainStartTime=0.05
		DamageGainEndTime=0.2
		Recoil=108.000000
		FireSound=(Sound=Sound'BWBP_OP_Sounds.Raygun.Raygun-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=RaygunParams_PrimaryFire Name=ClassicPrimaryFireParams_Rapid
		FireInterval=0.185000
		FireEffectParams(0)=ProjectileEffectParams'ClassicPrimaryEffectParams_Rapid'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=RaygunParams_SecondaryEffect Name=ClassicSecondaryEffectParams
		Damage=10
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=1.200000
		AmmoPerFire=8
		MaxHoldTime=2.50000
		FireAnim="ChargedFire"
		FireEndAnim=
		AimedFireAnim="Fire"	
		FireEffectParams(0)=InstantEffectParams'ClassicSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		ViewBindFactor=0.35
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.050000),(InVal=0.200000,OutVal=0.070000),(InVal=0.300000,OutVal=0.140000),(InVal=0.600000,OutVal=0.120000),(InVal=0.700000,OutVal=0.120000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.150000),(InVal=0.200000,OutVal=0.250000),(InVal=0.300000,OutVal=0.320000),(InVal=0.450000,OutVal=0.40000),(InVal=0.600000,OutVal=0.700000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.050000
		YRandFactor=0.050000
		DeclineTime=1.500000
		DeclineDelay=0.230000
 	End Object
	 
	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams //Heavy SMG Handling
		ADSMultiplier=1
		AimAdjustTime=0.600000
		SprintChaos=0.300000
		SprintOffset=(Pitch=-3000,Yaw=-4000)
		JumpChaos=0.750000
		JumpOffSet=(Pitch=1000,Yaw=-500)
		FallingChaos=0.400000
		ChaosDeclineTime=2.000000
		ChaosSpeedThreshold=800.000000
		ChaosTurnThreshold=185000.000000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=RaygunParams_Layout Name=ClassicParams
		//Layout core
		LayoutName="Explo-Ray"
		//ADS
		//Stats
		PlayerSpeedFactor=1
		PlayerJumpFactor=1
		InventorySize=7
		ViewOffset=(X=10,Y=8.00,Z=-0.5)
        RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
    End Object

	Begin Object Class=RaygunParams_Layout Name=ClassicParams_Rapid
		//Layout core
		LayoutName="Rapid-Ray"
		//ADS
		//Stats
		PlayerSpeedFactor=1
		PlayerJumpFactor=1
		InventorySize=7
		ViewOffset=(X=10,Y=8.00,Z=-0.5)
        RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams_Rapid'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
    End Object
	
    Layouts(0)=WeaponParams'ClassicParams'
    Layouts(1)=WeaponParams'ClassicParams_Rapid'
	
	//Camos =====================================
}