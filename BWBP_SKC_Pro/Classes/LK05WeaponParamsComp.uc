class LK05WeaponParamsComp extends LK05WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=LK05Params_PrimaryEffect Name=ArenaPrimaryEffectParams
		TraceRange=(Min=9000.000000,Max=11000.000000)
        DecayRange=(Min=1575,Max=3675)
		RangeAtten=0.67
		Damage=28
		PenetrateForce=150
		Recoil=220.000000
		Chaos=0.028000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.LK05.LK05-RapidFire',Volume=1.200000)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.088000
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object
	
	Begin Object Class=LK05Params_PrimaryEffect Name=ArenaPrimaryEffectParams_68mm
		TraceRange=(Min=12000.000000,Max=13000.000000)
        DecayRange=(Min=1536,Max=4000)
		PenetrationEnergy=48
		RangeAtten=0.75
		Damage=34
		PenetrateForce=150
		Recoil=260.000000
		Chaos=0.032000
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.LK05.LK05-HeavyFire',Volume=1.500000)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams_68mm
		FireInterval=0.098000
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams_68mm'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.35
		XCurve=(Points=(,(InVal=0.1,OutVal=0.03),(InVal=0.2,OutVal=0.045),(InVal=0.35,OutVal=-0.06),(InVal=0.5,OutVal=0.0),(InVal=0.7,OutVal=0.09),(InVal=0.85,OutVal=0.0),(InVal=1.000000,OutVal=-0.06)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.200000),(InVal=0.400000,OutVal=0.500000),(InVal=0.600000,OutVal=0.750000),(InVal=0.800000,OutVal=0.900000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.050000
		YRandFactor=0.050000
		ClimbTime=0.04
		DeclineDelay=0.140000
		DeclineTime=0.75
		CrouchMultiplier=0.85
		HipMultiplier=1.25
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		AimSpread=(Min=64,Max=512)
        ADSMultiplier=0.5
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=0.5
		ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=LK05Params_Layout Name=ArenaParams
		//Layout core
		Weight=30
		LayoutName="CQC"
		//Attachments
		WeaponBoneScales(1)=(BoneName="IronsFront",Slot=56,Scale=0f)	
		PlayerJumpFactor=1
		SightMoveSpeedFactor=0.8
		SightingTime=0.350000		
		DisplaceDurationMult=1
		MagAmmo=25
		ReloadAnimRate=1.25
		CockAnimRate=1.25
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
    End Object
	
	Begin Object Class=LK05Params_Layout Name=ArenaParams_3X
		//Layout core
		LayoutName="Marksman"
		//Attachments
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_3XScope',BoneName="tip",Scale=0.05,AugmentOffset=(x=-20,y=-2.3,z=0),AugmentRot=(Pitch=32768,Roll=-16384,Yaw=0))
		WeaponBoneScales(1)=(BoneName="IronsFront",Slot=56,Scale=-2f)
		WeaponBoneScales(2)=(BoneName="Irons",Slot=57,Scale=-2f)
		WeaponBoneScales(3)=(BoneName="EOTech",Slot=54,Scale=0f)
		// ADS handling
		SightingTime=0.4
        SightMoveSpeedFactor=0.6
		// Zoom
		ScopeViewTex=Texture'BW_Core_WeaponTex.Attachment.SKAR-Scope'
        ZoomType=ZT_Fixed
		MaxZoom=3
		//Function	
		PlayerJumpFactor=1
		DisplaceDurationMult=1
		MagAmmo=25
		ReloadAnimRate=1.25
		CockAnimRate=1.25
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_68mm'
    End Object	
	
	Begin Object Class=LK05Params_Layout Name=ArenaParams_Irons
		//Layout core
		LayoutName="Iron Sights"
		//Attachments
		//SightOffset=(X=-0.50,Y=0.00,Z=1.75)
		//SightPivot=(Pitch=64,Roll=0,Yaw=-16)
		SightOffset=(X=3,Y=0,Z=1.59)
		SightPivot=(Pitch=64,Roll=0,Yaw=-16)
		WeaponMaterialSwaps(2)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0)
		WeaponBoneScales(0)=(BoneName="EOTech",Slot=54,Scale=0f)		
		PlayerJumpFactor=1
		SightMoveSpeedFactor=0.8
		SightingTime=0.350000		
		DisplaceDurationMult=1
		MagAmmo=25
		ReloadAnimRate=1.25
		CockAnimRate=1.25
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
    End Object	
	
    Layouts(0)=WeaponParams'ArenaParams'
    Layouts(1)=WeaponParams'ArenaParams_3X'
    Layouts(2)=WeaponParams'ArenaParams_Irons'
	
	//Camos =====================================
	/*Begin Object Class=WeaponCamo Name=LK05_BlueTiger //Credit TVoid
		Index=5
		CamoName="Blue Tiger"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.LK05Camos.LK05-HandleBlack",Index=1,AIndex=5,PIndex=2)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.LK05Camos.LK05-ButtBlack",Index=2,AIndex=7,PIndex=3)
		WeaponMaterialSwaps(3)=(MaterialName="BWBP_Camos_Tex.LK05Camos.LK05-RecBlueCamo",Index=3,AIndex=4,PIndex=7)
		Weight=3
	End Object*/
	
}