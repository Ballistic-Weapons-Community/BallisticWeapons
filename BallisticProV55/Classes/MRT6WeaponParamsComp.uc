class MRT6WeaponParamsComp extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
    Begin Object Class=MRT6Params_PrimaryEffect Name=ArenaPrimaryEffectParams
        TraceRange=(Min=2048.000000,Max=2048.000000)
        DecayRange=(Min=500,Max=2000)
        RangeAtten=0.2
        TraceCount=14
        Damage=12
		PushbackForce=1200.000000
        Recoil=2048.000000
        Chaos=0.450000
        BotRefireRate=0.7
        WarnTargetPct=0.75	
		Inaccuracy=(X=600,Y=378)
    End Object

    Begin Object Class=FireParams Name=ArenaPrimaryFireParams
        FireInterval=0.800000
        AmmoPerFire=2
        bCockAfterFire=True	
        FireEffectParams(0)=ShotgunEffectParams'ArenaPrimaryEffectParams'
    End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
    Begin Object Class=MRT6Params_SecondaryEffect Name=ArenaSecondaryEffectParams
        TraceRange=(Min=5000.000000,Max=5000.000000)
        DecayRange=(Min=500,Max=2000)
        RangeAtten=0.2
        TraceCount=7
        Damage=12
		PushbackForce=600.000000
        Recoil=1024.000000
        Chaos=0.200000
        BotRefireRate=0.7
        WarnTargetPct=0.5	
		Inaccuracy=(X=378,Y=378)
    End Object

    Begin Object Class=FireParams Name=ArenaSecondaryFireParams
        FireInterval=0.400000
        bCockAfterFire=True
        FireAnim="FireRight"	
        FireEffectParams(0)=ShotgunEffectParams'ArenaSecondaryEffectParams'
    End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

    Begin Object Class=RecoilParams Name=ArenaRecoilParams
        ViewBindFactor=0.5
        XCurve=(Points=(,(InVal=0.200000,OutVal=-0.100000),(InVal=0.300000,OutVal=-0.200000),(InVal=1.000000,OutVal=-0.300000)))
        YCurve=(Points=(,(InVal=0.300000,OutVal=0.500000),(InVal=1.000000,OutVal=1.000000)))
        XRandFactor=0.100000
        YRandFactor=0.200000
		ClimbTime=0.08
		DeclineDelay=0.25
        DeclineTime=0.750000
		CrouchMultiplier=1
		HipMultiplier=1.25
    End Object

	//=================================================================
	// AIM
	//=================================================================

    Begin Object Class=AimParams Name=ArenaAimParams
        JumpChaos=1.000000
        AimSpread=(Min=0,Max=0)
        ChaosDeclineTime=0.320000
    End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=WeaponParams Name=ArenaParams
        SightPivot=(Pitch=768)
		//SightOffset=(X=-10.000000,Z=11.000000)		
		DisplaceDurationMult=0.33
		ReloadAnimRate=1.250000
		CockAnimRate=1.250000
		SightingTime=0.25
		MagAmmo=8
        InventorySize=3
		SightMoveSpeedFactor=0.9
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 
    Layouts(0)=WeaponParams'ArenaParams'
}