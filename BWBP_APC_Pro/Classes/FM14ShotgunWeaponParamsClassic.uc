class FM14ShotgunWeaponParamsClassic extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
		Begin Object Class=FM14ShotgunParams_PrimaryEffect Name=ClassicPrimaryEffectParams
		End Object

		Begin Object Class=FireParams Name=ClassicPrimaryFireParams
			FireInterval=0.85
			FireAnim="FireCombined"
			FireEndAnim=
			AimedFireAnim="FireCombinedSight"
			FireAnimRate=0.9	
			FireEffectParams(0)=ShotgunEffectParams'ClassicPrimaryEffectParams'
		End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=FM14ShotgunParams_SecondaryEffect Name=ClassicSecondaryEffectParams
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=0.750000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1.100000	
	FireEffectParams(0)=ProjectileEffectParams'ClassicSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=FM14ShotgunParams_Recoil Name=ClassicRecoilParams
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams
		ADSMultiplier=0.5
		SprintOffSet=(Pitch=-1000,Yaw=-2048)
		AimSpread=(Min=16,Max=128)
        ChaosSpeedThreshold=550.000000
		ChaosDeclineTime=0.750000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=ClassicParams
		ReloadAnimRate=1.100000
		ViewOffset=(X=6,Y=13.000000,Z=-23.000000)
		SightOffset=(X=-5.000000,Y=-0.030000,Z=27.500000)
		SightPivot=(Pitch=0)
		MagAmmo=6
        SightingTime=0.350000
        InventorySize=6
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'ClassicParams'


}