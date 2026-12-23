import lume from "@lumeland/lume";

const site = lume();

// Files whose name starts with a dot are left out unless they are named here.
site.add(".htaccess");

export default site;
