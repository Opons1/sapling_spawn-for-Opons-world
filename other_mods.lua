-- sapling_spawn/other_mods.lua


-- Mod check helper
local function mod_loaded(str)
	if core.get_modpath(str) ~= nil then
		return true
	else
		return false
	end
end

--Industrialtest
if mod_loaded('industrialtest') then
	sapling_spawn.ref["industrialtest:rubber_wood"] = "industrialtest:rubber_sapling"
	sapling_spawn.ref["industrialtest:rubber_wood_with_rubber"] = "industrialtest:rubber_sapling"
end
--baldcypress
if mod_loaded('baldcypress') then
	sapling_spawn.ref["baldcypress:trunk"] = "baldcypress:sapling"
end
--birch
if mod_loaded('birch') then
	sapling_spawn.ref["birch:trunk"] = "birch:sapling"
end
--cherrytree
if mod_loaded('cherrytree') then
	sapling_spawn.ref["cherrytree:trunk"] = "cherrytree:sapling"
end
--chestnuttree
if mod_loaded('chestnuttree') then
	sapling_spawn.ref["chestnuttree:trunk"] = "chestnuttree:sapling"
end
--ebony
if mod_loaded('ebony') then
	sapling_spawn.ref["ebony:trunk"] = "ebony:sapling"
end
--hollytree
if mod_loaded('hollytree') then
	sapling_spawn.ref["hollytree:trunk"] = "hollytree:sapling"
end
--jacaranda
if mod_loaded('jacaranda') then
	sapling_spawn.ref["jacaranda:trunk"] = "jacaranda:sapling"
end
--larch
if mod_loaded('larch') then
	sapling_spawn.ref["larch:trunk"] = "larch:sapling"
end
--lemontree
if mod_loaded('lemontree') then
	sapling_spawn.ref["lemontree:trunk"] = "lemontree:sapling"
end
--mahogany
if mod_loaded('mahogany') then
	sapling_spawn.ref["mahogany:trunk"] = "mahogany:sapling"
end
--maple
if mod_loaded('maple') then
	sapling_spawn.ref["maple:trunk"] = "maple:sapling"
end
--oak
if mod_loaded('oak') then
	sapling_spawn.ref["oak:trunk"] = "oak:sapling"
end
--palm
if mod_loaded('palm') then
	sapling_spawn.ref["palm:trunk"] = "palm:sapling"
end
--pomegranate
if mod_loaded('pomegranate') then
	sapling_spawn.ref["pomegranate:trunk"] = "pomegranate:sapling"
end
--plumtree
if mod_loaded('plumtree') then
	sapling_spawn.ref["plumtree:trunk"] = "plumtree:sapling"
end
--willow
if mod_loaded('willow') then
	sapling_spawn.ref["willow:trunk"] = "willow:sapling"
end

--naturalbiomes
if mod_loaded('naturalbiomes') then
	sapling_spawn.ref["naturalbiomes:acacia_trunk"] = "naturalbiomes:acacia_sapling"
	sapling_spawn.ref["naturalbiomes:alder_trunk"] = "naturalbiomes:alder_sapling"
	sapling_spawn.ref["naturalbiomes:alppine1_trunk"] = "naturalbiomes:alppine1_sapling"
	sapling_spawn.ref["naturalbiomes:alppine2_trunk"] = "naturalbiomes:alppine2_sapling"
	sapling_spawn.ref["naturalbiomes:bamboo_trunk"] = "naturalbiomes:bamboo_sapling"
	sapling_spawn.ref["naturalbiomes:banana_trunk"] = "naturalbiomes:banana_sapling"
	sapling_spawn.ref["naturalbiomes:heath_birch_trunk"] = "naturalbiomes:birch_sapling"
	sapling_spawn.ref["naturalbiomes:heath_juniper_trunk"] = "naturalbiomes:juniper_sapling"
	sapling_spawn.ref["naturalbiomes:olive_trunk"] = "naturalbiomes:olive_sapling"
	sapling_spawn.ref["naturalbiomes:outback_trunk"] = "naturalbiomes:outback_sapling"
	sapling_spawn.ref["naturalbiomes:pine_trunk"] = "naturalbiomes:pine_sapling"
	sapling_spawn.ref["naturalbiomes:palm_trunk"] = "naturalbiomes:palm_sapling"
	sapling_spawn.ref["naturalbiomes:heath_willow_trunk"] = "naturalbiomes:willow_sapling"
end

-- Default
if mod_loaded('default') then
	sapling_spawn.ref["default:tree"] = "default:sapling"
	sapling_spawn.ref["default:jungletree"] = "default:junglesapling"
	sapling_spawn.ref["default:pine_tree"] = "default:pine_sapling"
	sapling_spawn.ref["default:acacia_tree"] = "default:acacia_sapling"
	sapling_spawn.ref["default:aspen_tree"] = "default:aspen_sapling"
end


-- Ethereal NG
-- Cannot support bigtrees, lemon trees, orange trees, or bamboo due to the way they were implemented in Ethereal
if mod_loaded('ethereal') then
	sapling_spawn.ref["ethereal:willow_trunk"] = "ethereal:willow_sapling"
	sapling_spawn.ref["ethereal:yellow_trunk"] = "ethereal:yellow_tree_sapling"
	sapling_spawn.ref["ethereal:banana_trunk"] = "ethereal:banana_tree_sapling"
	sapling_spawn.ref["ethereal:frost_tree"] = "ethereal:frost_tree_sapling"
	sapling_spawn.ref["ethereal:mushroom_trunk"] = "ethereal:mushroom_sapling"
	sapling_spawn.ref["ethereal:palm_trunk"] = "ethereal:palm_sapling"
	sapling_spawn.ref["ethereal:redwood_trunk"] = "ethereal:redwood_sapling"
	sapling_spawn.ref["ethereal:birch_trunk"] = "ethereal:birch_sapling"
	sapling_spawn.ref["ethereal:sakura_trunk"] = "ethereal:sakura_sapling"
	sapling_spawn.ref["ethereal:olive_trunk"] = "ethereal:olive_tree_sapling"
