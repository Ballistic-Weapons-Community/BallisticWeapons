class X82TW_WeaponParamsComp extends X82TW_WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=X82TW_Params_PrimaryEffect Name=ArenaPrimaryEffectParams
		Damage=125
        HeadMult=1.40
        LimbMult=0.90
		PenetrationEnergy=128
		FlashScaleFactor=0.700000
		BotRefireRate=0.300000
		WarnTargetPct=0.700000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.X82.X82-Fire4',Radius=750.000000)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.530000
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=FireEffectParams Name=ArenaSecondaryEffectParams

	End Object
	
	Begin Object Class=FireParams Name=ArenaSecondaryFireParams
		FireInterval=1.000000
		AmmoPerFire=0
		FireAnim="Undeploy"
		FireEffectParams(0)=FireEffectParams'ArenaSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=X82TW_Params_Recoil Name=ArenaRecoilParams
		DeclineTime=0.500000
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=X82TW_Params_Aim Name=ArenaAimParams
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=X82TW_Params_Layout Name=ArenaParams
		//Layout core
		Weight=30
		LayoutName="NV Scope"
		LayoutTags="nv"
		//ADS
        ZoomType=ZT_Logarithmic
		//Stats
		ReloadAnimRate=1.300000
		PlayerSpeedFactor=0.9
		PlayerJumpFactor=0.9
		InventorySize=7
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 

	Begin Object Class=X82TW_Params_Layout Name=ArenaParams_ACOG
		//Layout core
		Weight=10
		LayoutName="4X Scope"
		//Attachments
		WeaponBoneScales(0)=(BoneName="Scope",Slot=50,Scale=0f)
		WeaponBoneScales(1)=(BoneName="LensCover1",Slot=51,Scale=0f)
		WeaponBoneScales(2)=(BoneName="LensCover2",Slot=52,Scale=0f)
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_3XScope',BoneName="RRing",Scale=0.1,AugmentOffset=(x=-0,y=-14.75,z=-75),AugmentRot=(Pitch=-16384,Yaw=0,Roll=-16384))
		//ADS
		ScopeViewTex=Texture'BW_Core_WeaponTex.Attachment.SKAR-Scope'
        ZoomType=ZT_Fixed
		MaxZoom=4
		//Function
		ReloadAnimRate=1.300000
		PlayerSpeedFactor=0.9
		PlayerJumpFactor=0.9
		InventorySize=7
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 

	Begin Object Class=X82TW_Params_Layout Name=ArenaParams_Irons
		//Layout core
		Weight=5
		LayoutName="Irons"
		SpecialHint="-"
		LayoutTags="irons"
		//Attachments
		WeaponBoneScales(0)=(BoneName="Scope",Slot=50,Scale=0f)
		WeaponBoneScales(1)=(BoneName="LensCover1",Slot=51,Scale=0f)
		WeaponBoneScales(2)=(BoneName="LensCover2",Slot=52,Scale=0f)
		//ADS
        ZoomType=ZT_Irons
		ScopeViewTex=None
		SightOffset=(X=3,Y=0,Z=4.43)
		SightPivot=(Roll=0)
		//Function
		ReloadAnimRate=1.300000
		PlayerSpeedFactor=0.9
		PlayerJumpFactor=0.9
		InventorySize=7
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'ArenaParams'
    Layouts(1)=WeaponParams'ArenaParams_ACOG'
    Layouts(2)=WeaponParams'ArenaParams_Irons'

	//Camos ===================================
}