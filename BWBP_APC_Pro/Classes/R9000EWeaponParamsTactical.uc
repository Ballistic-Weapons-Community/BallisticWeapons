class R9000EWeaponParamsTactical extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY STANDARD FIRE
    //=================================================================	
	
	Begin Object Class=R9000EParams_PrimarySTDEffect Name=TacticalPrimarySTDEffectParams
        HeadMult=2
        LimbMult=0.85
	End Object

	Begin Object Class=FireParams Name=TacticalPrimarySTDFireParams
		FireInterval=0.95
		bCockAfterFire=True
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimarySTDEffectParams'
	End Object
	
	//=================================================================
    // PRIMARY INCENDIARY FIRE
    //=================================================================	
	
	Begin Object Class=R9000EParams_PrimaryINCEffect Name=TacticalPrimaryINCEffectParams
		Damage=95
        HeadMult=2
        LimbMult=0.85
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryINCFireParams
		FireInterval=0.95
		bCockAfterFire=True
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryINCEffectParams'
	End Object
	
	//=================================================================
    // PRIMARY RADIATION FIRE
    //=================================================================	
	
	Begin Object Class=R9000EParams_PrimaryRADEffect Name=TacticalPrimaryRADEffectParams
		Damage=95
        HeadMult=2
        LimbMult=0.85
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryRADFireParams
		FireInterval=0.95
		bCockAfterFire=True
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryRADEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=R9000EParams_Recoil Name=TacticalRecoilParams
        ClimbTime=0.08
		CrouchMultiplier=0.850000
		HipMultiplier=1.25
		MaxMoveMultiplier=2.5
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		ADSMultiplier=0.7 //Heavier than R78
		SprintOffSet=(Pitch=-1000,Yaw=-2048)
		AimAdjustTime=0.700000
		AimSpread=(Min=424,Max=1380)
		ChaosSpeedThreshold=300.000000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=TacticalParams
		ReloadAnimRate=1.250000
		SightOffset=(Y=-0.540000,Z=22.400000)
		SightingTime=0.5
		SightMoveSpeedFactor=0.35
		MagAmmo=6
        InventorySize=6
        ZoomType=ZT_Logarithmic
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimarySTDFireParams'
		FireParams(1)=FireParams'TacticalPrimaryINCFireParams'
		FireParams(2)=FireParams'TacticalPrimaryRADFireParams'
    End Object 
    Layouts(0)=WeaponParams'TacticalParams'
}