


function create_inventory(items)
    inventory = Dict()
    add_items(inventory, items)
end

function add_items(inventory, items)
    for item in items
        if item in keys(inventory)
            inventory[item] = inventory[item] + 1
        else
            inventory[item] = 1
        end
    end
    inventory
end

function decrement_items(inventory, items)
    for item in items
        if haskey(inventory, item) && inventory[item] != 0
            inventory[item] = inventory[item] - 1
        end
    end
    inventory
end

function remove_item(inventory, item)
    delete!(inventory, item)
end

function list_inventory(inventory)
    inventory_list = []
    for item in inventory
        if item.second != 0
            push!(inventory_list, item.first => item.second)
        end
    end
    sort(inventory_list)
end
