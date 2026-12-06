class MJ51WeaponParamsRealistic extends MJ51WeaponParams;

defaultproperties
{
	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	Begin Object Class=MJ51Params_PrimaryEffect Name=RealisticPrimaryEffectParams
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams
		FireInterval=0.082500
		BurstFireRateFactor=1.000000
		AimedFireAnim="SightFire"	
	FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams'
	End Object

	//=================================================================
	// SECONDARY FIRE
	//=================================================================	

	Begin Object Class=MJ51Params_SecondaryEffect Name=RealisticSecondaryEffectParams_HE
	End Object

	Begin Object Class=FireParams Name=RealisticSecondaryFireParams_HE
		FireInterval=0.600000
		FireAnim="FireGrenade"	
	FireEffectParams(0)=GrenadeEffectParams'RealisticSecondaryEffectParams_HE'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=MJ51Params_Recoil Name=RealisticRecoilParams
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=64,Max=512)
        ADSMultiplier=0.35
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=0.5
        ChaosSpeedThreshold=300
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================		
	Begin Object Class=MJ51Params_Layout Name=RealisticParams_HE
		LayoutName="Irons + HE"
		WeaponModes(1)=(ModeName="Burst",ModeID="WM_BigBurst",Value=3.000000)
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_HE'
	End Object
	
	Begin Object Class=MJ51Params_Layout Name=RealisticParams_EOtech
		LayoutName="EOtech + HE"
		LayoutMesh=SkeletalMesh'BWBP_APC_Anim.M4A1Carbine_FPm'
		WeaponModes(1)=(ModeName="Auto",ModeID="WM_FullAuto")
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_HE'
	End Object

	Layouts(0)=WeaponParams'RealisticParams_HE'
	Layouts(1)=WeaponParams'RealisticParams_EOtech'

	//Camos =====================================
}