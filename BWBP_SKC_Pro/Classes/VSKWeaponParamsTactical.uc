class VSKWeaponParamsTactical extends VSKWeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=VSKParams_PrimaryEffect Name=TacticalPrimaryEffectParams
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=0.400000
		BurstFireRateFactor=1.00
		//bCockAfterFire=True
		FireEndAnim=	
	FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		XCurve=(Points=(,(InVal=0.400000,OutVal=0.100000),(InVal=0.70000,OutVal=0.300000),(InVal=1.000000,OutVal=0.000000)))
		YCurve=(Points=(,(InVal=0.400000,OutVal=0.300000),(InVal=0.70000,OutVal=0.500000),(InVal=1.000000,OutVal=0.400000)))
		YawFactor=0.400000
		XRandFactor=0.35000
		YRandFactor=0.35000
		MaxRecoil=2048
		DeclineTime=0.600000
		DeclineDelay=0.100000
		ViewBindFactor=0.15
		ADSViewBindFactor=1.000000
		HipMultiplier=1.25
		MaxMoveMultiplier=2.5
		EscapeMultiplier=1.5
		ClimbTime=0.1
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		AimSpread=(Min=392,Max=1336)
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.075000
		SprintChaos=0.400000
		SprintOffSet=(Pitch=-1000,Yaw=-2048)
		ChaosDeclineTime=0.650000
		ChaosSpeedThreshold=300.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=TacticalParams
		InventorySize=6
		SightMoveSpeedFactor=0.500000
		MagAmmo=10
		bMagPlusOne=True
		//SightOffset=(X=-20.000000,Y=-1.250000,Z=31.000000)
		//ViewOffset=(X=10.000000,Y=15.000000,Z=-27.000000)
		SightPivot=(Pitch=600,Roll=-1024)
		ZoomType=ZT_Logarithmic
		WeaponModes(0)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Semi-Auto",bUnavailable=True)
		WeaponModes(2)=(ModeName="Semi-Auto",bUnavailable=True)
		WeaponName="VSK-421 7mm Tranq Rifle"
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
	End Object
	Layouts(0)=WeaponParams'TacticalParams'
	
	//Camos ==========================================
}