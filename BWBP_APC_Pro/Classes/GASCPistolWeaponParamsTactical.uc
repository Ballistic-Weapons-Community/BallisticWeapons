class GASCPistolWeaponParamsTactical extends BallisticWeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=GASCPistolParams_PrimaryEffect Name=TacticalPrimaryEffectParams
		TraceRange=(Min=4000.000000,Max=4000.000000)
        DecayRange=(Min=788,Max=2363) // 15-45m
		Inaccuracy=(X=128,Y=128)
		RangeAtten=0.5
        HeadMult=3.5
        LimbMult=0.75
        PenetrationEnergy=16
		Recoil=700.000000
		Chaos=0.060000
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=0.200000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1.450000	
	FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams'
	End Object
	
	//Burst
	Begin Object Class=GASCPistolParams_PrimaryBurstEffect Name=TacticalPrimaryBurstEffectParams
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParamsBurst
		FireInterval=0.095000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1.450000	
	FireEffectParams(0)=InstantEffectParams'TacticalPrimaryBurstEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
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

	Begin Object Class=AimParams Name=TacticalAimParams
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
	
	Begin Object Class=GASCPistolParams_Layout Name=TacticalParams
		WeaponModes(0)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Burst of Four",ModeID="WM_BigBurst",Value=4.000000)
		WeaponModes(2)=(ModeName="Semi-Auto",ModeID="WM_BigBurst",Value=5.000000,bUnavailable=True)
		WeaponModes(3)=(ModeName="Full Auto",ModeID="WM_FullAuto",bUnavailable=True)
		InitialWeaponMode=1
		ViewOffset=(X=4.000000,Y=10.000000,Z=-7.000000)
		WeaponName="GP-X22 10mm Incendiary Pistol"
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		FireParams(1)=FireParams'TacticalPrimaryFireParamsBurst'
	End Object
	Layouts(0)=WeaponParams'TacticalParams'


}