class MRS138WeaponParamsComp extends MRS138WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//Shot
	Begin Object Class=MRS138Params_PrimaryEffect_shotgun Name=ArenaPrimaryEffectParams
		TraceRange=(Min=2048.000000,Max=2048.000000)
        DecayRange=(Min=500,Max=2000)
		RangeAtten=0.2
		TraceCount=8
		Damage=16
		Recoil=1536.000000
		Chaos=0.400000
		BotRefireRate=0.7
		WarnTargetPct=0.5
		Inaccuracy=(X=256,Y=256)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.550000
		FireAnim="FireCombined"
		FireEndAnim=	
		FireEffectParams(0)=ShotgunEffectParams'ArenaPrimaryEffectParams'
	End Object
	
	//HE
	Begin Object Class=GrenadeEffectParams Name=ArenaPrimaryEffectParams_Frag
		ProjectileClass=Class'BallisticProV55.MRS138Slug_HE'
		SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
		Speed=9000.000000
        MaxSpeed=450000.000000
        AccelSpeed=300000.000000
		ImpactDamage=100.0f
		Damage=100.0f
		PushbackForce=100.000000
		DamageRadius=256.000000
		MomentumTransfer=60000.000000
		MuzzleFlashClass=Class'BallisticProV55.MRS138FlashEmitter_C'
		Recoil=2472.000000
		Chaos=1.000000
		BotRefireRate=0.5
		WarnTargetPct=0.75	
		FireSound=(Sound=Sound'BW_Core_WeaponSound.MRS38.RSS-Fire',Volume=1.500000)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams_Frag
		TargetState="Projectile"
		FireInterval=0.850000
		FireAnim="FireCombined"
		FireEndAnim=	
		FireAnimRate=0.8500000	
	FireEffectParams(0)=GrenadeEffectParams'ArenaPrimaryEffectParams_Frag'
	End Object
	
	//Gas
	Begin Object Class=GrenadeEffectParams Name=ArenaPrimaryEffectParams_Gas
		ProjectileClass=Class'BallisticProV55.MRS138Slug_Gas'
		SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
		Speed=9000.000000
        MaxSpeed=450000.000000
        AccelSpeed=300000.000000
		ImpactDamage=50.0f
		Damage=50.0f
		PushbackForce=100.000000
		DamageRadius=128.000000
		MomentumTransfer=60000.000000
		MuzzleFlashClass=Class'BallisticProV55.MRS138FlashEmitter_C'
		Recoil=2472.000000
		Chaos=1.000000
		BotRefireRate=0.5
		WarnTargetPct=0.75	
		FireSound=(Sound=Sound'BW_Core_WeaponSound.MRS38.RSS-FireSlug',Volume=1.250000)	
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams_Gas
		TargetState="Projectile"
		FireInterval=0.850000
		FireAnim="FireCombined"
		FireEndAnim=	
		FireAnimRate=0.8500000	
	FireEffectParams(0)=GrenadeEffectParams'ArenaPrimaryEffectParams_Gas'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=MRS138Params_SecondaryEffect Name=ArenaSecondaryEffectParams
		Damage=8
	End Object

	Begin Object Class=FireParams Name=ArenaSecondaryFireParams
		FireInterval=0.900000
		AmmoPerFire=0
		PreFireAnim=
		FireAnim="TazerStart"	
		FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

    Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.6
		XCurve=(Points=(,(InVal=1.000000,OutVal=0.05)))
		YCurve=(Points=(,(InVal=0.2,OutVal=0.2),(InVal=0.4,OutVal=0.45),(InVal=0.75,OutVal=0.7),(InVal=1.000000,OutVal=1)))
		XRandFactor=0.1
		YRandFactor=0.1
		MaxRecoil=8192
		ClimbTime=0.075
		DeclineDelay=0.50000
		DeclineTime=0.75
		CrouchMultiplier=1
		HipMultiplier=1.25
    End Object
	
	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		ADSMultiplier=0.5
		ChaosSpeedThreshold=300
		ChaosDeclineTime=0.750000
		AimSpread=(Min=0,Max=0)
		SprintOffset=(Pitch=-2048,Yaw=-2048)
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=MRS138Params_Layout Name=ArenaParams
		//Layout core
		Weight=30
		LayoutName="10ga Shot"
		//ADS
		SightMoveSpeedFactor=0.9
		SightOffset=(X=-6,Z=2.1)
		//Function
		ReloadAnimRate=1.500000
		CockAnimRate=1.200000
		MagAmmo=6
        InventorySize=5
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 

	Begin Object Class=MRS138Params_Layout Name=ArenaParams_Frag
		//Layout core
		LayoutName="10ga HE Slug"
		//Attachments
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_Reflex',BoneName="CombatShotgun",Scale=0.05,AugmentOffset=(x=65,y=0,z=20),AugmentRot=(Pitch=0,Roll=0,Yaw=32768))
		//ADS
		SightMoveSpeedFactor=0.9
		SightOffset=(X=-5.000000,Y=0.200000,Z=3.0000)
		//Function
		ReloadAnimRate=1.500000
		CockAnimRate=1.000000
		MagAmmo=6
        InventorySize=5
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_Frag'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 

	Begin Object Class=MRS138Params_Layout Name=ArenaParams_Gas
		//Layout core
		LayoutName="10ga Teargas Slug"
		//ADS
		SightMoveSpeedFactor=0.9
		SightOffset=(X=-6,Z=2.1)
		//Function
		ReloadAnimRate=1.500000
		CockAnimRate=1.000000
		MagAmmo=6
        InventorySize=5
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_Gas'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'ArenaParams'
    Layouts(1)=WeaponParams'ArenaParams_Frag'
    Layouts(2)=WeaponParams'ArenaParams_Gas'
	
	//Camos =====================================
}