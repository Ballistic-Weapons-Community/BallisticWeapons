class X82WeaponParamsTactical extends X82WeaponParams;

static simulated function SetAttachmentParams(BallisticAttachment BWA)
{
	BWA.ModeInfos[0].TracerChance = 0;
}

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=InstantEffectParams Name=TacticalPrimaryEffectParams
		TraceRange=(Min=30000.000000,Max=30000.000000)
		Damage=150
        HeadMult=1.75
        LimbMult=0.75
		DamageType=Class'BWBP_SKC_Pro.DT_X82Torso'
		DamageTypeHead=Class'BWBP_SKC_Pro.DT_X82Head'
		DamageTypeArm=Class'BWBP_SKC_Pro.DT_X82Torso'
		PenetrationEnergy=128
		PenetrateForce=450
		PushbackForce=255.000000
		bPenetrate=True
		MuzzleFlashClass=Class'BallisticProV55.M925FlashEmitter'
		Recoil=3072.000000
		Chaos=0.700000
		BotRefireRate=0.300000
		WarnTargetPct=0.700000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.X82.X82-Fire8',Volume=12.100000,Radius=450.000000)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=1.25
		FireEndAnim=	
		AimedFireAnim="SightFire"
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=FireEffectParams Name=TacticalSecondaryEffectParams

	End Object
	
	Begin Object Class=FireParams Name=TacticalSecondaryFireParams
		FireInterval=1.000000
		FireEffectParams(0)=FireEffectParams'TacticalSecondaryEffectParams'
		AmmoPerFire=0
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.1
		XRandFactor=0.45
		YRandFactor=0.25
		MinRandFactor=0.45
		MaxRecoil=8192
		ClimbTime=0.15
		DeclineDelay=0.35
		DeclineTime=1.5
		CrouchMultiplier=0.750000
		HipMultiplier=2
		MaxMoveMultiplier=2.5
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		AimSpread=(Min=512,Max=2560)
		SprintOffset=(Pitch=-1000,Yaw=-2048)
		JumpOffset=(Pitch=-6000,Yaw=2000)
		ADSMultiplier=0.75
		AimAdjustTime=0.800000
		ChaosDeclineTime=1.200000
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=X82Params_Layout Name=TacticalParams
		//Layout core
		Weight=30
		LayoutName="NV Scope"
		LayoutTags="nv"
		//ADS
		SightMoveSpeedFactor=0.35
		SightingTime=0.7
		ScopeScale=0.8	
		// sniper 5-10x
        ZoomType=ZT_Logarithmic
		MinZoom=4
		MaxZoom=8
		ZoomStages=1
		//Stats
		ViewOffset=(X=1,Y=3,Z=-5)
		PlayerJumpFactor=0.9
        DisplaceDurationMult=1.4
		InventorySize=8
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 

	Begin Object Class=X82Params_Layout Name=TacticalParams_ACOG
		//Layout core
		Weight=10
		LayoutName="4X Scope"
		//Attachments
		WeaponBoneScales(0)=(BoneName="Scope",Slot=50,Scale=0f)
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_3XScope',BoneName="RearSight",Scale=0.04,AugmentOffset=(x=3.90,y=-0.25,z=0),AugmentRot=(Pitch=0,Yaw=0,Roll=-16384))
		//ADS
		ScopeViewTex=Texture'BW_Core_WeaponTex.Attachment.SKAR-Scope'
        ZoomType=ZT_Fixed
		MaxZoom=4
		SightOffset=(X=5.00,Y=-0.50,Z=4.25)
		SightMoveSpeedFactor=0.6
		SightingTime=0.6	
		//Stats
		ViewOffset=(X=1,Y=3,Z=-5)
		PlayerJumpFactor=0.9
        DisplaceDurationMult=1.4
		InventorySize=8
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 

	Begin Object Class=X82Params_Layout Name=TacticalParams_Irons
		//Layout core
		LayoutName="Irons"
		SpecialHint="-"
		LayoutTags="irons"
		Weight=1
		//Attachments
		WeaponBoneScales(0)=(BoneName="Scope",Slot=50,Scale=0f)
		//ADS
        ZoomType=ZT_Irons
		SightOffset=(X=3,Y=0,Z=4.43)
		SightPivot=(Roll=0)
		SightingTime=0.5
		//Function
		ViewOffset=(X=1,Y=3,Z=-5)
		PlayerSpeedFactor=0.95
		PlayerJumpFactor=0.95
        DisplaceDurationMult=1.4
		InventorySize=8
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