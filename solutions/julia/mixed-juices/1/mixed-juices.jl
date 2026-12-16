function time_to_mix_juice(juice)
    if juice == "Pure Strawberry Joy"
        return 0.5
    elseif juice == "Energizer" || juice == "Green Garden"
        return 1.5
    elseif juice == "Tropical Island"
        return 3
    elseif juice == "All or Nothing"
        return 5
    end
    return 2.5        
end

function wedges_from_lime(size)
    if size == "small"
        return 6
    elseif size == "medium"
        return 8
    elseif size == "large"
        return 10
    end
    return 0
end

function limes_to_cut(needed, limes)
    slices = 0
    count = 0
    if needed == 0
        return count
    end
    for lime in limes
        count = count + 1
        slices = slices + wedges_from_lime(lime)
        if slices >= needed
            return count
        end
    end
    return length(limes)
end

function order_times(orders)
    order_times = []
    for order in orders
        push!(order_times, time_to_mix_juice(order))
    end
    order_times
end

function remaining_orders(time_left, orders)
    orders_remaining = []
    time = time_left
    for order in orders
        if time <= 0
            push!(orders_remaining, order)
        end
        time = time - time_to_mix_juice(order)
    end
    orders_remaining
end
