-- Programs used by keybinds.
return {
    terminal = "kitty",
    fileManager = "dolphin",
    menu = [[rofi -show drun -p "Search> " | xargs -I{} search {}]],
    mainMod = "SUPER",
}
