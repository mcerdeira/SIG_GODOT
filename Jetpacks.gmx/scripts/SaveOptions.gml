ini_open("options.dat");
ini_write_string("Options","audioon", audio_disabled);
ini_write_string("Options","showtutorial", showtutorial);

ini_write_string("Options", "p1control", p1control);
ini_write_string("Options", "p2control", p2control);

ini_write_real("Options", "totalkills", totalkills);
ini_write_real("Options", "totalhits", totalhits);
ini_write_real("Options", "timeplayed", timeplayed);

ini_write_real("Options", "Ttimestoped", Ttimestoped);

ini_write_real("Options", "BossMode", BOSSCHALLENGEMODE);

ini_close();
