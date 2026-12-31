/// @desc Pictures of the film
if (film_name != "" && scene != undefined && scene.frame > scene.film_from)
{
    var _n = scene.frame - scene.film_from;
    var _file = $"show/{film_name}_{string_replace_all(string_format(_n, 4, 0), " ", "0")}";
    if (film_quick) { if (_n mod 30 == 1) surface_save(application_surface, _file + ".png"); }
    else
    {
        var _raw = buffer_create(1920 * 1080 * 4, buffer_fixed, 1);
        buffer_get_surface(_raw, application_surface, 0);
        buffer_save(_raw, _file + ".raw");
        buffer_delete(_raw);
    }
    if (_n >= scene.film_length) next_film();
}
if (show != "" && film_frames > 0 && film_frames mod (show == "quick" ? 110 : 2) == 0) surface_save(application_surface, "show/" + string_replace_all(string_format(film_frames div 2, 4, 0), " ", "0") + ".png");
