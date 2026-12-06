class TridentMachinegunWeaponParamsTactical extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=TridentMachinegunParams_PrimaryEffect Name=ArenaPrimaryEffectParams
		HeadMult=2.5f
        LimbMult=0.75f
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.08000
		FireEndAnim=
		AimedFireAnim="SightFire"	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object
		
	//=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=TridentMachinegunParams_SecondaryEffect Name=ArenaSecondaryEffectParams
        TraceCount=1
        Damage=60
		HeadMult=2.5f
        LimbMult=0.75f
    End Object

    Begin Object Class=FireParams Name=ArenaSecondaryFireParams
        AmmoPerFire=3
		FireInterval=0.120000
        FireEndAnim=
        AimedFireAnim="SightFire"
        FireAnimRate=1.750000	
        FireEffectParams(0)=ShotgunEffectParams'ArenaSecondaryEffectParams'
    End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=TridentMachinegunParams_Recoil Name=ArenaRecoilParams
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		ADSMultiplier=0.5
		AimSpread=(Min=128,Max=1024)
		SprintOffset=(Pitch=-3000,Yaw=-6000)
		JumpOffset=(Pitch=-4000,Yaw=3000)
		ChaosDeclineTime=1.600000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

    Begin Object Class=TridentMachinegunParams_Layout Name=ArenaParams
		SightOffset=(X=5.000000,Y=-0.850000,Z=19.200000)
		ViewOffset=(X=0.000000,Y=10.000000,Z=-16.000000)
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 
    Layouts(0)=WeaponParams'ArenaParams'
}