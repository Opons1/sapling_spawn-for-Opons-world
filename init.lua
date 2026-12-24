-- sapling_spawn/init.lua


-- Namespace
sapling_spawn = {}


-- Tree name -> sapling name lookup table
sapling_spawn.ref = {}


-- Load support for other mods' trees
local modpath = core.get_modpath("sapling_spawn")
dofile(modpath.."/other_mods.lua")
-- Sapling repellant
dofile(modpath.."/nodes.lua")


-- Spawn saplings
function sapling_spawn.spawn_saplings(pos, _)
	-- This block needs to be soil.
	if core.get_item_group(core.get_node(pos).name, "soil") == 0 then
		return
	end

	-- Block above needs to be air.
	local above = {x = pos.x, y = pos.y + 1, z = pos.z}
    local name = core.get_node(above).name

    if name ~= "air" and name ~= "default:snow" then
	    return
    end

	-- Is it bright enough?
	local light = core.get_node_light(above)
	if not light or light < 13 then
		return
	end
	--repellant
	if sapling_spawn.get_mapblock_key(above) == "true" then
		return
	end
	-- There must be tree nearby and no repellant nearby--TODO: REMOVE DEPRACATED CHECK
	local proximity = 15
	if not core.find_node_near(pos, proximity, {"group:tree"})
		or core.find_node_near(pos, proximity, {"group:tree_repellant"}) then
		return
	end

	local pos0 = {x = pos.x - 9, y = pos.y - 3, z = pos.z - 9}
	local pos1 = {x = pos.x + 9, y = pos.y + 3, z = pos.z + 9}
	-- Observe a maximum density of trees.
	-- In the volume defined, there are 2527 blocks. 500 is approximately 20% of that space. 100 is 3-4%.
	if #core.find_nodes_in_area(pos0, pos1, {"group:tree"}) >= 250 then
		return
	end

	-- Observe a maximum density of saplings.
	if #core.find_nodes_in_area(pos0, pos1, {"group:sapling"}) >= 300 then --3
		return
	end

	-- Choose a meaningful sapling species.
	local nearest_tree = core.find_node_near(pos, proximity, {"group:tree"})
	local sapling_name = sapling_spawn.ref[core.get_node(nearest_tree).name]

	-- If this tree isn't in the reference table, then bail.
	if sapling_name == nil then return end

	-- If everything worked, place a sapling.
	core.set_node(above, {name = sapling_name})
end

core.register_abm({
	label = "Spawn saplings",
	nodenames = {"group:soil"},
	neighbors = {"group:soil"},
	without_neighbors = {"group:tree"},
	interval = 240,--240
	chance = 4000,--4000
	action = function(...)
		sapling_spawn.spawn_saplings(...)
	end,
})
