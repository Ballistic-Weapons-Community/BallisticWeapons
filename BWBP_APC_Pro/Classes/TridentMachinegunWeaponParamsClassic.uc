class TridentMachinegunWeaponParamsClassic extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=TridentMachinegunParams_PrimaryEffect Name=ClassicPrimaryEffectParams
		HeadMult=1.5f
		LimbMult=0.8f
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.08000
		FireEndAnim=
		AimedFireAnim="SightFire"	
		FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object
		
	//=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=TridentMachinegunParams_SecondaryEffect Name=ClassicSecondaryEffectParams
        TraceCount=6
        Damage=11
    End Object

    Begin Object Class=FireParams Name=ClassicSecondaryFireParams
        AmmoPerFire=3
		FireInterval=0.120000
        FireEndAnim=
        AimedFireAnim="SightFire"
        FireAnimRate=1.750000	
        FireEffectParams(0)=ShotgunEffectParams'ClassicSecondaryEffectParams'
    End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=TridentMachinegunParams_Recoil Name=ClassicRecoilParams
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams
		ADSMultiplier=0.5
		AimSpread=(Min=128,Max=1024)
		SprintOffset=(Pitch=-3000,Yaw=-6000)
		JumpOffset=(Pitch=-4000,Yaw=3000)
		ChaosDeclineTime=1.600000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

    Begin Object Class=TridentMachinegunParams_Layout Name=ClassicParams
		SightOffset=(X=-15.000000,Y=-0.850000,Z=19.200000)
		ViewOffset=(X=8.000000,Y=10.000000,Z=-12.000000)
		bNeedCock=True
        RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
    End Object 
    Layouts(0)=WeaponParams'ClassicParams'
}