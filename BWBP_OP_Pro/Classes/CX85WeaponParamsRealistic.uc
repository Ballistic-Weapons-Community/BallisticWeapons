class CX85WeaponParamsRealistic extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//15mm Cryon Seeker Spikes
	Begin Object Class=CX85Params_PrimaryEffect_projectile Name=RealisticPrimaryEffectParams
		Damage=50
		Recoil=376.000000
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams
		FireInterval=0.150000
		FireAnim="Fire"
		FireEndAnim=
		FireAnimRate=1.000000	
		TargetState="SeekerFlechette"
		FireEffectParams(0)=ProjectileEffectParams'RealisticPrimaryEffectParams'
	End Object
		
	//5.56mm mod
	Begin Object Class=CX85Params_PrimaryEffect_instant Name=RealisticPrimaryEffectParams_556
		TraceRange=(Min=12000.000000,Max=15000.000000)
        DecayRange=(Min=1575,Max=4725) // 30-90m
		RangeAtten=0.5
		Damage=34 // 5.56mm
        HeadMult=3.25
        LimbMult=0.75
		PenetrateForce=180
		Inaccuracy=(X=48,Y=48)
		MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter'
		FlashScaleFactor=1.6
		Recoil=180
		Chaos=0.03
		FireSound=(Sound=Sound'BWBP_OP_Sounds.CX61.CX61-Fire',Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams_556
		FireInterval=0.08000
		FireAnim="Fire"
		FireEndAnim=
		FireAnimRate=1.200000
		FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams_556'
	End Object
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=CX85Params_SecondaryEffect Name=RealisticSecondaryEffectParams
		RangeAtten=0.350000
		PenetrateForce=0
		bPenetrate=False
		FireSound=(Sound=Sound'AssaultSounds.PD97.TargetCycle01',Volume=1.250000)
	End Object

	Begin Object Class=CX85Params_SecondaryFire Name=RealisticSecondaryFireParams
		FireInterval=0.300000
		FireEffectParams(0)=InstantEffectParams'RealisticSecondaryEffectParams'
	End Object

	//Smart linked darts
	Begin Object Class=CX85Params_SecondaryFire Name=RealisticSecondaryFireParams_Smart
		FireInterval=0.750000
		FireEffectParams(0)=InstantEffectParams'RealisticSecondaryEffectParams'
	End Object

	//=================================================================
	// RECOIL
	//=================================================================
	
	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		XCurve=(Points=(,(InVal=0.300000,OutVal=0.100000),(InVal=0.600000,OutVal=0.200000),(InVal=1.000000,OutVal=-0.200000)))
		YCurve=(Points=(,(InVal=0.500000,OutVal=0.200000),(InVal=0.600000,OutVal=0.250000),(InVal=0.800000,OutVal=0.350000),(InVal=1.000000,OutVal=0.300000)))
		XRandFactor=0.35000
		YRandFactor=0.35000
		PitchFactor=0.500000
		YawFactor=0.300000
		MaxRecoil=4096.000000
		DeclineTime=2.000000
		DeclineDelay=0.165000
		ViewBindFactor=0.350000
		HipMultiplier=1.000000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=32,Max=2772)
		AimAdjustTime=0.800000
		CrouchMultiplier=0.500000
		ADSMultiplier=0.700000
		ViewBindFactor=0.100000
		ChaosDeclineTime=1.500000
		ChaosSpeedThreshold=525
		SprintChaos=0.450000
		SprintOffset=(Pitch=-3000,Yaw=-8000)
		JumpChaos=0.450000
		JumpOffset=(Pitch=-1024,Yaw=-1024)
		FallingChaos=0.450000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=WeaponParams Name=RealisticParams
		//Layout core
		LayoutName="Seeker Spikes"
		Weight=30
		//ADS
		SightMoveSpeedFactor=0.8
		SightingTime=0.750000
		//Attachments
		PlayerSpeedFactor=0.9
		PlayerJumpFactor=0.9
		InventorySize=8
		DisplaceDurationMult=1
		MagAmmo=32
		bMagPlusOne=True
        ZoomType=ZT_Logarithmic
		WeaponName="CX85 15mm Flechette Cannon"
        RecoilParams(0)=RecoilParams'RealisticRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_Smart'
    End Object 

	Begin Object Class=WeaponParams Name=RealisticParams_556
		//Layout core
		LayoutName="5.56mm Mod"
		Weight=30
		//ADS
		SightMoveSpeedFactor=0.8
		SightingTime=0.750000
		//Attachments
		PlayerSpeedFactor=0.9
		PlayerJumpFactor=0.9
		InventorySize=8
		DisplaceDurationMult=1
		MagAmmo=60
		bMagPlusOne=True
        ZoomType=ZT_Logarithmic
		WeaponName="CX85 5.56mm Modified Rifle"
        RecoilParams(0)=RecoilParams'RealisticRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams_556'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'RealisticParams'
    Layouts(1)=WeaponParams'RealisticParams_556'
}