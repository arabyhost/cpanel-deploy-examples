import { viteBundler } from '@vuepress/bundler-vite'
import { defaultTheme } from '@vuepress/theme-default'
import { defineUserConfig } from 'vuepress'

export default defineUserConfig({
  lang: 'en-US',
  title: 'VuePress on cPanel',
  description: 'A VuePress site on cPanel hosting.',
  bundler: viteBundler(),
  theme: defaultTheme(),
})
