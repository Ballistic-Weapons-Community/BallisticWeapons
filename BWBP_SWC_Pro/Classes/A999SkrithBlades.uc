// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=b182196dd36b
//=============================================================================
// A909SkrithBlades.
//
// The A999 Energy blades are modified A909 blades
// Uses a charge system to change damage and effects
//=============================================================================
class A999SkrithBlades extends A909SkrithBlades;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
var Emitter		TazerEffectL1;
//var Emitter		TazerEffectL2;
var Emitter		TazerEffectR1;
//var Emitter		TazerEffectR2;
var float		TazerTime;
var() float		ChargeLevel;
var bool		bChargeOn;

replication
{
	reliable if (ROLE==ROLE_Authority)
		ClientSetCharge, ChargeLevel, bChargeOn, StartTazer, KillTazer;//start/kill are new
}


simulated function PostBeginPlay()
{
	Super.PostBeginPlay();
	//Random energy for blades
	ChargeLevel = Rand(10);

}

simulated function BringUp(optional Weapon PrevWeapon)
{

    	if ( (TazerEffectL1 == None || TazerEffectR1 == None) && bChargeOn /*ChargeLevel > 0*/ )
    		StartTazer();
    
	super.BringUp(PrevWeapon);
}




function GiveTo(Pawn Other, optional Pickup Pickup)
{
	local bool bJustSpawned;

	bJustSpawned = Other.FindInventoryType(class) == None;
	super.GiveTo(Other, Pickup);
	if (bJustSpawned)
	{
		if (A999Pickup(Pickup) != None)
			ChargeLevel = FMax( 0.0, A999Pickup(Pickup).ChargeLevel - (level.TimeSeconds - A999Pickup(Pickup).ChargeTime) * 0.25 );
		if (level.NetMode == NM_ListenServer || level.NetMode == NM_DedicatedServer)
			ClientSetCharge(ChargeLevel);
    
	}
}

simulated function float ChargeBar()
{
	return ChargeLevel / 10;
}

//Creates the tazer effects and changes the firing mode properties
simulated function StartTazer()
{
   	TazerTime = 0;
	if (Role==ROLE_Authority)
		A999Attachment(ThirdPersonActor).bTazerOn = true;
	if (Instigator.IsLocallyControlled() && TazerEffectL1 == None)
	{
		TazerEffectL1 = Spawn(class'A999TazerEffect',self,,location);
		class'BallisticEmitter'.static.ScaleEmitter(TazerEffectL1, DrawScale);
		AttachToBone(TazerEffectL1, 'LBladeMid');
		
	}

	if (Instigator.IsLocallyControlled() && TazerEffectR1 == None)
	{
		TazerEffectR1 = Spawn(class'A999TazerEffectR',self,,location);
		class'BallisticEmitter'.static.ScaleEmitter(TazerEffectR1, DrawScale);
		AttachToBone(TazerEffectR1, 'RBladeMid');
	}



	A999PrimaryFire(FireMode[0]).BallisticFireSound.Sound=A999PrimaryFire(FireMode[0]).Default.BallisticFireSound.Sound;
	A999PrimaryFire(FireMode[0]).ApplyFireEffectParams(A999PrimaryFire(FireMode[0]).Params.FireEffectParams[0]); // back to the params' damage
     	A999PrimaryFire(FireMode[0]).DamageType=A999PrimaryFire(FireMode[0]).Default.DamageType;
     	A999PrimaryFire(FireMode[0]).DamageTypeHead=A999PrimaryFire(FireMode[0]).Default.DamageTypeHead;
     	A999PrimaryFire(FireMode[0]).DamageTypeArm=A999PrimaryFire(FireMode[0]).Default.DamageTypeArm;

	A999SecondaryFire(FireMode[1]).BallisticFireSound.Sound=A999SecondaryFire(FireMode[1]).Default.BallisticFireSound.Sound;
	A999SecondaryFire(FireMode[1]).ApplyFireEffectParams(A999SecondaryFire(FireMode[1]).Params.FireEffectParams[0]); // back to the params' damage
     	A999SecondaryFire(FireMode[1]).DamageType=A999SecondaryFire(FireMode[1]).Default.DamageType;
     	A999SecondaryFire(FireMode[1]).DamageTypeHead=A999SecondaryFire(FireMode[1]).Default.DamageTypeHead;
     	A999SecondaryFire(FireMode[1]).DamageTypeArm=A999SecondaryFire(FireMode[1]).Default.DamageTypeArm;

}

