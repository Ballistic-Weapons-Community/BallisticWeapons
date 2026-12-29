class BlackOpsWristBladeWeaponParamsClassic extends BallisticWeaponParams;

defaultproperties
{

	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	Begin Object Class=BlackOpsWristBladeParams_PrimaryEffect Name=ClassicPrimaryEffectParams
		Damage=55
		HeadMult=2.0
		LimbMult=0.8
	End Object
		
	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.700000
		AmmoPerFire=0
		FireAnim="Slash1"
		FireAnimRate=0.900000
	FireEffectParams(0)=MeleeEffectParams'ClassicPrimaryEffectParams'
	End Object
		
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	Begin Object Class=BlackOpsWristBladeParams_SecondaryEffect Name=ClassicSecondaryEffectParams
		Damage=115
		HeadMult=1.5
		LimbMult=0.8
	End Object
		
	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=0.800000
		AmmoPerFire=0
		PreFireAnim="PrepHack"
		FireAnim="Hack"
	FireEffectParams(0)=MeleeEffectParams'ClassicSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		DeclineTime=1.500000
		CrouchMultiplier=0.800000
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams
		SprintOffSet=(Pitch=-3000,Yaw=-4000)
        ChaosDeclineTime=0.320000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=ClassicParams
		//Layout core
		LayoutName="Single"
		AltFireHint="Lunge stab (hold)"
		LayoutTags="single"
		Weight=5
		//Visual
		LayoutMesh=SkeletalMesh'BWBP_SKC_Anim.BOBOg_FPm'
		//Function
		PlayerSpeedFactor=1.20000
		MagAmmo=1
		InventorySize=2
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	
	Begin Object Class=WeaponParams Name=ClassicParams_Double
		//Layout core
		LayoutName="Double"
		Weight=10
		//Function
		PlayerSpeedFactor=1.10000
		MagAmmo=1
		InventorySize=2
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	
	Layouts(0)=WeaponParams'ClassicParams'
	Layouts(1)=WeaponParams'ClassicParams_Double'


}