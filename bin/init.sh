#!/usr/bin/env bash
#
# Initialize a new plugin from this template.
# Replaces placeholders across files and renames the main/include files.
#
set -euo pipefail

cd "$(dirname "$0")/.."

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${GREEN}=== WordPress Plugin Template — Init ===${NC}"
echo

if [ ! -f "PLUGIN_SLUG.php" ]; then
    echo -e "${YELLOW}Already initialized (PLUGIN_SLUG.php not found). Exiting.${NC}"
    exit 0
fi

read -rp "Plugin name (e.g., Simple LinkPay Shop): " PLUGIN_NAME
read -rp "Plugin slug (lowercase-hyphens, e.g., simple-linkpay-shop): " PLUGIN_SLUG
read -rp "Prefix (2-5 lowercase letters, e.g., sls): " PLUGIN_PREFIX
read -rp "Description: " PLUGIN_DESCRIPTION
read -rp "Author: " PLUGIN_AUTHOR
read -rp "Author URI (optional): " PLUGIN_AUTHOR_URI
read -rp "GitHub owner (user or org, e.g., onetenth-official): " GITHUB_OWNER

if [[ -z "$PLUGIN_NAME" || -z "$PLUGIN_SLUG" || -z "$PLUGIN_PREFIX" || -z "$GITHUB_OWNER" ]]; then
    echo -e "${RED}Error: name, slug, prefix, and GitHub owner are required.${NC}"
    exit 1
fi

if ! [[ "$PLUGIN_SLUG" =~ ^[a-z][a-z0-9-]*$ ]]; then
    echo -e "${RED}Error: slug must be lowercase letters, digits, and hyphens only.${NC}"
    exit 1
fi

if ! [[ "$PLUGIN_PREFIX" =~ ^[a-z]{2,5}$ ]]; then
    echo -e "${RED}Error: prefix must be 2-5 lowercase letters.${NC}"
    exit 1
fi

PLUGIN_CLASS_PREFIX=$(echo "$PLUGIN_PREFIX" | tr '[:lower:]' '[:upper:]')

echo
echo -e "${GREEN}Summary${NC}"
echo "  Name:         $PLUGIN_NAME"
echo "  Slug:         $PLUGIN_SLUG"
echo "  Prefix:       $PLUGIN_PREFIX (class/const: $PLUGIN_CLASS_PREFIX)"
echo "  Description:  $PLUGIN_DESCRIPTION"
echo "  Author:       $PLUGIN_AUTHOR"
echo "  Author URI:   $PLUGIN_AUTHOR_URI"
echo "  GitHub repo:  https://github.com/$GITHUB_OWNER/$PLUGIN_SLUG"
echo
read -rp "Continue? (y/N) " CONFIRM
if [[ "$CONFIRM" != "y" && "$CONFIRM" != "Y" ]]; then
    echo "Aborted."
    exit 0
fi

# Detect sed flavor (GNU vs BSD).
if sed --version >/dev/null 2>&1; then
    SED_INPLACE=(sed -i)
else
    SED_INPLACE=(sed -i '')
fi

echo
echo "Replacing placeholders..."
while IFS= read -r -d '' file; do
    "${SED_INPLACE[@]}" \
        -e "s|{{PLUGIN_NAME}}|$PLUGIN_NAME|g" \
        -e "s|{{PLUGIN_SLUG}}|$PLUGIN_SLUG|g" \
        -e "s|{{PLUGIN_PREFIX}}|$PLUGIN_PREFIX|g" \
        -e "s|{{PLUGIN_CLASS_PREFIX}}|$PLUGIN_CLASS_PREFIX|g" \
        -e "s|{{PLUGIN_DESCRIPTION}}|$PLUGIN_DESCRIPTION|g" \
        -e "s|{{PLUGIN_AUTHOR}}|$PLUGIN_AUTHOR|g" \
        -e "s|{{PLUGIN_AUTHOR_URI}}|$PLUGIN_AUTHOR_URI|g" \
        -e "s|{{GITHUB_OWNER}}|$GITHUB_OWNER|g" \
        "$file"
done < <(find . -type f \
    \( -name "*.php" -o -name "*.txt" -o -name "*.md" -o -name "*.yml" -o -name "*.css" -o -name "*.js" \) \
    ! -path "./plugin-update-checker/*" \
    ! -path "./.git/*" \
    ! -path "./node_modules/*" \
    -print0)

echo "Renaming files..."
mv "PLUGIN_SLUG.php" "$PLUGIN_SLUG.php"
for f in includes/class-PLUGIN_PREFIX-*.php; do
    [ -e "$f" ] || continue
    new="${f//PLUGIN_PREFIX/$PLUGIN_PREFIX}"
    mv "$f" "$new"
done

echo "Writing project README..."
cat > README.md <<EOF
# $PLUGIN_NAME

$PLUGIN_DESCRIPTION

## Development

### Release a new version

1. Bump the version in **three** places (all must match):
   - \`$PLUGIN_SLUG.php\` header \`Version:\`
   - \`${PLUGIN_CLASS_PREFIX}_VERSION\` constant in \`$PLUGIN_SLUG.php\`
   - \`readme.txt\` \`Stable tag:\`
2. Commit and push.
3. Tag and push:
   \`\`\`
   git tag 1.0.1
   git push origin 1.0.1
   \`\`\`
4. GitHub Actions builds the zip and publishes the Release automatically.
   If any of the three version fields disagree with the tag, the workflow fails.

### Auto-update in WordPress

Built on [YahnisElsts/plugin-update-checker](https://github.com/YahnisElsts/plugin-update-checker).
After a new Release is published, the WordPress admin shows an update notice for installed sites.

## Structure

\`\`\`
$PLUGIN_SLUG/
├── $PLUGIN_SLUG.php                     # entry: singleton, PUC init, bootstrap
├── readme.txt                           # WP standard readme
├── includes/
│   ├── class-$PLUGIN_PREFIX-plugin.php  # bootstrap, module loader
│   └── class-$PLUGIN_PREFIX-example.php # example module (delete/replace)
├── assets/{admin,frontend}/             # enqueued CSS/JS
├── languages/                           # .pot / .mo
├── plugin-update-checker/               # PUC v5 (vendored)
└── .github/workflows/release.yml        # tag push → build → Release
\`\`\`

## Add a new module

1. Create \`includes/class-$PLUGIN_PREFIX-yourmodule.php\` with a static class exposing \`init()\`.
2. Add the file name to the \`\$modules\` array in \`includes/class-$PLUGIN_PREFIX-plugin.php\`.
3. Done.
EOF

echo "Cleaning up init script..."
rm -f bin/init.sh
rmdir bin 2>/dev/null || true

echo
echo -e "${GREEN}Done.${NC}"
echo
echo "Next:"
echo "  1) Review generated files."
echo "  2) git add . && git commit -m \"Init from template\""
echo "  3) git push origin main"
echo "  4) git tag 1.0.0 && git push origin 1.0.0"
echo "     → Actions will build zip and publish Release automatically."
