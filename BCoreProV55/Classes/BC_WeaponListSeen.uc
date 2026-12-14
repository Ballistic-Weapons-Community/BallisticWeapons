//=============================================================================
// BC_WeaponListSeen
//
// The guns a weapon list has seen, one object per list (Loadout, Evolution,
// Arena, GunGame, Conflict_<style>, Streak_<style>), in BallisticProV55.ini.
// A gun the game has that its list hasn't seen is new: it joins the list's
// slots by type (BC_WeaponTypeRules), then counts as seen. A seen gun that
// isn't in the list was taken out by the server owner and stays out.
//
// The first time: a list still as Ballistic Weapons shipped it has seen
// nothing, so every gun of the game fills it by type. A list the owner
// changed has seen every gun BW had before (BC_WeaponBaseline).
//=============================================================================
class BC_WeaponListSeen extends Object
	PerObjectConfig
	config(BallisticProV55);

var config bool				bStarted;
var config array<string>	Seen;

static function BC_WeaponListSeen Get(string Key)
{
	return new(None, Key) class'BC_WeaponListSeen';
}

function bool HasSeen(string ClassName)
{
	local int i;

	for (i = 0; i < Seen.Length; i++)
		if (Seen[i] ~= ClassName)
			return true;
	return false;
}

// The Ballistic guns of the game this list hasn't seen yet, which now count as seen (saved).
// bAsShipped: the list is still the one BW came with (only read the first time).
static function NewWeapons(string Key, bool bAsShipped, out array<string> Found)
{
	local BC_WeaponListSeen L;
	local array<string> All;
	local int i;

	Found.Length = 0;
	L = Get(Key);
	if (!L.bStarted)
	{
		L.bStarted = true;
		if (!bAsShipped)
			L.Seen = class'BC_WeaponBaseline'.default.Names;
	}

	class'BC_WeaponTypes'.static.GetAllBallistic(All);
	for (i = 0; i < All.Length; i++)
		if (!L.HasSeen(All[i]))
		{
			Found[Found.Length] = All[i];
			L.Seen[L.Seen.Length] = All[i];
		}
	L.SaveConfig();
}

// A gun the owner adds by hand counts as seen too
static function MarkSeen(string Key, string ClassName)
{
	local BC_WeaponListSeen L;

	L = Get(Key);
	if (L.HasSeen(ClassName))
		return;
	L.Seen[L.Seen.Length] = ClassName;
	L.SaveConfig();
}
