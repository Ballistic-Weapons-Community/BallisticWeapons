class BallisticShieldWeaponParamsClassic extends BallisticWeaponParams;

defaultproperties
{    
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=BallisticShieldParams_PrimaryEffect Name=ClassicPrimaryEffectParams
	End Object
	
	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.750000
		AmmoPerFire=0
		FireAnim="Bash1"
		FireEffectParams(0)=MeleeEffectParams'ClassicPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=BallisticShieldParams_SecondaryEffect Name=ClassicSecondaryEffectParams
	End Object
	
	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=1.200000
		AmmoPerFire=0
		PreFireAnim="PrepSmashAlt"
		FireAnim="SmashAlt"
		FireEffectParams(0)=MeleeEffectParams'ClassicSecondaryEffectParams'
	End Object

	//=================================================================
	// RECOIL
	//=================================================================

    Begin Object Class=RecoilParams Name=ClassicRecoilParams
        ViewBindFactor=0.00
        PitchFactor=0
        YawFactor=0
        DeclineTime=1.500000
    End Object

	//=================================================================
	// AIM
	//=================================================================

    Begin Object Class=AimParams Name=ClassicAimParams
        ViewBindFactor=0.00
        SprintOffset=(Pitch=-2048,Yaw=-2048)
        AimSpread=(Min=0,Max=0)
        ChaosDeclineTime=0.320000
    End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

    Begin Object Class=WeaponParams Name=ClassicParams
		//Layout core
		LayoutName="Riot Shield"
		Weight=30
		//Stats
		PlayerSpeedFactor=0.9
        MagAmmo=1
        InventorySize=4
        DisplaceDurationMult=0
        RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
    End Object 
    
	Begin Object Class=WeaponParams Name=ClassicParams-Civ
		//Layout core
		LayoutName="Police Shield"
		Weight=10
		//Visual
		LayoutMesh=SkeletalMesh'BWBP_OP_Anim.CivShield_FPm'
		AttachmentMesh=SkeletalMesh'BWBP_OP_Anim.CivShield_TPm'
		//Stats
		PlayerSpeedFactor=0.9
        MagAmmo=1
        InventorySize=4
        DisplaceDurationMult=0
        RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
    End Object 
	
	Begin Object Class=WeaponParams Name=ClassicParams-Junk
		//Layout core
		LayoutName="Junk Shield"
		Weight=10
		//Visual
		LayoutMesh=SkeletalMesh'BWBP_OP_Anim.JunkShield_FPm'
		AttachmentMesh=SkeletalMesh'BWBP_OP_Anim.JunkShield_TPm'
		//Stats
		PlayerSpeedFactor=0.9
        MagAmmo=1
        InventorySize=4
        DisplaceDurationMult=0
        RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
    End Object 
	
	Layouts(0)=WeaponParams'ClassicParams'
	Layouts(1)=WeaponParams'ClassicParams-Civ'
	Layouts(2)=WeaponParams'ClassicParams-Junk'
}