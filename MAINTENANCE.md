# synthon 维护面板

> 改代码 → 提交推送 → 同步本地副本的循环操作手册

## 目录速查

| 路径 | 角色 | Git？ |
|------|------|:--:|
| `~/.claude/skills/synthon/` | 📝 **源仓库** — 直接在这改 | ✅ |
| `github.com/coeus-io/synthon` | ☁️ **远程** — 公开分发源 | — |

> 历史说明：早期版本曾用 `~/dev/chemind/` + `.agents/skills/chemind/` 双目录结构，
> v0.3.0 起仓库本体即 `~/.claude/skills/synthon/`，无需目录间同步。

## 标准更新循环

```
编辑 ~/.claude/skills/synthon/ 下的文件
        ↓
  git add -A
  git commit -m "..."
  git push origin master
        ↓
  (可选) 在其他机器/项目: npx skills install github:coeus-io/synthon
```

## 快速命令

```bash
# === 改完代码后 ===
cd ~/.claude/skills/synthon
git add -A
git commit -m "描述改动"
git push origin master

# === 同步到其他 vault/机器 ===
cd <你的 vault 目录>
npx skills install github:coeus-io/synthon

# === 看状态 ===
cd ~/.claude/skills/synthon && git status
cd ~/.claude/skills/synthon && git log --oneline -5
```

也可以用 `bash ship.sh "改动描述"` 一键提交推送（vault 同步需自行设置 `VAULT_DIR` 环境变量）。

## 改了哪些文件

| 文件 | 内容 | 改完要更新 |
|------|------|:--:|
| `SKILL.md` | 主技能：工作流、陷阱、触发词 | ✅ |
| `README.md` | GitHub 首页（三语） | ✅ |
| `README.en.md` | 英文版 | 按需 |
| `README.de.md` | 德文版 | 按需 |
| `scripts/check-env.sh` | 环境检查 | ✅ |
| `references/*.md` | 陷阱目录、选择器速查等 | ✅ |
| `install.sh` | 一键安装脚本 | ✅ |
| `package.json` | 包元数据 | ⚠️ 改版本号时 |

## 注意事项

- **公开发布前必须做隐私扫描**：仓库是公开的，提交前 grep 检查个人路径
  （`C:\Users\<name>`、`OneDrive`、本地 vault 名）、内部实体名、凭据文件引用
- 所有修改在 `~/.claude/skills/synthon/` 完成
- push 后如需在其他环境使用，跑 `npx skills install` 同步副本
- 改 `SKILL.md` 的 `name:` 或 `version:` 后，README/install.sh/check-env.sh/package.json
  中的版本号一并更新（全局 grep 旧版本号确认无残留）
