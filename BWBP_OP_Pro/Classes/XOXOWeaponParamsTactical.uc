class XOXOWeaponParamsTactical extends XOXOWeaponParams;

defaultproperties
{
	//=================================================================
	// PRIMARY FIRE - Rapid Fire
	//=================================================================	
	
	// FAST FIRE
	Begin Object Class=XOXOParams_FastPrimaryEffect Name=TacticalFastPrimaryEffectParams
		Speed=5500.000000
		MaxSpeed=14000.000000
		AccelSpeed=100000.000000
		Damage=62
        HeadMult=2.5
        LimbMult=0.75
		MaxDamageGainFactor=0.6
		DamageGainStartTime=0.05
		DamageGainEndTime=0.25
	End Object

	Begin Object Class=FireParams Name=TacticalFastPrimaryFireParams
		FireInterval=0.170000
		AmmoPerFire=3
		FireAnim="Fire2"
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'TacticalFastPrimaryEffectParams'
	End Object
	
	//=================================================================
	// PRIMARY FIRE - Bomb
	//=================================================================	
	
	Begin Object Class=XOXOParams_BombPrimaryEffect Name=TacticalBombPrimaryEffectParams
		AccelSpeed=0.000000
		Damage=80
		DamageRadius=768.000000
		MaxDamageGainFactor=0
		DamageGainStartTime=0
		DamageGainEndTime=0
		Chaos=0.250000
	End Object

	Begin Object Class=FireParams Name=TacticalBombPrimaryFireParams
		FireInterval=1.350000
		AmmoPerFire=35
		FireAnim="Fire"
		FireEndAnim=	
		TargetState="Bomb"
	FireEffectParams(0)=ProjectileEffectParams'TacticalBombPrimaryEffectParams'
	End Object
	
	//=================================================================
	// PRIMARY FIRE - Shockwave
	//=================================================================	
	
	Begin Object Class=XOXOParams_LustPrimaryEffect Name=TacticalLustPrimaryEffectParams
		//DamageRadius=1024.000000
		HeadMult=1
		LimbMult=1
		//DamageType=Class'BWBP_OP_Pro.DTXOXOShockwave'
	End Object

	Begin Object Class=FireParams Name=TacticalLustPrimaryFireParams
		FireInterval=0.900000
		AmmoPerFire=10
		FireAnim="LustWave"
		FireEndAnim=	
		TargetState="Shockwave"
	FireEffectParams(0)=ProjectileEffectParams'TacticalLustPrimaryEffectParams'
	End Object
	
	//=================================================================
	// PRIMARY FIRE - Nuke
	//=================================================================	

	Begin Object Class=XOXOParams_NukePrimaryEffect Name=TacticalNukePrimaryEffectParams
		Speed=2500.000000
		Damage=350
		DamageRadius=2048.000000
		//MaxDamageGainFactor=0.6
		//DamageGainStartTime=0.05
		//DamageGainEndTime=0.25
	End Object

	Begin Object Class=FireParams Name=TacticalNukePrimaryFireParams
		FireInterval=0.5
		AmmoPerFire=1
		FireAnim="Fire"
		FireEndAnim=	
		TargetState="Sexplosion"
	FireEffectParams(0)=ProjectileEffectParams'TacticalNukePrimaryEffectParams'
	End Object
	
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	Begin Object Class=XOXOParams_SecondaryEffect Name=TacticalSecondaryEffectParams
		Damage=15
        HeadMult=2.5
        LimbMult=0.75
	End Object

	Begin Object Class=FireParams Name=TacticalSecondaryFireParams
		FireInterval=0.070000
		FireAnim="SecFireLoop"
		FireEndAnim="SecFireEnd"	
	FireEffectParams(0)=InstantEffectParams'TacticalSecondaryEffectParams'
	End Object
	
	//=================================================================
	// RECOIL
	//=================================================================
	
	Begin Object Class=RecoilParams Name=TacticalFastRecoilParams
		ViewBindFactor=0.35
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.200000,OutVal=0.045000),(InVal=0.300000,OutVal=0.150000),(InVal=0.600000,OutVal=0.210000),(InVal=0.700000,OutVal=0.150000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.070000),(InVal=0.200000,OutVal=0.200000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.050000
		YRandFactor=0.050000
		ClimbTime=0.04
		DeclineDelay=0.250000
		DeclineTime=1.500000
		CrouchMultiplier=1
		HipMultiplier=1.25
		MaxMoveMultiplier=2.5
	End Object

	Begin Object Class=RecoilParams Name=TacticalBombRecoilParams
		ViewBindFactor=0.35
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.200000,OutVal=0.045000),(InVal=0.300000,OutVal=0.150000),(InVal=0.600000,OutVal=0.210000),(InVal=0.700000,OutVal=0.150000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.070000),(InVal=0.200000,OutVal=0.200000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.8
		YRandFactor=1.5
		ClimbTime=0.06
		DeclineDelay=0.8
		DeclineTime=1.500000
		CrouchMultiplier=1
		HipMultiplier=1.25
		MaxMoveMultiplier=2.5
	End Object

	Begin Object Class=RecoilParams Name=TacticalLustRecoilParams
		ViewBindFactor=0.35
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.200000,OutVal=0.045000),(InVal=0.300000,OutVal=0.150000),(InVal=0.600000,OutVal=0.210000),(InVal=0.700000,OutVal=0.150000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.070000),(InVal=0.200000,OutVal=0.200000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.050000
		YRandFactor=0.050000
		ClimbTime=0.06
		DeclineDelay=0.250000
		DeclineTime=1.500000
		CrouchMultiplier=1
		HipMultiplier=1.25
		MaxMoveMultiplier=2.5
	End Object

	Begin Object Class=RecoilParams Name=TacticalNukeRecoilParams
		ViewBindFactor=0.35
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.030000),(InVal=0.200000,OutVal=0.045000),(InVal=0.300000,OutVal=0.150000),(InVal=0.600000,OutVal=0.210000),(InVal=0.700000,OutVal=0.150000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.070000),(InVal=0.200000,OutVal=0.200000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.8
		YRandFactor=1.5
		ClimbTime=0.08
		DeclineDelay=0.8
		DeclineTime=1.500000
		CrouchMultiplier=1
		HipMultiplier=1.25
		MaxMoveMultiplier=2.5
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalFastAimParams
		ADSViewBindFactor=0
    	AimSpread=(Min=256,Max=1024)
        ADSMultiplier=0.7
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=1.250000
        ChaosSpeedThreshold=300
	End Object

	Begin Object Class=AimParams Name=TacticalBombAimParams
		ADSViewBindFactor=0
		AimSpread=(Min=512,Max=2048)
        ADSMultiplier=0.2
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=1.250000
        ChaosSpeedThreshold=300
	End Object
	
	Begin Object Class=AimParams Name=TacticalLustAimParams
		ADSViewBindFactor=0
		AimSpread=(Min=512,Max=2048)
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=1.250000
        ChaosSpeedThreshold=300
	End Object
	
	Begin Object Class=AimParams Name=TacticalNukeAimParams
		ADSViewBindFactor=0
		AimSpread=(Min=512,Max=2048)
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=1.250000
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=WeaponParams Name=TacticalParams
		InventorySize=6
		SightMoveSpeedFactor=0.6
		SightingTime=0.35
		SightPivot=(Pitch=768)
		DisplaceDurationMult=1
		MagAmmo=70
		WeaponModes(0)=(ModeName="Rapid Fire",ModeID="WM_FullAuto")
		WeaponModes(1)=(ModeName="Bomb",ModeID="WM_FullAuto",RecoilParamsIndex=1,AimParamsIndex=1)
		WeaponModes(2)=(ModeName="Lust Shockwave",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(3)=(ModeName="Sexplosion",bUnavailable=True,ModeID="WM_SemiAuto",Value=1.000000)
		FireParams(0)=FireParams'TacticalFastPrimaryFireParams'
		FireParams(1)=FireParams'TacticalBombPrimaryFireParams'
		FireParams(2)=FireParams'TacticalLustPrimaryFireParams'
		FireParams(3)=FireParams'TacticalNukePrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
		RecoilParams(0)=RecoilParams'TacticalFastRecoilParams'
		RecoilParams(1)=RecoilParams'TacticalBombRecoilParams'
		RecoilParams(2)=RecoilParams'TacticalLustRecoilParams'
		RecoilParams(3)=RecoilParams'TacticalNukeRecoilParams'
		AimParams(0)=AimParams'TacticalFastAimParams'
		AimParams(1)=AimParams'TacticalBombAimParams'
		AimParams(2)=AimParams'TacticalLustAimParams'
		AimParams(3)=AimParams'TacticalNukeAimParams'
    End Object 
    Layouts(0)=WeaponParams'TacticalParams'
	
	//Camos =====================================
}