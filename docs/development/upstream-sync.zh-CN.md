# 同步 Open CAD Studio 上游

本仓库使用 `main` 作为自有开发主线。`origin` 指向个人仓库 `sqqfly/OpenCADStudio`，`upstream` 指向官方仓库 `HakanSeven12/OpenCADStudio`。

## 首次配置

```powershell
git remote add upstream https://github.com/HakanSeven12/OpenCADStudio.git
git fetch upstream
```

如果已经存在 `upstream`，检查地址：

```powershell
git remote -v
```

## 更新主线

先提交或暂存工作区改动，再运行：

```powershell
git switch main
./scripts/sync-upstream.ps1
```

脚本会获取官方 `main` 并合并到本地 `main`。遇到冲突时，解决冲突后提交合并结果，再继续开发。

要将更新后的主线推送到个人远程：

```powershell
./scripts/sync-upstream.ps1 -Push
```

## 手动同步

```powershell
git switch main
git fetch upstream
git merge --no-edit upstream/main
git push origin main
```
