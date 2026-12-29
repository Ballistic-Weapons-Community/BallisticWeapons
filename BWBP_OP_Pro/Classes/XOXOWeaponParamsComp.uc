class XOXOWeaponParamsComp extends XOXOWeaponParams;

defaultproperties
{
	//=================================================================
	// PRIMARY FIRE - Rapid Fire
	//=================================================================	
	
	// FAST FIRE
	Begin Object Class=XOXOParams_FastPrimaryEffect Name=ArenaFastPrimaryEffectParams
		Speed=5500.000000
		MaxSpeed=14000.000000
		AccelSpeed=100000.000000
		Damage=48
		MaxDamageGainFactor=0.6
		DamageGainStartTime=0.05
		DamageGainEndTime=0.25
	End Object

	Begin Object Class=FireParams Name=ArenaFastPrimaryFireParams
		FireInterval=0.170000
		AmmoPerFire=3
		FireAnim="Fire2"
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'ArenaFastPrimaryEffectParams'
	End Object
	
	//=================================================================
	// PRIMARY FIRE - Bomb
	//=================================================================	
	
	Begin Object Class=XOXOParams_BombPrimaryEffect Name=ArenaBombPrimaryEffectParams
		MaxSpeed=0000.000000
		AccelSpeed=100000.000000
		Damage=100
		DamageRadius=1024.000000
		MaxDamageGainFactor=0.6
		DamageGainStartTime=0.05
		DamageGainEndTime=0.25
		Chaos=0.250000
	End Object

	Begin Object Class=FireParams Name=ArenaBombPrimaryFireParams
		FireInterval=1.350000
		AmmoPerFire=35
		FireAnim="Fire"
		FireEndAnim=	
		TargetState="Bomb"
	FireEffectParams(0)=ProjectileEffectParams'ArenaBombPrimaryEffectParams'
	End Object
	
	//=================================================================
	// PRIMARY FIRE - Shockwave
	//=================================================================	
	
	Begin Object Class=XOXOParams_LustPrimaryEffect Name=ArenaLustPrimaryEffectParams
		Damage=80
		//DamageRadius=1024.000000
        HeadMult=2.00
        LimbMult=0.75
		//DamageType=Class'BWBP_OP_Pro.DTXOXOShockwave'
	End Object

	Begin Object Class=FireParams Name=ArenaLustPrimaryFireParams
		FireInterval=0.900000
		AmmoPerFire=10
		FireAnim="LustWave"
		FireEndAnim=	
		TargetState="Shockwave"
	FireEffectParams(0)=ProjectileEffectParams'ArenaLustPrimaryEffectParams'
	End Object
	
	//=================================================================
	// PRIMARY FIRE - Nuke
	//=================================================================	

	Begin Object Class=XOXOParams_NukePrimaryEffect Name=ArenaNukePrimaryEffectParams
		Speed=2500.000000
		Damage=250
		DamageRadius=2048.000000
		//MaxDamageGainFactor=0.6
		//DamageGainStartTime=0.05
		//DamageGainEndTime=0.25
	End Object

	Begin Object Class=FireParams Name=ArenaNukePrimaryFireParams
		FireInterval=0.500000
		AmmoPerFire=1
		FireAnim="Fire"
		FireEndAnim=	
		TargetState="Sexplosion"
	FireEffectParams(0)=ProjectileEffectParams'ArenaNukePrimaryEffectParams'
	End Object
	
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	Begin Object Class=XOXOParams_SecondaryEffect Name=ArenaSecondaryEffectParams
		Damage=13
	End Object

	Begin Object Class=FireParams Name=ArenaSecondaryFireParams
		FireInterval=0.070000
		FireAnim="SecFireLoop"
		FireEndAnim="SecFireEnd"	
	FireEffectParams(0)=InstantEffectParams'ArenaSecondaryEffectParams'
	End Object
	
	//=================================================================
	// RECOIL
	//=================================================================
	
	Begin Object Class=RecoilParams Name=ArenaFastRecoilParams
		ViewBindFactor=0.35
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.200000,OutVal=0.045000),(InVal=0.300000,OutVal=0.150000),(InVal=0.600000,OutVal=0.210000),(InVal=0.700000,OutVal=0.150000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.070000),(InVal=0.200000,OutVal=0.200000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.050000
		YRandFactor=0.050000
		ClimbTime=0.04
		DeclineDelay=0.250000
		DeclineTime=1.500000
		HipMultiplier=1.25
	End Object

	Begin Object Class=RecoilParams Name=ArenaBombRecoilParams
		ViewBindFactor=0.35
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.200000,OutVal=0.045000),(InVal=0.300000,OutVal=0.150000),(InVal=0.600000,OutVal=0.210000),(InVal=0.700000,OutVal=0.150000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.070000),(InVal=0.200000,OutVal=0.200000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.8
		YRandFactor=1.5
		ClimbTime=0.06
		DeclineDelay=0.8
		DeclineTime=1.500000
		HipMultiplier=1.5
	End Object

	Begin Object Class=RecoilParams Name=ArenaLustRecoilParams
		ViewBindFactor=0.35
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.200000,OutVal=0.045000),(InVal=0.300000,OutVal=0.150000),(InVal=0.600000,OutVal=0.210000),(InVal=0.700000,OutVal=0.150000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.070000),(InVal=0.200000,OutVal=0.200000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.050000
		YRandFactor=0.050000
		ClimbTime=0.06
		DeclineDelay=0.250000
		DeclineTime=1.500000
		CrouchMultiplier=1
	End Object

	Begin Object Class=RecoilParams Name=ArenaNukeRecoilParams
		ViewBindFactor=0.35
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.200000,OutVal=0.045000),(InVal=0.300000,OutVal=0.150000),(InVal=0.600000,OutVal=0.210000),(InVal=0.700000,OutVal=0.150000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.070000),(InVal=0.200000,OutVal=0.200000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.8
		YRandFactor=1.5
		ClimbTime=0.08
		DeclineDelay=0.8
		DeclineTime=1.500000
		CrouchMultiplier=1
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=FastAimParams
    	AimSpread=(Min=64,Max=378)
        ADSMultiplier=0.35
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=1.250000
        ChaosSpeedThreshold=300
	End Object

	Begin Object Class=AimParams Name=BombAimParams
		AimSpread=(Min=128,Max=1024)
        ADSMultiplier=0.2
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=1.250000
        ChaosSpeedThreshold=300
	End Object
	
	Begin Object Class=AimParams Name=LustAimParams
		AimSpread=(Min=128,Max=1024)
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=1.250000
        ChaosSpeedThreshold=300
	End Object
	
	Begin Object Class=AimParams Name=NukeAimParams
		AimSpread=(Min=128,Max=1024)
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=1.250000
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=WeaponParams Name=ArenaParams
		ReloadAnimRate=1.25
		CockAnimRate=1.25
		PlayerJumpFactor=1
		InventorySize=6
		SightMoveSpeedFactor=0.8
		SightingTime=0.30000
		SightOffset=(X=5.000000,Y=0.675000,Z=-0.150000)
		SightPivot=(Pitch=768)
		DisplaceDurationMult=1
		MagAmmo=70
		WeaponModes(0)=(ModeName="Rapid Fire",ModeID="WM_FullAuto")
		WeaponModes(1)=(ModeName="Bomb",ModeID="WM_FullAuto",RecoilParamsIndex=1,AimParamsIndex=1)
		WeaponModes(2)=(ModeName="Lust Shockwave",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(3)=(ModeName="Sexplosion",bUnavailable=True,ModeID="WM_SemiAuto",Value=1.000000)
		FireParams(0)=FireParams'ArenaFastPrimaryFireParams'
		FireParams(1)=FireParams'ArenaBombPrimaryFireParams'
		FireParams(2)=FireParams'ArenaLustPrimaryFireParams'
		FireParams(3)=FireParams'ArenaNukePrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
		RecoilParams(0)=RecoilParams'ArenaFastRecoilParams'
		RecoilParams(1)=RecoilParams'ArenaBombRecoilParams'
		RecoilParams(2)=RecoilParams'ArenaLustRecoilParams'
		RecoilParams(3)=RecoilParams'ArenaNukeRecoilParams'
		AimParams(0)=AimParams'FastAimParams'
		AimParams(1)=AimParams'BombAimParams'
		AimParams(2)=AimParams'LustAimParams'
		AimParams(3)=AimParams'NukeAimParams'
    End Object 
    Layouts(0)=WeaponParams'ArenaParams'
	
	//Camos =====================================
}