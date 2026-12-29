class GASCPistolWeaponParamsRealistic extends BallisticWeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=GASCPistolParams_PrimaryEffect Name=RealisticPrimaryEffectParams
		TraceRange=(Min=900.000000,Max=4000.000000) //10mm Inc
		WaterTraceRange=4000.0
		DecayRange=(Min=0.0,Max=0.0)
		HeadMult=2.2
		LimbMult=0.6
		PenetrationEnergy=11.000000
		Recoil=700.000000
		Chaos=0.060000
		Inaccuracy=(X=16,Y=16)
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams
		FireInterval=0.200000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1.450000	
	FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams'
	End Object
	
	//Burst
	Begin Object Class=GASCPistolParams_PrimaryBurstEffect Name=RealisticPrimaryBurstEffectParams
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParamsBurst
		FireInterval=0.095000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1.450000	
	FireEffectParams(0)=InstantEffectParams'RealisticPrimaryBurstEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		XCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		YCurve=(Points=(,(InVal=1.000000,OutVal=0.700000)))
		XRandFactor=1.00000
		YRandFactor=1.00000
		PitchFactor=0.100000
		YawFactor=0.100000
		MaxRecoil=2048
		DeclineTime=0.5
		DeclineDelay=0.00000
		ViewBindFactor=0.1
		ADSViewBindFactor=0.1
		CrouchMultiplier=0.800000
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=768,Max=1280)
		ViewBindFactor=0.05
		ADSMultiplier=0.700000
		SprintOffset=(Pitch=-3000,Yaw=-4000)
		SprintChaos=0.400000
		AimDamageThreshold=300.000000
		ChaosDeclineTime=0.650000
		ChaosSpeedThreshold=600.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=GASCPistolParams_Layout Name=RealisticParams
		bMagPlusOne=True
		WeaponModes(0)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Burst of Four",ModeID="WM_BigBurst",Value=4.000000)
		WeaponModes(2)=(ModeName="Semi-Auto",ModeID="WM_BigBurst",Value=5.000000,bUnavailable=True)
		WeaponModes(3)=(ModeName="Full Auto",ModeID="WM_FullAuto",bUnavailable=True)
		InitialWeaponMode=1
		ViewOffset=(X=4.000000,Y=10.000000,Z=-7.000000)
		WeaponName="GP-X22 10mm Incendiary Pistol"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		FireParams(1)=FireParams'RealisticPrimaryFireParamsBurst'
	End Object
	Layouts(0)=WeaponParams'RealisticParams'


}