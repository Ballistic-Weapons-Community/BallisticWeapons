class X82WeaponParamsComp extends X82WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=InstantEffectParams Name=ArenaPrimaryEffectParams
		TraceRange=(Min=30000.000000,Max=30000.000000)
		Damage=125
        HeadMult=1.40
        LimbMult=0.90
		PenetrationEnergy=128
		DamageType=Class'BWBP_SKC_Pro.DT_X82Torso'
		DamageTypeHead=Class'BWBP_SKC_Pro.DT_X82Head'
		DamageTypeArm=Class'BWBP_SKC_Pro.DT_X82Torso'
		PenetrateForce=450
		PushbackForce=255.000000
		bPenetrate=True
		MuzzleFlashClass=Class'BallisticProV55.M925FlashEmitter'
		FlashScaleFactor=0.700000
		Recoil=3072.000000
		Chaos=0.700000
		BotRefireRate=0.300000
		WarnTargetPct=0.700000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.X82.X82-Fire',Volume=10.000000,Radius=1024.000000)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=1.25
		FireEndAnim=	
		AimedFireAnim="SightFire"
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=FireEffectParams Name=ArenaSecondaryEffectParams

	End Object
	
	Begin Object Class=FireParams Name=ArenaSecondaryFireParams
		FireInterval=1.000000
		FireEffectParams(0)=FireEffectParams'ArenaSecondaryEffectParams'
		AmmoPerFire=0
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.1
		XRandFactor=0.45
		YRandFactor=0.25
		MinRandFactor=0.45
		MaxRecoil=8192
		ClimbTime=0.15
		DeclineDelay=0.35
		DeclineTime=1
		CrouchMultiplier=0.750000
		HipMultiplier=2
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		AimSpread=(Min=256,Max=2048)
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		JumpOffset=(Pitch=-6000,Yaw=2000)
		ADSMultiplier=0.35
		AimAdjustTime=0.600000
		ChaosDeclineTime=1.200000
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=X82Params_Layout Name=ArenaParams
		//Layout core
		Weight=30
		LayoutName="NV Scope"
		LayoutTags="nv"
		//ADS
		SightMoveSpeedFactor=0.6
		SightingTime=0.6	
        ZoomType=ZT_Logarithmic
		SightOffset=(X=5.000000,Y=-0.300000,Z=4.000000)		
		ScopeScale=0.8	
		//Stats
		CockAnimRate=1.700000
		ReloadAnimRate=0.70000
		PlayerJumpFactor=0.9
        DisplaceDurationMult=1.4
		InventorySize=7
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 

	Begin Object Class=X82Params_Layout Name=ArenaParams_ACOG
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
		CockAnimRate=1.700000
		ReloadAnimRate=0.70000
		PlayerJumpFactor=0.9
        DisplaceDurationMult=1.4
		InventorySize=7
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 

	Begin Object Class=X82Params_Layout Name=ArenaParams_Irons
		//Layout core
		Weight=1
		LayoutName="Irons"
		SpecialHint="-"
		LayoutTags="irons"
		//Attachments
		WeaponBoneScales(0)=(BoneName="Scope",Slot=50,Scale=0f)
		//ADS
        ZoomType=ZT_Irons
		SightOffset=(X=3,Y=-0.0215,Z=4.372500)
		SightPivot=(Roll=0)
		SightMoveSpeedFactor=0.900000
		SightingTime=0.400000
		//Function
		CockAnimRate=1.700000
		ReloadAnimRate=0.70000
		PlayerJumpFactor=0.9
        DisplaceDurationMult=1.4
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