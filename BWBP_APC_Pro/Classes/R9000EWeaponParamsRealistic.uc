class R9000EWeaponParamsRealistic extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY STANDARD FIRE
    //=================================================================	
	
	Begin Object Class=R9000EParams_PrimarySTDEffect Name=RealisticPrimarySTDEffectParams
		Damage=140
		HeadMult=1.5f
		LimbMult=0.9f
	End Object

	Begin Object Class=FireParams Name=RealisticPrimarySTDFireParams
		FireInterval=0.95
		bCockAfterFire=True
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'RealisticPrimarySTDEffectParams'
	End Object
	
	//=================================================================
    // PRIMARY INCENDIARY FIRE
    //=================================================================	
	
	Begin Object Class=R9000EParams_PrimaryINCEffect Name=RealisticPrimaryINCEffectParams
		Damage=125
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryINCFireParams
		FireInterval=0.95
		bCockAfterFire=True
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'RealisticPrimaryINCEffectParams'
	End Object
	
	//=================================================================
    // PRIMARY RADIATION FIRE
    //=================================================================	
	
	Begin Object Class=R9000EParams_PrimaryRADEffect Name=RealisticPrimaryRADEffectParams
		Damage=120
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryRADFireParams
		FireInterval=0.95
		bCockAfterFire=True
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'RealisticPrimaryRADEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=R9000EParams_Recoil Name=RealisticRecoilParams
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		ADSMultiplier=0.25
		SprintOffSet=(Pitch=-1000,Yaw=-2048)
		AimAdjustTime=0.700000
		AimSpread=(Min=64,Max=512)
		ChaosSpeedThreshold=500.000000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=RealisticParams
		ReloadAnimRate=1.250000
		SightingTime=0.550000
		SightOffset=(Y=-0.540000,Z=22.400000)
		SightMoveSpeedFactor=0.8
		//ViewOffset=(X=12.000000,Y=7.000000,Z=-14.000000)
		bNeedCock=True
		MagAmmo=6
		bMagPlusOne=True
        InventorySize=7
        ZoomType=ZT_Logarithmic
        RecoilParams(0)=RecoilParams'RealisticRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimarySTDFireParams'
		FireParams(1)=FireParams'RealisticPrimaryINCFireParams'
		FireParams(2)=FireParams'RealisticPrimaryRADFireParams'
    End Object 
    Layouts(0)=WeaponParams'RealisticParams'
}