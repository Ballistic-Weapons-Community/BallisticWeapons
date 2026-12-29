class SK410WeaponParamsComp extends SK410WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
    Begin Object Class=SK410Params_PrimaryEffect Name=ArenaPrimaryEffectParams
        TraceRange=(Min=2048.000000,Max=2048.000000)
        DecayRange=(Min=788,Max=1838)
        RangeAtten=0.350000
        TraceCount=7
        Damage=11
        FlashScaleFactor=0.400000
        Recoil=1024.000000
        Chaos=0.400000
        WarnTargetPct=0.500000
		Inaccuracy=(X=256,Y=256)
    End Object

    Begin Object Class=FireParams Name=ArenaPrimaryFireParams
        FireInterval=0.225000
        FireEndAnim=
        AimedFireAnim="SightFire"
        FireAnimRate=1.750000	
        FireEffectParams(0)=ShotgunEffectParams'ArenaPrimaryEffectParams'
    End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	

    Begin Object Class=SK410Params_SecondaryEffect Name=ArenaSecondaryEffectParams
        Speed=8000.000000
        Damage=75
		PushbackForce=180.000000
        Recoil=1024.000000
        FireSound=(Sound=Sound'BWBP_SKC_Sounds.M781.M781-FireFRAG',Volume=1.300000)
    End Object

    Begin Object Class=FireParams Name=ArenaSecondaryFireParams
        FireInterval=0.650000
        FireEndAnim=
        AimedFireAnim="SightFire"
        FireAnimRate=1.250000	
        FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams'
    End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

    Begin Object Class=RecoilParams Name=ArenaRecoilParams
        ViewBindFactor=0.65
        XCurve=(Points=(,(InVal=0.200000,OutVal=0.020000),(InVal=0.400000,OutVal=0.060000),(InVal=0.600000,OutVal=0.07000),(InVal=0.750000,OutVal=0.120000),(InVal=1.000000,OutVal=0.16)))
        YCurve=(Points=(,(InVal=0.500000,OutVal=0.400000),(InVal=1.000000,OutVal=1.000000)))
        YRandFactor=0.05
        XRandFactor=0.05
		MaxRecoil=8192
		ClimbTime=0.05
		DeclineDelay=0.25
        DeclineTime=0.35
		CrouchMultiplier=1
		HipMultiplier=1.25
    End Object

	//=================================================================
	// AIM
	//=================================================================

    Begin Object Class=AimParams Name=ArenaAimParams
		SprintOffset=(Pitch=-2048,Yaw=-2048)
        ChaosSpeedThreshold=300
    End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=SK410Params_Layout Name=ArenaParams
		//Layout core
		//Attachments
		//Function
		CockAnimRate=1.250000
    	ReloadAnimRate=1.250000
		PlayerJumpFactor=1.000000
		SightMoveSpeedFactor=0.9
		SightingTime=0.250000
		DisplaceDurationMult=0.75
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 
	
	Begin Object Class=SK410Params_Layout Name=ArenaParams_RDS
		//Layout core
		Weight=10
		LayoutName="Red Dot Sight"
		//Attachments
        WeaponBoneScales(0)=(BoneName="RDS",Slot=7,Scale=1f)
		SightOffset=(X=0.00,Y=0.01,Z=2.40)
		//Function
		CockAnimRate=1.250000
    	ReloadAnimRate=1.250000		
		PlayerJumpFactor=1.000000
		SightMoveSpeedFactor=0.9
		SightingTime=0.250000
		DisplaceDurationMult=0.75
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'ArenaParams' //Standard
    Layouts(1)=WeaponParams'ArenaParams_RDS'
	
	//Camos ====================================
}