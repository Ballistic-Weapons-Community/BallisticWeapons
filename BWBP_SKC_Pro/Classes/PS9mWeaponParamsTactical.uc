class PS9mWeaponParamsTactical extends PS9mWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=PS9mParams_PrimaryEffect Name=TacticalPrimaryEffectParams
		TraceRange=(Min=3000.000000,Max=3000.000000)
		Inaccuracy=(X=128,Y=128)
		Damage=10
		LimbMult=1
		FlashScaleFactor=0.300000
		Recoil=96.000000
		Chaos=0.050000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.Stealth.Stealth-Fire',Volume=1.00,Radius=16,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=0.075000
		FireAnimRate=3
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams'
	End Object
	
	//Neurotoxin
	Begin Object Class=PS9mParams_PrimaryEffect Name=TacticalPrimaryEffectParams_Tox
		TraceRange=(Min=3000.000000,Max=3000.000000)
		Inaccuracy=(X=128,Y=128)
		Damage=10
		LimbMult=1
		FlashScaleFactor=0.300000
		Recoil=96.000000
		Chaos=0.050000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.Stealth.Stealth-FireAlt',Volume=1.4,Radius=16,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_Tox
		FireInterval=0.12
		FireAnimRate=1.5
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams_Tox'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=PS9mParams_SecondaryEffect Name=TacticalSecondaryEffectParams
		Damage=20
	End Object

	Begin Object Class=FireParams Name=TacticalSecondaryFireParams
		FireInterval=0.600000
		AmmoPerFire=0
		FireAnim="DartFire"	
		FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.15
		ADSViewBindFactor=0.5
		EscapeMultiplier=1.1
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000,OutVal=0.000000),(InVal=0.50000,OutVal=0.120000),,(InVal=0.7000,OutVal=-0.010000),(InVal=1.000000,OutVal=0.000000)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.200000),(InVal=0.4500000,OutVal=0.40000),(InVal=0.600000,OutVal=0.600000),(InVal=0.800000,OutVal=0.900000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.1
		YRandFactor=0.1
		ClimbTime=0.04
		CrouchMultiplier=1
		HipMultiplier=1
		MaxMoveMultiplier=1.25
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		ADSViewBindFactor=0
		ADSMultiplier=0.35
		AimAdjustTime=0.5
		SprintOffset=(Pitch=-1000,Yaw=-2048)
		ChaosDeclineTime=0.450000
		AimSpread=(Min=128,Max=512)
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

    Begin Object Class=WeaponParams Name=TacticalParams
		//Layout
		LayoutName="Poison Auto"
		Weight=2
		//Stats
		MagAmmo=10
		InventorySize=2
        SightingTime=0.15
        SightMoveSpeedFactor=0.6
        DisplaceDurationMult=0.5
		bDualBlocked=True
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 

    Begin Object Class=WeaponParams Name=TacticalParams_Tox
		//Layout
		LayoutName="Neurotoxin"
		LayoutTags="tox"
		Weight=10
		//Stats
		MagAmmo=10
		InventorySize=2
        SightingTime=0.15
        SightMoveSpeedFactor=0.6
        DisplaceDurationMult=0.5
		bDualBlocked=True
		WeaponModes(0)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Rapid Burst",ModeID="WM_BigBurst",Value=2.000000,bUnavailable=True)
		WeaponModes(2)=(ModeName="Full Auto",ModeID="WM_FullAuto",bUnavailable=True)
		InitialWeaponMode=0
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_Tox'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'TacticalParams'
    Layouts(1)=WeaponParams'TacticalParams_Tox'
	
	//Camos =====================================
}