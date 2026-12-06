class SK410WeaponParamsTactical extends SK410WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
    Begin Object Class=SK410Params_PrimaryEffect Name=TacticalPrimaryEffectParams
        TraceRange=(Min=2048.000000,Max=2048.000000)
        DecayRange=(Min=788,Max=1838)
        RangeAtten=0.35
        TraceCount=10
        Damage=14
        HeadMult=1.75
        LimbMult=0.85
        FlashScaleFactor=0.5
        Recoil=1024.000000
        Chaos=0.400000
        WarnTargetPct=0.5
		Inaccuracy=(X=256,Y=256)
    End Object

    Begin Object Class=FireParams Name=TacticalPrimaryFireParams
        FireInterval=0.225000
        FireEndAnim=
        AimedFireAnim="SightFire"
        FireAnimRate=1.750000	
        FireEffectParams(0)=ShotgunEffectParams'TacticalPrimaryEffectParams'
    End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	

    Begin Object Class=SK410Params_SecondaryEffect Name=TacticalSecondaryEffectParams
        Speed=5000.000000
        Damage=80
		PushbackForce=180.000000
        Recoil=1024.000000
        FireSound=(Sound=Sound'BWBP_SKC_Sounds.M781.M781-FireFRAG',Volume=1.300000)
    End Object

    Begin Object Class=FireParams Name=TacticalSecondaryFireParams
        FireInterval=0.650000
        FireEndAnim=
        AimedFireAnim="SightFire"
        FireAnimRate=1.250000	
        FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryEffectParams'
    End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

    Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.15
		ADSViewBindFactor=0.5
		EscapeMultiplier=1.3
        XCurve=(Points=(,(InVal=0.200000,OutVal=0.020000),(InVal=0.400000,OutVal=0.060000),(InVal=0.600000,OutVal=0.07000),(InVal=0.750000,OutVal=0.120000),(InVal=1.000000,OutVal=0.16)))
        YCurve=(Points=(,(InVal=0.5,OutVal=0.400000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.15
		YRandFactor=0.15
		MaxRecoil=8192
		ClimbTime=0.05
		DeclineDelay=0.25
        DeclineTime=0.35
		CrouchMultiplier=1
		HipMultiplier=1.25
		MaxMoveMultiplier=2
    End Object

	//=================================================================
	// AIM
	//=================================================================

    Begin Object Class=AimParams Name=TacticalAimParams
		ADSViewBindFactor=0
		SprintOffset=(Pitch=-2048,Yaw=-1024)
        ChaosSpeedThreshold=300
    End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=SK410Params_Layout Name=TacticalParams
		//Layout core
		//Attachments
		//Function
		SightMoveSpeedFactor=0.6
		SightingTime=0.3
		DisplaceDurationMult=0.75
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 
	
	Begin Object Class=SK410Params_Layout Name=TacticalParams_RDS
		//Layout core
		Weight=10
		LayoutName="Red Dot Sight"
		//Attachments
        WeaponBoneScales(0)=(BoneName="RDS",Slot=7,Scale=1f)
		SightOffset=(X=0.00,Y=0.01,Z=2.40)
		//Function
		SightMoveSpeedFactor=0.6
		SightingTime=0.3
		DisplaceDurationMult=0.75
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'TacticalParams'
    Layouts(1)=WeaponParams'TacticalParams_RDS'
	
	//Camos ====================================
}