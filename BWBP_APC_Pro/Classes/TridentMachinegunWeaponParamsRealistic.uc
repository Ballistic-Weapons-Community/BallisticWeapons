class TridentMachinegunWeaponParamsRealistic extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=TridentMachinegunParams_PrimaryEffect Name=RealisticPrimaryEffectParams
		HeadMult=1.5f
		LimbMult=0.8f
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams
		FireInterval=0.08000
		FireEndAnim=
		AimedFireAnim="SightFire"	
		FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams'
	End Object
		
	//=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=TridentMachinegunParams_SecondaryEffect Name=RealisticSecondaryEffectParams
        TraceCount=6
        Damage=11
    End Object

    Begin Object Class=FireParams Name=RealisticSecondaryFireParams
        AmmoPerFire=3
		FireInterval=0.120000
        FireEndAnim=
        AimedFireAnim="SightFire"
        FireAnimRate=1.750000	
        FireEffectParams(0)=ShotgunEffectParams'RealisticSecondaryEffectParams'
    End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=TridentMachinegunParams_Recoil Name=RealisticRecoilParams
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		ADSMultiplier=0.5
		AimSpread=(Min=128,Max=1024)
		SprintOffset=(Pitch=-3000,Yaw=-6000)
		JumpOffset=(Pitch=-4000,Yaw=3000)
		ChaosDeclineTime=1.600000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

    Begin Object Class=TridentMachinegunParams_Layout Name=RealisticParams
		SightOffset=(X=-15.000000,Y=-0.850000,Z=19.200000)
		ViewOffset=(X=8.000000,Y=10.000000,Z=-12.000000)
        RecoilParams(0)=RecoilParams'RealisticRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
    End Object 
    Layouts(0)=WeaponParams'RealisticParams'
}