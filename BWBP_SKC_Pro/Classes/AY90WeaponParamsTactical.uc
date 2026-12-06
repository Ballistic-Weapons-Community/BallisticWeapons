class AY90WeaponParamsTactical extends BallisticWeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//Uncharged
	Begin Object Class=AY90Params_PrimaryEffect Name=TacticalPrimaryEffectParams
		LimbMult=0.75
		Recoil=512.000000
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParamsNoCharge
		FireInterval=1.000000
		AmmoPerFire=10
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'TacticalPrimaryEffectParams'
	End Object
	
	//Half Charged
	Begin Object Class=AY90Params_PrimaryChargedEffect Name=TacticalPrimaryChargedEffectParams
		Speed=10000.000000
		LimbMult=0.75
		SpreadMode=FSM_Rectangle
		Recoil=768.000000
		Inaccuracy=(X=9,Y=6)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParamsHalfCharge
		FireInterval=1.000000
		AmmoPerFire=20
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'TacticalPrimaryChargedEffectParams'
	End Object
	
	//Fully Charged
	Begin Object Class=AY90Params_PrimaryMaxEffect Name=TacticalPrimaryMaxEffectParams
		Speed=10000.000000
		AccelSpeed=90000.000000
		Damage=400
		LimbMult=0.75
		SpreadMode=FSM_Rectangle
		Recoil=2048.000000
		Inaccuracy=(X=9,Y=6)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParamsMaxCharge
		FireInterval=1.000000
		AmmoPerFire=40
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'TacticalPrimaryMaxEffectParams'
	End Object
	
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	//Yes Charge
	Begin Object Class=AY90Params_SecondaryEffect Name=TacticalSecondaryEffectParams
		Speed=85.000000
		MaxSpeed=4500.000000
		Damage=40
		DamageRadius=96.000000
		HeadMult=2.5
		LimbMult=0.75
		RadiusFallOffType=RFO_Linear
		Recoil=0.0
		Chaos=-1.0
	End Object

	Begin Object Class=FireParams Name=TacticalSecondaryFireParams
		FireInterval=1.000000
		AmmoPerFire=10
		BurstFireRateFactor=1.00	
	FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryEffectParams'
	End Object
	
	//No Charge
	Begin Object Class=AY90Params_SecondaryEffectNoCharge Name=TacticalSecondaryEffectParamsNoCharge
		LimbMult=0.75
		Inaccuracy=(X=150,Y=10)
	End Object

	Begin Object Class=FireParams Name=TacticalSecondaryFireParamsNoCharge
		FireInterval=1.000000
		AmmoPerFire=10
		BurstFireRateFactor=1.00	
	FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryEffectParamsNoCharge'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=AY90Params_Recoil Name=TacticalRecoilParams
		MaxRecoil=8192.000000
		ClimbTime=0.15
		ViewBindFactor=0.150000
		HipMultiplier=2
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		ADSViewBindFactor=0
		AimSpread=(Min=512,Max=2560)
		SprintOffset=(Pitch=-1000,Yaw=-2048)
		JumpOffset=(Pitch=-6000,Yaw=2000)
		ADSMultiplier=0.7
		AimAdjustTime=0.800000
		ChaosDeclineTime=1.200000
        ChaosSpeedThreshold=500
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=TacticalParams
		InventorySize=8
		MagAmmo=40
		SightMoveSpeedFactor=0.45
		SightingTime=0.35
		SightPivot=(Pitch=768)
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParamsNoCharge'
		FireParams(1)=FireParams'TacticalPrimaryFireParamsHalfCharge'
		FireParams(2)=FireParams'TacticalPrimaryFireParamsMaxCharge'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParamsNoCharge'
		AltFireParams(1)=FireParams'TacticalSecondaryFireParams'
		AltFireParams(2)=FireParams'TacticalSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'TacticalParams'


}