import lume from "@lumeland/lume";

const site = lume();

// Lume leaves hidden files out unless they are named here. Without the slash, ".htaccess" would mean a file extension.
site.add("/.htaccess");

export default site;
