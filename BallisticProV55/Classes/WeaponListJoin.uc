//=============================================================================
// WeaponListJoin
//
// New guns join the weapon lists by themselves: a Ballistic gun the game has
// that a list hasn't seen (BC_WeaponListSeen) goes into every slot of that
// list whose weapon types take it (BC_WeaponTypeRules), and the list is saved.
// A gun the server owner took out has been seen and stays out.
//
// The mutators call their list's Join at the start of a match and the Weapon
// Lists menu calls JoinAll when it opens, so a new weapon pack is in the
// lists the first time either runs.
//
// Only lists players pick from join: Loadout, killstreaks, Evolution and
// Conflict. Arena and GunGame hand out every gun of their list, so a new gun
// there would change the game; their FILL BY TYPE button adds guns by hand.
//=============================================================================
class WeaponListJoin extends Object
	abstract
	DependsOn(Mut_Loadout)
	DependsOn(WeaponList_ConflictLoadout);

static function JoinAll(string StyleName)
{
	JoinLoadout();
	JoinStreaks(StyleName);
	JoinEvolution();
	JoinConflict(StyleName);
}

static function bool SameNames(array<string> A, array<string> B)
{
	local int i;

	if (A.Length != B.Length)
		return false;
	for (i = 0; i < A.Length; i++)
		if (!(A[i] ~= B[i]))
			return false;
	return true;
}

//=============================================================================
// Loadout: free-for-all, red and blue slot lists
//=============================================================================
// Team: 0 free-for-all, 1 red, 2 blue
static function array<string> LoadoutList(int Team, int Slot)
{
	if (Team == 0)
		return class'Mut_Outfitting'.static.SGetGroup(Slot);
	return class'Mut_TeamOutfitting'.static.SGetGroup(Slot, Team - 1);
}

static function SetLoadoutList(int Team, int Slot, array<string> Names)
{
	switch (Team * 5 + Slot)
	{
		case 0:		class'Mut_Outfitting'.default.LoadoutGroup0 = Names; break;
		case 1:		class'Mut_Outfitting'.default.LoadoutGroup1 = Names; break;
		case 2:		class'Mut_Outfitting'.default.LoadoutGroup2 = Names; break;
		case 3:		class'Mut_Outfitting'.default.LoadoutGroup3 = Names; break;
		case 4:		class'Mut_Outfitting'.default.LoadoutGroup4 = Names; break;
		case 5:		class'Mut_TeamOutfitting'.default.RedLoadoutGroup0 = Names; break;
		case 6:		class'Mut_TeamOutfitting'.default.RedLoadoutGroup1 = Names; break;
		case 7:		class'Mut_TeamOutfitting'.default.RedLoadoutGroup2 = Names; break;
		case 8:		class'Mut_TeamOutfitting'.default.RedLoadoutGroup3 = Names; break;
		case 9:		class'Mut_TeamOutfitting'.default.RedLoadoutGroup4 = Names; break;
		case 10:	class'Mut_TeamOutfitting'.default.BlueLoadoutGroup0 = Names; break;
		case 11:	class'Mut_TeamOutfitting'.default.BlueLoadoutGroup1 = Names; break;
		case 12:	class'Mut_TeamOutfitting'.default.BlueLoadoutGroup2 = Names; break;
		case 13:	class'Mut_TeamOutfitting'.default.BlueLoadoutGroup3 = Names; break;
		case 14:	class'Mut_TeamOutfitting'.default.BlueLoadoutGroup4 = Names; break;
	}
}

static function JoinLoadout()
{
	local array<string> Found, Names;
	local bool bAsShipped;
	local int Team, Slot, Added;

	bAsShipped = true;
	for (Team = 0; Team < 3 && bAsShipped; Team++)
		for (Slot = 0; Slot < 5 && bAsShipped; Slot++)
			bAsShipped = SameNames(LoadoutList(Team, Slot), class'LoadoutStockLists'.static.GetList(Team, Slot));

	class'BC_WeaponListSeen'.static.NewWeapons("Loadout", bAsShipped, Found);
	if (Found.Length == 0)
		return;

	for (Team = 0; Team < 3; Team++)
		for (Slot = 0; Slot < 5; Slot++)
		{
			Names = LoadoutList(Team, Slot);
			if (class'BC_WeaponTypes'.static.Fill(Names, Found, class'BC_WeaponTypeRules'.static.Loadout(Slot)) > 0)
			{
				SetLoadoutList(Team, Slot, Names);
				Added++;
			}
		}
	if (Added > 0)
	{
		class'Mut_Outfitting'.static.StaticSaveConfig();
		class'Mut_TeamOutfitting'.static.StaticSaveConfig();
	}
}