end


-- Everness
-- Some trees are unsupported due to the way they were implemented in Everness
if mod_loaded('everness') then
	sapling_spawn.ref["everness:coral_tree"] = "everness:coral_tree_sapling"
	sapling_spawn.ref["everness:coral_tree_bioluminescent"] = "everness:coral_tree_bioluminescent_sapling"
	sapling_spawn.ref["everness:baobab_tree"] = "everness:baobab_sapling"
	sapling_spawn.ref["everness:dry_tree"] = "everness:dry_tree_sapling"
	sapling_spawn.ref["everness:willow_tree"] = "everness:willow_tree_sapling"
	sapling_spawn.ref["everness:sequoia_tree"] = "everness:sequoia_tree_sapling"
	sapling_spawn.ref["everness:crystal_tree"] = "everness:crystal_tree_sapling"
	sapling_spawn.ref["everness:mese_tree"] = "everness:mese_tree_sapling"
	sapling_spawn.ref["everness:palm_tree"] = "everness:palm_tree_sapling"
end


-- Extra Biomes
-- Since ebiomes requires default, I used those saplings for the acacia, aspen, and pine trees.
if mod_loaded('ebiomes') then
	sapling_spawn.ref["ebiomes:acacia_tree"] = "default:acacia_sapling"
	sapling_spawn.ref["ebiomes:afzelia_tree"] = "ebiomes:afzelia_sapling"
	sapling_spawn.ref["ebiomes:alder_tree"] = "ebiomes:alder_sapling"
	sapling_spawn.ref["ebiomes:ash_tree"] = "ebiomes:ash_sapling"
	sapling_spawn.ref["ebiomes:aspen_tree"] = "default:aspen_sapling"
	sapling_spawn.ref["ebiomes:beech_tree"] = "ebiomes:beech_sapling"
	sapling_spawn.ref["ebiomes:birch_tree"] = "ebiomes:birch_sapling"
	sapling_spawn.ref["ebiomes:chestnut_tree"] = "ebiomes:chestnut_sapling"
	sapling_spawn.ref["ebiomes:cypress_tree"] = "ebiomes:cypress_sapling"
	sapling_spawn.ref["ebiomes:downy_birch_tree"] = "ebiomes:downy_birch_sapling"
	sapling_spawn.ref["ebiomes:hornbeam_tree"] = "ebiomes:hornbeam_sapling"
	sapling_spawn.ref["ebiomes:limba_tree"] = "ebiomes:limba_sapling"
	sapling_spawn.ref["ebiomes:maple_tree"] = "ebiomes:maple_sapling"
	sapling_spawn.ref["ebiomes:mizunara_tree"] = "ebiomes:mizunara_sapling"
	sapling_spawn.ref["ebiomes:oak_tree"] = "ebiomes:oak_sapling"
	sapling_spawn.ref["ebiomes:olive_tree"] = "ebiomes:olive_sapling"
	sapling_spawn.ref["ebiomes:pear_tree"] = "ebiomes:pear_sapling"
	sapling_spawn.ref["ebiomes:quince_tree"] = "ebiomes:quince_sapling"
	sapling_spawn.ref["ebiomes:siri_tree"] = "ebiomes:siri_sapling"
	sapling_spawn.ref["ebiomes:small_pine_tree"] = "default:pine_sapling"
	sapling_spawn.ref["ebiomes:stoneoak_tree"] = "ebiomes:stoneoak_sapling"
	sapling_spawn.ref["ebiomes:sugi_tree"] = "ebiomes:sugi_sapling"
	sapling_spawn.ref["ebiomes:tamarind_tree"] = "ebiomes:tamarind_sapling"
	sapling_spawn.ref["ebiomes:willow_tree"] = "ebiomes:willow_sapling"
end


-- Moretrees
if mod_loaded('moretrees') then
	sapling_spawn.ref["moretrees:beech_trunk"] = "moretrees:beech_sapling"
	sapling_spawn.ref["moretrees:apple_tree_trunk"] = "moretrees:apple_tree_sapling"
	sapling_spawn.ref["moretrees:oak_trunk"] = "moretrees:oak_sapling"
	sapling_spawn.ref["moretrees:sequoia_trunk"] = "moretrees:sequoia_sapling"
	sapling_spawn.ref["moretrees:birch_trunk"] = "moretrees:birch_sapling"
	sapling_spawn.ref["moretrees:palm_trunk"] = "moretrees:palm_sapling"
	sapling_spawn.ref["moretrees:date_palm_trunk"] = "moretrees:date_palm_sapling"
	sapling_spawn.ref["moretrees:spruce_trunk"] = "moretrees:spruce_sapling"
	sapling_spawn.ref["moretrees:cedar_trunk"] = "moretrees:cedar_sapling"
	sapling_spawn.ref["moretrees:poplar_trunk"] = "moretrees:poplar_sapling"
	sapling_spawn.ref["moretrees:poplar_small_trunk"] = "moretrees:poplar_small_sapling"
	sapling_spawn.ref["moretrees:willow_trunk"] = "moretrees:willow_sapling"
	sapling_spawn.ref["moretrees:rubber_tree_trunk"] = "moretrees:rubber_tree_sapling"
	sapling_spawn.ref["moretrees:fir_trunk"] = "moretrees:fir_sapling"
	sapling_spawn.ref["moretrees:jungletree_trunk"] = "moretrees:jungletree_sapling"
end












