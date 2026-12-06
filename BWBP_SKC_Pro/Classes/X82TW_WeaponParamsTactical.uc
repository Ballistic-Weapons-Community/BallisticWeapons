class X82TW_WeaponParamsTactical extends X82TW_WeaponParams;

static simulated function SetAttachmentParams(BallisticAttachment BWA)
{
	BWA.ModeInfos[0].TracerChance = 0;
}

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=X82TW_Params_PrimaryEffect Name=TacticalPrimaryEffectParams
		Damage=150
        HeadMult=1.75
        LimbMult=0.75
		PenetrationEnergy=128
		BotRefireRate=0.300000
		WarnTargetPct=0.700000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.X82.X82-Fire8',Volume=12.100000,Radius=450.000000)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=0.730000
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=FireEffectParams Name=TacticalSecondaryEffectParams

	End Object
	
	Begin Object Class=FireParams Name=TacticalSecondaryFireParams
		FireInterval=1.000000
		AmmoPerFire=0
		FireAnim="Undeploy"
		FireEffectParams(0)=FireEffectParams'TacticalSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=X82TW_Params_Recoil Name=TacticalRecoilParams
		DeclineTime=0.75
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=X82TW_Params_Aim Name=TacticalAimParams
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=X82TW_Params_Layout Name=TacticalParams
		//Layout core
		Weight=30
		LayoutName="NV Scope"
		LayoutTags="nv"
		//ADS
		SightMoveSpeedFactor=0.35
		ScopeScale=0.8	
		SightPivot=(Roll=-1024)
		// sniper 5-10x
        ZoomType=ZT_Logarithmic
		MinZoom=4
		MaxZoom=8
		ZoomStages=1
		//Stats
		PlayerSpeedFactor=0.9
		PlayerJumpFactor=0.9
		InventorySize=7
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 

	Begin Object Class=X82TW_Params_Layout Name=TacticalParams_ACOG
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
		SightOffset=(X=5.00,Y=-0.50,Z=4.25)
		SightPivot=(Roll=-1024)
		SightMoveSpeedFactor=0.6
		//Stats
		PlayerSpeedFactor=0.9
		PlayerJumpFactor=0.9
		InventorySize=7
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 

	Begin Object Class=X82TW_Params_Layout Name=TacticalParams_Irons
		//Layout core
		LayoutName="Irons"
		SpecialHint="-"
		LayoutTags="irons"
		Weight=1
		//Attachments
		WeaponBoneScales(0)=(BoneName="Scope",Slot=50,Scale=0f)
		WeaponBoneScales(1)=(BoneName="LensCover1",Slot=51,Scale=0f)
		WeaponBoneScales(2)=(BoneName="LensCover2",Slot=52,Scale=0f)
		//ADS
        ZoomType=ZT_Irons
		SightOffset=(X=3,Y=0,Z=4.43)
		SightPivot=(Roll=0)
		SightMoveSpeedFactor=0.500000
		//Function
		PlayerSpeedFactor=0.9
		PlayerJumpFactor=0.9
		InventorySize=7
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'TacticalParams'
    Layouts(1)=WeaponParams'TacticalParams_ACOG'
    Layouts(2)=WeaponParams'TacticalParams_Irons'

	//Camos ===================================
}