class CX85WeaponParamsClassic extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//Seeker Shot
	Begin Object Class=CX85Params_PrimaryEffect_projectile Name=ClassicPrimaryEffectParams
		Damage=45
		Recoil=256.000000
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.150000
		FireAnim="Fire"
		FireEndAnim=
		FireAnimRate=1.000000	
		TargetState="SeekerFlechette"
		FireEffectParams(0)=ProjectileEffectParams'ClassicPrimaryEffectParams'
	End Object
	
	//556mm ammo
	Begin Object Class=CX85Params_PrimaryEffect_instant Name=ClassicPrimaryEffectParams_556mm
		TraceRange=(Min=10000.000000,Max=13000.000000)
		WaterTraceRange=10400.0
		DecayRange=(Min=0.0,Max=0.0)
		RangeAtten=0.900000
		Damage=24
		HeadMult=3.125
		LimbMult=0.5
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter'
		FlashScaleFactor=1.6
		FireSound=(Sound=Sound'BWBP_OP_Sounds.CX61.CX61-Fire',Slot=SLOT_Interact,bNoOverride=False)
		Recoil=150
		Chaos=0.03
		Inaccuracy=(X=48,Y=48)
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams_556mm
		FireInterval=0.08000
		FireAnim="Fire"
		FireEndAnim=
		FireAnimRate=1.200000
		FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams_556mm'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=CX85Params_SecondaryEffect Name=ClassicSecondaryEffectParams
		RangeAtten=0.350000
		PenetrateForce=0
		bPenetrate=False
	End Object

	Begin Object Class=CX85Params_SecondaryFire Name=ClassicSecondaryFireParams
		FireInterval=0.350000
		FireEffectParams(0)=InstantEffectParams'ClassicSecondaryEffectParams'
	End Object

	Begin Object Class=CX85Params_SecondaryFire Name=ClassicSecondaryFireParams_Smart
		FireInterval=0.700000
		FireEffectParams(0)=InstantEffectParams'ClassicSecondaryEffectParams'
	End Object

	//=================================================================
	// RECOIL
	//=================================================================
	
	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		ViewBindFactor=0.6
		XCurve=(Points=(,(InVal=0.100000),(InVal=0.250000,OutVal=0.120000),(InVal=0.400000,OutVal=0.180000),(InVal=0.800000,OutVal=0.220000),(InVal=1.000000,OutVal=0.250000)))
		YCurve=(Points=(,(InVal=0.150000,OutVal=0.120000),(InVal=0.300000,OutVal=0.350000),(InVal=0.500000,OutVal=0.445000),(InVal=0.750000,OutVal=0.750000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.25000
		YRandFactor=0.25000
		DeclineTime=1.000000
		DeclineDelay=0.100000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=32,Max=2048)
		AimAdjustTime=0.800000
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.600000
		ChaosDeclineTime=2.000000
		SprintChaos=0.450000
		SprintOffset=(Pitch=-3000,Yaw=-8000)
		JumpChaos=0.450000
		JumpOffset=(Pitch=-1024,Yaw=-1024)
		FallingChaos=0.450000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=WeaponParams Name=ClassicParams
		//Layout core
		LayoutName="Seeker Spikes"
		Weight=30
		//ADS
		SightMoveSpeedFactor=0.5
		SightingTime=0.700000
		//Attachments
		PlayerSpeedFactor=0.9
		PlayerJumpFactor=0.9
		InventorySize=8
		//ReloadAnimRate=0.800000
		DisplaceDurationMult=1
		bNeedCock=True
		MagAmmo=32
        ZoomType=ZT_Logarithmic
        RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_Smart'
    End Object 

	Begin Object Class=WeaponParams Name=ClassicParams_556
		//Layout core
		LayoutName="5.56mm Mod"
		Weight=30
		//ADS
		SightMoveSpeedFactor=0.5
		SightingTime=0.700000
		//Attachments
		PlayerSpeedFactor=0.9
		PlayerJumpFactor=0.9
		InventorySize=8
		//ReloadAnimRate=0.800000
		DisplaceDurationMult=1
		bNeedCock=True
		MagAmmo=50
        ZoomType=ZT_Logarithmic
        RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams_556mm'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
    End Object 
    Layouts(0)=WeaponParams'ClassicParams'
    Layouts(1)=WeaponParams'ClassicParams_556'
}