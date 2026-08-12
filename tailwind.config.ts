import type { Config } from 'tailwindcss';
const config: Config = { content: ['./app/**/*.{ts,tsx}','./components/**/*.{ts,tsx}'], theme: { extend: { colors: { terracotta: '#8C6F55', teal: '#231F20', sand: '#FAF9F7', ink: '#231F20', sun: '#D9C9B8', sky: '#F0ECE6', coral: '#B49B84' }, fontFamily: { sans: ['var(--font-jakarta)', 'sans-serif'] }, boxShadow: { soft: '0 14px 34px rgba(35,31,32,.08)', float: '0 20px 54px rgba(35,31,32,.13)' } } }, plugins: [] };
export default config;
