class R9000EWeaponParamsClassic extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY STANDARD FIRE
    //=================================================================	
	
	Begin Object Class=R9000EParams_PrimarySTDEffect Name=ClassicPrimarySTDEffectParams
		HeadMult=1.5f
		LimbMult=0.9f
	End Object

	Begin Object Class=FireParams Name=ClassicPrimarySTDFireParams
		FireInterval=0.95
		bCockAfterFire=True
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'ClassicPrimarySTDEffectParams'
	End Object
	
	//=================================================================
    // PRIMARY INCENDIARY FIRE
    //=================================================================	
	
	Begin Object Class=R9000EParams_PrimaryINCEffect Name=ClassicPrimaryINCEffectParams
		Damage=65
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryINCFireParams
		FireInterval=0.95
		bCockAfterFire=True
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'ClassicPrimaryINCEffectParams'
	End Object
	
	//=================================================================
    // PRIMARY RADIATION FIRE
    //=================================================================	
	
	Begin Object Class=R9000EParams_PrimaryRADEffect Name=ClassicPrimaryRADEffectParams
		Damage=50
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryRADFireParams
		FireInterval=0.95
		bCockAfterFire=True
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'ClassicPrimaryRADEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=R9000EParams_Recoil Name=ClassicRecoilParams
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams
		ADSMultiplier=0.25
		SprintOffSet=(Pitch=-1000,Yaw=-2048)
		AimAdjustTime=0.700000
		AimSpread=(Min=64,Max=512)
		ChaosSpeedThreshold=500.000000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=ClassicParams
		ReloadAnimRate=1.250000
		SightingTime=0.550000
		SightOffset=(Y=-0.540000,Z=22.400000)
		SightMoveSpeedFactor=0.8
		//ViewOffset=(X=12.000000,Y=7.000000,Z=-14.000000)
		bNeedCock=True
		MagAmmo=6
        InventorySize=7
        ZoomType=ZT_Logarithmic
        RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimarySTDFireParams'
		FireParams(1)=FireParams'ClassicPrimaryINCFireParams'
		FireParams(2)=FireParams'ClassicPrimaryRADFireParams'
    End Object 
    Layouts(0)=WeaponParams'ClassicParams'
}