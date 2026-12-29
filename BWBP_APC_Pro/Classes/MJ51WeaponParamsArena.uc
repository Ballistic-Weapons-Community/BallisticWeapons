class MJ51WeaponParamsArena extends MJ51WeaponParams;

defaultproperties
{
	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	Begin Object Class=MJ51Params_PrimaryEffect Name=ArenaPrimaryEffectParams
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.082500
		BurstFireRateFactor=1.000000
		AimedFireAnim="SightFire"	
	FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object

	//=================================================================
	// SECONDARY FIRE
	//=================================================================	

	Begin Object Class=MJ51Params_SecondaryEffect Name=ArenaSecondaryEffectParams_HE
	End Object

	Begin Object Class=FireParams Name=ArenaSecondaryFireParams_HE
		FireInterval=0.600000
		FireAnim="FireGrenade"	
	FireEffectParams(0)=GrenadeEffectParams'ArenaSecondaryEffectParams_HE'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=MJ51Params_Recoil Name=ArenaRecoilParams
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		AimSpread=(Min=64,Max=512)
        ADSMultiplier=0.35
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=0.5
        ChaosSpeedThreshold=300
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================		
	Begin Object Class=MJ51Params_Layout Name=ArenaParams_HE
		LayoutName="Irons + HE"
		WeaponModes(1)=(ModeName="Burst",ModeID="WM_BigBurst",Value=3.000000)
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams_HE'
	End Object
	
	Begin Object Class=MJ51Params_Layout Name=ArenaParams_EOtech
		LayoutName="EOtech + HE"
		LayoutMesh=SkeletalMesh'BWBP_APC_Anim.M4A1Carbine_FPm'
		WeaponModes(1)=(ModeName="Auto",ModeID="WM_FullAuto")
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams_HE'
	End Object

	Layouts(0)=WeaponParams'ArenaParams_HE'
	Layouts(1)=WeaponParams'ArenaParams_EOtech'

	//Camos =====================================
}