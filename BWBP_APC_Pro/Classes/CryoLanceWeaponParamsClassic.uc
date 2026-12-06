class CryoLanceWeaponParamsClassic extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=CryoLanceParams_PrimaryEffect Name=ClassicPrimaryEffectParams
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.080000
		PreFireAnim="FireStart"
		FireLoopAnim="FireLoop"
		FireAnim="FireLoop"
		FireEndAnim="FireEnd"
		AimedFireAnim=""
		FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=CryoLanceParams_SecondaryEffect Name=ClassicSecondaryEffectParams
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		AmmoPerFire=8
		FireInterval=1.200000
		FireAnim="FireQuick"	
		AimedFireAnim="FireQuick"
	FireEffectParams(0)=ProjectileEffectParams'ClassicSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=CryoLanceParams_Recoil Name=ClassicRecoilParams
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=16,Max=128)
		SprintOffset=(Pitch=-3000,Yaw=-4096)
		ChaosDeclineTime=0.5
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=CryoLanceParams_Layout Name=ClassicParams
		InventorySize=7
        RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
    End Object 
    Layouts(0)=WeaponParams'ClassicParams'
}