//=============================================================================
// Killstreak rewards, kept per game style
//=============================================================================
static function JoinStreaks(string StyleName)
{
	local WeaponList_Killstreak L;
	local array<string> Found;
	local int Added;

	if (StyleName == "")
		return;
	L = new(None, StyleName) class'WeaponList_Killstreak';
	class'BC_WeaponListSeen'.static.NewWeapons("Streak_" $ StyleName,
		SameNames(L.Streak1s, class'WeaponList_Killstreak'.default.Streak1s) && SameNames(L.Streak2s, class'WeaponList_Killstreak'.default.Streak2s), Found);
	if (Found.Length == 0)
		return;
	Added = class'BC_WeaponTypes'.static.Fill(L.Streak1s, Found, class'BC_WeaponTypeRules'.static.Loadout(5));
	Added += class'BC_WeaponTypes'.static.Fill(L.Streak2s, Found, class'BC_WeaponTypeRules'.static.Loadout(6));
	if (Added > 0)
		L.SaveConfig();
}

//=============================================================================
// Evolution: one item per gun, with the slots it is in and its requirements
//=============================================================================
static function JoinEvolution()
{
	local array<string> Found;
	local array<Mut_Loadout.LOItem> Items;
	local int i, j, Slot, Groups, Added;

	class'BC_WeaponListSeen'.static.NewWeapons("Evolution", false, Found);
	if (Found.Length == 0)
		return;

	Items = class'Mut_Loadout'.default.Items;
	for (i = 0; i < Found.Length; i++)
	{
		for (j = 0; j < Items.Length; j++)
			if (Items[j].ItemName ~= Found[i])
				break;
		if (j < Items.Length)
			continue;

		Groups = 0;
		for (Slot = 0; Slot < 5; Slot++)
			if (class'BC_WeaponTypes'.static.Fits(Found[i], class'BC_WeaponTypeRules'.static.Evolution(Slot)))
				Groups = Groups | (1 << Slot);
		if (Groups == 0)
			continue;

		j = Items.Length;
		Items.Length = j + 1;
		Items[j].ItemName = Found[i];
		Items[j].Groups = Groups;
		Items[j].Requirements.InTeam = 2;
		SetEvolutionRequirements(Found[i], Items[j].Requirements);
		Added++;
	}
	if (Added > 0)
	{
		class'Mut_Loadout'.default.Items = Items;
		class'Mut_Loadout'.static.StaticSaveConfig();
	}
}

// The requirements a gun asks for itself (SpecialInfo EvoDefs: time;frags;efficiency;damage rate;sniper;shotgun;hazard)
static function SetEvolutionRequirements(string ClassName, out Mut_Loadout.LORequirements R)
{
	local class<BallisticWeapon> BW;
	local array<string> RS;
	local string s;

	BW = class<BallisticWeapon>(DynamicLoadObject(ClassName, class'Class'));
	if (BW == None)
		return;
	s = BW.static.StaticGetSpecialInfo('EvoDefs');
	if (s == "")
		return;
	Split(s, ";", RS);
	switch (RS.Length - 1)
	{
		case 6:	R.HazardEff		= float(RS[6]);
		case 5:	R.ShotgunEff	= float(RS[5]);
		case 4:	R.SniperEff		= float(RS[4]);
		case 3:	R.DamageRate	= float(RS[3]);
		case 2:	R.Efficiency	= float(RS[2]);
		case 1:	R.Frags			= float(RS[1]);
		case 0:	R.MatchTime		= float(RS[0]);
	}
}

//=============================================================================
// Conflict, kept per game style (an entry with neither team ticked is a gun
// taken out): both teams get a gun that joins
//=============================================================================
static function JoinConflict(string StyleName)
{
	local WeaponList_ConflictLoadout L;
	local array<string> Found, Chosen, Stock, Before;
	local int i, j;

	if (StyleName == "")
		return;
	L = new(None, StyleName) class'WeaponList_ConflictLoadout';
	for (i = 0; i < L.ConflictWeapons.Length; i++)
		if (L.ConflictWeapons[i].bRed || L.ConflictWeapons[i].bBlue)
			Chosen[Chosen.Length] = L.ConflictWeapons[i].ClassName;
	for (i = 0; i < class'WeaponList_ConflictLoadout'.default.ConflictWeapons.Length; i++)
		Stock[i] = class'WeaponList_ConflictLoadout'.default.ConflictWeapons[i].ClassName;

	class'BC_WeaponListSeen'.static.NewWeapons("Conflict_" $ StyleName,
		L.ConflictWeapons.Length == Stock.Length && SameNames(Chosen, Stock), Found);
	if (Found.Length == 0)
		return;
	Before = Chosen;
	if (class'BC_WeaponTypes'.static.Fill(Chosen, Found, class'BC_WeaponTypeRules'.static.Conflict()) == 0)
		return;

	for (i = 0; i < Chosen.Length; i++)
	{
		if (class'BC_WeaponTypes'.static.HasName(Before, Chosen[i]))
			continue;
		for (j = 0; j < L.ConflictWeapons.Length; j++)
			if (L.ConflictWeapons[j].ClassName ~= Chosen[i])
				break;
		if (j >= L.ConflictWeapons.Length)
		{
			L.ConflictWeapons.Length = j + 1;
			L.ConflictWeapons[j].ClassName = Chosen[i];
		}
		L.ConflictWeapons[j].bRed = true;
		L.ConflictWeapons[j].bBlue = true;
	}
	L.SaveConfig();
}