//Kills the tazer effects and changes the firing mode properties
simulated function KillTazer()
{
	if (TazerEffectL1 != None)
		TazerEffectL1.Kill();
	if (TazerEffectR1 != None)
		TazerEffectR1.Kill();

	if (Role==ROLE_Authority && ThirdPersonActor != None)
		A999Attachment(ThirdPersonActor).bTazerOn = false;

	A999PrimaryFire(FireMode[0]).BallisticFireSound.Sound=SoundGroup'BW_Core_WeaponSound.A909.A909Slash';//,Radius=32.000000,bAtten=True);
	A999PrimaryFire(FireMode[0]).Damage = 15;
	A999PrimaryFire(FireMode[0]).HeadMult = 3.667;
	A999PrimaryFire(FireMode[0]).LimbMult = 0.6;
     	A999PrimaryFire(FireMode[0]).DamageType=Class'BWBP_SWC_Pro.DTA999BladesNoCharge';
     	A999PrimaryFire(FireMode[0]).DamageTypeHead=Class'BWBP_SWC_Pro.DTA999HeadNoCharge';
     	A999PrimaryFire(FireMode[0]).DamageTypeArm=Class'BWBP_SWC_Pro.DTA999LimbNoCharge';

	A999SecondaryFire(FireMode[1]).BallisticFireSound.Sound=SoundGroup'BW_Core_WeaponSound.A909.A909Slash';//,Radius=32.000000,bAtten=True);
	A999SecondaryFire(FireMode[1]).Damage = 45;
	A999SecondaryFire(FireMode[1]).HeadMult = 2;
	A999SecondaryFire(FireMode[1]).LimbMult = 0.444;
     	A999SecondaryFire(FireMode[1]).DamageType=Class'BWBP_SWC_Pro.DTA999BladesNoCharge';
     	A999SecondaryFire(FireMode[1]).DamageTypeHead=Class'BWBP_SWC_Pro.DTA999HeadNoCharge';
     	A999SecondaryFire(FireMode[1]).DamageTypeArm=Class'BWBP_SWC_Pro.DTA999LimbNoCharge';
}

//Needed to render the tazer effects
simulated event RenderOverlays( Canvas Canvas )
{
	local Vector TazLocL1, TazLocR1;
	local Rotator TazRotL1, TazRotR1;
	super.RenderOverlays(Canvas);



	if (TazerEffectL1!= None)
	{
		TazLocL1 = GetBoneCoords('Lblade1').Origin;
		TazRotL1 = GetBoneRotation('Lblade1');
		if (TazerEffectL1 != None)
		{
			TazerEffectL1.SetLocation(TazLocL1);
			TazerEffectL1.SetRotation(TazRotL1);
			Canvas.DrawActor(TazerEffectL1, false, false, DisplayFOV);
		}
	}
	if (TazerEffectR1!= None)
	{
		TazLocR1 = GetBoneCoords('Rblade1').Origin;
		TazRotR1 = GetBoneRotation('Rblade1');
		if (TazerEffectR1 != None)
		{
			TazerEffectR1.SetLocation(TazLocR1);
			TazerEffectR1.SetRotation(TazRotR1);
			Canvas.DrawActor(TazerEffectR1, false, false, DisplayFOV);
		}
	}
}

simulated function bool PutDown()
{
	if (Super.PutDown())
	{
		KillTazer();
		return true;
	}
	return false;
}

simulated function Destroyed()
{
	KillTazer();
	super.Destroyed();
}

//Blocks melee damage and consumes charge on use; blocks lightning and adds charge
function AdjustPlayerDamage( out int Damage, Pawn InstigatedBy, Vector HitLocation, out Vector Momentum, class<DamageType> DamageType)
{

	if ( DamageType.IsA('DTA999Block') )
	{
		Damage = 0;
	}
	if (bBlocked && !IsFiring() && level.TimeSeconds > LastFireTime + 1 && class<BallisticDamageType>(DamageType) != None && class<BallisticDamageType>(DamageType).default.bCanBeBlocked &&
		Normal(HitLocation-(Instigator.Location+Instigator.EyePosition())) Dot Vector(Instigator.GetViewRotation()) > 0.4)
	{
		Damage = 0;
		if ( DamageType.IsA('DTA999Blades') || DamageType.IsA('DTA999Head') || DamageType.IsA('DTA999Limb') || DamageType.IsA('DTMRS138Tazer') )
			AddCharge(0.5);
		else		
			AddCharge(-1.25);
		InstigatedBy.TakeDamage(5, xPawn(Owner), vect(0,0,0), vect(0,0,0), class'DTA999Block');
		BallisticAttachment(ThirdPersonActor).UpdateBlockHit();
	}
	else if (bBlocked && !IsFiring() && level.TimeSeconds > LastFireTime + 1 && class<BallisticDamageType>(DamageType) != None && (DamageType.IsA('DT_HVCLightning') || DamageType.IsA('DT_RSNovaLightning') || DamageType.IsA('DT_RSNovaChainLightning')) &&
		Normal(HitLocation-(Instigator.Location+Instigator.EyePosition())) Dot Vector(Instigator.GetViewRotation()) > 0.4)
	{
		Damage = 0;
		AddCharge(0.75);
		
	}

	super.AdjustPlayerDamage( Damage, InstigatedBy, HitLocation, Momentum, DamageType);
}

