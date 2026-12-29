class MJ51WeaponParamsClassic extends MJ51WeaponParams;

defaultproperties
{
	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	Begin Object Class=MJ51Params_PrimaryEffect Name=ClassicPrimaryEffectParams
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.082500
		BurstFireRateFactor=1.000000
		AimedFireAnim="SightFire"	
	FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object

	//=================================================================
	// SECONDARY FIRE
	//=================================================================	

	Begin Object Class=MJ51Params_SecondaryEffect Name=ClassicSecondaryEffectParams_HE
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams_HE
		FireInterval=0.600000
		FireAnim="FireGrenade"	
	FireEffectParams(0)=GrenadeEffectParams'ClassicSecondaryEffectParams_HE'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=MJ51Params_Recoil Name=ClassicRecoilParams
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=64,Max=512)
        ADSMultiplier=0.35
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=0.5
        ChaosSpeedThreshold=300
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================		
	Begin Object Class=MJ51Params_Layout Name=ClassicParams_HE
		LayoutName="Irons + HE"
		WeaponModes(1)=(ModeName="Burst",ModeID="WM_BigBurst",Value=3.000000)
		bNeedCock=True
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_HE'
	End Object
	
	Begin Object Class=MJ51Params_Layout Name=ClassicParams_EOtech
		LayoutName="EOtech + HE"
		LayoutMesh=SkeletalMesh'BWBP_APC_Anim.M4A1Carbine_FPm'
		WeaponModes(1)=(ModeName="Auto",ModeID="WM_FullAuto")
		bNeedCock=True
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_HE'
	End Object

	Layouts(0)=WeaponParams'ClassicParams_HE'
	Layouts(1)=WeaponParams'ClassicParams_EOtech'

	//Camos =====================================
}