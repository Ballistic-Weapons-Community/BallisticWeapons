//=============================================================================
// Mut_BallisticMelee.
//
// Replaces normal weapons with Ballistic's melee ones
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class Mut_BallisticMelee extends Mut_Ballistic
	transient
	HideDropDown
	CacheExempt;

simulated event PreBeginPlay()
{
	// Drops the rest of Mut_Ballistic's list. Rows have to set OldItemName, or they keep the one from there
	Replacements.Length = 23;
	super.PreBeginPlay();
}
// Modify players and bots a bit
function ModifyPlayer(Pawn Other)
{
	local class<Weapon> FW;
	local int i;

/*	// Make players a bit crap
	Other.GroundSpeed=350;
	Other.WaterSpeed=220;
	Other.AirSpeed=440;
	Other.JumpZ=340;
	Other.WalkingPct=0.5;
	Other.CrouchedPct=0.4;
*/
	// Different UDamage sound
	if (xPawn(Other) != none)
		xPawn(Other).UDamageSound=UDamageSnd;

	// Change things that we can't get to from the server
//	Other.Spawn(class'ClientModifier', Other);

	// No lights please
	xPlayerReplicationInfo(Other.PlayerReplicationInfo).bForceNoPlayerLights = true;

	// Change favorite weapons for bots
	if (Other.Controller != None && Bot(Other.Controller) != None && Bot(Other.Controller).FavoriteWeapon != None)
	{
		FW = Bot(Other.Controller).FavoriteWeapon;
		for (i=0;i<Replacements.Length;i++)
		{
			if (GetInventoryFor(Replacements[i].OldItem) == FW)
				Bot(Other.Controller).FavoriteWeapon = class<Weapon>(GetInventoryFor(GetNewItem(i, true)));
		}
	}
	Super(Mutator).ModifyPlayer(Other);
}

// Check for item replacement.
function bool CheckReplacement(Actor Other, out byte bSuperRelevant)
{
	if (Ammo(Other) != None)
	{
		bSuperRelevant = 0;
		return false;
	}
	return super.CheckReplacement(Other, bSuperRelevant);
}

defaultproperties
{
     Replacements(0)=(OldItemName="XWeapons.ShieldGun",NewItemNames=("BallisticProV55.X3Pickup"))
     Replacements(1)=(OldItemName="XWeapons.AssaultRifle",NewItemNames=("BallisticProV55.X3Pickup"))
     Replacements(2)=(OldItemName="XWeapons.ShockRiflePickup",NewItemNames=("BWBP_OP_Pro.DefibFistsPickup"))
     Replacements(3)=(OldItemName="XWeapons.MinigunPickup",NewItemNames=("BallisticProV55.A909Pickup"))
     Replacements(4)=(OldItemName="XWeapons.FlakCannonPickup",NewItemNames=("BallisticProV55.EKS43Pickup"))
     Replacements(5)=(OldItemName="XWeapons.RocketLauncherPickup",NewItemNames=("BWBP_OP_Pro.BallisticShieldPickup"))
     Replacements(6)=(OldItemName="XWeapons.SniperRiflePickup",NewItemNames=("BWBP_SKC_Pro.BlackOpsWristBladePickup"))
     Replacements(7)=(OldItemName="XWeapons.PainterPickup",bSuper=True,NewItemNames=("BWBP_OP_Pro.FlameSwordPickup"))
     Replacements(8)=(OldItemName="XWeapons.RedeemerPickup",bSuper=True,NewItemNames=("BWBP_SKC_Pro.DragonsToothPickup"))
     Replacements(9)=(OldItemName="UTClassic.ClassicSniperRiflePickup",bSuper=False,NewItemNames=("BWBP_SKC_Pro.X8Pickup"))
     Replacements(10)=(OldItemName="Onslaught.ONSAVRiLPickup",bSuper=False,NewItemNames=("BallisticProV55.EKS43Pickup"))
     Replacements(11)=(OldItemName="Onslaught.ONSGrenadePickup",NewItemNames=("BWBP_SKC_Pro.ChaffPickup"))
     Replacements(12)=(OldItemName="OnslaughtFull.ONSPainterPickup",bSuper=True,NewItemNames=("BWBP_OP_Pro.MAG78Pickup"))
     Replacements(13)=(OldItemName="XPickups.HealthPack",NewItemNames=("BallisticProV55.IP_HealthKit"))
     Replacements(14)=(OldItemName="XPickups.MiniHealthPack",NewItemNames=("BallisticProV55.IP_Bandage"))
     Replacements(15)=(OldItemName="XPickups.AdrenalinePickup",bSuper=False,NewItemNames=("BallisticProV55.IP_Adrenaline"))
     Replacements(16)=(OldItemName="XPickups.UDamagePack",NewItemNames=("BallisticProV55.IP_UDamage"))
     Replacements(17)=(OldItemName="XPickups.SuperHealthPack",NewItemNames=("BallisticProV55.IP_SuperHealthKit"))
     Replacements(18)=(OldItemName="XPickups.SuperShieldPack",NewItemNames=("BallisticProV55.IP_BigArmor"))
     Replacements(19)=(OldItemName="XPickups.ShieldPack",NewItemNames=("BallisticProV55.IP_SmallArmor"))
     Replacements(20)=(OldItemName="XWeapons.BioRiflePickup",NewItemNames=("BWBP_OP_Pro.DefibFistsPickup"))
     Replacements(21)=(OldItemName="XWeapons.LinkGunPickup",NewItemNames=("BallisticProV55.EKS43Pickup"))
     Replacements(22)=(OldItemName="Onslaught.ONSMineLayerPickup",NewItemNames=("BWBP_SKC_Pro.ChaffPickup"))
     DefaultWeaponName="BallisticProV55.X3knife"
     FriendlyName="BallisticPro: Melee Only"
     Description="Play with Ballistic Weapons mutator using only the melee weapons.||http://www.runestorm.com"
}
