class CX85WeaponParamsTactical extends BallisticWeaponParams;

static simulated function SetAttachmentParams(BallisticAttachment BWA)
{
	BWA.ModeInfos[0].TracerChance = 1;
	BWA.ModeInfos[0].TracerMix = 5;
}

defaultproperties
{
	
	//=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//5.56mm
	Begin Object Class=CX85Params_PrimaryEffect_instant Name=TacticalPrimaryEffectParams
		TraceRange=(Min=30000.000000,Max=30000.000000)
        DecayRange=(Min=1838,Max=5250) // 35-100m
		RangeAtten=0.67
		Damage=34 // 5.56mm
        HeadMult=3.25
        LimbMult=0.75
		MuzzleFlashClass=class'BallisticProV55.M50FlashEmitter'
		FlashScaleFactor=0.800000
		Recoil=120
		Chaos=0.08
		FireSound=(Sound=Sound'BW_Core_WeaponSound.SAR.SAR-Fire',Volume=0.900000,Slot=SLOT_Interact,Pitch=1.500000,bNoOverride=False)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=0.0900000
		FireAnim="Fire"
		FireEndAnim=
		FireAnimRate=1.200000
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams'
	End Object
	
	//15mm Cryon Seeker Spike
	Begin Object Class=CX85Params_PrimaryEffect_projectile Name=TacticalPrimaryEffectParams_Seeker
		Damage=50
		Recoil=512.000000
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_Seeker
		FireInterval=0.250000
		FireAnim="Fire"
		FireEndAnim=
		FireAnimRate=1.000000	
		TargetState="SeekerFlechette"
		FireEffectParams(0)=ProjectileEffectParams'TacticalPrimaryEffectParams_Seeker'
	End Object
	
	//=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=CX85Params_SecondaryEffect Name=TacticalSecondaryEffectParams
		Recoil=256.000000
		Chaos=0.5
	End Object

	Begin Object Class=CX85Params_SecondaryFire Name=TacticalSecondaryFireParams
		FireInterval=0.350000
	FireEffectParams(0)=InstantEffectParams'TacticalSecondaryEffectParams'
	End Object

	//Smart linked dart
	Begin Object Class=CX85Params_SecondaryFire Name=TacticalSecondaryFireParams_Smart
		FireInterval=0.750000
	FireEffectParams(0)=InstantEffectParams'TacticalSecondaryEffectParams'
	End Object
	
	//=================================================================
	// RECOIL
	//=================================================================
	
	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.3
		XCurve=(Points=(,(InVal=0.100000),(InVal=0.250000,OutVal=0.120000),(InVal=0.400000,OutVal=0.180000),(InVal=0.800000,OutVal=0.220000),(InVal=1.000000,OutVal=0.250000)))
		YCurve=(Points=(,(InVal=0.150000,OutVal=0.120000),(InVal=0.300000,OutVal=0.350000),(InVal=0.5,OutVal=0.445000),(InVal=0.750000,OutVal=0.750000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.05000
		YRandFactor=0.05000
		ClimbTime=0.04
		DeclineDelay=0.140000
		DeclineTime=0.75
		CrouchMultiplier=0.85
		HipMultiplier=1.25
		MaxMoveMultiplier=2.5
	End Object

	//=================================================================
	// AIM
	//=================================================================
	
	Begin Object Class=AimParams Name=TacticalAimParams
		AimSpread=(Min=384,Max=1280)
		ADSMultiplier=0.7
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		JumpOffset=(Pitch=-1024,Yaw=-1024)
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=TacticalParams
		//Layout core
		LayoutName="5.56mm Mod"
		Weight=30
		//ADS
		SightMoveSpeedFactor=0.35
		SightingTime=0.45	
		//Attachments
		PlayerSpeedFactor=0.95
		InventorySize=6
		ScopeScale=0.7
		DisplaceDurationMult=1
		MagAmmo=50
        // fixed 4x
        ZoomType=ZT_Fixed
		MaxZoom=4
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 
	
	Begin Object Class=WeaponParams Name=TacticalParams_Seeker
		//Layout core
		LayoutName="Seeker Spikes"
		Weight=30
		//ADS
		SightMoveSpeedFactor=0.35
		SightingTime=0.45	
		//Attachments
		PlayerSpeedFactor=0.95
		InventorySize=6
		ScopeScale=0.7
		DisplaceDurationMult=1
		MagAmmo=20
        // fixed 4x
        ZoomType=ZT_Fixed
		MaxZoom=4
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_Seeker'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Smart'
    End Object 
	
    Layouts(0)=WeaponParams'TacticalParams'
    Layouts(1)=WeaponParams'TacticalParams_Seeker'
}