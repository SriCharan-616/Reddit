var json_text = "";
var file = file_text_open_read("sokoban_level.json");
while (!file_text_eof(file)) {
    json_text += file_text_readln(file) + "\n";
}
file_text_close(file);


scr_load_level(json_text, 0, 0);

