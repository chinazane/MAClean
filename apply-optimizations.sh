#!/bin/bash
# apply-optimizations.sh
# Quick script to apply recommended optimizations

echo "🔧 Applying Optimizations to MAClean Project..."
echo ""

# 1. Remove .DS_Store files
echo "1. Removing .DS_Store files..."
find . -name ".DS_Store" -delete
echo "   ✅ Removed all .DS_Store files"
echo ""

# 2. Reorganize design folder
echo "2. Reorganizing design/ folder..."
if [ -d "design" ]; then
    mkdir -p docs/project
    mv design/* docs/project/
    rmdir design/
    echo "   ✅ Moved design/ → docs/project/"
else
    echo "   ⚠️  design/ folder not found, skipping"
fi
echo ""

# 3. Update .gitignore for archives
echo "3. Updating .gitignore to exclude archives..."
if ! grep -q "^archives/" .gitignore; then
    echo "" >> .gitignore
    echo "# Release archives (use GitHub Releases instead)" >> .gitignore
    echo "archives/" >> .gitignore
    echo "   ✅ Added archives/ to .gitignore"
else
    echo "   ⚠️  archives/ already in .gitignore"
fi
echo ""

# 4. Create .github folder and templates
echo "4. Creating GitHub templates..."
mkdir -p .github

# Issue template
cat > .github/ISSUE_TEMPLATE.md << 'EOF'
## Issue Description
[Describe the issue clearly and concisely]

## System Information
- macOS Version: [e.g., macOS 13.0 Ventura]
- Script Version: [e.g., v4.0.0]
- Installation Method: [Direct script / Binary / Global install]

## Steps to Reproduce
1.
2.
3.

## Expected Behavior
[What you expected to happen]

## Actual Behavior
[What actually happened]

## Error Messages (if any)
```
[Paste any error messages here]
```

## Screenshots (if applicable)
[Attach screenshots if relevant]

## Additional Context
[Any other information that might be helpful]
EOF

# Pull Request template
cat > .github/PULL_REQUEST_TEMPLATE.md << 'EOF'
## Description
[Describe your changes in detail]

## Type of Change
- [ ] Bug fix (non-breaking change that fixes an issue)
- [ ] New feature (non-breaking change that adds functionality)
- [ ] Breaking change (fix or feature that would cause existing functionality to change)
- [ ] Documentation update
- [ ] Performance improvement
- [ ] Code refactoring

## Motivation and Context
[Why is this change required? What problem does it solve?]

## How Has This Been Tested?
- [ ] Tested on macOS [version]
- [ ] Tested with --report-only flag
- [ ] Tested with --aggressive flag
- [ ] Verified no data loss

## Screenshots (if applicable)

## Checklist
- [ ] My code follows the project's code style
- [ ] I have updated the documentation accordingly
- [ ] I have added comments to my code, particularly in hard-to-understand areas
- [ ] My changes generate no new warnings
- [ ] I have tested that my fix is effective or that my feature works
- [ ] Any dependent changes have been merged and published
EOF

echo "   ✅ Created .github/ISSUE_TEMPLATE.md"
echo "   ✅ Created .github/PULL_REQUEST_TEMPLATE.md"
echo ""

# 5. Final cleanup
echo "5. Final cleanup..."
# Remove these temporary optimization docs
rm -f OPTIMIZATION-RECOMMENDATIONS.md COMPARISON.md
echo "   ✅ Removed temporary optimization documents"
echo ""

echo "✨ Optimization Complete!"
echo ""
echo "Summary of changes:"
echo "  ✅ Removed all .DS_Store files"
echo "  ✅ Moved design/ → docs/project/"
echo "  ✅ Added archives/ to .gitignore"
echo "  ✅ Created GitHub templates"
echo "  ✅ Cleaned up temporary files"
echo ""
echo "Next steps:"
echo "  1. Review the changes"
echo "  2. Run: git status"
echo "  3. Commit and push to GitHub"
echo ""
