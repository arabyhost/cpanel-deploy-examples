import { defineConfig } from 'vitepress'

export default defineConfig({
  title: 'Docs on cPanel',
  description: 'A VitePress site on ordinary cPanel hosting',
  cleanUrls: true,
  themeConfig: {
    nav: [{ text: 'Guide', link: '/guide/' }],
    sidebar: [
      {
        text: 'Guide',
        items: [
          { text: 'Introduction', link: '/guide/' },
          { text: 'Getting started', link: '/guide/getting-started' }
        ]
      }
    ]
  }
})
