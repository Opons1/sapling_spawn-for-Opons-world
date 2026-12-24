core.register_node("sapling_spawn:tree_repellant", {
    description = "Tree Repellant (Depracated)\n"
    .. core.colorize("#84bac1ff", "Prevents saplings from spreading nearby"),
    groups = {oddly_breakable_by_hand = 1, tree_repellant = 1},
    tiles = {"tree_repellant.png"}
})
