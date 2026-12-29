class FM14ShotgunWeaponParamsRealistic extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
		Begin Object Class=FM14ShotgunParams_PrimaryEffect Name=RealisticPrimaryEffectParams
		End Object

		Begin Object Class=FireParams Name=RealisticPrimaryFireParams
			FireInterval=0.85
			FireAnim="FireCombined"
			FireEndAnim=
			AimedFireAnim="FireCombinedSight"
			FireAnimRate=0.9	
			FireEffectParams(0)=ShotgunEffectParams'RealisticPrimaryEffectParams'
		End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=FM14ShotgunParams_SecondaryEffect Name=RealisticSecondaryEffectParams
	End Object

	Begin Object Class=FireParams Name=RealisticSecondaryFireParams
		FireInterval=0.750000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1.100000	
	FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=FM14ShotgunParams_Recoil Name=RealisticRecoilParams
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		ADSMultiplier=0.5
		SprintOffSet=(Pitch=-1000,Yaw=-2048)
		AimSpread=(Min=16,Max=128)
        ChaosSpeedThreshold=550.000000
		ChaosDeclineTime=0.750000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=RealisticParams
		ReloadAnimRate=1.100000
		ViewOffset=(X=6,Y=13.000000,Z=-23.000000)
		SightOffset=(X=-5.000000,Y=-0.030000,Z=27.500000)
		SightPivot=(Pitch=0)
		MagAmmo=6
        SightingTime=0.350000
        InventorySize=6
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'RealisticParams'


}