class X8WeaponParamsComp extends BallisticWeaponParams;

defaultproperties
{    
    
	//=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
		Begin Object Class=X8Params_PrimaryEffect Name=ArenaPrimaryEffectParams
			Damage=55
			FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.X4.X4_Melee',Volume=0.5,Radius=12.000000,batten=false)
		End Object
		
		Begin Object Class=FireParams Name=ArenaPrimaryFireParams
			AmmoPerFire=0
			FireAnim="Slash1"
			FireEffectParams(0)=MeleeEffectParams'ArenaPrimaryEffectParams'
		End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
		Begin Object Class=ProjectileEffectParams Name=ArenaSecondaryEffectParams
			ProjectileClass=Class'BWBP_SKC_Pro.X8ProjectileHeld'
			SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
			Speed=7500.000000
			MaxSpeed=7500.000000
			Damage=100.000000
			MuzzleFlashClass=Class'BWBP_SKC_Pro.VSKSilencedFlash'
			FireSound=(Sound=Sound'BWBP_SKC_Sounds.AK47.AK47-KnifeFire',Volume=0.5,Radius=16.000000,batten=false)
			WarnTargetPct=0.500000	
		End Object

		Begin Object Class=FireParams Name=ArenaSecondaryFireParams
			FireInterval=1.700000
			BurstFireRateFactor=1.00
			PreFireAnim="PrepShoot"
			FireAnim="Shoot"	
		FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams'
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
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 
    Layouts(0)=WeaponParams'UniversalParams'
}