class X82TW_WeaponParamsRealistic extends X82TW_WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=X82TW_Params_PrimaryEffect Name=RealisticPrimaryEffectParams
		TraceRange=(Min=15000.000000,Max=15000.000000) //50 cal
		WaterTraceRange=12000.0
		DecayRange=(Min=0.0,Max=0.0)
		Damage=185.0
		HeadMult=2.0
		LimbMult=0.65
		PenetrationEnergy=48.000000
		PenetrateForce=300
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.M925FlashEmitter_C'
		FlashScaleFactor=0.800000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.X82.X82-Fire8',Volume=12.100000,Radius=450.000000)
		Recoil=200.000000
		Chaos=0.050000
		Inaccuracy=(X=12,Y=12)
	End Object
		
	Begin Object Class=FireParams Name=RealisticPrimaryFireParams
		FireInterval=0.850000
		BurstFireRateFactor=1.00
		FireAnimRate=0.950000
	FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=FireEffectParams Name=RealisticSecondaryEffectParams

	End Object
	
	Begin Object Class=FireParams Name=RealisticSecondaryFireParams
		FireInterval=1.000000
		AmmoPerFire=0
		FireAnim="Undeploy"
		FireEffectParams(0)=FireEffectParams'RealisticSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=X82TW_Params_Recoil Name=RealisticRecoilParams
		PitchFactor=0.050000
		YawFactor=0.050000
		XRandFactor=0.200000
		DeclineTime=1.100000
		DeclineDelay=0.000000
		ViewBindFactor=0.000000
		MaxRecoil=1000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=X82TW_Params_Aim Name=RealisticAimParams
		AimSpread=(Min=128,Max=1024)
		ViewBindFactor=0.000000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=X82TW_Params_Layout Name=RealisticParams
		//Layout core
		LayoutName="NV Scope"
		LayoutTags="nv"
		Weight=30
		//ADS
		ZoomType=ZT_Logarithmic
		SightOffset=(X=5.00,Y=-0.50,Z=4.25)
		SightPivot=(Roll=-1024)
		//Stats
		PlayerSpeedFactor=0.85
		PlayerJumpFactor=0.85
		InventorySize=12
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
    End Object 

	Begin Object Class=X82TW_Params_Layout Name=RealisticParams_ACOG
		//Layout core
		LayoutName="4X Scope"
		Weight=10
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
		SightMoveSpeedFactor=0.500000
		//Function
		PlayerSpeedFactor=0.85
		PlayerJumpFactor=0.85
		InventorySize=12
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
    End Object 

	Begin Object Class=X82TW_Params_Layout Name=RealisticParams_Irons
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
		SightMoveSpeedFactor=0.500000
		//Function
		PlayerSpeedFactor=0.85
		PlayerJumpFactor=0.85
		InventorySize=12
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'RealisticParams'
    Layouts(1)=WeaponParams'RealisticParams_ACOG'
    Layouts(2)=WeaponParams'RealisticParams_Irons'

	//Camos ===================================
}