# OpenPlayX Agent Instructions

## Git 与 Worktree

- 默认在仓库的主工作目录中工作，不使用 Git Worktree，也不主动创建或切换到 Worktree。
- 只有用户明确要求，或当前会话已明确授权时，才使用 Worktree。
- 保留现有 Worktree 及其内容，不自动删除、清理、迁移或提交其中的改动。
- 操作前确认当前仓库、分支和 Git 状态；保留与当前任务无关的修改。
- 多仓库任务分别验证和提交，推送时注明实际更新的仓库与分支。
