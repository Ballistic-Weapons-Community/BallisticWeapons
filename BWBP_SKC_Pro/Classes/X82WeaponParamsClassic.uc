class X82WeaponParamsClassic extends X82WeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
		
	Begin Object Class=InstantEffectParams Name=ClassicPrimaryEffectParams
		TraceRange=(Min=10000000.000000,Max=10000000.000000)
		WaterTraceRange=8000000.0
		DecayRange=(Min=0.0,Max=0.0)
		Damage=145
		HeadMult=2.2
		LimbMult=0.6
		DamageType=Class'BWBP_SKC_Pro.DT_X82Torso'
		DamageTypeHead=Class'BWBP_SKC_Pro.DT_X82Head'
		DamageTypeArm=Class'BWBP_SKC_Pro.DT_X82Torso'
		PenetrationEnergy=72.000000
		PenetrateForce=450
		bPenetrate=True
		PDamageFactor=0.900000
		WallPDamageFactor=0.900000
		MuzzleFlashClass=Class'BallisticProV55.M925FlashEmitter_C'
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.X82.X82-Fire3',Volume=12.100000,Radius=450.000000)
		Recoil=1950.000000
		PushbackForce=255.000000
		Chaos=1.500000
		BotRefireRate=0.300000
		WarnTargetPct=0.050000
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.450000
		BurstFireRateFactor=1.00
		FireEndAnim=	
		AimedFireAnim="SightFire"
	FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object
		
	//=================================================================
    // SECONDARY FIRE
    //=================================================================	

	Begin Object Class=FireEffectParams Name=ClassicSecondaryEffectParams
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=0.200000
		AmmoPerFire=0
		FireEffectParams(0)=FireEffectParams'ClassicSecondaryEffectParams'
	End Object	
	
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		XCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		YawFactor=0.500000
		XRandFactor=0.850000
		YRandFactor=0.450000
		MaxRecoil=2048.000000
		DeclineTime=2.200000
		ViewBindFactor=0.500000
		ADSViewBindFactor=1.000000
		HipMultiplier=1.000000
		CrouchMultiplier=0.850000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=0,Max=3840)
		AimAdjustTime=0.900000
		OffsetAdjustTime=0.325000
		CrouchMultiplier=0.850000
		ADSMultiplier=0.850000
		ViewBindFactor=0.350000
		SprintChaos=0.450000
		SprintOffSet=(Pitch=-1000,Yaw=-2048)
		JumpChaos=0.450000
		JumpOffset=(Pitch=-6000,Yaw=2000)
		FallingChaos=0.450000
		ChaosDeclineTime=1.800000
		ChaosSpeedThreshold=300.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=X82Params_Layout Name=ClassicParams
		//Layout core
		LayoutName="NV Scope"
		LayoutTags="nv"
		Weight=30
		//ADS
		ZoomType=ZT_Logarithmic
		SightingTime=0.650000
		SightOffset=(X=5.00,Y=-0.50,Z=4.25)
		//Stats
		PlayerJumpFactor=0.750000
		InventorySize=9
		bNeedCock=True
		MagAmmo=4
		ViewOffset=(X=4.00,Y=6.00,Z=-4.00)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	
	Begin Object Class=X82Params_Layout Name=ClassicParams_4XScope
		//Layout core
		LayoutName="4X Scope"
		Weight=10
		//Attachments
		WeaponBoneScales(0)=(BoneName="Scope",Slot=50,Scale=0f)
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_3XScope',BoneName="RearSight",Scale=0.04,AugmentOffset=(x=3.90,y=-0.25,z=0),AugmentRot=(Pitch=0,Yaw=0,Roll=-16384))
		//ADS
		ScopeViewTex=Texture'BW_Core_WeaponTex.Attachment.SKAR-Scope'
        ZoomType=ZT_Fixed
		MaxZoom=4
		SightOffset=(X=5.00,Y=-0.50,Z=4.25)
		SightingTime=0.450000
		//Function
		PlayerJumpFactor=0.750000
		InventorySize=9
		bNeedCock=True
		MagAmmo=4
		ViewOffset=(X=4.00,Y=6.00,Z=-4.00)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	
	Begin Object Class=X82Params_Layout Name=ClassicParams_Irons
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
		SightingTime=0.400000
		//Function
		PlayerJumpFactor=0.750000
		InventorySize=9
		bNeedCock=True
		MagAmmo=4
		ViewOffset=(X=4.00,Y=6.00,Z=-4.00)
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