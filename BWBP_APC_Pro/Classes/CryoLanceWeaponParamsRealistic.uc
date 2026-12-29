class CryoLanceWeaponParamsRealistic extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=CryoLanceParams_PrimaryEffect Name=RealisticPrimaryEffectParams
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams
		FireInterval=0.080000
		PreFireAnim="FireStart"
		FireLoopAnim="FireLoop"
		FireAnim="FireLoop"
		FireEndAnim="FireEnd"
		AimedFireAnim=""
		FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=CryoLanceParams_SecondaryEffect Name=RealisticSecondaryEffectParams
	End Object

	Begin Object Class=FireParams Name=RealisticSecondaryFireParams
		AmmoPerFire=8
		FireInterval=1.200000
		FireAnim="FireQuick"	
		AimedFireAnim="FireQuick"
	FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=CryoLanceParams_Recoil Name=RealisticRecoilParams
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=16,Max=128)
		SprintOffset=(Pitch=-3000,Yaw=-4096)
		ChaosDeclineTime=0.5
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=CryoLanceParams_Layout Name=RealisticParams
		InventorySize=7
        RecoilParams(0)=RecoilParams'RealisticRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
    End Object 
    Layouts(0)=WeaponParams'RealisticParams'
}