# ChatGPT Sticker Library

A searchable, meaning-indexed collection of reaction images.

## Files
- `stickers.json`: metadata index for available stickers.
- `stickers/`: image assets (PNG, JPG, WebP, GIF).
- `index.html`: searchable browser gallery.

## Add a sticker
1. Put an image in `stickers/`.
2. Add its `id`, `file`, `name`, `meaning`, `tags`, and `use_when` to `stickers.json`.
3. Commit and push the changes.

## CDN URL
`https://cdn.jsdelivr.net/gh/isen11-mochi/chatgpt-sticker-library@main/stickers/your-image.png`

A GitHub repository stores the assets and metadata; it does not automatically install a permanent capability in ChatGPT. The assistant or an integrated app must retrieve the index and render an existing image URL.
