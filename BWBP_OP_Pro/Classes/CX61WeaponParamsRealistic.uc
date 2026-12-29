class CX61WeaponParamsRealistic extends CX61WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//15mm Cryon Spike
	Begin Object Class=CX61Params_PrimaryEffect_instant Name=RealisticPrimaryEffectParams
		TraceRange=(Min=9000.000000,Max=9000.000000)
		RangeAtten=0.350000
		Damage=85
		HeadMult=2.0
		LimbMult=0.6
		PenetrationEnergy=24.000000
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BWBP_SKC_Pro.VSKSilencedFlash'
		FlashScaleFactor=0.700000
		Recoil=768.000000
		Chaos=0.20000
		FireSound=(Sound=SoundGroup'BWBP_OP_Sounds.CX61.CX61-FireHeavy',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=CX61Params_PrimaryFire Name=RealisticPrimaryFireParams
		FireInterval=0.375000
		BurstFireRateFactor=0.4
		FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams'
	End Object
	
	//5.56mm modification
	Begin Object Class=CX61Params_PrimaryEffect_instant Name=RealisticPrimaryEffectParams_556mm
		TraceRange=(Min=5200.000000,Max=5200.000000) //5.56mm Short Barrel
		WaterTraceRange=5000.0
		RangeAtten=0.5
		DecayRange=(Min=1400.0,Max=5200.0)
		Damage=43.0
		HeadMult=2.0
		LimbMult=0.6
		PenetrationEnergy=24.000000
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		SpreadMode=FSM_Rectangle
		Recoil=180
	End Object

	Begin Object Class=CX61Params_PrimaryFire Name=RealisticPrimaryFireParams_556mm
		FireInterval=0.150000
		FireAnim="SightFire"
		FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams_556mm'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=FireEffectParams Name=RealisticSecondaryEffectParams
		Chaos=0.050000
		WarnTargetPct=0.200000
		FireSound=(Sound=Sound'BWBP_OP_Sounds.CX61.CX61-FlameLoopStart',Volume=0.600000,Slot=SLOT_Interact,bNoOverride=False)
	End Object
	
	Begin Object Class=FireParams Name=RealisticSecondaryFireParams
		FireInterval=0.090000
		AmmoPerFire=0
		FireAnim=
		TargetState="Flamer"
		FireEffectParams(0)=FireEffectParams'RealisticSecondaryEffectParams'
	End Object
	
	Begin Object Class=FireParams Name=RealisticSecondaryFireHealParams
		FireInterval=0.090000
		AmmoPerFire=0
		FireAnim=
		TargetState="HealGas"
		FireEffectParams(0)=FireEffectParams'RealisticSecondaryEffectParams'
	End Object

	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		ViewBindFactor=0.2
		XCurve=(Points=(,(InVal=0.200000,OutVal=-0.100000),(InVal=0.600000,OutVal=0.200000),(InVal=1.000000,OutVal=-0.300000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.1000),(InVal=0.200000,OutVal=0.19000),(InVal=0.400000,OutVal=0.360000),(InVal=0.60000,OutVal=0.400000),(InVal=0.80000,OutVal=0.500000),(InVal=1.000000,OutVal=0.5000000)))
		XRandFactor=0.35000
		YRandFactor=0.35000
		MaxRecoil=4096.000000
		DeclineTime=1.5
		DeclineDelay=0.150000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=680,Max=2560)
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.200000
		SprintChaos=0.400000
		SprintOffset=(Pitch=-3000,Yaw=-4000)
		JumpChaos=0.400000
		JumpOffSet=(Pitch=-5000,Yaw=-1000)
		FallingChaos=0.400000
		AimAdjustTime=0.400000
		ChaosDeclineTime=1.600000
		ChaosSpeedThreshold=550.000000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=CX61Params_Layout Name=RealisticParams
		//Layout core
		LayoutName="Cryon Spikes"
		Weight=10
		WeaponPrice=3200
		//ADS
		SightMoveSpeedFactor=0.5
		SightingTime=0.350000
		//Stats
		PlayerSpeedFactor=1
		PlayerJumpFactor=1
		WeaponModes(0)=(ModeName="Flamethrower",Value=2,ModeID="WM_BigBurst")
		WeaponModes(1)=(ModeName="Healing Gas",Value=2,ModeID="WM_BigBurst")
		MagAmmo=16
		bMagPlusOne=True
		WeaponName="CX61 15mm Flechette Rifle"
        RecoilParams(0)=RecoilParams'RealisticRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
		AltFireParams(1)=FireParams'RealisticSecondaryFireHealParams'
    End Object 

	Begin Object Class=CX61Params_Layout Name=RealisticParams_556mm
		//Layout core
		LayoutName="5.56mm Mod"
		WeaponPrice=3200
		//ADS
		SightMoveSpeedFactor=0.5
		SightingTime=0.350000
		//Stats
		PlayerSpeedFactor=1
		PlayerJumpFactor=1
		WeaponModes(0)=(ModeName="Flamethrower",ModeID="WM_FullAuto")
		WeaponModes(1)=(ModeName="Healing Gas",ModeID="WM_FullAuto")
		MagAmmo=30
		bMagPlusOne=True
		WeaponName="CX61 5.56mm Modified Rifle"
        RecoilParams(0)=RecoilParams'RealisticRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams_556mm'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
		AltFireParams(1)=FireParams'RealisticSecondaryFireHealParams'
    End Object 
	
    Layouts(0)=WeaponParams'RealisticParams'
    Layouts(1)=WeaponParams'RealisticParams_556mm'
	
	//Camos =====================================
}