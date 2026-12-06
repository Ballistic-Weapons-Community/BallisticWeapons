class M925WeaponParamsComp extends M925WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=M925Params_PrimaryEffect Name=ArenaPrimaryEffectParams
        DecayRange=(Min=3000,Max=7000)
		PenetrationEnergy=96
		RangeAtten=0.75
		Damage=62
        HeadMult=1.75
        LimbMult=0.85
		PushbackForce=128.000000
		MuzzleFlashClass=Class'BallisticProV55.M925FlashEmitter'
		Recoil=768.000000
		WarnTargetPct=0.200000
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.250000
		FireEndAnim=
		AimedFireAnim="AimedFire"	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object
	
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.250000
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.040000),(InVal=0.300000,OutVal=0.05000),(InVal=0.500000,OutVal=0.030000),(InVal=0.700000,OutVal=0.06000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.150000,OutVal=0.120000),(InVal=0.300000,OutVal=0.300000),(InVal=0.500000,OutVal=0.550000),(InVal=0.750000,OutVal=0.750000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.07
		YRandFactor=0.07
		MaxRecoil=8192.000000
		ClimbTime=0.1
		DeclineDelay=0.35000
		DeclineTime=1.25
		CrouchMultiplier=0.850000
		HipMultiplier=1.25
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		AimSpread=(Min=128,Max=1280)
		SprintOffset=(Pitch=-2000,Yaw=-6000)
		JumpOffset=(Pitch=-6000,Yaw=-4000)
        ADSMultiplier=0.75
		AimAdjustTime=0.400000
		ChaosDeclineTime=1.750000
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=WeaponParams Name=ArenaParams
		WeaponBoneScales(0)=(BoneName="M925RearIronSides",Slot=5,Scale=0f)
		CockAnimRate=1.250000
		ReloadAnimRate=1.250000
		//SightOffset=(X=-6.000000,Z=7.100000)
		DisplaceDurationMult=1.4
		PlayerSpeedFactor=0.9
		PlayerJumpFactor=0.9
		SightMoveSpeedFactor=0.7
		SightingTime=0.550000
		WeaponModes(0)=(ModeName="Auto",ModeID="WM_FullAuto")
		WeaponModes(1)=(ModeName="Semi",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(2)=(bUnavailable=True)
		MagAmmo=50
        InventorySize=6
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
    End Object 
    Layouts(0)=WeaponParams'ArenaParams'
	
	//Camos ==========================================
}