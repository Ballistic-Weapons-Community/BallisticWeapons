class AY90WeaponParamsClassic extends BallisticWeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//Uncharged
	Begin Object Class=AY90Params_PrimaryEffect Name=ClassicPrimaryEffectParams
		Speed=2000.000000
		AccelSpeed=35000.000000
		RadiusFallOffType=RFO_Linear
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParamsNoCharge
		FireInterval=1.000000
		AmmoPerFire=10
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'ClassicPrimaryEffectParams'
	End Object
	
	//Half Charged
	Begin Object Class=AY90Params_PrimaryChargedEffect Name=ClassicPrimaryChargedEffectParams
		Speed=5000.000000
		LimbMult=0.500000
		SpreadMode=FSM_Rectangle
		RadiusFallOffType=RFO_Linear
		Inaccuracy=(X=9,Y=6)
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParamsHalfCharge
		FireInterval=1.000000
		AmmoPerFire=20
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'ClassicPrimaryChargedEffectParams'
	End Object
	
	//Fully Charged
	Begin Object Class=AY90Params_PrimaryMaxEffect Name=ClassicPrimaryMaxEffectParams
		Speed=8500.000000
		AccelSpeed=100.000000
		Damage=500
		LimbMult=0.500000
		SpreadMode=FSM_Rectangle
		RadiusFallOffType=RFO_Linear
		Recoil=256.000000
		Inaccuracy=(X=9,Y=6)
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParamsMaxCharge
		FireInterval=1.000000
		AmmoPerFire=40
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'ClassicPrimaryMaxEffectParams'
	End Object
	
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=ProjectileEffectParams Name=ClassicSecondaryEffectParamsMaxCharge
		ProjectileClass=Class'AY90WaveProjectile'
		SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
		Speed=85.000000
		MaxSpeed=4500.000000
		AccelSpeed=70000.000000
		Damage=60
		DamageRadius=96.000000
		MomentumTransfer=150.000000
		HeadMult=2.5
		LimbMult=0.5
		RadiusFallOffType=RFO_Linear
		MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SkirthBow.SkrithBow-WaveFire',Volume=1.700000)
		Recoil=0.0
		Chaos=-1.0
		Inaccuracy=(X=200,Y=10)
		WarnTargetPct=0.500000	
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParamsMaxCharge
		FireInterval=1.000000
		AmmoPerFire=10
		BurstFireRateFactor=1.00	
	FireEffectParams(0)=ProjectileEffectParams'ClassicSecondaryEffectParamsMaxCharge'
	End Object

	Begin Object Class=ProjectileEffectParams Name=ClassicSecondaryEffectParamsHalfCharge
		ProjectileClass=Class'AY90WaveProjectile'
		SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
		Speed=85.000000
		MaxSpeed=4500.000000
		AccelSpeed=70000.000000
		Damage=40
		DamageRadius=96.000000
		MomentumTransfer=150.000000
		HeadMult=2.5
		LimbMult=0.5
		RadiusFallOffType=RFO_Linear
		MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SkirthBow.SkrithBow-WaveFire',Volume=1.700000)
		Recoil=0.0
		Chaos=-1.0
		Inaccuracy=(X=150,Y=10)
		WarnTargetPct=0.500000	
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParamsHalfCharge
		FireInterval=1.000000
		AmmoPerFire=10
		BurstFireRateFactor=1.00	
	FireEffectParams(0)=ProjectileEffectParams'ClassicSecondaryEffectParamsHalfCharge'
	End Object

	Begin Object Class=AY90Params_SecondaryEffectNoCharge Name=ClassicSecondaryEffectParamsNoCharge
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParamsNoCharge
		FireInterval=1.000000
		AmmoPerFire=10
		BurstFireRateFactor=1.00	
	FireEffectParams(0)=ProjectileEffectParams'ClassicSecondaryEffectParamsNoCharge'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=AY90Params_Recoil Name=ClassicRecoilParams
		ViewBindFactor=0.450000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=16,Max=1740)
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
		ChaosSpeedThreshold=600.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=ClassicParams
		InventorySize=8
		MagAmmo=40
		SightMoveSpeedFactor=0.500000
		//SightOffset=(Y=4.700000,Z=8.000000)
		SightPivot=(Pitch=768)
		ViewOffset=(X=1,Y=7.00,Z=-6)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParamsNoCharge'
		FireParams(1)=FireParams'ClassicPrimaryFireParamsHalfCharge'
		FireParams(2)=FireParams'ClassicPrimaryFireParamsMaxCharge'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParamsNoCharge'
		AltFireParams(1)=FireParams'ClassicSecondaryFireParamsHalfCharge'
		AltFireParams(2)=FireParams'ClassicSecondaryFireParamsMaxCharge'
	End Object
	Layouts(0)=WeaponParams'ClassicParams'


}