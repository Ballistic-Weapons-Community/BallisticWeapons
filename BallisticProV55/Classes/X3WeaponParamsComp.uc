class X3WeaponParamsComp extends X3WeaponParams;

defaultproperties
{    

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=X3Params_PrimaryEffect Name=ArenaPrimaryEffectParams
		TraceRange=(Min=130.000000,Max=130.000000)
		Damage=45.0
		HeadMult=1.0
		LimbMult=1.0
		FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.Knife.KnifeSlash',Volume=0.5,Radius=12.000000,batten=false)
		BotRefireRate=0.990000
		WarnTargetPct=0.300000
	End Object
	
	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.250000
		AmmoPerFire=0
		BurstFireRateFactor=1.00
		FireAnim="Slice1"
		FireAnimRate=1.800000
		FireEffectParams(0)=MeleeEffectParams'ArenaPrimaryEffectParams'
	End Object

	//Projectile
	Begin Object Class=X3Params_PrimaryProjEffect Name=ArenaPrimaryProjEffectParams
		Damage=50.0
        HeadMult=2.00
        LimbMult=0.75
		FireSound=(Sound=Sound'BW_Core_WeaponSound.Knife.KnifeThrow',Volume=0.5,Radius=12.000000,batten=false)
	End Object
	
	Begin Object Class=FireParams Name=ArenaPrimaryFireProjParams
		FireInterval=0.250000
		AmmoPerFire=1
		BurstFireRateFactor=1.00
		FireAnimRate=2.500000
		FireEffectParams(0)=ProjectileEffectParams'ArenaPrimaryProjEffectParams'
	End Object

	//=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=X3Params_SecondaryEffect Name=ArenaSecondaryEffectParams
		TraceRange=(Min=130.000000,Max=130.000000)
		Damage=65.0
		HeadMult=1.50
		LimbMult=0.75
		HookPullForce=100.000000
		FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.Knife.KnifeSlash',Volume=0.5,Radius=12.000000,batten=false)
		BotRefireRate=0.500000
		WarnTargetPct=0.500000
	End Object
	
	Begin Object Class=FireParams Name=ArenaSecondaryFireParams
		FireInterval=0.750000
		AmmoPerFire=0
		BurstFireRateFactor=1.00
		PreFireAnim="BigBack1"
		FireAnim="BigStab1"
		FireEffectParams(0)=MeleeEffectParams'ArenaSecondaryEffectParams'
	End Object
	
	//=================================================================
	// RECOIL
	//=================================================================
	
    Begin Object Class=RecoilParams Name=UniversalRecoilParams
        ViewBindFactor=0.00
        PitchFactor=0
        YawFactor=0
        DeclineTime=1.500000
    End Object

	//=================================================================
	// AIM
	//=================================================================

    Begin Object Class=AimParams Name=UniversalAimParams
        ViewBindFactor=0.00
        AimSpread=(Min=0,Max=0)
        ChaosDeclineTime=0.320000
    End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

    Begin Object Class=WeaponParams Name=UniversalParams
        
        DisplaceDurationMult=0.25
        MagAmmo=1
        InventorySize=1
        RecoilParams(0)=RecoilParams'UniversalRecoilParams'
        AimParams(0)=AimParams'UniversalAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		FireParams(1)=FireParams'ArenaPrimaryFireProjParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
		AltFireParams(1)=FireParams'ArenaPrimaryFireProjParams'
    End Object 
    Layouts(0)=WeaponParams'UniversalParams'
	
	//Camos =====================================
}