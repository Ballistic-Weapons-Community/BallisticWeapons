class MD24WeaponParamsComp extends MD24WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//9mm
	Begin Object Class=MD24Params_PrimaryEffect Name=ArenaPrimaryEffectParams
		TraceRange=(Min=4000.000000,Max=4000.000000)
        DecayRange=(Min=525,Max=1225)
		Damage=23
        HeadMult=2.00
        LimbMult=0.75
		Recoil=256.000000
		Chaos=0.200000
		WarnTargetPct=0.300000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.MD24.MD24_Fire',Volume=4.000000)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.13000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1.450000	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object
	
	//9mm Supp
	Begin Object Class=MD24Params_PrimaryEffect Name=ArenaPrimaryEffectParams_Supp
		TraceRange=(Min=4000.000000,Max=4000.000000)
        DecayRange=(Min=525,Max=1225)
		Damage=23
        HeadMult=2.00
        LimbMult=0.75
		MuzzleFlashClass=Class'BallisticProV55.XK2SilencedFlash' //
		FlashScaleFactor=0.650000 //
		FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.MD24.MD24_FireSil',Volume=0.800000,Radius=48.000000,batten=false) ///
		Recoil=230.000000 //
		Chaos=0.200000
		WarnTargetPct=0.300000
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams_Supp
		FireInterval=0.13000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1.450000	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams_Supp'
	End Object
	
	//9mm Tac Knife
	Begin Object Class=MD24Params_PrimaryEffect Name=ArenaPrimaryEffectParams_TacKnife
		TraceRange=(Min=4000.000000,Max=4000.000000)
        DecayRange=(Min=525,Max=1225)
		Inaccuracy=(X=256,Y=256) //
		Damage=23
        HeadMult=2.00
        LimbMult=0.75
		Recoil=512.000000 //
		Chaos=1.200000 //
		WarnTargetPct=0.300000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.MD24.MD24_Fire',Volume=4.000000)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams_TacKnife
		FireInterval=0.13000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1.450000	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams_TacKnife'
	End Object
	
	//10mm
	Begin Object Class=MD24Params_PrimaryEffect Name=ArenaPrimaryEffectParams_10mm
		TraceRange=(Min=4000,Max=4000)
        DecayRange=(Min=788,Max=1838)
        RangeAtten=0.67
		Damage=35
        HeadMult=2.00
        LimbMult=0.75
		FlashScaleFactor=0.850000
		Recoil=512.000000
		Chaos=0.200000
		WarnTargetPct=0.300000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.MD24.MD24_FireHeavy',Volume=4.000000)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams_10mm
		FireInterval=0.23000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1.20000	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams_10mm'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================		
	
	//Scope
	Begin Object Class=FireEffectParams Name=ArenaSecondaryEffectParams
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=ArenaSecondaryFireParams
		TargetState="Scope"
		FireInterval=0.200000
		AmmoPerFire=0
		FireEffectParams(0)=FireEffectParams'ArenaSecondaryEffectParams'
	End Object	
	
	//Stab
	Begin Object Class=MD24Params_SecondaryEffect_melee Name=ArenaSecondaryEffectParams_TacKnife
		Damage=35.0
	End Object
	
	Begin Object Class=FireParams Name=ArenaSecondaryFireParams_TacKnife
		AmmoPerFire=0
		BurstFireRateFactor=1.00
		FireAnim="Stab"
		FireEffectParams(0)=MeleeEffectParams'ArenaSecondaryEffectParams_TacKnife'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.65
		XRandFactor=0.03000
		YRandFactor=0.03000
		ClimbTime=0.06
		DeclineDelay=0.250000
		DeclineTime=0.35
		CrouchMultiplier=1
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		ADSMultiplier=2
		AimAdjustTime=0.450000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=MD24Params_Layout Name=ArenaParams
		//Layout core
		LayoutName="9mm RDS"
		Weight=30
		//Attachments
		WeaponBoneScales(0)=(BoneName="IronSights",Slot=50,Scale=0f)
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_RMR',BoneName="Slide",AugmentOffset=(x=5,y=0,z=4),Scale=0.05,AugmentRot=(Pitch=0,Roll=0,Yaw=-32768))
		//ADS
		SightOffset=(X=-7.00000,Y=-0.01,Z=1.82)
        SightMoveSpeedFactor=0.9
		SightingTime=0.200000
		//Function
		ReloadAnimRate=1.25
        DisplaceDurationMult=0.33
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object	

	Begin Object Class=MD24Params_Layout Name=ArenaParams_Supp
		//Layout core
		LayoutName="9mm Suppressed"
		Weight=10
		//Attachments
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_SuppressorSOCOM',BoneName="Muzzle",Scale=0.04,AugmentRot=(Pitch=0,Roll=0,Yaw=-32768))
		//ADS
		SightOffset=(X=-7.00000,Y=-0.01,Z=1.82)
        SightMoveSpeedFactor=0.9
		SightingTime=0.200000
		//Function
		ReloadAnimRate=1.25
        DisplaceDurationMult=0.33
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_Supp'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object	

	Begin Object Class=MD24Params_Layout Name=ArenaParams_TacKnife
		//Layout core
		LayoutName="9mm Tac Knife"
		AltFireHint="Stab"
		LayoutTags="tacknife"
		Weight=10
		//Attachments
		LayoutMesh=SkeletalMesh'BW_Core_WeaponAnim.MD24Melee_FPm'
		WeaponBoneScales(0)=(BoneName="IronSights",Slot=50,Scale=0f)
		//GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_RMR',BoneName="Slide",AugmentOffset=(x=5,y=0,z=4),Scale=0.05,AugmentRot=(Pitch=0,Roll=0,Yaw=-32768))
		//ADS
		SightOffset=(X=-7.00000,Y=-0.01,Z=1.82)
        SightMoveSpeedFactor=0.9
		SightingTime=0.200000
		//Function
		bDualBlocked=true
		ReloadAnimRate=1.25
        DisplaceDurationMult=0.33
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams_TacKnife'
    End Object	

	Begin Object Class=MD24Params_Layout Name=ArenaParams_10mm
		//Layout core
		LayoutName="10mm Super"
		Weight=30
		//Attachments
		//ADS
		SightOffset=(X=-7.00000,Y=0,Z=1.7)
        SightMoveSpeedFactor=0.9
		SightingTime=0.200000
		//Function
		ReloadAnimRate=1.25
        DisplaceDurationMult=0.33
		MagAmmo=12
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_10mm'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object
    
	Layouts(0)=WeaponParams'ArenaParams'
	Layouts(1)=WeaponParams'ArenaParams_Supp'
	Layouts(2)=WeaponParams'ArenaParams_TacKnife'
	Layouts(3)=WeaponParams'ArenaParams_10mm'
	
	//Camos ==========================================
}