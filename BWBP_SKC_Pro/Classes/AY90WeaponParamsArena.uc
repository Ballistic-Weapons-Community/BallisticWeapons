class AY90WeaponParamsArena extends BallisticWeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
		//UnCharged
		Begin Object Class=ProjectileEffectParams Name=ArenaPrimaryUnChargedEffectParams
			ProjectileClass=Class'BWBP_SKC_Pro.AY90BoltProjectile'
			SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
			Speed=5500.000000
			MaxSpeed=14000.000000
			AccelSpeed=100000.000000
			HeadMult=1.5f
			LimbMult=0.9f
			Damage=20
			DamageRadius=30.000000
			MaxDamageGainFactor=0.75
			DamageGainStartTime=0.05
			DamageGainEndTime=0.25
			MomentumTransfer=500.000000
			MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
			FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.SkrithBow.SkrithBow-BoltShot',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
			Recoil=128.000000
			Chaos=0.300000
			WarnTargetPct=0.200000	
		End Object

		Begin Object Class=FireParams Name=ArenaPrimaryUnChargedFireParams
			FireInterval=0.750000
			AmmoPerFire=5
			AimedFireAnim="SightFire"
			FireEndAnim=	
		FireEffectParams(0)=ProjectileEffectParams'ArenaPrimaryUnChargedEffectParams'
		End Object
		
		//Charged
		Begin Object Class=AY90Params_PrimaryChargedEffect Name=ArenaPrimaryChargedEffectParams
			Speed=5500.000000
			MaxSpeed=14000.000000
			AccelSpeed=100000.000000
			HeadMult=1.5f
			LimbMult=0.9f
			Damage=200
			DamageRadius=180.000000
			MaxDamageGainFactor=1.75
			DamageGainStartTime=0.05
			DamageGainEndTime=0.25
			MomentumTransfer=1000.000000
			FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.SkrithBow.SkrithBow-BoltShot',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
			Chaos=0.500000
		End Object

		Begin Object Class=FireParams Name=ArenaPrimaryChargedFireParams
			FireInterval=0.750000
			AmmoPerFire=15
			AimedFireAnim="SightFire"
			FireEndAnim=	
		FireEffectParams(0)=ProjectileEffectParams'ArenaPrimaryChargedEffectParams'
		End Object
		
		//Max
		Begin Object Class=AY90Params_PrimaryMaxEffect Name=ArenaPrimaryMaxEffectParams
			Speed=5500.000000
			MaxSpeed=14000.000000
			AccelSpeed=100000.000000
			HeadMult=1.5f
			LimbMult=0.9f
			Damage=205
			DamageRadius=768.000000
			MaxDamageGainFactor=1.75
			DamageGainStartTime=0.05
			DamageGainEndTime=0.25
			MomentumTransfer=2000.000000
			FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.SkrithBow.SkrithBow-BoltShot',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
			Recoil=512.000000
			Chaos=0.500000
		End Object

		Begin Object Class=FireParams Name=ArenaPrimaryMaxFireParams
			FireInterval=0.750000
			AmmoPerFire=30
			AimedFireAnim="SightFire"
			FireEndAnim=	
		FireEffectParams(0)=ProjectileEffectParams'ArenaPrimaryMaxEffectParams'
		End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
		Begin Object Class=AY90Params_SecondaryEffect Name=ArenaSecondaryEffectParams
			Speed=5500.000000
			MaxSpeed=14000.000000
			Damage=50
			DamageRadius=15.000000
			MaxDamageGainFactor=1.00
			DamageGainStartTime=0.05
			DamageGainEndTime=0.7
			HeadMult=1.5f
			LimbMult=0.9f
			Recoil=130.00000
			Chaos=0.020000
		End Object

		Begin Object Class=FireParams Name=ArenaSecondaryFireParams
			FireInterval=0.750000
			AmmoPerFire=5
			BurstFireRateFactor=1.00
			AimedFireAnim="SightFire"
		FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams'
		End Object
	
		Begin Object Class=AY90Params_SecondaryEffect Name=ArenaSecondaryEffectParams_NoCharge
			Speed=5500.000000
			MaxSpeed=14000.000000
			Damage=25
			DamageRadius=15.000000
			MaxDamageGainFactor=1.00
			DamageGainStartTime=0.05
			DamageGainEndTime=0.7
			HeadMult=1.5f
			LimbMult=0.9f
			Recoil=130.00000
			Chaos=0.020000
		End Object

		Begin Object Class=FireParams Name=ArenaSecondaryFireParams_NoCharge
			FireInterval=0.750000
			AmmoPerFire=5
			BurstFireRateFactor=1.00
			AimedFireAnim="SightFire"
		FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams_NoCharge'
		End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=AY90Params_Recoil Name=ArenaRecoilParams
		ViewBindFactor=0.450000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		JumpOffset=(Pitch=-4000,Yaw=-3000)
		AimSpread=(Min=16,Max=1740)
		CrouchMultiplier=0.600000
		ADSMultiplier=0.700000
		ViewBindFactor=0.100000
		SprintChaos=0.400000
		AimDamageThreshold=75.000000
		ChaosDeclineTime=2.000000
		ChaosSpeedThreshold=600.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=ArenaParams
		InventorySize=7
		MagAmmo=40
		SightMoveSpeedFactor=0.900000
		//SightOffset=(Y=4.700000,Z=7.050000)
		SightPivot=(Pitch=768)
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryUnChargedFireParams'
		FireParams(1)=FireParams'ArenaPrimaryChargedFireParams'
		FireParams(2)=FireParams'ArenaPrimaryMaxFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams_NoCharge'
		AltFireParams(1)=FireParams'ArenaSecondaryFireParams'
		AltFireParams(2)=FireParams'ArenaSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'ArenaParams'


}