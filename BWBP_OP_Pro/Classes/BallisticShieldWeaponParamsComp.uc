class BallisticShieldWeaponParamsComp extends BallisticWeaponParams;

defaultproperties
{    
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=BallisticShieldParams_PrimaryEffect Name=ArenaPrimaryEffectParams
	End Object
	
	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.750000
		AmmoPerFire=0
		FireAnim="Bash1"
		FireEffectParams(0)=MeleeEffectParams'ArenaPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=BallisticShieldParams_SecondaryEffect Name=ArenaSecondaryEffectParams
	End Object
	
	Begin Object Class=FireParams Name=ArenaSecondaryFireParams
		FireInterval=1.200000
		AmmoPerFire=0
		PreFireAnim="PrepSmashAlt"
		FireAnim="SmashAlt"
		FireEffectParams(0)=MeleeEffectParams'ArenaSecondaryEffectParams'
	End Object

	//=================================================================
	// RECOIL
	//=================================================================

    Begin Object Class=RecoilParams Name=ArenaRecoilParams
        ViewBindFactor=0.00
        PitchFactor=0
        YawFactor=0
        DeclineTime=1.500000
    End Object

	//=================================================================
	// AIM
	//=================================================================

    Begin Object Class=AimParams Name=ArenaAimParams
        ViewBindFactor=0.00
        SprintOffset=(Pitch=-2048,Yaw=-2048)
        AimSpread=(Min=0,Max=0)
        ChaosDeclineTime=0.320000
    End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

    Begin Object Class=WeaponParams Name=ArenaParams
		//Layout core
		LayoutName="Riot Shield"
		Weight=30
		//Stats
		PlayerSpeedFactor=0.95
        MagAmmo=1
        InventorySize=2
        DisplaceDurationMult=0
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 
    
	Begin Object Class=WeaponParams Name=ArenaParams-Civ
		//Layout core
		LayoutName="Police Shield"
		Weight=10
		//Visual
		LayoutMesh=SkeletalMesh'BWBP_OP_Anim.CivShield_FPm'
		AttachmentMesh=SkeletalMesh'BWBP_OP_Anim.CivShield_TPm'
		//Stats
		PlayerSpeedFactor=0.95
        MagAmmo=1
        InventorySize=2
        DisplaceDurationMult=0
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 
	
	Begin Object Class=WeaponParams Name=ArenaParams-Junk
		//Layout core
		LayoutName="Junk Shield"
		Weight=10
		//Visual
		LayoutMesh=SkeletalMesh'BWBP_OP_Anim.JunkShield_FPm'
		AttachmentMesh=SkeletalMesh'BWBP_OP_Anim.JunkShield_TPm'
		//Stats
		PlayerSpeedFactor=0.95
        MagAmmo=1
        InventorySize=2
        DisplaceDurationMult=0
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 
	
	Layouts(0)=WeaponParams'ArenaParams'
	Layouts(1)=WeaponParams'ArenaParams-Civ'
	Layouts(2)=WeaponParams'ArenaParams-Junk'
}