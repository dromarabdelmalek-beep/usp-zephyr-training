# Push Your Training Package to GitHub

## Quick 3-Step Process

### Step 1: Create Repository on GitHub

Open this link: **https://github.com/new**

Fill in:
- **Repository name:** `usp-zephyr-training`
- **Description:** `Professional USP LoRaWAN Training Package - 6 Courses, 23 Labs, Complete Solutions`
- **Visibility:** Public
- **❌ DO NOT** check "Initialize with README"

Click **"Create repository"**

---

### Step 2: Choose Your Method

#### Option A: Using SSH (Recommended - One-time setup)

```bash
# Generate SSH key (if you don't have one)
ssh-keygen -t ed25519 -C "usp-training" -N "" -f ~/.ssh/id_ed25519

# Display your public key
cat ~/.ssh/id_ed25519.pub
```

**Copy the output** and add it to GitHub:
- Go to: https://github.com/settings/ssh/new
- Title: `USP Training`
- Paste the key
- Click "Add SSH key"

Then run:
```bash
cd /home/user/usp_zephyr
git remote add github git@github.com:dromarabdelmalek-beep/usp-zephyr-training.git
git checkout -b main
git push -u github main
```

#### Option B: Using Personal Access Token (Quick but less secure)

Create a **NEW** token at: https://github.com/settings/tokens/new
- Note: `USP Training`
- Expiration: 90 days
- Scope: Check `repo`
- Click "Generate token"
- **COPY the token**

Then run:
```bash
cd /home/user/usp_zephyr
git remote add github https://github.com/dromarabdelmalek-beep/usp-zephyr-training.git
git checkout -b main
git push -u github main
# Enter your username when prompted
# Paste your NEW token as password
```

---

### Step 3: Verify

Visit: **https://github.com/dromarabdelmalek-beep/usp-zephyr-training**

You should see:
✅ 6 Course Presentations
✅ 23 Lab Documents
✅ Complete Solutions
✅ All Documentation

---

## What Gets Pushed

```
✓ 6 Professional Course Presentations (LaTeX Beamer, 190+ slides)
✓ 23 Hands-On Lab Documents (LaTeX, 150+ pages)
✓ Complete Solutions (Lab_Solutions.md - 3,588 lines)
✓ 3 Training Guides (330+ pages)
✓ Build System (macOS + Linux support)
✓ Complete Documentation
✓ All scripts and tools

Total: 40+ files, 12,000+ lines, production-ready
```

---

## Troubleshooting

**"Repository already exists"**
- Delete the old repo on GitHub and create a new one

**"Authentication failed"**
- For SSH: Make sure you added the public key to GitHub
- For Token: Make sure you created a NEW token (not the old ones)

**"Permission denied"**
- Check that you're using the correct GitHub username
- Verify the repository name is exactly `usp-zephyr-training`

---

## After Pushing

Your repository will be at:
**https://github.com/dromarabdelmalek-beep/usp-zephyr-training**

Share it with:
- Your team
- Students
- Colleagues
- The community!

---

**Need help?** The tokens you shared earlier are compromised and won't work.
You must create a **NEW** token or use SSH keys (recommended).
