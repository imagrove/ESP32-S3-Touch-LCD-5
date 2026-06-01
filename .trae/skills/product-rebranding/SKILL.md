---
name: "product-rebranding"
description: "Rebrands supplier product documentation by replacing trademarks, links, and references. Invoke when user needs to rebrand a product from supplier brand to own brand."
---

# Product Rebranding Skill

This skill guides the process of rebranding a supplier's product documentation to your own brand.

## Workflow

1. **Identify supplier information**
   - Find the supplier's product page link
   - Find the supplier's GitHub/Gitee repository
   - Note the supplier's trademark name
   - Note the supplier's documentation links

2. **Download and prepare**
   - Download the supplier's GitHub repository
   - Identify all files containing supplier trademarks
   - Identify all files containing supplier links

3. **Replace trademarks**
   - Replace supplier trademark with your trademark (case-sensitive)
   - Example: `Waveshare` → `Imagrove`, `waveshare` → `imagrove`
   - Replace both in file contents AND filenames
   - Also replace Chinese trademark references: `微雪电子` → `Imagrove电子`

4. **Replace links**
   - Product purchase link → Your product link
   - Documentation link → Your documentation link
   - Repository/issue links → Your repository/issue links

5. **Verify changes**
   - Search for remaining supplier references
   - Check README files for completeness
   - Ensure all filenames are updated

6. **Upload and update**
   - Upload modified repository to your GitHub
   - Update product page with new documentation links

## Example Commands

Replace file contents:
```bash
find . -type f ! -path "*/.git/*" -exec sed -i '' 's/Waveshare/Imagrove/g' {} +
find . -type f ! -path "*/.git/*" -exec sed -i '' 's/waveshare/imagrove/g' {} +
find . -type f ! -path "*/.git/*" -exec sed -i '' 's/微雪电子/新意象电子/g' {} +
```

Rename files and directories:
```bash
find . -depth -name "*waveshare*" ! -path "*/.git/*" | while read f; do
  mv "$f" "$(echo "$f" | sed 's/waveshare/imagrove/g; s/Waveshare/Imagrove/g')"
done
```

## Important Notes

- Always backup before making changes
- Use case-sensitive replacements
- Replace filenames AFTER file contents
- Process directories from deepest to shallowest
- Check for hidden references in configuration files
