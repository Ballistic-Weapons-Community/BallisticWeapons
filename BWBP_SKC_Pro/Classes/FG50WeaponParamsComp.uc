class FG50WeaponParamsComp extends FG50WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=FG50Params_PriStandardEffect Name=ArenaPriStandardEffectParams
		Damage=80
        HeadMult=1.75
        LimbMult=0.85
		PushbackForce=250.000000
		Recoil=768.000000
	End Object

	Begin Object Class=FireParams Name=ArenaPriStandardFireParams
		TargetState="HEAmmo"
		FireInterval=0.230000
		FireEndAnim=
		AimedFireAnim="SGCFireAimed"
		FireAnimRate=2.400000	
		FireEffectParams(0)=InstantEffectParams'ArenaPriStandardEffectParams'
	End Object
	
	Begin Object Class=FG50Params_PriControlledEffect Name=ArenaPriControlledEffectParams
		Damage=80
        HeadMult=1.75
        LimbMult=0.85
		PushbackForce=64.000000
		Recoil=512.000000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.X82.X82-Fire2',Volume=7.100000,Pitch=1.000000,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=FireParams Name=ArenaPriControlledFireParams
		TargetState="HEAmmo"
		FireInterval=0.600000
		FireEndAnim=
		AimedFireAnim="SGCFireAimed"
		FireAnimRate=2.400000	
		FireEffectParams(0)=InstantEffectParams'ArenaPriControlledEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=InstantEffectParams Name=ArenaSecStandardEffectParams
		TraceRange=(Min=15000.000000,Max=15000.000000)
		Damage=80
		DamageType=Class'BWBP_SKC_Pro.DT_FG50Torso'
		DamageTypeHead=Class'BWBP_SKC_Pro.DT_FG50Head'
		DamageTypeArm=Class'BWBP_SKC_Pro.DT_FG50Limb'
		PenetrateForce=150
		PDamageFactor=0.800000
		WallPDamageFactor=0.800000
		MuzzleFlashClass=Class'BWBP_SKC_Pro.FG50FlashEmitter'
		FlashScaleFactor=1.500000
		Recoil=768.000000
		PushBackForce=150.000000
		WarnTargetPct=0.600000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.AS50.FG50-Fire',Volume=7.100000,Slot=SLOT_Interact,bNoOverride=False)
		Heat=1.5
	End Object

	Begin Object Class=FireParams Name=ArenaSecStandardFireParams
		TargetState="RapidFire"
		FireInterval=0.165000
		FireAnim="Fire"
		FireEndAnim=
		AimedFireAnim="SGCFireAimed"
		FireAnimRate=2.400000	
		FireEffectParams(0)=InstantEffectParams'ArenaSecStandardEffectParams'
	End Object
	
	Begin Object Class=FG50Params_SecControlledEffect Name=ArenaSecControlledEffectParams
		Damage=80
		Heat=1.5
	End Object

	Begin Object Class=FireParams Name=ArenaSecControlledFireParams
		TargetState="RapidFire"
		FireInterval=0.600000
		FireAnim="CFire"
		FireEndAnim=
		AimedFireAnim="SGCFireAimed"
		FireAnimRate=2.400000	
		FireEffectParams(0)=InstantEffectParams'ArenaSecControlledEffectParams'
	End Object
	
	//Mount
	Begin Object Class=FireEffectParams Name=ArenaSecondaryEffectParams_Mount
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=ArenaSecondaryFireParams_Mount
		TargetState="Mount"
		FireInterval=0.200000
		AmmoPerFire=0
		FireEffectParams(0)=FireEffectParams'ArenaSecondaryEffectParams_Mount'
	End Object	
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.15
		XCurve=(Points=(,(InVal=0.15,OutVal=0.03),(InVal=0.400000,OutVal=-0.090000),(InVal=0.550000,OutVal=0.05000),(InVal=0.700000,OutVal=-0.07500),(InVal=1.000000,OutVal=0.1000)))
		YCurve=(Points=(,(InVal=0.20000,OutVal=0.250000),(InVal=0.400000,OutVal=0.40000),(InVal=0.600000,OutVal=0.700000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.050000
		YRandFactor=0.050000
		MaxRecoil=8192
		ClimbTime=0.1
		DeclineDelay=0.3
		DeclineTime=2
		CrouchMultiplier=0.85
		HipMultiplier=1.5
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaStandardAimParams
		ADSMultiplier=0.5
		AimSpread=(Min=128,Max=1536)
		ChaosDeclineTime=1.750000
		ChaosSpeedThreshold=300
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		JumpOffset=(Pitch=-6000,Yaw=2000)
	End Object 

	Begin Object Class=AimParams Name=ArenaControlledAimParams
		AimAdjustTime=1
		ADSMultiplier=0.4
		AimSpread=(Min=64,Max=768)
		ChaosDeclineTime=1.25
		ChaosSpeedThreshold=300
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		JumpOffset=(Pitch=-6000,Yaw=2000)
	End Object 

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=FG50Params_Layout Name=ArenaParams
		//Layout core
		Weight=30
		LayoutName="Holosight"
		//Attachments
		SightMoveSpeedFactor=0.7
		SightingTime=0.60000		
		//Function
		PlayerJumpFactor=0.9
		DisplaceDurationMult=1.4
		ReloadAnimRate=1.25
		CockAnimRate=1.25
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaStandardAimParams'
		AimParams(1)=AimParams'ArenaControlledAimParams'
		FireParams(0)=FireParams'ArenaPriControlledFireParams'
		FireParams(1)=FireParams'ArenaPriStandardFireParams'
		AltFireParams(0)=FireParams'ArenaSecControlledFireParams'
		AltFireParams(1)=FireParams'ArenaSecStandardFireParams'
    End Object 

	Begin Object Class=FG50Params_Layout Name=ArenaParams_Bipod
		//Layout core
		Weight=20
		LayoutName="Bipod"
		AltFireHint="Deploy turret"
		//Attachments
		WeaponBoneScales(0)=(BoneName="Scope",Slot=50,Scale=0f)
		WeaponBoneScales(1)=(BoneName="Holosight",Slot=51,Scale=0f)
		WeaponBoneScales(2)=(BoneName="Support",Slot=52,Scale=1f)
		WeaponBoneScales(3)=(BoneName="LegLeft",Slot=53,Scale=1f)
		WeaponBoneScales(4)=(BoneName="LegRight",Slot=54,Scale=1f)
		SightOffset=(X=0.00,Y=0.05,Z=2.00)
		SightMoveSpeedFactor=0.7
		SightingTime=0.60000		
		//Function
		PlayerJumpFactor=0.9
		DisplaceDurationMult=1.4
		ReloadAnimRate=1.25
		CockAnimRate=1.25
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaStandardAimParams'
		AimParams(1)=AimParams'ArenaControlledAimParams'
		FireParams(0)=FireParams'ArenaPriControlledFireParams'
		FireParams(1)=FireParams'ArenaPriStandardFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams_Mount'
		AltFireParams(1)=FireParams'ArenaSecondaryFireParams_Mount'
    End Object 
	
    Layouts(0)=WeaponParams'ArenaParams'
    Layouts(1)=WeaponParams'ArenaParams_Bipod'

	//Camos ===================================
}