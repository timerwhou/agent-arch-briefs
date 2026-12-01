# Agent 架构设计日报 · 写作规范

每期文章按本规范撰写，内容设置（形式、语言、主题、检索开关）以 config.json 为准。

## 流程

1. 扫描 `briefings/` 中最近 10 篇的一级标题（`# ` 开头），本期需避开这些主题与角度。
2. 若 `content.web_research` 为 true：先联网检索最近 1~4 周的真实进展（论文、开源项目、工程博客、产品发布），再动笔。
3. 撰写文章，存为 `briefings/YYYY-MM-DD-HHMM.md`，文件开头为 YAML front matter：

   ```
   ---
   title: "文章标题"
   date: YYYY-MM-DD HH:MM
   form: briefing|blog
   engine: qoder-desktop
   ---
   ```

4. 运行 `./reindex.sh` 重建 `index.md`。
5. 运行 `./publish.sh` 推送到 GitHub 私有仓库（`timerwhou/agent-arch-briefs`）。

## 形式

- 简报（briefing）：800~1200 字。结构：一句话核心洞察作为一级标题 → 本期主题 → 架构要点拆解 → 关键权衡与取舍 → 对工程实践的启示 → 参考来源（如有）。
- 博文（blog）：2000~3000 字。包含背景与动机、架构演进脉络、典型案例对比、设计推演与可落地结论。

## 事实要求

1. 优先采用最近的真实进展，通过联网检索获取并核对。
2. 引用来源时给出标题或链接；无法核实的说法要么舍弃，要么明确标注为推断。
3. 观点要具体、可检验，避免空泛的正确废话。

## 写作规范

- 语言：见 `content.language`。
- 正文以一级标题（`# `）开头，不要任何前导语、结语或对任务说明的复述。
- 不要用 ``` 代码围栏包裹全文。
- 只新增 `briefings/` 下的文章文件并更新 `index.md`，不改动其他文件。