simulated function AddCharge(float Amount)
{
	ChargeLevel += Amount;

}

simulated function ClientSetCharge(float NewCharge)
{
	ChargeLevel = NewCharge;
}

//simulated function DoWeaponSpecial(optional byte i)
exec simulated function Reload(optional byte i)
{
	if (bBlocked)
		return;
	bBlocked=true;
	ServerSetBlocked(bBlocked);
	if (!IsFiring())
		PlayAnim(BlockUpAnim, 1.5);
	IdleAnim = BlockIdleAnim;
}
//simulated function DoWeaponSpecialRelease(optional byte i)
exec simulated function ReloadRelease(optional byte i)
{
	if (!bBlocked)
		return;
	bBlocked=false;
	ServerSetBlocked(bBlocked);
	if (!IsFiring())
		PlayAnim(BlockDownAnim, 1.5);
	IdleAnim = default.IdleAnim;
}

simulated event Tick (float DT)
{
	//local int i;
	//firing mode change properties were here; moved to weapontick
	super.Tick(DT);
}

simulated event WeaponTick(float DT)
{
	super.WeaponTick(DT);

	if (ChargeLevel < 10 && bBlocked && !IsFiring())
	{
		Chargelevel = FMax(ChargeLevel + 1.0 * DT, 0);
		log("Chargelevel is "$ChargeLevel);
	}
	if (ChargeLevel < 0.75 && bChargeOn)
	{
		bChargeOn = false;
		KillTazer();
		log("bChargeOn is: "$bChargeOn);
	}
	else if (ChargeLevel > 0.75 && !bChargeOn)
	{
		bChargeOn = true;
		StartTazer();
		log("bChargeOn is: "$bChargeOn);
	}
	if (AIController(Instigator.Controller) != None)
	{
		if (ChargeLevel <= 5)
		{
			if (  BotShouldReload() && !Instigator.Controller.LineOfSightTo(AIController(Instigator.Controller).Enemy) && !bBlocked)
				BotReload();
		}
		else if (bBlocked)
			ReloadRelease();
	}

	if (Instigator.PhysicsVolume.bWaterVolume)
	{
		//Remove charge in water; doesn't damage like the lightning gun
		ChargeLevel = 0;
	}

	if (!Instigator.IsLocallyControlled())
		return;

}
defaultproperties
{
	ChargeLevel=5.000000
	PlayerSpeedFactor=1.050000
	BigIconMaterial=Texture'BWBP_SkrithInv_Tex.EnergyBlade.BigIcon_EnergyBlades'
	FireModeClass(0)=Class'BWBP_SWC_Pro.A999PrimaryFire'
	FireModeClass(1)=Class'BWBP_SWC_Pro.A999SecondaryFire'
	bShowChargingBar=True
	Description="A999 Electrified Skrith Wrist Blades||Manufacturer: Unknown Skrith Engineers|Primary: Fast hacking|Secondary: Prepared Hack|Special: Block/Recharge||Though many different species inhabit the universe, none of them possess both ferocity and cunning in equal measures quite like the Skrith. And of all the cruel and unusual weapons at their disposal, none better represents the common Skrith's propensity for pioneering bloodshed quite like the A999 electrified Skrith blades. They use a set of low-capacity energy cells to blind and disorient their owner's foes with each strike. Bringing the blades close together charges the cells, and hitting a target consumes energy. Anyone who engages the owner of a set of A999 blades in melee is in for a rude awakening when each blocked hit shocks them with electricity. Tests indicate that certain energy-based attacks (such as the lightning arcs fired by the HVC Mk9) are not only nullified by the A999 blades, but serve to charge their energy cells as well. This begs the question: as the Skrith continue to improvise and improve their technology at an alarming rate, will humanity be able to keep up?"
	Priority=243
	PickupClass=Class'BWBP_SWC_Pro.A999Pickup'
	AttachmentClass=Class'BWBP_SWC_Pro.A999Attachment'
	IconMaterial=Texture'BWBP_SkrithInv_Tex.EnergyBlade.SmallIcon_EnergyBlades'
	ItemName="A999 Skrith Blades"
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.A999BladesNew'
	Skins(0)=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny'
	Skins(1)=Shader'BWBP_SkrithInv_Tex.EnergyBlade.EnergyWristBladeShiny'
	ParamsClasses(0)=Class'A999SkrithBladesWeaponParamsClassic'
	ParamsClasses(1)=Class'A999SkrithBladesWeaponParamsClassic'
	ParamsClasses(2)=Class'A999SkrithBladesWeaponParamsClassic'
	ParamsClasses(3)=Class'A999SkrithBladesWeaponParamsClassic'
}
