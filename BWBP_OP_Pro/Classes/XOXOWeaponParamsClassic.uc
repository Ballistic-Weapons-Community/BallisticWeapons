class XOXOWeaponParamsClassic extends XOXOWeaponParams;

defaultproperties
{
	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	// FAST FIRE
	Begin Object Class=XOXOParams_FastPrimaryEffect Name=ClassicFastPrimaryEffectParams
		Speed=5000.000000
		MaxSpeed=10000.000000
		AccelSpeed=30000.000000
		Damage=15
		RadiusFallOffType=RFO_Linear
		bLimitMomentumZ=False
		SpreadMode=FSM_Rectangle
	End Object

	Begin Object Class=FireParams Name=ClassicFastPrimaryFireParams
		FireInterval=0.150000
		AmmoPerFire=2
		FireAnim="Fire2"
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'ClassicFastPrimaryEffectParams'
	End Object
	
	// BOMB FIRE
	Begin Object Class=XOXOParams_BombPrimaryEffect Name=ClassicBombPrimaryEffectParams
		AccelSpeed=20000.000000
		Damage=60
		DamageRadius=1028.000000
		RadiusFallOffType=RFO_Linear
		bLimitMomentumZ=False
		SpreadMode=FSM_Rectangle
		Chaos=0.750000
	End Object

	Begin Object Class=FireParams Name=ClassicBombPrimaryFireParams
		FireInterval=0.350000
		AmmoPerFire=10
		FireAnim="Fire"
		FireEndAnim=	
		TargetState="Bomb"
	FireEffectParams(0)=ProjectileEffectParams'ClassicBombPrimaryEffectParams'
	End Object
	
	// SHOCKWAVE FIRE
	Begin Object Class=XOXOParams_LustPrimaryEffect Name=ClassicLustPrimaryEffectParams
		//DamageRadius=1024.000000
		HeadMult=1.5f
		LimbMult=0.8f
		//DamageType=Class'BWBP_OP_Pro.DTXOXOShockwave'
	End Object

	Begin Object Class=FireParams Name=ClassicLustPrimaryFireParams
		FireInterval=0.900000
		AmmoPerFire=10
		FireAnim="LustWave"
		FireEndAnim=	
		TargetState="Shockwave"
	FireEffectParams(0)=ProjectileEffectParams'ClassicLustPrimaryEffectParams'
	End Object
	
	// NUKE FIRE
	Begin Object Class=XOXOParams_NukePrimaryEffect Name=ClassicNukePrimaryEffectParams
		Speed=500.000000
		Damage=500
		DamageRadius=4096.000000
		RadiusFallOffType=RFO_Linear
		bLimitMomentumZ=False
		SpreadMode=FSM_Rectangle
	End Object

	Begin Object Class=FireParams Name=ClassicNukePrimaryFireParams
		FireInterval=0.500000
		AmmoPerFire=1
		FireAnim="Fire"
		FireEndAnim=	
		TargetState="Sexplosion"
	FireEffectParams(0)=ProjectileEffectParams'ClassicNukePrimaryEffectParams'
	End Object
	
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	Begin Object Class=XOXOParams_SecondaryEffect Name=ClassicSecondaryEffectParams
		Damage=7
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=0.070000
		FireAnim="SecFireLoop"
		FireEndAnim="SecFireEnd"	
	FireEffectParams(0)=InstantEffectParams'ClassicSecondaryEffectParams'
	End Object
	
	//=================================================================
	// RECOIL
	//=================================================================
	
	Begin Object Class=RecoilParams Name=ClassicFastRecoilParams
		ViewBindFactor=0.35
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.200000,OutVal=0.045000),(InVal=0.300000,OutVal=0.150000),(InVal=0.600000,OutVal=0.210000),(InVal=0.700000,OutVal=0.150000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.070000),(InVal=0.200000,OutVal=0.200000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.050000
		YRandFactor=0.050000
		DeclineTime=1.500000
		DeclineDelay=0.250000
		bViewDecline=True
	End Object

	Begin Object Class=RecoilParams Name=ClassicBombRecoilParams
		ViewBindFactor=0.35
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.200000,OutVal=0.045000),(InVal=0.300000,OutVal=0.150000),(InVal=0.600000,OutVal=0.210000),(InVal=0.700000,OutVal=0.150000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.070000),(InVal=0.200000,OutVal=0.200000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.8
		YRandFactor=1.5
		DeclineDelay=0.8
		DeclineTime=1.500000
		bViewDecline=True
	End Object

	Begin Object Class=RecoilParams Name=ClassicLustRecoilParams
		ViewBindFactor=0.35
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.200000,OutVal=0.045000),(InVal=0.300000,OutVal=0.150000),(InVal=0.600000,OutVal=0.210000),(InVal=0.700000,OutVal=0.150000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.070000),(InVal=0.200000,OutVal=0.200000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.050000
		YRandFactor=0.050000
		DeclineTime=1.500000
		DeclineDelay=0.250000
		bViewDecline=True
	End Object

	Begin Object Class=RecoilParams Name=ClassicNukeRecoilParams
		ViewBindFactor=0.35
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.200000,OutVal=0.045000),(InVal=0.300000,OutVal=0.150000),(InVal=0.600000,OutVal=0.210000),(InVal=0.700000,OutVal=0.150000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.070000),(InVal=0.200000,OutVal=0.200000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.8
		YRandFactor=1.5
		DeclineDelay=0.8
		DeclineTime=1.500000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicFastAimParams
		SprintOffset=(Pitch=-1024,Yaw=-1024)
		ChaosDeclineTime=1.250000
	End Object

	Begin Object Class=AimParams Name=ClassicBombAimParams
		AimSpread=(Min=128,Max=1024)
		SprintOffset=(Pitch=-1024,Yaw=-1024)
		ChaosDeclineTime=1.250000
	End Object
	
	Begin Object Class=AimParams Name=ClassicLustAimParams
		AimSpread=(Min=128,Max=1024)
		SprintOffset=(Pitch=-1024,Yaw=-1024)
		ChaosDeclineTime=1.250000
	End Object
	
	Begin Object Class=AimParams Name=ClassicNukeAimParams
		AimSpread=(Min=128,Max=1024)
		SprintOffset=(Pitch=-1024,Yaw=-1024)
		ChaosDeclineTime=1.250000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=WeaponParams Name=ClassicParams
		Weight=30
		//SightOffset=(X=5.000000,Y=0.650000,Z=10.600000)
		SightPivot=(Pitch=768)
		PlayerSpeedFactor=1
		PlayerJumpFactor=1
		InventorySize=7
		SightMoveSpeedFactor=0.9
		SightingTime=0.30000
		DisplaceDurationMult=1
		MagAmmo=70
		WeaponModes(0)=(ModeName="Rapid Fire",ModeID="WM_FullAuto")
		WeaponModes(1)=(ModeName="Bomb",ModeID="WM_FullAuto",RecoilParamsIndex=1,AimParamsIndex=1)
		WeaponModes(2)=(ModeName="Lust Shockwave",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(3)=(ModeName="Sexplosion",bUnavailable=True,ModeID="WM_SemiAuto",Value=1.000000)
		FireParams(0)=FireParams'ClassicFastPrimaryFireParams'
		FireParams(1)=FireParams'ClassicBombPrimaryFireParams'
		FireParams(2)=FireParams'ClassicLustPrimaryFireParams'
		FireParams(3)=FireParams'ClassicNukePrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
		RecoilParams(0)=RecoilParams'ClassicFastRecoilParams'
		RecoilParams(1)=RecoilParams'ClassicBombRecoilParams'
		RecoilParams(2)=RecoilParams'ClassicLustRecoilParams'
		RecoilParams(3)=RecoilParams'ClassicNukeRecoilParams'
		AimParams(0)=AimParams'ClassicFastAimParams'
		AimParams(1)=AimParams'ClassicBombAimParams'
		AimParams(2)=AimParams'ClassicLustAimParams'
		AimParams(3)=AimParams'ClassicNukeAimParams'
    End Object 
	
	Layouts(0)=WeaponParams'ClassicParams'
	
	//Camos =====================================
}