function message(msg)
    message = split(msg, ':')
    strip(message[2])
end

function log_level(msg)
    message = split(msg, ':')
    message = replace(message[1], "[" => " ", "]" => " ")
    lowercase(strip(message))
end

function reformat(msg)
    return message(msg) * " (" * log_level(msg) * ")"
end
