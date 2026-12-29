class SRS900WeaponParamsTactical extends SRS900WeaponParams;

static simulated function SetAttachmentParams(BallisticAttachment BWA)
{
	BWA.ModeInfos[0].TracerChance = 0;
}

defaultproperties
{    
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=SRS900Params_PrimaryEffect Name=TacticalPrimaryEffectParams
        DecayRange=(Min=2625,Max=6300) // 50-120m
		RangeAtten=0.75
		Damage=55 // 7.62 NATO
        HeadMult=3
		FireSound=(Sound=Sound'BW_Core_WeaponSound.SRS900.SRS-Fire',Radius=1536.000000,Slot=SLOT_Interact,bNoOverride=False,batten=false)
		Recoil=600.000000
		Chaos=0.070000
	End Object

	Begin Object Class=SRS900Params_PrimaryFire Name=TacticalPrimaryFireParams
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams'
	End Object
		
	Begin Object Class=SRS900Params_PrimaryEffect Name=TacticalPrimaryEffectParams_600
        DecayRange=(Min=2625,Max=6300) // 50-120m
		RangeAtten=0.75
		Damage=65 //?
        HeadMult=3
		PenetrateForce=120
		Inaccuracy=(X=16,Y=16)
        FireSound=(Sound=Sound'BW_Core_WeaponSound.SRS900.SRS-Fire',Radius=1536.000000,Slot=SLOT_Interact,bNoOverride=False,batten=false)
		Recoil=600.000000
		Chaos=0.065000
	End Object

	Begin Object Class=SRS900Params_PrimaryFire Name=TacticalPrimaryFireParams_600
		FireAnimRate=0.85
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams_600'
	End Object
		
	Begin Object Class=SRS900Params_PrimaryEffect Name=TacticalPrimaryEffectParams_Relic
        DecayRange=(Min=2625,Max=6300) // 50-120m
		RangeAtten=0.75
		Damage=65 //?
        HeadMult=3
		PenetrateForce=120
		Inaccuracy=(X=16,Y=16)
        FireSound=(Sound=Sound'BWBP_SKC_Sounds.SRSM2.SRSM2-Fire3',Volume=1.500000,Pitch=0.900000,Radius=1536.000000,Slot=SLOT_Interact,bNoOverride=False,batten=false)
		Recoil=550.000000
		Chaos=0.065000
	End Object

	Begin Object Class=SRS900Params_PrimaryFire Name=TacticalPrimaryFireParams_Relic
		FireAnimRate=0.85
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams_Relic'
	End Object
	
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.25
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.050000),(InVal=0.250000,OutVal=-0.02000),(InVal=0.400000,OutVal=0.1000),(InVal=0.800000,OutVal=-0.04000),(InVal=1.000000,OutVal=0.00000)))
		YCurve=(Points=(,(InVal=0.120000,OutVal=0.11000),(InVal=0.300000,OutVal=0.330000),(InVal=0.500000,OutVal=0.5000),(InVal=0.750000,OutVal=0.750000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.05000
		YRandFactor=0.05000
		ClimbTime=0.04
		DeclineDelay=0.22
		DeclineTime=0.75
		CrouchMultiplier=1
		HipMultiplier=1.5
		MaxMoveMultiplier=2.5.5
	End Object
	
	Begin Object Class=RecoilParams Name=TacticalRecoilParams_600
		ViewBindFactor=0.25
		ADSViewBindFactor=0.7
		EscapeMultiplier=1.5
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.050000),(InVal=0.250000,OutVal=-0.020000),(InVal=0.400000,OutVal=0.1000),(InVal=0.800000,OutVal=-0.04000),(InVal=1.000000,OutVal=0.00000)))
		YCurve=(Points=(,(InVal=0.120000,OutVal=0.11000),(InVal=0.300000,OutVal=0.330000),(InVal=0.500000,OutVal=0.5000),(InVal=0.750000,OutVal=0.750000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.1000
		YRandFactor=0.1000
		ClimbTime=0.04
		DeclineDelay=0.22
		DeclineTime=0.75
		CrouchMultiplier=1
		HipMultiplier=1.5
		MaxMoveMultiplier=2.5.5
	End Object
	
	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		AimSpread=(Min=384,Max=1280)
		AimAdjustTime=0.8
        ADSMultiplier=0.7
		ChaosDeclineTime=0.75
        ChaosSpeedThreshold=300
	End Object
	
	Begin Object Class=AimParams Name=TacticalAimParams_600
		ADSViewBindFactor=0
		ADSMultiplier=0.35
		AimAdjustTime=0.6
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		AimSpread=(Min=384,Max=1280)
		ChaosDeclineTime=0.75
        ChaosSpeedThreshold=300
	End Object
	
	//=================================================================
	// BASIC PARAMS
	//=================================================================	

    Begin Object Class=SRS900Params_Layout Name=TacticalParams_Scope
		//Layout core
		LayoutName="Adv Scope"
		SpecialHint="-"
		LayoutTags="no_suppress"
		Weight=30
		AllowedCamos(2)=2
		AllowedCamos(3)=3
		AllowedCamos(4)=4
		AllowedCamos(5)=5
		AllowedCamos(6)=6
		AllowedCamos(7)=7
		//Attachments
		WeaponBoneScales(0)=(BoneName="RDS",Slot=5,Scale=0f)
		WeaponBoneScales(1)=(BoneName="Scope",Slot=6,Scale=1f)
		//ADS
		SightOffset=(X=9.000000,Z=3.150000)
		SightingTime=0.50
		SightMoveSpeedFactor=0.35
		MinZoom=4
		MaxZoom=8
		ZoomStages=1
		// sniper 4-8x
        ZoomType=ZT_Logarithmic
		//Function
        InventorySize=6
		RecoilParams(0)=RecoilParams'TacticalRecoilParams'
		AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
    End Object 
	
	Begin Object Class=SRS900Params_Layout Name=TacticalParams_RDS
		//Layout core
		LayoutName="Holosight"
		SpecialHint="-"
		LayoutTags="no_suppress"
		Weight=10
		AllowedCamos(2)=2
		AllowedCamos(3)=3
		AllowedCamos(4)=4
		AllowedCamos(5)=5
		AllowedCamos(6)=6
		AllowedCamos(7)=7
		//Attachments
		WeaponBoneScales(0)=(BoneName="RDS",Slot=5,Scale=1f)
		WeaponBoneScales(1)=(BoneName="Scope",Slot=6,Scale=0f)
		//ADS
		SightOffset=(X=1.500000,Z=2.03)
        SightingTime=0.40
		SightMoveSpeedFactor=0.45
		//Function
        InventorySize=6
		RecoilParams(0)=RecoilParams'TacticalRecoilParams_600'
		AimParams(0)=AimParams'TacticalAimParams_600'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_600'
    End Object 

	Begin Object Class=SRS900Params_Layout Name=TacticalParams_IRONS
		//Layout core
		LayoutName="Suppressor"
		LayoutTags="irons, start_suppressed"
		Weight=5
		AllowedCamos(2)=2
		AllowedCamos(3)=3
		AllowedCamos(4)=4
		AllowedCamos(5)=5
		AllowedCamos(6)=6
		AllowedCamos(7)=7
		//Attachments
		WeaponBoneScales(0)=(BoneName="RDS",Slot=5,Scale=0f)
		WeaponBoneScales(1)=(BoneName="Scope",Slot=6,Scale=0f)
		//ADS
		SightingTime=0.35 //faster in irons
		SightMoveSpeedFactor=0.45
		SightOffset=(X=0.250000,Z=1.30000)
		//Function
        InventorySize=6
		RecoilParams(0)=RecoilParams'TacticalRecoilParams_600'
		AimParams(0)=AimParams'TacticalAimParams_600'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_600'
    End Object 

	Begin Object Class=SRS900Params_Layout Name=TacticalParams_Relic
		//Layout core
		LayoutName="Relic"
		Weight=1
		AllowedCamos(0)=8
		AllowedCamos(1)=9
		//Attachments
		LayoutMesh=SkeletalMesh'BW_Core_WeaponAnim.SR18_FPm'
		AttachmentMesh=SkeletalMesh'BW_Core_WeaponAnim.SR18_TPm'
		SightOffset=(X=-1.000000,Z=0.85000)
		//ADS
		SightingTime=0.3
		SightMoveSpeedFactor=0.45
		//Function
        InventorySize=6
		WeaponName="SR18 Battle Rifle"
		WeaponModes(0)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Burst Fire",ModeID="WM_BigBurst",Value=3.000000,bUnavailable=True)
		WeaponModes(2)=(ModeName="Full Auto",ModeID="WM_FullAuto")
		InitialWeaponMode=0
		RecoilParams(0)=RecoilParams'TacticalRecoilParams_600'
		AimParams(0)=AimParams'TacticalAimParams_600'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_Relic'
    End Object 
	
    Layouts(0)=WeaponParams'TacticalParams_Scope'
    Layouts(1)=WeaponParams'TacticalParams_RDS'
	Layouts(2)=WeaponParams'TacticalParams_IRONS'
	Layouts(3)=WeaponParams'TacticalParams_Relic'
	
	//Camos ===================================
	Begin Object Class=SRS900Params_SRS_RedTiger Name=SRS_RedTiger
	End Object
	
    Camos(7)=WeaponCamo'SRS_RedTiger'
}