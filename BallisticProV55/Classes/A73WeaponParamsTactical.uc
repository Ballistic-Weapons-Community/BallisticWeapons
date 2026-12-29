//=============================================================================
// A73WeaponParams
//=============================================================================
class A73WeaponParamsTactical extends A73WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================

    Begin Object Class=A73Params_ProjEffect Name=TacticalProjEffectParams
    	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
        Speed=5500.000000
        AccelSpeed=100000.000000
        Damage=50.000000
        HeadMult=2.5
        LimbMult=0.75
    	Recoil=200.000000
		Heat=0.6
        FireSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	    ProjectileClass=Class'BallisticProV55.A73Projectile'
    End Object

    Begin Object Class=FireParams Name=TacticalProjFireParams
	    FireEndAnim=
        AimedFireAnim="SightFire"
	    FireInterval=0.125000
        FireEffectParams(0)=ProjectileEffectParams'TacticalProjEffectParams'
    End Object

	//Rapid fire
    Begin Object Class=A73Params_ProjEffect Name=TacticalProjEffectParams_Rapid
    	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitterBal'
        Speed=5500.000000
        AccelSpeed=100000.000000
        Damage=30.000000
        HeadMult=2.5
        LimbMult=0.75
    	Recoil=130.000000
		Heat=0.4
        FireSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Fire',Pitch=1.1,Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
	    ProjectileClass=Class'BallisticProV55.A73ProjectileBal'
    End Object

    Begin Object Class=FireParams Name=TacticalProjFireParams_Rapid
	    FireEndAnim=
        AimedFireAnim="SightFire"
	    FireInterval=0.100000
        FireEffectParams(0)=ProjectileEffectParams'TacticalProjEffectParams_Rapid'
    End Object

	//Elite, slow powerful
    Begin Object Class=A73Params_ProjEffect Name=TacticalProjEffectParams_Elite
		ProjectileClass=Class'BallisticProV55.A73ProjectileB'
        Speed=7500.000000
        AccelSpeed=150000.000000
        Damage=70.000000
        HeadMult=2.5
        LimbMult=0.75
    	Recoil=270.000000
		Heat=0.8
		MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitterB'
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.A73E.A73E-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
    End Object

    Begin Object Class=FireParams Name=TacticalProjFireParams_Elite
		AmmoPerFire=2
	    FireEndAnim=
        AimedFireAnim="SightFire"
	    FireInterval=0.150000
        FireEffectParams(0)=ProjectileEffectParams'TacticalProjEffectParams_Elite'
    End Object

    //=================================================================
    // SECONDARY FIRE
    //=================================================================

    Begin Object Class=A73Params_PowerEffect Name=TacticalPowerEffectParams
    	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
        Speed=2700.000000
        MaxSpeed=2700.000000
        Damage=100.000000
        DamageRadius=192.000000
		Heat=3.4
        ProjectileClass=Class'BallisticProV55.A73PowerProjectile'
        BotRefireRate=0.5
    End Object

    Begin Object Class=FireParams Name=TacticalPowerFireParams
        AmmoPerFire=8
	    FireEndAnim=
        AimedFireAnim="Fire"
	    FireInterval=0.800000
        FireEffectParams(0)=ProjectileEffectParams'TacticalPowerEffectParams'
    End Object

	//Pink alt for layout 2
    Begin Object Class=A73Params_PowerEffect Name=TacticalPowerEffectParams_Rapid
    	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitterBal'
        Speed=2700.000000
        MaxSpeed=2700.000000
        Damage=100.000000
        DamageRadius=192.000000
		Heat=3.0 //
        ProjectileClass=Class'BallisticProV55.A73PowerProjectileBal'
        BotRefireRate=0.5
    End Object

    Begin Object Class=FireParams Name=TacticalPowerFireParams_Rapid
        AmmoPerFire=8
	    FireEndAnim=
        AimedFireAnim="Fire"
	    FireInterval=0.800000
        FireEffectParams(0)=ProjectileEffectParams'TacticalPowerEffectParams_Rapid'
    End Object
	
	//Elite layout alt orb
	Begin Object Class=A73Params_PowerEffect Name=TacticalPowerEffectParams_Elite
    	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitterB'
        Speed=1500.000000
        MaxSpeed=2000.000000
        Damage=110.000000
        DamageRadius=220.000000
		SplashDamage=True
		RecommendSplashDamage=True
		Heat=8.0
        FireSound=(Sound=Sound'BWBP_SKC_Sounds.A73E.A73E-Power',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
		ProjectileClass=Class'BallisticProV55.A73PowerProjectileB'
    End Object

    Begin Object Class=FireParams Name=TacticalPowerFireParams_Elite
        AmmoPerFire=16
	    FireEndAnim=
        AimedFireAnim="Fire"
	    FireInterval=0.850000
        FireEffectParams(0)=ProjectileEffectParams'TacticalPowerEffectParams_Elite'
    End Object

    //=================================================================
    // RECOIL
    //=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.25
		ADSViewBindFactor=0.7
		EscapeMultiplier=1.4
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.010000),(InVal=0.200000,OutVal=0.050000),(InVal=0.300000,OutVal=0.070000),(InVal=0.600000,OutVal=-0.060000),(InVal=0.700000,OutVal=-0.060000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.180000),(InVal=0.200000,OutVal=0.300000),(InVal=0.300000,OutVal=0.350000),(InVal=0.450000,OutVal=0.550000),(InVal=0.600000,OutVal=0.700000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.1
		YRandFactor=0.1
		ClimbTime=0.05
		DeclineDelay=0.125000
		DeclineTime=0.75
		CrouchMultiplier=0.85
		HipMultiplier=1.25
		MaxMoveMultiplier=2.5
 	End Object

    //=================================================================
    // AIM
    //=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		ADSViewBindFactor=0.00
		ADSMultiplier=0.35
		AimAdjustTime=0.60
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		AimSpread=(Min=256,Max=1024)
		AimDamageThreshold=75.000000
		ChaosDeclineTime=1.350000
		ChaosDeclineDelay=0.300000
		ChaosSpeedThreshold=300
	End Object

    //=================================================================
    // WEAPON
    //=================================================================

    Begin Object Class=A73Params_Layout Name=TacticalParams
		//Layout core
		LayoutName="Standard"
		Weight=30
		AllowedCamos(0)=0
		//Attachments
		//Function
		//SightOffset=(X=10.000000,Z=11.90000)
        SightingTime=0.35
        SightMoveSpeedFactor=0.6
	    RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
        FireParams(0)=FireParams'TacticalProjFireParams'
        AltFireParams(0)=FireParams'TacticalPowerFireParams'
    End Object 
	
	Begin Object Class=A73Params_Layout Name=TacticalParams_CQC
		//Layout core
		LayoutName="CQC"
		AllowedCamos(0)=1
		//Attachments
		//Function
		//SightOffset=(X=10.000000,Z=11.90000)
        SightingTime=0.35
        SightMoveSpeedFactor=0.6
	    RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
        FireParams(0)=FireParams'TacticalProjFireParams_Rapid'
        AltFireParams(0)=FireParams'TacticalPowerFireParams_Rapid'
	End Object
	
	Begin Object Class=WeaponParams Name=TacticalParams_Elite //slow, powerful
		//Layout core
		LayoutName="Elite"
		Weight=10
		AllowedCamos(0)=2
		//Attachments
		//Function
		MagAmmo=32
		SightPivot=(Pitch=450)
		//SightOffset=(X=10.000000,Z=11.90000)
        SightingTime=0.35
        SightMoveSpeedFactor=0.6
		InventorySize=6
	    RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
        FireParams(0)=FireParams'TacticalProjFireParams_Elite'
        AltFireParams(0)=FireParams'TacticalPowerFireParams_Elite'
	End Object
	
    Layouts(0)=WeaponParams'TacticalParams'
    Layouts(1)=WeaponParams'TacticalParams_CQC'
    Layouts(2)=WeaponParams'TacticalParams_Elite'
	
	//Camos =========================================
}