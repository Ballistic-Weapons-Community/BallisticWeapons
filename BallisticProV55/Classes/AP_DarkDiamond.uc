//=============================================================================
// AP_DarkDiamond.
//
// Pickup for DarkStar ammo.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class AP_DarkDiamond extends BallisticAmmoPickup;

var Actor GlowA, GlowB;
var bool bRemove, bSleep;

replication
{
	unreliable if (Role == ROLE_Authority)
		bRemove, bSleep;
}

simulated event PostBeginPlay()
{
	super.PostBeginPlay();
	GlowA = Spawn(class'RSDarkAmmoGlowA', self, , location);
	GlowB = Spawn(class'RSDarkAmmoGlowB', self, , location);
	GlowA.SetBase(self);
	GlowB.SetBase(self);
}

simulated event Destroyed()
{
	if (GlowA!=None)
		GlowA.Destroy();
	if (GlowB!=None)
		GlowB.Destroy();
	super.Destroyed();
}

// Clients get bSleep and bRemove here: the server's states don't come over, and the glows are this machine's own actors
simulated function PostNetReceive()
{
	if (bRemove)
	{
		if (GlowA!=None)
			GlowA.Destroy();
		if (GlowB!=None)
			GlowB.Destroy();
		GlowA = None;
		GlowB = None;
		return;
	}
	if(bSleep)
	{
		if (GlowA!=None)
			GlowA.bHidden=true;
		if (GlowB!=None)
			GlowB.bHidden=true;
	}
	else
	{
		if (!bDeleteMe)
		{
			if (GlowA == None)
			{
				GlowA = Spawn(class'RSDarkAmmoGlowA', self, , location);
				GlowA.SetBase(self);
			}
			else
				GlowA.bHidden=false;
			if (GlowB == None)
			{
				GlowB = Spawn(class'RSDarkAmmoGlowB', self, , location);
				GlowB.SetBase(self);
			}
			else
				GlowB.bHidden=false;
		}
	}
}

State Sleeping
{
	simulated function BeginState()
	{
		if (GlowA!=None)
			GlowA.bHidden=true;
		if (GlowB!=None)
			GlowB.bHidden=true;
		bSleep = true;
		super.BeginState();
	}
	simulated function EndState()
	{
		super.EndState();
		bSleep = false;
		if (!bDeleteMe)
		{
			if (GlowA == None)
			{
				GlowA = Spawn(class'RSDarkAmmoGlowA', self, , location);
				GlowA.SetBase(self);
			}
			else
				GlowA.bHidden=false;
			if (GlowB == None)
			{
				GlowB = Spawn(class'RSDarkAmmoGlowB', self, , location);
				GlowB.SetBase(self);
			}
			else
				GlowB.bHidden=false;
		}
	}
}

State Disabled
{
	simulated function BeginState()
	{
		super.BeginState();
		if (GlowA!=None)
			GlowA.Destroy();
		if (GlowB!=None)
			GlowB.Destroy();
		bRemove = true;
	}
}

defaultproperties
{
     AmmoAmount=48
     InventoryType=Class'BallisticProV55.Ammo_DarkDiamond'
     PickupMessage="You picked up two blood diamonds for the Dark Star."
     PickupSound=Sound'BW_Core_WeaponSound.DarkStar.Dark-AmmoPickup'
     StaticMesh=StaticMesh'BW_Core_WeaponStatic.DarkStar.DarkStarAmmo'
     DrawScale=0.800000
     PrePivot=(Z=3.300000)
     CollisionRadius=8.000000
     CollisionHeight=14.200000
     bNetNotify=True
}
