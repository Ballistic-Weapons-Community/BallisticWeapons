class MarlinWeaponParamsComp extends MarlinWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=MarlinParams_PrimaryEffect Name=ArenaPrimaryEffectParams
		TraceRange=(Min=30000.000000,Max=30000.000000)
        DecayRange=(Min=2300,Max=5000)
		RangeAtten=0.75
		Damage=82
        HeadMult=1.75
        LimbMult=0.85
		Recoil=2048.000000
		Chaos=0.800000
		BotRefireRate=0.7
		WarnTargetPct=0.5
		FireSound=(Sound=Sound'BW_Core_WeaponSound.Marlin.Mar-Fire')
	End Object

	Begin Object Class=MarlinParams_PrimaryFire Name=ArenaPrimaryFireParams
		FireInterval=0.80000
		AimedFireAnim="SightFire"
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object

	Begin Object Class=MarlinParams_PrimaryFire Name=ArenaPrimaryFireParams_Quick
		FireInterval=0.80000
		AimedFireAnim="SightFireCock"
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object
	
	//Gauss
	Begin Object Class=InstantEffectParams Name=ArenaGaussEffectParams
		TraceRange=(Min=30000.000000,Max=30000.000000)
		PenetrationEnergy=48
		RangeAtten=0.75
		Damage=100
        HeadMult=1.75
        LimbMult=0.85
		DamageType=Class'BallisticProV55.DTMarlinRifle_Gauss'
		DamageTypeHead=Class'BallisticProV55.DTMarlinRifleHead_Gauss'
		DamageTypeArm=Class'BallisticProV55.DTMarlinRifle_Gauss'
		PenetrateForce=20
		bPenetrate=True
		MuzzleFlashClass=Class'BallisticProV55.R78FlashEmitter'
		FlashScaleFactor=0.000000
		Recoil=1536.000000
		Chaos=0.800000
		BotRefireRate=0.7
		WarnTargetPct=0.5
		FireSound=(Sound=Sound'BW_Core_WeaponSound.Marlin.Mar-GFire',Volume=1.300000)
	End Object

	Begin Object Class=FireParams Name=ArenaGaussFireParams
		FireInterval=0.80000
		bCockAfterFire=True
		FireEndAnim=
		AimedFireAnim="SightFireCock"
		FireAnimRate=1.150000	
		FireEffectParams(0)=InstantEffectParams'ArenaGaussEffectParams'
	End Object
	
	//Carbine
	Begin Object Class=MarlinParams_PrimaryEffect Name=ArenaPrimaryEffectParams_Carbine
		TraceRange=(Min=30000.000000,Max=30000.000000)
        DecayRange=(Min=2300,Max=5000)
		RangeAtten=0.75
		Damage=82
        HeadMult=1.75
        LimbMult=0.85
		Recoil=2048.000000
		Chaos=0.800000
		BotRefireRate=0.7
		WarnTargetPct=0.5
		FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.Marlin.Mar-HFire',Volume=1.600000) //
	End Object

	Begin Object Class=MarlinParams_PrimaryFire Name=ArenaPrimaryFireParams_Carbine
		FireInterval=0.80000
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams_Carbine'
	End Object
	
	//Supp
	Begin Object Class=MarlinParams_PrimaryEffect Name=ArenaPrimaryEffectParams_Supp
		TraceRange=(Min=30000.000000,Max=30000.000000)
        DecayRange=(Min=2300,Max=5000)
		RangeAtten=0.75
		Damage=82
        HeadMult=1.75
        LimbMult=0.85
		Recoil=1500.000000 //
		Chaos=0.800000
		BotRefireRate=0.7
		WarnTargetPct=0.5
		MuzzleFlashClass=Class'BallisticProV55.XK2SilencedFlash'
		FlashScaleFactor=0.800000
		FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.Marlin.Mar-SFire',Volume=1.100000,Radius=192.000000,batten=false) //
	End Object

	Begin Object Class=MarlinParams_PrimaryFire Name=ArenaPrimaryFireParams_Supp
		FireInterval=0.80000
		AimedFireAnim="SightFire"
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams_Supp'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.65
		XCurve=(Points=(,(InVal=1.000000,OutVal=0.12)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.150000),(InVal=0.400000,OutVal=0.500000),(InVal=0.700000,OutVal=0.750000),(InVal=1.000000,OutVal=1.000000)))
		MaxRecoil=6400.000000
		ClimbTime=0.08
		DeclineDelay=0.25
		DeclineTime=1
		CrouchMultiplier=0.850000
		HipMultiplier=1.25
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		AimSpread=(Min=64,Max=512)
        ADSMultiplier=0.25
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		AimAdjustTime=0.400000
		ChaosDeclineDelay=1.000000
		ChaosDeclineTime=0.650000
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=MarlinParams_Layout Name=ArenaParams
		//Layout core
		LayoutName="Quick Lever"
		SpecialHint="-"
		Weight=30
		AllowedCamos(0)=0
		AllowedCamos(1)=1
		AllowedCamos(2)=2
		AllowedCamos(3)=3
		//Attachments
		WeaponBoneScales(0)=(BoneName="Gauss",Slot=19,Scale=0f)
		//ADS
		SightingTime=0.4
		SightMoveSpeedFactor=0.8
		SightOffset=(X=6.000000,Y=-0.040000,Z=2.850000)
		//Function
		WeaponModes(1)=(bUnavailable=True)
		CockAnimRate=1.25
		ReloadAnimRate=1.25
        InventorySize=5
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_Quick'
    End Object 
	
	Begin Object Class=MarlinParams_Layout Name=ArenaParams_Gauss
		//Layout core
		LayoutName="Gauss Mod"
		SpecialHint="-"
		LayoutTags="gauss"
		AllowedCamos(0)=0
		AllowedCamos(1)=1
		AllowedCamos(2)=2
		AllowedCamos(3)=3
		//Attachments
		WeaponBoneScales(0)=(BoneName="Gauss",Slot=19,Scale=1f)
		//ADS
		SightingTime=0.4
		SightMoveSpeedFactor=0.8
		SightOffset=(X=6.000000,Y=-0.060000,Z=6.300000)
		//Function
		WeaponModes(1)=(ModeName="Accelerated Shot",ModeID="WM_SemiAuto",Value=1.000000)
		CockAnimRate=1.25
		ReloadAnimRate=1.25
        InventorySize=5
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		FireParams(1)=FireParams'ArenaGaussFireParams'
    End Object 

	Begin Object Class=MarlinParams_Layout Name=ArenaParams_AdvScope
		//Layout core
		LayoutName="Tac Scope"
		LayoutTags="laser"
		AllowedCamos(0)=4
		AllowedCamos(1)=5
		AllowedCamos(2)=6
		//Attachments
		ViewOffset=(X=0,Y=10.00000,Z=-10.000000)
		LayoutMesh=SkeletalMesh'BW_Core_WeaponAnim.MarlinIvory_FPm'
		WeaponBoneScales(0)=(BoneName="Gauss",Slot=19,Scale=1f)
		WeaponBoneScales(1)=(BoneName="Suppressor",Slot=20,Scale=-1f)
		//Zoom
		ScopeViewTex=Texture'BW_Core_WeaponTex.Attachment.SKAR-Scope'
        ZoomType=ZT_Fixed
		MaxZoom=3
		//ADS
		SightMoveSpeedFactor=0.35
		SightingTime=0.45
		SightOffset=(X=30.000000,Y=0.000000,Z=9.400000)
		//Function
		WeaponModes(1)=(bUnavailable=True)
		CockAnimRate=1.25
		ReloadAnimRate=1.25
        InventorySize=5
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_Carbine'
    End Object 

	Begin Object Class=MarlinParams_Layout Name=ArenaParams_AdvSupp
		//Layout core
		LayoutName="Tac Supp"
		LayoutTags="laser"
		AllowedCamos(0)=4
		AllowedCamos(1)=5
		AllowedCamos(2)=6
		//Attachments
		ViewOffset=(X=0,Y=10.00000,Z=-10.000000)
		LayoutMesh=SkeletalMesh'BW_Core_WeaponAnim.MarlinIvory_FPm'
		WeaponBoneScales(0)=(BoneName="Gauss",Slot=19,Scale=0f)
		WeaponBoneScales(1)=(BoneName="Suppressor",Slot=20,Scale=1f)
		//ADS
		SightingTime=0.4
		SightMoveSpeedFactor=0.8
		SightOffset=(X=12.250000,Y=-0.020000,Z=3.650000)
		//Function
		WeaponModes(1)=(bUnavailable=True)
		CockAnimRate=1.25
		ReloadAnimRate=1.25
        InventorySize=5
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_Supp'
    End Object 
	
    Layouts(0)=WeaponParams'ArenaParams'
    Layouts(1)=WeaponParams'ArenaParams_Gauss'
	Layouts(2)=WeaponParams'ArenaParams_AdvSupp'
	Layouts(3)=WeaponParams'ArenaParams_AdvScope'
	
	//Camos ==========================================
}