class X82TW_WeaponParamsClassic extends X82TW_WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=X82TW_Params_PrimaryEffect Name=ClassicPrimaryEffectParams
		Damage=110
		HeadMult=1.5f
		LimbMult=0.9f
		BotRefireRate=0.300000
		WarnTargetPct=0.700000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.X82.X82-Fire4',Radius=750.000000)
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.530000
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=FireEffectParams Name=ClassicSecondaryEffectParams

	End Object
	
	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=1.000000
		AmmoPerFire=0
		FireAnim="Undeploy"
		FireEffectParams(0)=FireEffectParams'ClassicSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=X82TW_Params_Recoil Name=ClassicRecoilParams
		DeclineTime=0.500000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=X82TW_Params_Aim Name=ClassicAimParams
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=X82TW_Params_Layout Name=ClassicParams
		//Layout core
		Weight=30
		LayoutName="NV Scope"
		LayoutTags="nv"
		//ADS
        ZoomType=ZT_Logarithmic
		//Stats
		PlayerSpeedFactor=0.85
		PlayerJumpFactor=0.85
		InventorySize=12
		MagAmmo=4
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
    End Object 

	Begin Object Class=X82TW_Params_Layout Name=ClassicParams_4XScope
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
		PlayerSpeedFactor=0.85
		PlayerJumpFactor=0.85
		InventorySize=12
		MagAmmo=4
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
    End Object 

	Begin Object Class=X82TW_Params_Layout Name=ClassicParams_Irons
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
		PlayerSpeedFactor=0.85
		PlayerJumpFactor=0.85
		InventorySize=12
		MagAmmo=4
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'ClassicParams'
	Layouts(1)=WeaponParams'ClassicParams_4XScope'
	Layouts(2)=WeaponParams'ClassicParams_Irons'

	//Camos ===================================
}