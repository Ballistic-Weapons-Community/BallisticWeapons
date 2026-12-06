class AY90WeaponParamsRealistic extends BallisticWeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//Uncharged
	Begin Object Class=AY90Params_PrimaryEffect Name=RealisticPrimaryEffectParams
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParamsNoCharge
		FireInterval=1.000000
		AmmoPerFire=10
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'RealisticPrimaryEffectParams'
	End Object
	
	//Half Charged
	Begin Object Class=AY90Params_PrimaryChargedEffect Name=RealisticPrimaryChargedEffectParams
		Speed=10000.000000
		LimbMult=0.500000
		SpreadMode=FSM_Rectangle
		Inaccuracy=(X=9,Y=6)
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParamsHalfCharge
		FireInterval=1.000000
		AmmoPerFire=20
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'RealisticPrimaryChargedEffectParams'
	End Object
	
	//Fully Charged
	Begin Object Class=AY90Params_PrimaryMaxEffect Name=RealisticPrimaryMaxEffectParams
		Speed=10000.000000
		AccelSpeed=90000.000000
		Damage=400
		LimbMult=0.500000
		SpreadMode=FSM_Rectangle
		Recoil=1024.000000
		Inaccuracy=(X=9,Y=6)
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParamsMaxCharge
		FireInterval=1.000000
		AmmoPerFire=40
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'RealisticPrimaryMaxEffectParams'
	End Object
	
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=AY90Params_SecondaryEffect Name=RealisticSecondaryEffectParams
		Speed=85.000000
		MaxSpeed=4500.000000
		Damage=40
		DamageRadius=96.000000
		HeadMult=2.5
		LimbMult=0.5
		RadiusFallOffType=RFO_Linear
		Recoil=0.0
		Chaos=-1.0
		Inaccuracy=(X=100,Y=10)
	End Object

	Begin Object Class=FireParams Name=RealisticSecondaryFireParams
		FireInterval=1.000000
		AmmoPerFire=10
		BurstFireRateFactor=1.00	
	FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParams'
	End Object
	
	Begin Object Class=AY90Params_SecondaryEffectNoCharge Name=RealisticSecondaryEffectParamsNoCharge
	End Object

	Begin Object Class=FireParams Name=RealisticSecondaryFireParamsNoCharge
		FireInterval=1.000000
		AmmoPerFire=10
		BurstFireRateFactor=1.00	
	FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParamsNoCharge'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=AY90Params_Recoil Name=RealisticRecoilParams
		ViewBindFactor=0.150000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=256,Max=1536)
		CrouchMultiplier=0.600000
		ADSMultiplier=0.700000
		ViewBindFactor=0.100000
		SprintChaos=0.400000
		SprintOffset=(Pitch=-3000,Yaw=-5000)
		JumpOffset=(Pitch=-4000,Yaw=-3000)
		JumpChaos=0.400000
		FallingChaos=0.400000
		AimDamageThreshold=75.000000
		ChaosDeclineTime=2.000000
		ChaosSpeedThreshold=550.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=RealisticParams
		InventorySize=8
		MagAmmo=40
		SightMoveSpeedFactor=0.500000
		SightingTime=0.250000
		//SightOffset=(Y=4.700000,Z=8.000000)
		SightPivot=(Pitch=768)
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParamsNoCharge'
		FireParams(1)=FireParams'RealisticPrimaryFireParamsHalfCharge'
		FireParams(2)=FireParams'RealisticPrimaryFireParamsMaxCharge'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParamsNoCharge'
		AltFireParams(1)=FireParams'RealisticSecondaryFireParams'
		AltFireParams(2)=FireParams'RealisticSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'RealisticParams'


}