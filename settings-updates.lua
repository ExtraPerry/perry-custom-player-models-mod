if (mods["CharSelect"]) then
    table.insert(
        data.raw["string-setting"]["Selected-Character"].allowed_values,
        PERRY_CPM.protos.perry_holo_wicker.character.name
    )
    table.insert(
        data.raw["string-setting"]["Selected-Character"].allowed_values,
        PERRY_CPM.protos.perry_holo_avali.character.name
    )
end