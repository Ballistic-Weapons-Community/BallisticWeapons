// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=8d2116240b37
//=============================================================================
// BrawlingPickup- FIXME
//=============================================================================
class DoomFistsPickup extends BallisticWeaponPickup
	placeable;

#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
#exec OBJ LOAD FILE=BW_Core_WeaponStatic.usx
#exec OBJ LOAD FILE=BWBP_SKBP10_Static.usx
#exec OBJ LOAD FILE=BWBP_SKBP10_Sounds.uax
var() int HealingAmount;
var() bool bSuperHeal;
var() float AdrenalineAmount;


simulated function UpdatePrecacheMaterials()
{
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.A909.WristBladeSkin');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.Decals.A73BladeCut');
	Level.AddPrecacheMaterial(Texture'BW_Core_WeaponTex.Decals.A73BladeCutWood');
}
simulated function UpdatePrecacheStaticMeshes()
{
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.A909.A909Hi');
	Level.AddPrecacheStaticMesh(StaticMesh'BW_Core_WeaponStatic.A909.A909Lo');
}

simulated static function UpdateHUD(HUD H)
{
	H.LastPickupTime = H.Level.TimeSeconds;
	H.LastHealthPickupTime = H.LastPickupTime;
	H.LastWeaponPickupTime = H.LastPickupTime;
}

static function string GetLocalString(
	optional int Switch,
	optional PlayerReplicationInfo RelatedPRI_1,
	optional PlayerReplicationInfo RelatedPRI_2
	)
{
	return Default.PickupMessage$Default.HealingAmount;
}

function int GetHealMax(Pawn P)
{
	if (bSuperHeal)
		return P.SuperHealthMax;

	return P.HealthMax;
}

auto state Pickup
{

	function BeginState()
	{
		if (!bDropped && class<BallisticWeapon>(InventoryType) != None)
			MagAmmo = class<BallisticWeapon>(InventoryType).default.MagAmmo;
		Super.BeginState();
	}

	function Touch( actor Other )
	{
		local Pawn P;
		local xPawn x;
		x = xPawn(Other);

		if ( ValidTouch(Other) )
		{
			P = Pawn(Other);
			P.GiveWeapon("BWBP_SKC_Pro.DoomFists");
			x.DoComboName("ComboBerserk");
            if ( P.GiveHealth(HealingAmount, GetHealMax(P)) || (bSuperHeal && !Level.Game.bTeamGame) )
            {
				AnnouncePickup(P);
                SetRespawn();
            }
		}
	}
	function bool ValidTouch( actor Other )
	{
		// make sure its a live player
		if ( (Pawn(Other) == None) || !Pawn(Other).bCanPickupInventory || (Pawn(Other).DrivenVehicle == None && Pawn(Other).Controller == None) )
			return false;

		// make sure not touching through wall
		if ( !FastTrace(Other.Location, Location) )
			return false;

		// make sure game will let player pick me up
		if( Level.Game.PickupQuery(Pawn(Other), self) )
		{
			LastPickedUpBy = Pawn(Other);
			TriggerEvent(Event, self, Pawn(Other));
			return true;
		}
		return false;
	}

}
defaultproperties
{
	HealingAmount=50
	bSuperHeal=True
	AdrenalineAmount=100.000000
	LowPolyStaticMesh=StaticMesh'BWBP_SKBP10_Static.BerserkPickup.BerserkPickupA'
	PickupDrawScale=5.000000
	InventoryType=Class'BWBP_SKC_Pro.DoomFists'
	RespawnTime=70.000000
	PickupMessage="You got the Berserk Pack +"
	PickupSound=Sound'BWBP_SKBP10_Sounds.Berserk.BerserkPickup'
	StaticMesh=StaticMesh'BWBP_SKBP10_Static.BerserkPickup.BerserkPickupA'
	Physics=PHYS_None
	DrawScale=5.000000
	TransientSoundVolume=0.600000
	TransientSoundRadius=128.000000
	CollisionRadius=16.000000
	CollisionHeight=28.000000
	Mass=10.000000
}
