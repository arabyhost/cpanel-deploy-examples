export default function (config) {
  // Eleventy copies no dotfiles by itself.
  config.addPassthroughCopy({ 'src/.htaccess': '.htaccess' })
}

export const config = { dir: { input: 'src' } }
