//=============================================================================
// BC_WeaponTypes
//
// The weapon types the weapon lists fill by: a gun's type is its weapon-wheel
// group (the number key it sits on), or Super for a heavy weapon (bWT_Super),
// or Misc for anything outside the ten groups. Read from the weapon cache, so
// no class is loaded twice.
//
// A list or slot takes a set of types, kept as a mask: bit N for type N.
// Fill() adds the guns of those types a list doesn't have yet; what is in the
// list already stays where it is.
//=============================================================================
class BC_WeaponTypes extends Object
	abstract
	DependsOn(BC_WeaponInfoCache);

const NUM_TYPES = 12;
const TYPE_SUPER = 10;
const TYPE_MISC = 11;
const ALL_TYPES = 4095;

var localized string	TypeNames[NUM_TYPES];	// short, for the check boxes
var localized string	TypeHints[NUM_TYPES];

// The type of a weapon of the cache, -1 if it isn't a Ballistic weapon
static function int TypeOfInfo(BC_WeaponInfoCache.WeaponInfo WI)
{
	if (!WI.bIsBW || WI.ClassName == "")
		return -1;
	if (WI.bSuper)
		return TYPE_SUPER;
	if (WI.InventoryGroup >= 0 && WI.InventoryGroup <= 9)
		return WI.InventoryGroup;
	return TYPE_MISC;
}

// The type of a weapon class, -1 if it isn't a Ballistic weapon (or doesn't load)
static function int TypeOf(string ClassName)
{
	if (ClassName == "")
		return -1;
	return TypeOfInfo(class'BC_WeaponInfoCache'.static.AutoWeaponInfo(ClassName));
}

static function bool MaskHas(int Mask, int Type)
{
	return Type >= 0 && Type < NUM_TYPES && (Mask & (1 << Type)) != 0;
}

static function bool Fits(string ClassName, int Mask)
{
	return Mask != 0 && MaskHas(Mask, TypeOf(ClassName));
}

static function bool HasName(array<string> List, string ClassName)
{
	local int i;

	for (i = 0; i < List.Length; i++)
		if (List[i] ~= ClassName)
			return true;
	return false;
}

// Where in an ordered list a gun of this type goes: after the last gun whose type comes no later in Order
// (Order: types first to last; a type not in Order goes last). The end of the list if none does.
static function int OrderedPlace(array<string> List, int Type, array<int> Order)
{
	local int i, Rank, Last;

	Rank = OrderRank(Type, Order);
	Last = -1;
	for (i = 0; i < List.Length; i++)
		if (List[i] != "" && OrderRank(TypeOf(List[i]), Order) <= Rank)
			Last = i;
	if (Last == -1)
	{
		// before the first gun of a later type
		for (i = 0; i < List.Length; i++)
			if (List[i] != "" && OrderRank(TypeOf(List[i]), Order) > Rank)
				return i;
		return List.Length;
	}
	return Last + 1;
}

static function int OrderRank(int Type, array<int> Order)
{
	local int i;

	for (i = 0; i < Order.Length; i++)
		if (Order[i] == Type)
			return i;
	return Order.Length;
}

// Adds to List every gun of Candidates (in their order) of a type in Mask that List doesn't have.
// Ordered lists put each gun by its type (OrderedPlace); others add at the end. The "" a saved empty list
// keeps is taken out once a gun goes in. MaxLength 0: no limit. Returns how many went in.
static function int Fill(out array<string> List, array<string> Candidates, int Mask, optional bool bOrdered, optional array<int> Order, optional int MaxLength)
{
	local int i, j, At, Added, Type;

	if (Mask == 0)
		return 0;

	for (i = 0; i < Candidates.Length; i++)
	{
		if (MaxLength > 0 && List.Length >= MaxLength)
			break;
		Type = TypeOf(Candidates[i]);
		if (!MaskHas(Mask, Type) || HasName(List, Candidates[i]))
			continue;

		for (j = 0; j < List.Length; j++)
			if (List[j] == "")
			{
				List.Remove(j, 1);
				j--;
			}

		if (bOrdered)
			At = OrderedPlace(List, Type, Order);
		else
			At = List.Length;
		List.Insert(At, 1);
		List[At] = Candidates[i];
		Added++;
	}
	return Added;
}

// Every Ballistic weapon the game has, sorted by name: the candidates of a fill. Loads only guns new to the cache.
static function GetAllBallistic(out array<string> Names)
{
	local array<CacheManager.WeaponRecord> Recs;
	local int i;

	Names.Length = 0;
	class'CacheManager'.static.GetWeaponList(Recs);
	class'BC_WeaponInfoCache'.static.SortWeaponRecords(Recs);
	for (i = 0; i < Recs.Length; i++)
		if (class'BC_WeaponInfoCache'.static.IsValid(Recs[i].ClassName) && TypeOf(Recs[i].ClassName) != -1)
			Names[Names.Length] = Recs[i].ClassName;
	class'BC_WeaponInfoCache'.static.EndSession();
}

static function int NumTypes()
{
	return NUM_TYPES;
}

static function string TypeName(int Type)
{
	if (Type < 0 || Type >= NUM_TYPES)
		return "";
	return default.TypeNames[Type];
}

defaultproperties
{
	TypeNames(0)="Grenades"
	TypeNames(1)="Melee"
	TypeNames(2)="Sidearms"
	TypeNames(3)="SMGs"
	TypeNames(4)="Rifles"
	TypeNames(5)="Energy"
	TypeNames(6)="MGs"
	TypeNames(7)="Shotguns"
	TypeNames(8)="Ordnance"
	TypeNames(9)="Snipers"
	TypeNames(10)="Super"
	TypeNames(11)="Misc"
	TypeHints(0)="Grenades, mines and gear on the grenade key (0)."
	TypeHints(1)="Melee weapons (key 1)."
	TypeHints(2)="Pistols and revolvers (key 2)."
	TypeHints(3)="Sub machineguns and machine pistols (key 3)."
	TypeHints(4)="Assault rifles and carbines (key 4)."
	TypeHints(5)="Energy weapons (key 5)."
	TypeHints(6)="Heavy machineguns (key 6)."
	TypeHints(7)="Shotguns (key 7)."
	TypeHints(8)="Launchers, flamers and other ordnance (key 8)."
	TypeHints(9)="Sniper rifles (key 9)."
	TypeHints(10)="Heavy weapons marked as super weapons, whatever their key: G5, HVC, Magni Cannon..."
	TypeHints(11)="Weapons outside the ten keys."
}
