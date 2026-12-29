class R9000EWeaponParamsArena extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY STANDARD FIRE
    //=================================================================	
	
	Begin Object Class=R9000EParams_PrimarySTDEffect Name=ArenaPrimarySTDEffectParams
		HeadMult=1.75f
		LimbMult=0.85f
		FlashScaleFactor=1.300000
	End Object

	Begin Object Class=FireParams Name=ArenaPrimarySTDFireParams
		FireInterval=0.95
		bCockAfterFire=True
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimarySTDEffectParams'
	End Object
	
	//=================================================================
    // PRIMARY INCENDIARY FIRE
    //=================================================================	
	
	Begin Object Class=R9000EParams_PrimaryINCEffect Name=ArenaPrimaryINCEffectParams
		Damage=65
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryINCFireParams
		FireInterval=0.95
		bCockAfterFire=True
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryINCEffectParams'
	End Object
	
	//=================================================================
    // PRIMARY RADIATION FIRE
    //=================================================================	
	
	Begin Object Class=R9000EParams_PrimaryRADEffect Name=ArenaPrimaryRADEffectParams
		Damage=50
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryRADFireParams
		FireInterval=0.95
		bCockAfterFire=True
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryRADEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=R9000EParams_Recoil Name=ArenaRecoilParams
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		ADSMultiplier=0.25
		SprintOffSet=(Pitch=-1000,Yaw=-2048)
		AimAdjustTime=0.700000
		AimSpread=(Min=64,Max=512)
		ChaosSpeedThreshold=500.000000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=ArenaParams
		ReloadAnimRate=1.250000
		SightingTime=0.550000
		SightOffset=(X=15.000000,Y=-0.540000,Z=22.400000)
		SightMoveSpeedFactor=0.8
		//ViewOffset=(X=8.000000,Y=9.000000,Z=-18.000000)
		MagAmmo=6
        InventorySize=5
        ZoomType=ZT_Logarithmic
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimarySTDFireParams'
		FireParams(1)=FireParams'ArenaPrimaryINCFireParams'
		FireParams(2)=FireParams'ArenaPrimaryRADFireParams'
    End Object 
    Layouts(0)=WeaponParams'ArenaParams'
}