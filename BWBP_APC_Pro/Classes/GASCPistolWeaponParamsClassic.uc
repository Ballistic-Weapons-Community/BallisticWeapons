class GASCPistolWeaponParamsClassic extends BallisticWeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=GASCPistolParams_PrimaryEffect Name=ClassicPrimaryEffectParams
		TraceRange=(Min=4000.000000,Max=5000.000000)
		RangeAtten=0.200000
		HeadMult=2.3
		LimbMult=0.6
		PenetrationEnergy=24.000000
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		Recoil=32.000000
		Chaos=0.100000
		Inaccuracy=(X=256,Y=256)
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.095000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1.450000	
	FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		ViewBindFactor=0.6
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.05),(InVal=0.400000,OutVal=0.10000),(InVal=0.5500000,OutVal=0.120000),(InVal=0.800000,OutVal=0.15000),(InVal=1.000000,OutVal=0.100000)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.170000),(InVal=0.400000,OutVal=0.420000),(InVal=0.600000,OutVal=0.650000),(InVal=0.800000,OutVal=0.800000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.15000
		YRandFactor=0.3000
		MaxRecoil=1024
		DeclineTime=0.5
		DeclineDelay=0.35000
		CrouchMultiplier=0.800000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams
		ViewBindFactor=None
		AimSpread=(Min=512,Max=1024)
		ADSMultiplier=0.200000
		SprintOffset=(Pitch=-3000,Yaw=-4000)
		AimAdjustTime=0.400000
		ChaosDeclineTime=0.800000
		ChaosSpeedThreshold=1200.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=GASCPistolParams_Layout Name=ClassicParams
		WeaponModes(0)=(ModeName="Burst of Four",ModeID="WM_Burst",Value=4.000000,bUnavailable=True)
		WeaponModes(1)=(bUnavailable=True)
		WeaponModes(2)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(3)=(ModeName="Full Auto",ModeID="WM_FullAuto")
		InitialWeaponMode=3
		ViewOffset=(X=4.00000,Y=10.000000,Z=-8.00000)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
	End Object
	Layouts(0)=WeaponParams'ClassicParams'


}