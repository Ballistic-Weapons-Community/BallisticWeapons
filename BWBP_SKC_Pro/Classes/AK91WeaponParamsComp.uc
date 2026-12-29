class AK91WeaponParamsComp extends AK91WeaponParams;

defaultproperties
{

	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	Begin Object Class=AK91Params_PrimaryEffect Name=ArenaPrimaryEffectParams
		RangeAtten=0.75
		Damage=29
        HeadMult=2.00
        LimbMult=0.75
		PenetrateForce=0
		FlashScaleFactor=0.300000
		Heat=0.25
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.130000
		FireEndAnim=	
		AimedFireAnim="SightFire"
	FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object
		
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	Begin Object Class=AK91Params_SecondaryEffect Name=ArenaSecondaryEffectParams
		PenetrateForce=50
		FlashScaleFactor=0.600000
	End Object

	Begin Object Class=FireParams Name=ArenaSecondaryFireParams
		FireInterval=1.700000
		AmmoPerFire=0
		FireAnim="FireAlt"	
	FireEffectParams(0)=ShotgunEffectParams'ArenaSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.25
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.05000),(InVal=0.200000,OutVal=0.060000),(InVal=0.300000,OutVal=0.10000),(InVal=0.400000,OutVal=0.150000),(InVal=0.500000,OutVal=0.170000),(InVal=0.65000000,OutVal=0.100000),(InVal=0.75.000000,OutVal=0.05000),(InVal=1.000000,OutVal=0.080000)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.170000),(InVal=0.300000,OutVal=0.35000),(InVal=0.600000,OutVal=0.650000),(InVal=0.800000,OutVal=0.750000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.10000
		YRandFactor=0.10000
		ClimbTime=0.04
		DeclineDelay=0.14
		DeclineTime=0.75
		CrouchMultiplier=0.85	
		HipMultiplier=1.25
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		AimSpread=(Min=64,Max=768)
        ADSMultiplier=0.5
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ViewBindFactor=0.200000
		ChaosDeclineTime=1.500000
        ChaosSpeedThreshold=300.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=ArenaParams
		//Layout core
		Weight=30
		LayoutName="Iron Sights"
		//Attachments
		WeaponBoneScales(0)=(BoneName="Scope",Slot=61,Scale=0f)
		SightOffset=(X=10.5,Y=0,Z=1.7)
		ZoomType=ZT_Irons
		//Function
		SightingTime=0.300000
		SightMoveSpeedFactor=0.8
		MagAmmo=25
		InventorySize=6
		ReloadAnimRate=1.25
		CockAnimRate=1.25

		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
	End Object
	
	Begin Object Class=WeaponParams Name=ArenaParams_ACOG
		//Layout core
		Weight=10
		LayoutName="ACOG"
		//Attachments
		WeaponBoneScales(0)=(BoneName="Scope",Slot=61,Scale=1f)
		SightOffset=(X=0.000000,Y=0.00000,Z=3.700000)
		ZoomType=ZT_Fixed
		MaxZoom=3
		ScopeViewTex=Texture'BW_Core_WeaponTex.Attachment.SKAR-Scope'
		ReloadAnimRate=1.25
		CockAnimRate=1.25
		//Function
		SightingTime=0.350000
		SightMoveSpeedFactor=0.6
		MagAmmo=25
		InventorySize=6
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
	End Object
	
	Layouts(0)=WeaponParams'ArenaParams'
	Layouts(1)=WeaponParams'ArenaParams_ACOG'

	//Camos ===================================
}