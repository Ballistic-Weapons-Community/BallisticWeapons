class MJ51WeaponParamsTactical extends MJ51WeaponParams;

defaultproperties
{
	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	Begin Object Class=MJ51Params_PrimaryEffect Name=TacticalPrimaryEffectParams
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=0.082500
		BurstFireRateFactor=1.000000
		AimedFireAnim="SightFire"	
	FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams'
	End Object

	//=================================================================
	// SECONDARY FIRE
	//=================================================================	

	Begin Object Class=MJ51Params_SecondaryEffect Name=TacticalSecondaryEffectParams_HE
	End Object

	Begin Object Class=FireParams Name=TacticalSecondaryFireParams_HE
		FireInterval=0.600000
		FireAnim="FireGrenade"	
	FireEffectParams(0)=GrenadeEffectParams'TacticalSecondaryEffectParams_HE'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=MJ51Params_Recoil Name=TacticalRecoilParams
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		AimSpread=(Min=64,Max=512)
        ADSMultiplier=0.35
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=0.5
        ChaosSpeedThreshold=300
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================		
	Begin Object Class=MJ51Params_Layout Name=TacticalParams_HE
		LayoutName="Irons + HE"
		WeaponModes(1)=(ModeName="Burst",ModeID="WM_BigBurst",Value=3.000000)
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_HE'
	End Object
	
	Begin Object Class=MJ51Params_Layout Name=TacticalParams_EOtech
		LayoutName="EOtech + HE"
		LayoutMesh=SkeletalMesh'BWBP_APC_Anim.M4A1Carbine_FPm'
		WeaponModes(1)=(ModeName="Auto",ModeID="WM_FullAuto")
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_HE'
	End Object

	Layouts(0)=WeaponParams'TacticalParams_HE'
	Layouts(1)=WeaponParams'TacticalParams_EOtech'

	//Camos =====================================
}