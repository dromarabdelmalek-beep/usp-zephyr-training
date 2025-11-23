# 📦 USP Training Package - Download Archives

## Quick Download

Two archive formats available for your convenience:

| File | Size | Platform | Download |
|------|------|----------|----------|
| **USP_Training_Package_Complete.tar.gz** | 190 KB | Linux/macOS | Compressed with gzip |
| **USP_Training_Package_Complete.zip** | 245 KB | Windows/All | Standard ZIP format |

Both archives contain the **complete identical content**.

---

## 📚 What's Inside

### Complete Professional Training Package

**6 Course Presentations** (LaTeX Beamer)
- Course 1: LoRa & LoRaWAN Fundamentals (30+ slides)
- Course 2: LoRa Basics Modem Architecture (35+ slides)
- Course 3: USP & RAC Architecture (30+ slides)
- Course 4: Multiprotocol Development (35+ slides)
- Course 5: Hardware Integration (30+ slides)
- Course 6: Advanced Features (35+ slides)

**23 Hands-On Lab Documents** (LaTeX)
- Lab 1.1-1.4: LoRaWAN Fundamentals (4 labs)
- Lab 2.1-2.5: LBM Architecture (5 labs)
- Lab 3.1-3.3: USP & RAC (3 labs)
- Lab 4.1-4.4: Multiprotocol (4 labs)
- Lab 5.1-5.3: Hardware Integration (3 labs)
- Lab 6.1-6.4: Advanced Features (4 labs)

**Complete Solutions**
- Lab_Solutions.md (3,588 lines)
- Working code for all 23 labs
- Build configurations
- Expected output samples

**Training Guides**
- Getting_Started.md (100+ pages)
- Smart_City_Applications.md (150+ pages)
- Sensor_Integration_Guide.md (80+ pages)

**Build System**
- build_all.sh (macOS + Linux support)
- build_training_package.sh (master builder)
- Complete LaTeX build infrastructure

**Documentation**
- Installation guides (all platforms)
- Instructor guide
- README files
- Complete usage instructions

**Push Scripts**
- simple_push.sh (one-command GitHub push)
- setup_github_repo.sh (interactive setup)
- Multiple deployment options

---

## 🚀 Quick Start

### Extract the Archive

**Linux/macOS (.tar.gz):**
```bash
tar -xzf USP_Training_Package_Complete.tar.gz
cd doc/training
```

**Windows (.zip):**
```
Right-click → Extract All
Navigate to doc/training
```

### Build PDFs (Optional)

If you have LaTeX installed:
```bash
cd doc/training/presentations
./build_all.sh
```

Or build complete package:
```bash
cd doc/training
./build_training_package.sh
```

### Use the Materials

**For Students:**
1. Start with `Getting_Started.md`
2. Follow course presentations in order
3. Complete labs with solutions available

**For Instructors:**
1. Review `INSTRUCTOR_GUIDE.md`
2. Use presentations for lectures
3. Assign labs to students
4. Grade using provided solutions

---

## 📊 Package Contents Summary

| Category | Count | Details |
|----------|-------|---------|
| **Courses** | 6 | Complete presentations |
| **Labs** | 23 | All with solutions |
| **Presentations** | 6 | 190+ slides total |
| **Lab Documents** | 23 | 150+ pages |
| **Solution Lines** | 3,588 | Complete working code |
| **Guides** | 3+ | 330+ pages |
| **Build Scripts** | 3 | Fully automated |
| **Total Files** | 43+ | Production ready |
| **Total Lines** | 12,000+ | Code + documentation |

---

## 💻 System Requirements

### For Using Materials (PDF/Markdown)
- PDF reader (Adobe, Preview, etc.)
- Markdown viewer (optional)
- Text editor

### For Building from Source (LaTeX)
**Linux:**
```bash
sudo apt-get install texlive-full
```

**macOS:**
```bash
brew install --cask mactex
# or minimal:
brew install --cask basictex
```

**Windows:**
- Install MiKTeX or TeXLive

### For Labs (Hardware Development)
- Xiao nRF54L15 development board
- LR1120/LR1121 LoRa radio shield
- Zephyr SDK v3.6.0+
- West meta-tool
- USB cable

See `Getting_Started.md` for detailed setup instructions.

---

## 📖 Documentation

Complete documentation included in package:

- **README_TRAINING.md** - Main package guide
- **TRAINING_PACKAGE_COMPLETE.md** - Full overview
- **INSTALL.md** - LaTeX installation (all platforms)
- **INSTRUCTOR_GUIDE.md** - Teaching guide
- **Lab_Solutions.md** - All lab solutions
- **presentations/README.md** - Build instructions
- **labs/README.md** - Lab document guide

---

## 🎓 Training Format

**Total Duration:** 5 days (40 hours)
- Lecture time: 23 hours
- Lab time: 17 hours
- Format: Instructor-led or self-paced

**Recommended Class Size:** 8-12 students

**Prerequisites:**
- Basic C programming
- Embedded systems knowledge
- Understanding of wireless communication

---

## 🔧 What You Can Do

✅ **Use for corporate training**
✅ **Teach university courses**
✅ **Run workshops and bootcamps**
✅ **Self-paced learning**
✅ **Customize for your needs**
✅ **Distribute to students**
✅ **Build PDFs from LaTeX source**

---

## 📦 Archive Contents

```
doc/training/
├── presentations/
│   ├── Course_01_LoRa_LoRaWAN.tex
│   ├── Course_02_LBM_Architecture.tex
│   ├── Course_03_USP_RAC.tex
│   ├── Course_04_Multiprotocol.tex
│   ├── Course_05_Hardware_Integration.tex
│   ├── Course_06_Advanced_Features.tex
│   ├── build_all.sh
│   ├── README.md
│   ├── INSTALL.md
│   └── labs/
│       ├── Lab_1.1_Basic_LoRaWAN_Join.tex
│       ├── Lab_1.2_Send_Receive_Messages.tex
│       ├── ... (all 23 labs)
│       └── README.md
│
├── Lab_Solutions.md
├── Getting_Started.md
├── Smart_City_Applications.md
├── Sensor_Integration_Guide.md
├── README_TRAINING.md
├── TRAINING_PACKAGE_COMPLETE.md
├── build_training_package.sh
├── simple_push.sh
├── setup_github_repo.sh
└── push_to_new_repo.sh
```

---

## 🆘 Support

**Documentation:** All guides included in package
**Solutions:** Complete solutions in Lab_Solutions.md
**Issues:** Check README files for troubleshooting

---

## 📜 License

- **Presentations:** Creative Commons BY-NC-SA
- **Documentation:** Creative Commons BY-NC-SA
- **Code Examples:** Apache 2.0 License

---

## ✅ Verification

After extraction, verify package integrity:

```bash
# Check main files exist
ls doc/training/presentations/Course_*.tex
ls doc/training/presentations/labs/Lab_*.tex
ls doc/training/*.md
ls doc/training/*.sh

# Should show:
# - 6 course presentation files
# - 23 lab document files
# - Multiple markdown guides
# - Build scripts
```

---

## 🎉 Ready to Use!

This is a **complete, production-ready** professional training package.

**Everything you need to teach or learn USP LoRaWAN development is included.**

Enjoy your training! 🚀

---

**Package Version:** 1.0
**Last Updated:** 2025
**Total Size:** 758 KB (uncompressed)
**Archive Size:** 190 KB (.tar.gz) / 245 KB (.zip)
