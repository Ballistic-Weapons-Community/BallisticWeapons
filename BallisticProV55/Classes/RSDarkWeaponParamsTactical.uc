class RSDarkWeaponParamsTactical extends RSDarkWeaponParams;

defaultproperties
{
	//=================================================================
    // PRIMARY FIRE
    //=================================================================	

    Begin Object Class=ProjectileEffectParams Name=TacticalBoltEffectParams
    	MuzzleFlashClass=Class'BallisticProV55.RSDarkSlowMuzzleFlash'
    	SpawnOffset=(X=40.000000,Y=8.000000,Z=-10.000000)
        Speed=5500
        AccelSpeed=100000
        MaxSpeed=14000
        Damage=135
        HeadMult=2.5
        LimbMult=0.75
		DamageRadius=128
		MomentumTransfer=10000
    	Recoil=512.000000
	    Chaos=0.250000
        FireSound=(Sound=Sound'BW_Core_WeaponSound.DarkStar.Dark-Fire',Slot=SLOT_Interact,bNoOverride=False)
	    ProjectileClass=Class'BallisticProV55.RSDarkProjectile'
        WarnTargetPct=0.200000
    End Object

    Begin Object Class=FireParams Name=TacticalBoltFireParams
		AmmoPerFire=5
	    FireEndAnim=
        AimedFireAnim=
	    FireInterval=1.350000
        FireEffectParams(0)=ProjectileEffectParams'TacticalBoltEffectParams'
    End Object	
	
	Begin Object Class=ProjectileEffectParams Name=TacticalFastEffectParams
    	MuzzleFlashClass=Class'BallisticProV55.RSDarkFastMuzzleFlash'
    	SpawnOffset=(X=40.000000,Y=8.000000,Z=-10.000000)
        Speed=5500
        AccelSpeed=100000
        MaxSpeed=14000
        Damage=60
        HeadMult=2.5
        LimbMult=0.75
		DamageRadius=0
		MomentumTransfer=100
    	Recoil=96.000000
	    Chaos=0.090000
        FireSound=(Sound=Sound'BW_Core_WeaponSound.DarkStar.Dark-Fire2',Slot=SLOT_Interact,bNoOverride=False)
	    ProjectileClass=Class'BallisticProV55.RSDarkFastProjectile'
        WarnTargetPct=0.200000
    End Object

    Begin Object Class=FireParams Name=TacticalFastFireParams
		AmmoPerFire=1
		FireAnim="Fire2"
	    FireEndAnim=
        AimedFireAnim=
	    FireInterval=0.145000
        FireEffectParams(0)=ProjectileEffectParams'TacticalFastEffectParams'
    End Object	
	
	Begin Object Class=RSDarkParams_FlameEffect Name=TacticalFlameEffectParams
    	MuzzleFlashClass=Class'BallisticProV55.RSDarkSlowMuzzleFlash'
        Speed=3000.000000
        MaxSpeed=3000.000000
	    Chaos=0.060000
    End Object

    Begin Object Class=FireParams Name=TacticalFlameFireParams
		TargetState="DarkFlamer"
		AmmoPerFire=1
		FireLoopAnim="SecFireLoop"
	    FireEndAnim="SecFireEnd"
        AimedFireAnim=
	    FireInterval=0.100000
        FireEffectParams(0)=ProjectileEffectParams'TacticalFlameEffectParams'
    End Object  

	Begin Object Class=RSDarkParams_ConeEffect Name=TacticalConeEffectParams
    	MuzzleFlashClass=Class'BallisticProV55.RSDarkFastMuzzleFlash'
    End Object

    Begin Object Class=FireParams Name=TacticalConeFireParams
		TargetState="Immolate"
		AmmoPerFire=1
		FireLoopAnim="SecFireLoop"
		FireEndAnim="SecFireEnd"
	    FireInterval=0.100000
        FireEffectParams(0)=ProjectileEffectParams'TacticalConeEffectParams'
    End Object     

	Begin Object Class=RSDarkParams_BombEffect Name=TacticalBombEffectParams
    	MuzzleFlashClass=Class'BallisticProV55.RSDarkFastMuzzleFlash'
        Damage=150.000000
		DamageRadius=378.000000
    	Recoil=1024.000000
	    Chaos=0.150000
    End Object

    Begin Object Class=FireParams Name=TacticalBombFireParams
		TargetState="Fireball"
		AmmoPerFire=4
		FireAnim="Fire"
        AimedFireAnim=
	    FireInterval=0.800000
        FireEffectParams(0)=ProjectileEffectParams'TacticalBombEffectParams'
    End Object

    //=================================================================
    // SECONDARY FIRE
    //=================================================================	

	Begin Object Class=RSDarkParams_SecondaryEffect Name=TacticalSecondaryEffectParams
	End Object
	
	Begin Object Class=FireParams Name=TacticalSecondaryFireParams
		FireInterval=0.100000
		AmmoPerFire=1
		FireAnim="SawStart"
		FireEndAnim="SawEnd"
		FireEffectParams(0)=MeleeEffectParams'TacticalSecondaryEffectParams'
	End Object

	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalBoltRecoilParams
		ViewBindFactor=0.3
     	XCurve=(Points=(,(InVal=0.100000,OutVal=0.060000),(InVal=0.200000,OutVal=0.080000),(InVal=0.300000,OutVal=0.180000),(InVal=0.600000,OutVal=0.240000),(InVal=0.700000,OutVal=0.30000),(InVal=1.000000,OutVal=0.35)))
     	YCurve=(Points=(,(InVal=0.100000,OutVal=0.050000),(InVal=0.200000,OutVal=0.200000),(InVal=0.300000,OutVal=0.300000),(InVal=0.600000,OutVal=0.600000),(InVal=0.700000,OutVal=0.700000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.8
		YRandFactor=0.8
		ClimbTime=0.06
		DeclineDelay=0.8
		DeclineTime=0.75
		CrouchMultiplier=1
		HipMultiplier=1.5
		MaxMoveMultiplier=2.5
	End Object
 
	Begin Object Class=RecoilParams Name=TacticalFastRecoilParams
		ViewBindFactor=0.5
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.060000),(InVal=0.200000,OutVal=0.080000),(InVal=0.300000,OutVal=0.180000),(InVal=0.600000,OutVal=0.240000),(InVal=0.700000,OutVal=0.30000),(InVal=1.000000,OutVal=0.35)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.050000),(InVal=0.200000,OutVal=0.200000),(InVal=0.300000,OutVal=0.300000),(InVal=0.600000,OutVal=0.600000),(InVal=0.700000,OutVal=0.700000),(InVal=1.000000,OutVal=1.000000)))
	    XRandFactor=0.05
		YRandFactor=0.05
		ClimbTime=0.04
		DeclineDelay=0.25
		DeclineTime=0.75
		CrouchMultiplier=1
		HipMultiplier=1.25
		MaxMoveMultiplier=2.5
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		ADSViewBindFactor=0
        AimSpread=(Min=256,Max=768)
		AimAdjustTime=0.600000
        ADSMultiplier=0.35
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=1.250000
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================

	Begin Object Class=WeaponParams Name=TacticalParams
		SightingTime=0.35
        SightMoveSpeedFactor=0.6
        DisplaceDurationMult=0.75
		MagAmmo=24
        InventorySize=5
		WeaponModes(0)=(ModeName="Bolt",ModeID="WM_FullAuto")
		WeaponModes(1)=(ModeName="Rapid Fire",ModeID="WM_FullAuto")
		WeaponModes(2)=(ModeName="Flame",ModeID="WM_FullAuto",RecoilParamsIndex=1)
		WeaponModes(3)=(ModeName="Cone Immolation",ModeID="WM_FullAuto",bUnavailable=True,RecoilParamsIndex=1)
		WeaponModes(4)=(ModeName="Fire Bomb",ModeID="WM_FullAuto")
		RecoilParams(0)=RecoilParams'TacticalBoltRecoilParams'
		RecoilParams(1)=RecoilParams'TacticalFastRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalBoltFireParams'
		FireParams(1)=FireParams'TacticalFastFireParams'
		FireParams(2)=FireParams'TacticalFlameFireParams'
		FireParams(3)=FireParams'TacticalConeFireParams'
		FireParams(4)=FireParams'TacticalBombFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 
    Layouts(0)=WeaponParams'TacticalParams'
	
	//Camos ====================================
}