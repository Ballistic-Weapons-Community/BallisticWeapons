class CryoLanceWeaponParamsTactical extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=CryoLanceParams_PrimaryEffect Name=ArenaPrimaryEffectParams
		HeadMult=2.0f
        LimbMult=0.75f
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.080000
		PreFireAnim="FireStart"
		FireLoopAnim="FireLoop"
		FireAnim="FireLoop"
		FireEndAnim="FireEnd"
		AimedFireAnim=""
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=CryoLanceParams_SecondaryEffect Name=ArenaSecondaryEffectParams
	End Object

	Begin Object Class=FireParams Name=ArenaSecondaryFireParams
		AmmoPerFire=8
		FireInterval=1.200000
		FireAnim="FireQuick"	
		AimedFireAnim="FireQuick"
	FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=CryoLanceParams_Recoil Name=ArenaRecoilParams
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		AimSpread=(Min=16,Max=128)
		SprintOffset=(Pitch=-3000,Yaw=-4096)
		ChaosDeclineTime=0.5
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=CryoLanceParams_Layout Name=ArenaParams
		InventorySize=8
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 
    Layouts(0)=WeaponParams'ArenaParams'
}