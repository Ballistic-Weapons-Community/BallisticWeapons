class BOGPWeaponParamsComp extends BOGPWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	

    Begin Object Class=BOGPParams_GrenadeEffect Name=ArenaGrenadeEffectParams
		Speed=4200.000000 // 80 m/s
		MaxSpeed=4200.000000
		Damage=100
        ImpactDamage=125
		DamageRadius=1024.000000
		Recoil=3072
        Chaos=0.700000
        Inaccuracy=(X=64,Y=64)
    End Object

    Begin Object Class=FireParams Name=ArenaGrenadeFireParams
        PreFireAnim=
        FireEffectParams(0)=ProjectileEffectParams'ArenaGrenadeEffectParams'
        bCockAfterFire=True
    End Object 

    Begin Object Class=BOGPParams_FlareEffect_projectile Name=ArenaFlareEffectParams
		Recoil=1536
    End Object

    Begin Object Class=FireParams Name=ArenaFlareFireParams
        PreFireAnim=
        FireEffectParams(0)=ProjectileEffectParams'ArenaFlareEffectParams'
        bCockAfterFire=True
    End Object 

    //=================================================================
    // SECONDARY FIRE
    //=================================================================	

    Begin Object Class=FireEffectParams Name=ArenaAltEffectParams
        EffectString="Switch grenade"
    End Object

    Begin Object Class=FireParams Name=ArenaAltFireParams
        AmmoPerFire=0
        FireInterval=0.200000
        FireEffectParams(0)=FireEffectParams'ArenaAltEffectParams'
    End Object

	//=================================================================
	// RECOIL
	//=================================================================

    Begin Object Class=RecoilParams Name=ArenaRecoilParams
        ViewBindFactor=0.6
        YawFactor=0.000000
        XRandFactor=0.250000
        YRandFactor=0.250000
		ClimbTime=0.075
		DeclineDelay=0.200000
        DeclineTime=1.000000
		CrouchMultiplier=1
		HipMultiplier=1.25
    End Object

	//=================================================================
	// AIM
	//=================================================================

    Begin Object Class=AimParams Name=ArenaAimParams
        AimSpread=(Min=16,Max=378)
        JumpChaos=0.750000
        ChaosDeclineTime=1.000000
    End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

    Begin Object Class=WeaponParams Name=ArenaParams
        WeaponBoneScales(0)=(BoneName="Scope",Slot=5,Scale=0f)
		CockAnimRate=1.50000
		ReloadAnimRate=1.250000
        DisplaceDurationMult=0.75
        MagAmmo=1
        SightingTime=0.200000
        InventorySize=3
		SightPivot=(Pitch=300)
		ViewOffset=(X=6.00,Y=4.50,Z=-4.50)
		//SightOffset=(X=-5.000000,Y=0.080000,Z=8.550000)
		SightMoveSpeedFactor=0.9
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
        FireParams(0)=FireParams'ArenaGrenadeFireParams'
        FireParams(1)=FireParams'ArenaFlareFireParams'
        AltFireParams(0)=FireParams'ArenaAltFireParams'
    End Object 
    Layouts(0)=WeaponParams'ArenaParams'
	
	//Camos ====================================
}