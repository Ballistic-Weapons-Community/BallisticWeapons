class SRS900WeaponParamsComp extends SRS900WeaponParams;

defaultproperties
{    
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//Scope
	Begin Object Class=SRS900Params_PrimaryEffect Name=ArenaPrimaryEffectParams
        DecayRange=(Min=2300,Max=6000)
		RangeAtten=0.75
		Damage=60
        HeadMult=2.00
		FireSound=(Sound=Sound'BW_Core_WeaponSound.SRS900.SRS-Fire',Radius=1536.000000,Slot=SLOT_Interact,bNoOverride=False,batten=false)
		Recoil=600.000000
		Chaos=0.070000
	End Object

	Begin Object Class=SRS900Params_PrimaryFire Name=ArenaPrimaryFireParams
		BurstFireRateFactor=0.55
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object
	
	//Optic
	Begin Object Class=SRS900Params_PrimaryEffect Name=ArenaPrimaryEffectParams_600
        DecayRange=(Min=2300,Max=6000)
		RangeAtten=0.75
		Damage=60
        HeadMult=2.00
		Recoil=600.000000
		Chaos=0.065000 //
		FireSound=(Sound=Sound'BW_Core_WeaponSound.SRS900.SRS-Fire',Radius=1536.000000,Slot=SLOT_Interact,bNoOverride=False,batten=false)
	End Object

	Begin Object Class=SRS900Params_PrimaryFire Name=ArenaPrimaryFireParams_600
		FireAnimRate=0.85
		BurstFireRateFactor=0.55
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams_600'
	End Object
		
	Begin Object Class=SRS900Params_PrimaryEffect Name=ArenaPrimaryEffectParams_Relic
        DecayRange=(Min=2300,Max=6000)
		RangeAtten=0.75
		Damage=60
        HeadMult=2.00
		Recoil=550.000000 //-50
		Chaos=0.075000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SRSM2.SRSM2-Fire3',Pitch=0.900000,Volume=1.500000)
	End Object

	Begin Object Class=SRS900Params_PrimaryFire Name=ArenaPrimaryFireParams_Relic
		FireAnimRate=0.85
		BurstFireRateFactor=0.55
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams_Relic'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.25
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.050000),(InVal=0.250000,OutVal=-0.020000),(InVal=0.400000,OutVal=0.1000),(InVal=0.800000,OutVal=-0.04000),(InVal=1.000000,OutVal=0.00000)))
		YCurve=(Points=(,(InVal=0.120000,OutVal=0.11000),(InVal=0.300000,OutVal=0.330000),(InVal=0.500000,OutVal=0.5000),(InVal=0.750000,OutVal=0.750000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.05000
		YRandFactor=0.05000
		ClimbTime=0.04
		DeclineDelay=0.22
		DeclineTime=0.75
		CrouchMultiplier=1
		HipMultiplier=1.5
	End Object
	 
	Begin Object Class=RecoilParams Name=ArenaRecoilParams_600
		ViewBindFactor=0.25
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.050000),(InVal=0.250000,OutVal=-0.020000),(InVal=0.400000,OutVal=0.1000),(InVal=0.800000,OutVal=-0.04000),(InVal=1.000000,OutVal=0.00000)))
		YCurve=(Points=(,(InVal=0.120000,OutVal=0.11000),(InVal=0.300000,OutVal=0.330000),(InVal=0.500000,OutVal=0.5000),(InVal=0.750000,OutVal=0.750000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.1000
		YRandFactor=0.1000
		ClimbTime=0.04
		DeclineDelay=0.22
		DeclineTime=0.75
		CrouchMultiplier=1
		HipMultiplier=1.5
	End Object
	 
	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		AimSpread=(Min=64,Max=768)
        ADSMultiplier=0.35
		ChaosDeclineTime=0.75
        ChaosSpeedThreshold=300
	End Object

	Begin Object Class=AimParams Name=ArenaAimParams_600
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		AimSpread=(Min=64,Max=768)
        ADSMultiplier=0.35
		ChaosDeclineTime=0.75
        ChaosSpeedThreshold=300
	End Object
	
	//=================================================================
	// BASIC PARAMS
	//=================================================================	

    Begin Object Class=SRS900Params_Layout Name=ArenaParams_Scope
		//Layout core
		LayoutName="Adv Scope"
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
		SightOffset=(X=9.000000,Z=3.150000)
		//Function
		CockAnimRate=1.250000
		ReloadAnimRate=1.250000
		SightingTime=0.50000
		SightMoveSpeedFactor=0.6
        InventorySize=6
        ZoomType=ZT_Logarithmic
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
    End Object 
	
	Begin Object Class=SRS900Params_Layout Name=ArenaParams_RDS
		//Layout core
		LayoutName="Holosight"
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
		SightOffset=(X=1.500000,Z=2.03)
		//Function
		CockAnimRate=1.250000
		ReloadAnimRate=1.250000
        InventorySize=6
		SightMoveSpeedFactor=0.8
		RecoilParams(0)=RecoilParams'ArenaRecoilParams_600'
		AimParams(0)=AimParams'ArenaAimParams_600'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_600'
    End Object
	
	Begin Object Class=SRS900Params_Layout Name=ArenaParams_IRONS
		//Layout core
		LayoutName="Irons"
		LayoutTags="irons"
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
		SightOffset=(X=0.250000,Z=1.30000)
		//Function
		CockAnimRate=1.250000
		ReloadAnimRate=1.250000
        InventorySize=6
		SightMoveSpeedFactor=0.9
		RecoilParams(0)=RecoilParams'ArenaRecoilParams_600'
		AimParams(0)=AimParams'ArenaAimParams_600'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_600'
    End Object 
	
	Begin Object Class=SRS900Params_Layout Name=ArenaParams_Relic
		//Layout core
		LayoutName="Relic"
		Weight=1
		AllowedCamos(0)=8
		AllowedCamos(1)=9
		//Attachments
		LayoutMesh=SkeletalMesh'BW_Core_WeaponAnim.SR18_FPm'
		AttachmentMesh=SkeletalMesh'BW_Core_WeaponAnim.SR18_TPm'
		SightOffset=(X=-1.000000,Z=0.85000)
		//Function
		CockAnimRate=1.250000
		ReloadAnimRate=1.250000
		WeaponModes(0)=(ModeName="Semi",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Burst",ModeID="WM_BigBurst",Value=3.000000,bUnavailable=True)
		WeaponModes(2)=(ModeName="Auto",ModeID="WM_FullAuto")
		InitialWeaponMode=0
        InventorySize=6
		SightMoveSpeedFactor=0.9
		WeaponName="SR18 Battle Rifle"
		RecoilParams(0)=RecoilParams'ArenaRecoilParams_600'
		AimParams(0)=AimParams'ArenaAimParams_600'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_Relic'
    End Object 
	
    Layouts(0)=WeaponParams'ArenaParams_Scope'
    Layouts(1)=WeaponParams'ArenaParams_RDS'
	Layouts(2)=WeaponParams'ArenaParams_Irons'
	Layouts(3)=WeaponParams'ArenaParams_Relic'
	
	//Camos ===================================
	Begin Object Class=SRS900Params_SRS_RedTiger Name=SRS_RedTiger
	End Object
	
    Camos(7)=WeaponCamo'SRS_RedTiger'
}