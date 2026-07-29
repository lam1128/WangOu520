# WangOu520

This repository contains the final installable files for three custom Codex desktop pets:

- `ouhappy` (`鸥快乐`)
- `oupsyche` (`鸥心理`)
- `ouxiaohua` (`鸥小花`)

Only the final installation files are included here. Reference photos, draft assets, and intermediate working files are intentionally excluded.

## What is included

- `pets/ouhappy/`
- `pets/oupsyche/`
- `pets/ouxiaohua/`
- `install.sh`

Each pet folder contains:

- `pet.json`
- `spritesheet.webp`

## Install on Mac

1. Make sure ChatGPT or Codex Desktop is installed on the Mac.
2. Clone this repository:

```bash
git clone https://github.com/JiaqiLin1123/WangOu520.git
cd WangOu520
```

3. Run the installer:

```bash
chmod +x install.sh
./install.sh
```

4. Restart ChatGPT or Codex Desktop.
5. Open `Settings > Pets`, refresh if needed, then choose the pet you want.

## Manual install on Mac

If you do not want to run the script, copy these three folders:

- `pets/ouhappy`
- `pets/oupsyche`
- `pets/ouxiaohua`

into:

```bash
~/.codex/pets
```

If you use a custom Codex home directory, copy them into:

```bash
$CODEX_HOME/pets
```

## Update on another computer

After cloning on another Mac:

```bash
cd WangOu520
git pull
./install.sh
```

## Important note

OpenAI's current Codex / ChatGPT desktop documentation says custom pets are stored locally on your computer and do not automatically sync to ChatGPT web. This means each computer needs its own local install.

The installer uses the standard Codex home location:

- `~/.codex/pets` by default
- `$CODEX_HOME/pets` if you have changed `CODEX_HOME`

## Rights

This repository is published without reference photos or raw production materials. All rights to the character art and packaged pet assets are reserved unless separate permission is granted by the owner.
