local has_vizlib = core.get_modpath("vizlib")
local storage = core.get_mod_storage()

local function get_mapblock_key(pos)
	return core.pos_to_string({
		x = math.floor(pos.x / 16),
		y = math.floor(pos.y / 16),
		z = math.floor(pos.z / 16),
	})
end
--"true" or "" for false

local function set_mapblock_key(pos, string)
	local key = get_mapblock_key(pos)
	storage:set_string(key, string)
end

function sapling_spawn.get_mapblock_key(pos)
	return storage:get_string(get_mapblock_key(pos))
end

local function draw_mapblock(pos, player)
	if has_vizlib and player and player:is_player() then
		local minp = {
			x = math.floor(pos.x / 16) * 16 - 0.5,
			y = math.floor(pos.y / 16) * 16 - 0.5,
			z = math.floor(pos.z / 16) * 16 - 0.5,
		}
		local maxp = {
			x = minp.x + 16,
			y = minp.y + 16,
			z = minp.z + 16,
		}
		vizlib.draw_area(minp, maxp, {
			color = "#22ff00",
			player = player,
		})
	end
end

core.register_node("sapling_spawn:repellant", {
	description = "Tree Repellant\n"
		.. core.colorize("#84bac1ff", "Prevents saplings from spreading in this mapblock"),
	groups = {oddly_breakable_by_hand = 1},
	tiles = {"tree_repellant.png"},
	on_construct = function(pos)
		if sapling_spawn.get_mapblock_key(pos) == "true" then
			core.swap_node(pos, {name = "air"})
			core.add_item(pos, ItemStack("sapling_spawn:repellant"))
		else
			set_mapblock_key(pos, "true")
		end
	end,
	after_place_node = function(pos, placer)
		if core.get_node(pos).name == "sapling_spawn:repellant" then
			draw_mapblock(pos, placer)
		end
	end,
	on_destruct = function(pos)
		set_mapblock_key(pos, "")
	end,
	on_punch = function(pos, node, puncher, pointed_thing)
		draw_mapblock(pos, puncher)
		return core.node_punch(pos, node, puncher, pointed_thing)
	end,
})
--depracated
core.register_node("sapling_spawn:tree_repellant", {
    description = "Tree Repellant (Depracated) \n" .. core.colorize("#84bac1ff", "Prevents saplings from spreading nearby"),
    groups = {oddly_breakable_by_hand = 1, tree_repellant = 1, not_in_creative_inventory = 1},
    tiles = {"tree_repellant.png"}
})

core.register_craft({
    type = "shaped",
    output = "sapling_spawn:repellant",
    recipe = {
        {"group:wood", "default:diamond", "group:wood"},
        {"default:ingot_steel", "group:sapling", "default:ingot_steel"},
        {"group:wood", "dye:red", "group:wood"},
    },
})