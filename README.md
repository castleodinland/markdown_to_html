# Markdown → HTML 转换器

![Python](https://img.shields.io/badge/Python-3.8%2B-3776AB?logo=python&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-yellow)
![Version](https://img.shields.io/badge/Version-v12.25-blue)

> 🎯 **一个把 `.md` 文件变成完整离线 HTML 网页的工具** —— 纯 Python 实现，自带深色/浅色主题、代码高亮（含语言自动检测）、公式渲染、附件下载、图片放大镜、手机端适配、树形目录、CSP 安全防护、在线资源离线嵌入……

---

## 📚 面向初学者的学习路线

如果你是 Python / HTML / JavaScript 的初学者，以下是你需要提前掌握的基础知识（本项目的学习顺序建议）：

### 1. Python 基础（必须）

| 知识点 | 说明 | 对应本项目位置 |
|--------|------|----------------|
| **变量与数据类型** | `str`, `int`, `bool`, `list`, `dict` 等 | 配置参数区域（第 161~209 行） |
| **函数定义** | `def function_name():` 和 `return` | 几乎每个函数（如 `clean_markdown_content`） |
| **文件读写** | `open()`, `.read()`, `.write()` | `process_file()` 中的文件操作 |
| **正则表达式 re** | `re.sub()`, `re.search()`, `re.match()` | 公式预处理、表格修复、代码语言自动检测 |
| **异常处理** | `try / except` | 在线资源下载、代码高亮降级、Playwright |
| **第三方库导入** | `import` 与 `pip install` | 开头导入部分 + `requirements_v12.18.txt` |

**推荐学习资源：**
- [Python 官方教程（中文）](https://docs.python.org/zh-cn/3/tutorial/)
- [Python 菜鸟教程](https://www.runoob.com/python3/python3-tutorial.html)
- 练习：试着修改第 161~209 行的 `用户可调节参数`，观察生成的 HTML 变化

### 2. HTML + CSS 基础（重要）

| 知识点 | 说明 | 对应本项目位置 |
|--------|------|----------------|
| **HTML 基本结构** | `<!DOCTYPE html>`, `<html>`, `<head>`, `<body>` | 第 1958~1973 行 HTML 模板 |
| **常用标签** | `<div>`, `<span>`, `<a>`, `<img>`, `<table>`, `<pre>`, `<code>` | 全书随处可见 |
| **CSS 选择器** | 类选择器 `.class`、ID 选择器 `#id`、伪类 `:hover` | `BASE_CSS`, `LAYOUT_CSS`, `CODE_THEMES` |
| **Flexbox 布局** | `display: flex`, `align-items`, `gap` | 附件卡片样式（第 2445~2455 行） |
| **CSS 动画** | `transition`, `@keyframes` | 侧边栏滑入、复制按钮、旋转动画 |
| **媒体查询** | `@media (max-width: 768px)` 等断点 | 第 378~515 行（v12.20 手机端适配） |
| **属性选择器** | `[data-theme="light"]` 作用域覆盖 | 第 618~859 行（v12.22 浅色主题） |

**推荐学习资源：**
- [MDN HTML 教程](https://developer.mozilla.org/zh-CN/docs/Learn/HTML)
- [MDN CSS 教程](https://developer.mozilla.org/zh-CN/docs/Learn/CSS)
- 练习：修改 `BASE_CSS` 中的颜色值，或给 `[data-theme="light"]` 增加一条覆盖规则

### 3. JavaScript 基础（建议）

| 知识点 | 说明 | 对应本项目位置 |
|--------|------|----------------|
| **DOM 操作** | `document.getElementById`, `createElement`, `appendChild` | 第 2558~3124 行 JS 代码 |
| **事件监听** | `addEventListener`, `click`, `mouseenter` | 侧边栏、复制按钮、附件下载、图片放大镜、主题切换 |
| **事件委托** | 在父节点上监听，用 `e.target` 判断来源 | 第 3079 行（目录树三角形点击） |
| **异步编程** | `async/await`, `Promise`, `setTimeout` | 附件解压下载（`unpackAndDownload`） |
| **Fetch / Stream** | `ReadableStream`, `DecompressionStream` | 浏览器端解压 zlib 压缩数据 |
| **Base64 处理** | `atob`, `btoa`, `Uint8Array` | 附件解码与转换 |
| **本地存储** | `localStorage.getItem / setItem` | 第 2564、2872 行（主题记忆） |

**推荐学习资源：**
- [MDN JavaScript 教程](https://developer.mozilla.org/zh-CN/docs/Learn/JavaScript)
- [JavaScript.info 中文](https://zh.javascript.info/)
- 练习：修改 JS 中附件下载的进度条颜色

### 4. 第三方库速览

| 库名 | 用途 | 安装命令 |
|------|------|---------|
| `markdown` | 将 Markdown 文本转为 HTML | `pip install markdown` |
| `beautifulsoup4` | 解析/修改 HTML DOM 树 | `pip install beautifulsoup4` |
| `Pygments` | 代码语法高亮着色 | `pip install Pygments` |
| `ziamath` | 将 LaTeX 公式渲染为 SVG（可选） | `pip install ziamath` |
| `playwright` | 无头浏览器校验（可选） | `pip install playwright` |

---

## 🚀 快速开始

```bash
# 1. 安装依赖
pip install -r requirements_v12.18.txt
playwright install chromium   # 可选，用于浏览器端完整性校验

# 2. 准备一个 .md 文件
echo "# Hello World" > test.md

# 3. 运行转换
python markdown_to_html_v12.25.py

# 4. 用浏览器打开生成的 test.release.html
start test.release.html
```

> 💡 打开生成的网页后，可以试试右上角 ☀️/🌙 主题切换按钮、鼠标悬停左侧「展示目录」、点击目录中的 ▶/▼ 三角形收拢分支，以及点击正文图片放大查看。

---

## 🧠 处理流程全解析（初学者必读）

以下是从 **输入 `.md` 文件** 到 **输出 `.release.html`** 的完整处理流水线。每个步骤都用 ① ② ③ ... 编号，建议对照源码阅读。

### 总体流程图

```
  [.md 文件]
      ↓
① clean_markdown_content()      ← 移除 YAML Front Matter + 修复表格间距
      ↓
①′ auto_detect_code_languages() ← [v12.23] 为无语言标签的代码块自动补全语言
      ↓
② preprocess_math()             ← 将 $$...$$ 和 $...$ 转为 SVG 公式
      ↓
③ convert_md_to_html()          ← 调用 markdown 库将 Markdown 转为 HTML
      ↓
④ process_file() 核心处理       ← 组装完整 HTML，附加各种功能
      ├─ 生成 HTML 模板（含移动端 viewport）
      ├─ 恢复代码块语言标签
      ├─ 嵌入主题照片
      ├─ 生成侧边栏目录（H1~H4 + 树形收拢/展开）
      ├─ 注入 CSS（深色 + 浅色主题 + 手机端适配 + 语言专属高亮）
      ├─ 注入 JS（侧边栏/放大镜/主题切换/目录树/CSP 违规可视化）
      ├─ 注入 CSP 安全策略
      └─ [v12.19] _unescape_code_inline() 行内代码转义收尾
      ↓
⑤ replace_with_base64()         ← 图片/视频/附件全部转为 base64 内嵌
      ├─ 表格特殊符号修复
      ├─ HTML 块内 Markdown 语法二次转换
      ├─ 图片嵌入（本地 + 在线）
      ├─ 视频嵌入（本地 + 在线）
      └─ 附件压缩嵌入（本地 + 在线）
      ↓
⑥ wrap_tables()                 ← 美化表格外层 wrapper
      ↓
⑦ 写入 .release.html
      └─ 追加完整性校验 JS
      └─ 更新 CSP 以包含完整性 JS 哈希
      └─ (可选) Playwright 无头浏览器验证完整性
```

---

### ① `clean_markdown_content()` — 清洗原始 Markdown

**文件位置：** 第 1567~1615 行

**做什么：**
- **移除 YAML Front Matter** —— 很多 Markdown 文件开头有 `---\ntitle: xxx\n---` 这样的元数据区，正则表达式将其删除。
- **智能修复表格间距** —— Markdown 表格要求表头前有空行。如果用户写了：

  ```markdown
  这是一段文字
  | 列1 | 列2 |
  |-----|-----|
  ```
  表格会被 Markdown 库忽略。本函数发现 `分隔行` 前两行不是空行时，自动插入空行，变成：

  ```markdown
  这是一段文字

  | 列1 | 列2 |
  |-----|-----|
  ```

**初学者注意：**
- `re.sub(pattern, '', content, flags=re.DOTALL)` 的 `.` 能匹配换行符，所以 `.*?` 能匹配跨行内容。
- 代码块检测通过 `in_code_block` 布尔开关实现——遇到 ````` 就翻转状态，保证不修改代码块内的表格。

---

### ①′ `auto_detect_code_languages()` — 代码块语言自动补全（v12.23）

**文件位置：** 第 1849~1909 行（`detect_language()` 在第 1630~1847 行）

**做什么：**

很多工具导出的 Markdown 会丢失 ` ```c ` 这样的语言标签，变成无标签的纯代码块，`codehilite` 因而无法高亮。本函数在公式预处理**之前**扫描全文，仅对无语言标签的 ` ``` ` / `~~~` 代码块做启发式检测，命中后自动补上语言标签；已有标签的代码块原样保留。

| 支持语言 | 主要判据 |
|---------|---------|
| **C / C++** | `std::`、`cout <<`、`namespace`、`template<`、`#include <stdio.h>`、`printf`、`typedef struct` 等；两类特征同时存在时优先判为 C++ |
| **Python** | `def` / `import from` / `self` / `lambda` / `elif` / `@decorator` / `if __name__==` |
| **JavaScript / Java** | 各自的高分独有特征（如 `function`、`public static void main` 等） |
| **Bash / Shell** | `#!/bin/bash`、`#!/bin/sh`、`#!/bin/zsh` shebang 行 |
| **SQL** | `SELECT` / `FROM` / `WHERE` / `INSERT INTO` 等关键字命中 ≥ 2 个；检测前先用 `_strip_comments()` 剥离 `/* */` 与 `//` 注释，避免注释里的自然语言误判 |
| **JSON / HTML / XML** | 尝试 `json.loads()` 或 `"key":` 结构、`<?xml`、`<!DOCTYPE html>` / `<html>` 开头 |

**初学者注意：**
- 检测采用「特征模式 + 权重评分」，纯 Python 正则实现，不调用任何在线 API。
- 通过开关 `AUTO_DETECT_CODE_LANG`（默认 `True`）可整体关闭；识别失败时保留原来的无语言围栏，不会产生错误标签。
- 执行时机很关键：必须在 `preprocess_math()` 之前，否则代码块已被占位符保护，就无法修改围栏行了。

---

### ② `preprocess_math()` — 公式预处理

**文件位置：** 第 1537~1566 行

**做什么：**

在 Markdown 库解析之前，先把 LaTeX 公式变成 HTML。处理顺序：

1. **保护代码块** —— 将 ` ```...``` ` 和 `` `...` `` 替换为占位符 `__CODE_BLOCK_0__`，避免公式正则误伤。
2. **块级公式** —— `$$...$$` 调用 `render_latex_to_svg()` 渲染为带 CSS 美化的 SVG。
3. **行内公式** —— `$...$` 渲染为行内 SVG（带 `max-height` 限制，不会撑破行高）。
4. **还原代码块** —— 把占位符替换回原始代码。

**初学者注意：**
- 占位符技巧（`save_code` / 还原）在复杂文本处理中很常见。先"藏起来"，处理完再"放回去"。
- 如果未安装 `ziamath`，公式会显示为红色提示文本，不会报错崩溃。

---

### ③ `convert_md_to_html()` — Markdown 库核心转换

**文件位置：** 第 1912~1926 行

**做什么：**

调用 Python 的 `markdown` 库，启用以下扩展：

| 扩展名 | 作用 |
|--------|------|
| `fenced_code` | 支持 ` ```python ` 围栏代码块 |
| `tables` | 支持 `| ` 表格语法 |
| `toc` | 生成锚点（本工具自己实现侧边栏） |
| `sane_lists` | 智能列表（避免数字列表和普通段落混淆） |
| `nl2br` | 换行转 `<br>` |
| `codehilite` | 基于 Pygments 的代码高亮 |

**初学者注意：**
- 如果未安装 `Pygments`，程序自动降级移除 `codehilite` 扩展，不会崩溃。
- 这是整个流程中**唯一的第三方 Markdown 解析步骤**，其他步骤都是本工具的增强处理。

---

### ④ `process_file()` — 核心组装工厂

**文件位置：** 第 1928~3170 行

这是最复杂的一个函数。它将 Markdown 库产出的 HTML 片段组装成完整的、功能丰富的 HTML 页面。

#### 4.1 HTML 模板生成（第 1958~1973 行）

```python
html_template = f"""
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
    <title>{文件名}</title>
</head>
<body>
    {markdown 转换的 HTML 内容}
</body>
</html>
"""
```

然后用 `BeautifulSoup(html_template, 'html.parser')` 将其解析为 Soup 对象，方便后续 DOM 操作。`viewport-fit=cover` 是 v12.20 新增的，用于适配刘海屏；同时保留了 `user-scalable`，允许用户在手机上自行缩放。

#### 4.2 恢复代码块语言标签（第 1975~1985 行）

`codehilite` 扩展在渲染代码块时会丢弃语言信息（如 `python`、`javascript`）。本工具通过预扫描原始 Markdown 提取语言（配合 ①′ 的自动检测），然后重新注入到 `<code>` 标签的 `class` 中，例如 `language-python`，供后续语言专属高亮 CSS 使用。

**初学者注意：**
- `soup.find_all('div', class_='highlight')` 找到所有代码块的外层 div。
- 之所以叫"恢复"，是因为第三方库丢弃了信息，我们自己抢救回来。

#### 4.3 嵌入主题照片（第 1987~1996 行）

如果 `.md` 文件同目录存在同名的 `.png` / `.jpg` / `.webp` 文件（例如 `readme.jpg` 对应 `readme.md`），自动读取并转为 base64，插入到 `<body>` 最前面作为封面图。使用了 `object-fit: cover` 确保图片自适应；手机端高度自动降为 200px，节省首屏空间。

#### 4.4 生成侧边栏目录（第 1998~2039 行）

遍历 `<h1>`、`<h2>`、`<h3>`、**`<h4>`** 标签（v12.24 起支持四级标题），为每个标题生成锚点 ID（自动处理重复 ID），然后构建一个 `<ul>` 列表，缩进表示层级：

```html
<div id="sidebar">
  <div class="sidebar-toggle-all" id="sidebar-toggle-all">收拢目录</div>
  <ul class="sidebar-level">
    <li data-level="1"><a href="#标题1">标题1</a></li>
    <li data-level="2"><a href="#子标题">子标题</a></li>
    <li data-level="4" class="sidebar-h4"><a href="#四级标题">四级标题</a></li>
  </ul>
</div>
<div class="sidebar-trigger">展示目录</div>
```

侧边栏默认隐藏在屏幕左侧之外（`left: -500px`），桌面端鼠标悬停"展示目录"标签时滑入；v12.20 起移动端还支持点按"展示目录"开关侧边栏。`data-level` 属性是 v12.25 树形收拢/展开的基础。

**初学者注意：**
- `anchor_counts` 字典用来处理重复标题（如两个"总结" → "总结" 和 "总结-1"）。
- 侧边栏 0px/15px/30px/45px 缩进对应 h1/h2/h3/h4 的层次感；H4 目录项额外加 `.sidebar-h4` 类，字号 0.9em、颜色稍淡。
- 只扩展到 H4，不收 H5/H6，避免目录过度臃肿。

#### 4.5 注入 CSS（第 221~613、618~859、2044~2548 行）

CSS 分为「全局样式」与「组装时生成样式」两部分：

| CSS 块 | 行号 | 内容 |
|--------|------|------|
| `BASE_CSS` | 第 221~613 行 | 正文、标题、引用、表格、分割线等基础样式；含 v12.20 的 768px / 480px 手机端媒体查询、v12.21 放大镜光标与覆盖层、v12.22 主题按钮基础样式 |
| `[data-theme="light"]` 覆盖层 | 第 618~859 行 | v12.22 浅色主题：正文、标题、链接、表格、代码块、行内代码、侧边栏、附件卡片、分割线、引用块、完整性哈希区全部适配 |
| `syntax_highlighting_css` | 第 2044~2295 行 | Pygments 语法高亮颜色（VS Code Dark+ 风格），含 C / C++ / Python 语言专属 token 规则及对应的 VS Code Light+ 浅色版本 |
| `CODE_THEMES["dark"]` | 第 2297~2333 行 | 代码块专属样式 —— 暗色背景 + 等宽字体 |
| `LAYOUT_CSS` | 第 2335~2548 行 | 侧边栏（H4 弱化样式、目录树按钮/三角形）、主题照片、附件、公式、复制按钮、语言标签、移动端适配 |

通过 `hashlib.sha256()` 计算 CSS 内容的哈希值，用于 CSP `style-src-elem` 绑定（第 2550~2555 行）。

#### 4.6 注入 JavaScript（第 2558~3124 行）

JS 代码做了以下几件事：

| 功能 | 行号 | 说明 |
|------|------|------|
| **主题初始化** | 2559~2568 | 在主脚本最开头立即执行，读取 `localStorage` 中的主题并写入 `data-theme`，避免页面加载时深色→浅色闪烁（FOUC）；隐私模式下静默降级为深色 |
| **CSP 违规可视化** | 2570~2705 | 监听 `securitypolicyviolation` 事件，若检测到安全违规，在页面顶部弹出红色警告面板（含违规指令、被拦截 URI、时间等），信息通过 DOM API 构建（不使用 innerHTML） |
| **侧边栏交互** | 2707~2759 | 桌面端鼠标悬停"展示目录" → 侧边栏滑入／离开滑出；v12.20 起移动端点按"展示目录"也能开关 |
| **代码复制按钮** | 2761~2787 | 在每个 `<pre>` 右上角添加"Copy"按钮，点击复制代码文本，2 秒后恢复 |
| **代码语言标签** | 2788~2802 | 从 `<code>` 的 `class` 提取 `language-xxx`，在 `<pre>` 右上角显示语言标签 |
| **附件下载** | 2803~2809 | `click` 事件委托，调用 `unpackAndDownload()` |
| **图片放大镜** | 2811~2854 | v12.21 新增：非链接包裹的图片悬停显示放大镜光标，点击后全屏覆盖层显示大图；点击非图片区域或按 ESC 关闭，链接内的图片保持原跳转行为 |
| **主题切换按钮** | 2856~2874 | v12.22 新增：右上角 ☀️/🌙 按钮切换深/浅主题，并用 `localStorage` 记住选择 |
| **附件解压与下载** | 2877~3020 | 从隐藏 `<span>` 读取 base64 数据 → 分块解码 → `Uint8Array` 转换 → `DecompressionStream` 解压 → `Blob` → `URL.createObjectURL` → 触发下载，全程进度条 UI |
| **目录树收拢/展开** | 3023~3121 | v12.25 新增：独立脚本根据 `data-level` 建立父子关系，为有子项的节点插入 ▶/▼ 三角形，事件委托处理点击；顶部按钮一键收拢/展开全部分支，且保持子节点的独立状态 |

**初学者注意：**
- `addEventListener('DOMContentLoaded', ...)` 确保 HTML 加载完毕后才执行交互逻辑；主题初始化是个例外，它必须尽早执行。
- 进度条通过 `requestAnimationFrame` 和 `await Promise(r => setTimeout(r, 20))` 给浏览器喘息机会。
- 附件使用 **zlib 最高压缩等级（level=9）**，在 Python 侧先压缩，浏览器端用 `DecompressionStream('deflate')` 解压。
- 目录树脚本单独放在 `__tree_js` 字符串中，避免与外层 f-string 的大括号冲突；新增的内联脚本同样自动纳入 CSP 哈希计算。

#### 4.7 注入 CSP 安全策略（第 3126~3170 行）

内容安全策略是本工具的安全防线。策略内容：

```
default-src 'none';                 ← 默认不允许任何资源
script-src 'sha256-xxx' ...;        ← 只允许哈希匹配的内联脚本
style-src-elem 'sha256-yyy';        ← 只允许哈希匹配的内联样式
style-src-attr 'unsafe-inline';     ← 允许 style 属性
img-src data:;                       ← 只允许内嵌 base64 图片
media-src data:;                     ← 只允许内嵌 base64 媒体
font-src data:;                      ← 只允许内嵌 base64 字体
connect-src 'none';                  ← 禁止网络请求
frame-src 'none';                    ← 禁止 iframe
object-src 'none';                   ← 禁止插件
base-uri 'none';                     ← 禁止修改 base URL
form-action 'none';                  ← 禁止表单提交
require-trusted-types-for 'script';  ← 防范 DOM XSS
```

**初学者注意：**
- CSP 通过 `<meta http-equiv="Content-Security-Policy">` 设置。
- 每段内联脚本的 SHA256 哈希在生成时计算并写进策略，浏览器只执行哈希匹配的脚本，任何注入的脚本都会被阻止。
- 代码中有注释提醒：生产环境应通过 **HTTP 响应头** 设置 CSP（`<meta>` 方式不支持 `frame-ancestors` 等指令）。

---

### ⑤ `replace_with_base64()` — 离线嵌入核心

**文件位置：** 第 1158~1423 行

这是让 HTML **完全自包含、可离线使用** 的关键步骤。处理顺序：

#### 5.0 预处理（第 1159~1163 行）

1. `_unwrap_table_formatting()`（第 1014~1038 行）— 表格单元格中的 `*text*` 被 markdown 库误解析为 `<em>`，本函数将其还原为纯文本 `*text*`（保留原始标记）。
2. `_convert_raw_md_syntax()`（第 1040~1156 行）— HTML 块（如 `<div>` 内）中的 Markdown 语法不会被 markdown 库解析，本函数手动转换：标题、图片、链接、粗体、斜体、代码、删除线、空行。**祖先遍历**（第 1086~1093 行）确保代码块内不被误处理。

#### 5.1 视频标签处理（第 1165~1172 行）

直接处理 HTML 中的 `<video>` 和 `<source>` 标签，把 `src` 转为 base64。

#### 5.2 图片处理（第 1174~1207 行）

| 图片来源 | 处理方式 |
|---------|---------|
| **本地图片**（`./pic/xxx.png`） | 读取文件 → base64 → `data:image/png;base64,...` |
| **在线图片**（`https://...`） | 调用 `download_url_as_base64()` 下载 → base64 |
| **视频伪装成图片**（`img` 标签引用 `.mp4`） | 替换 `<img>` 为 `<video controls>` |
| **下载失败** | 保留原始 URL（至少在线能看） |

所有非 `data-inline` 的图片设置 `display: block; margin: 25px 0; border-radius: 6px;`。

#### 5.3 超链接处理（第 1209~1423 行）

对 `<a href="...">` 标签按类型分类处理：

**视频链接**（`.mp4` / `.mov` / `.webm` / `.ogg`）：
- 本地 → base64 嵌入
- 在线 → 下载后 base64 嵌入
- 包装成带标题的 `<div>` + `<video controls>`

**下载附件**（`.pdf` / `.zip` / `.docx` / `.xlsx` / `.sch` / `.approjx` 等，完整列表见第 213~218 行的 `DOWNLOADABLE_EXTENSIONS`）：
- 本地文件 → 用 zlib level 9 压缩 → base64 → 存到隐藏 `<span>` → 替换 `<a>` 为精美卡片（带图标、文件名、大小、类型）
- 在线文件 → 下载 → 同样压缩嵌入
- 卡片样式：渐变背景、圆角、悬停发光效果

在 `process_file()` 的最后（第 3166~3167 行，即嵌入处理之前）还会调用 `_unescape_code_inline()`（第 1424~1460 行，v12.19）处理行内代码中的反斜杠转义；代码块内的反斜杠始终保持不变。

---

### ⑥ `wrap_tables()` — 表格美化

**文件位置：** 第 1462~1473 行

每个 `<table>` 外层包一个 `<div class="table-wrapper">`，实现：
- 水平滚动支持（表格太宽时不会撑破页面）
- 科技感渐变背景 + 蓝色表头 + 隔行变色 + 悬停高亮

---

### ⑦ 写入与完整性校验

**文件位置：** 第 3193~3274 行（位于 `main()` 内）

1. **写文件**（第 3248~3251 行）：最终的 HTML 通过 `soup.encode(formatter='html5')` 序列化后写入 `.release.html`。

2. **追加完整性校验 JS**（第 3194~3231 行）：一个纯 JavaScript 实现的 SHA-256 算法，在浏览器端计算 `document.body.outerHTML` 的哈希值，显示在页面底部：
   ```
   File Integrity SHA-256: abcdef1234567890...
   ```

3. **更新 CSP**（第 3236~3246 行）：将完整性 JS 的哈希追加到 `script-src` 中，否则它自己会被 CSP 阻止。

4. **Playwright 无头浏览器验证**（第 3255~3270 行）：自动启动 Chromium 加载生成的 HTML，等待 `#__integrity-hash` 元素出现，输出浏览器端计算的哈希值（标记为 `[BROWSER]`）。开发者可以将这个哈希告知客户，客户打开文件对照验证即可判断文件是否被篡改。

---

## ✨ 阅读体验与交互增强（v12.19 ~ v12.25）

> 从 v12.19 起，转换主流程（Markdown 解析 → DOM 处理 → 离线嵌入）保持稳定，新功能集中在"读起来更舒服、看起来更专业"。所有新增 CSS / JS 都内联在生成的单个 HTML 中，不引入任何在线资源；CSP 哈希随内容自动重算，安全模型不变。

### v12.19 — 行内代码转义修复 + 删除线

**做什么：**

| 改动 | 具体行为 |
|------|---------|
| **行内代码转义** | `\_`、`\*` 等转义序列在行内 `<code>` 中会正确还原为字面字符 `_`、`*`；代码块（`<pre><code>`）中的反斜杠始终原样保留 |
| **仅处理可转义字符** | 只有反斜杠后跟 Markdown 可转义字符（`\ ` `` ` `` `* _ { } [ ] ( ) # + - . !`）时才去掉反斜杠；`\root\path\main\` 这类路径不受影响 |
| **删除线** | `~~文字~~` 渲染为 `<del>`，灰色文字 + 删除线样式，适配深色主题 |
| **排版微调** | 代码块行高由 1.0 提到 1.5（v12.25 当前默认值已调整为 1，可用 `CODE_BLOCK_LINE_HEIGHT` 调节），行内代码 16px → 17.5px 并加边框与字重，`<pre>` 增加上下外边距 |

**初学者注意：** 转义处理用逐字符迭代而非正则替换，避开 Python `re` 对反斜杠的 bad escape 陷阱；`_unescape_code_inline()` 位于 `process_file()` 末尾，在 base64 嵌入之前完成。

### v12.20 — 手机端阅读优化

**做什么：** 全部由 CSS 媒体查询 + 少量 JS 完成，不改动转换、嵌入和安全逻辑。

| 优化项 | 实现 | 效果 |
|--------|------|------|
| **流体字号** | `clamp()` 15px → 22px | 小屏到宽屏平滑过渡，标题按 `em` 等比缩放 |
| **响应式断点** | 768px / 480px | 正文 padding、max-width 全宽适配 |
| **侧边栏自适应** | `vw` + `max-width` 上限 | 500px 固定宽度不再溢出小屏；新增点按开关，保留桌面端 hover |
| **代码与表格** | 缩小 padding / 字号 | 横屏不溢出、纵屏可读 |
| **图片视频** | `max-width: 100%` | 最大化利用窄屏宽度 |
| **附件卡片** | `max-width: 100%` | 不再被 600px 上限截断 |
| **主题图** | 移动端高度 200px | 节省首屏空间 |
| **viewport** | `viewport-fit=cover` | 适配刘海屏，同时保留用户缩放能力 |

### v12.21 — 图片放大镜 + 语言专属代码高亮

**做什么：**
- **图片放大镜** —— 非链接包裹的 `<img>` 悬停时显示 `zoom-in` 光标，点击后以全屏覆盖层展示原图；点击覆盖层任意位置或按 ESC 关闭，关闭时移除 `src` 释放 base64 引用。链接内的图片（`<a><img></a>`）保持原跳转行为，不被拦截。
- **正文图片显示尺寸** —— 默认 `IMAGE_SCALE_PERCENT = 50`，细节点击放大查看即可；该值可自行调节，不影响放大后的尺寸。
- **C / C++ / Python 高亮增强** —— 在通用 Pygments 配色（VS Code Dark+ 风格）之上，通过 `.language-c` / `.language-cpp` / `.language-python` 作用域微调高频 token：C 的预处理指令紫粉加粗、函数名浅黄、类型青绿；C++ 的类名/命名空间青绿、函数名浅黄；Python 的 `import/def/class` 紫粉、装饰器浅黄、`self/cls` 蓝色斜体、文档字符串绿色斜体、`True/False/None` 蓝色加粗。

### v12.22 — 深色/浅色主题切换

**做什么：**
- 页面右上角固定 ☀️/🌙 按钮，点击在深色（默认）与浅色之间切换；深色模式完全保留原有 GitHub Dark 配色。
- 浅色模式采用 GitHub Light 风格，通过 `[data-theme="light"]` 作用域覆盖正文、标题、链接、表格、代码块、行内代码、侧边栏、附件卡片、引用块、完整性哈希区等；代码高亮使用 VS Code Light+ 配色，C/C++/Python 专属规则同步提供浅色版。
- 选择通过 `localStorage`（键 `md-html-theme`）持久化，刷新页面后保持；隐私模式等不可用场景下优雅降级为仅当前会话有效。
- 主题初始化脚本放在主脚本最开头、**在 `DOMContentLoaded` 之前**立即执行，最大程度避免加载时的深色→浅色闪烁（FOUC）。

### v12.23 — 代码块语言自动检测

**做什么：** 详见前文的 `①′ auto_detect_code_languages()`。新增开关 `AUTO_DETECT_CODE_LANG`（默认 `True`），仅对无语言标签的代码块生效，已有标签的代码块完全不受影响；支持 C、C++、Python、JavaScript、Java、Bash/Shell、SQL、JSON、HTML、XML 共 10 种语言，纯 Python 正则，不依赖在线 API。

### v12.24 — 目录支持 H4 级标题

**做什么：** 侧边栏收集范围从 `['h1', 'h2', 'h3']` 扩展为 `['h1', 'h2', 'h3', 'h4']`，可收录类似 `#### 10.6.8.1.` 的四级编号目录；H4 自动继承 id 生成、锚点跳转与 45px 缩进逻辑，并加 `.sidebar-h4` 类做字号 0.9em / 颜色稍淡的层级区分。有意不扩展到 H5/H6，避免目录过度臃肿。

### v12.25 — 侧边栏目录树形收拢/展开

**做什么：**

| 交互 | 行为 |
|------|------|
| **一键收拢/展开** | 侧边栏顶部新增「收拢目录」按钮，点击后收拢所有 H1 以下的目录项；再点变为「展开目录」，全部恢复 |
| **单分支控制** | 有子项的节点前显示 ▶（收拢）/ ▼（展开）三角形，点击可独立控制该分支 |
| **状态保持** | 展开父节点时，子节点保留自己之前的收拢/展开状态，符合标准树形控件行为 |

**初学者注意：** Python 侧给每个 `<li>` 加 `data-level` 属性并在侧边栏顶部插入按钮；JS 侧按层级维护一个祖先栈来判断节点是否可见，用事件委托处理三角形点击，全程无 inline onclick，符合 CSP 要求。默认全展开，侧边栏原有的 hover/click 开关与 H1~H4 的 id、缩进、样式均未改变。

---

## ⚙️ 用户可调节参数

文件顶部（第 161~209 行）有丰富的定制参数，修改后运行即可生效：

```python
BODY_FONT_SIZE       = "22px"     # 正文字体大小
BODY_LINE_HEIGHT     = "1.6"      # 行间距
MATH_COLOR           = "#58a6ff"  # 公式颜色

H1_MARGIN_TOP        = "30px"     # H1 上边距（H1~H6 的上下边距均可独立控制）
H2_MARGIN_TOP        = "20px"     # H2 上边距
H3_MARGIN_TOP        = "60px"     # H3 上边距（特意设置更大，用于章节分隔）
HEADING_LINE_HEIGHT  = "2.4"      # 标题行高
HR_HEIGHT            = "2px"      # 分割线粗细

IMAGE_SCALE_PERCENT  = 50         # 图片最大宽度 (%)，点击放大镜后不受此限制
VIDEO_SCALE_PERCENT  = 85         # 视频最大宽度 (%)
SIDEBAR_WIDTH        = 500        # 侧边栏宽度（移动端自动用 vw + 上限）
THEME_PHOTO_MAX_HEIGHT_PX   = 300    # 封面图高度（移动端降至 200px）
THEME_PHOTO_OBJECT_POSITION = "center"

CODE_BLOCK_THEME       = "dark"   # 代码块主题
CODE_BLOCK_FONT_SIZE   = "16px"   # 代码字体大小
INLINE_CODE_FONT_SIZE  = "17.5px" # 行内代码字体大小（v12.19 调大）
CODE_BLOCK_LINE_HEIGHT = "1"      # 代码块行高
AUTO_DETECT_CODE_LANG  = True     # [v12.23] 自动为无标签代码块补全语言

SIDEBAR_TRIGGER_TEXT   = "展示目录"  # 侧边栏触发按钮文字

SSL_VERIFY_CERT      = True       # 是否验证 HTTPS 证书
TRUSTED_RESOURCE_HASHES = {}      # 资源 SHA256 白名单
OFFLINE_MODE         = False      # True=跳过在线资源下载
```

---

## 🛡️ 安全机制详解

本工具有多层安全防护：

| 层级 | 技术 | 作用 |
|------|------|------|
| **CSP** | Content-Security-Policy | 阻止 XSS、数据外泄、iframe 嵌入 |
| **哈希绑定** | `'sha256-xxx'` | 只执行生成时计算好的脚本/样式 |
| **Trusted Types** | `require-trusted-types-for 'script'` | 防止 DOM XSS（如 innerHTML 注入） |
| **SSL 验证** | `ssl.CERT_REQUIRED` | 防止中间人攻击（可关闭） |
| **资源完整性** | SHA256 白名单验证 | 在线资源下载后校验哈希 |
| **文件完整性** | 浏览器端 outerHTML SHA256 | 打开网页即可肉眼验证文件是否被篡改 |
| **无 innerHTML** | DOM API 构建 UI | CSP 违规面板完全用 createElement / appendChild |

---

## 📂 文件结构

```
markdown_to_html/
├── markdown_to_html_v12.25.py   ← 主程序（本文主角）
├── markdown_to_html_v12.19.py   ← 上一版（转义修复 + 删除线）
├── markdown_to_html_v12.18.py   ← 旧版本（浏览器端完整性校验）
├── markdown_to_html_v12.17.py   ← 旧版本
├── markdown_to_html_v12.16.py   ← 更早版本
├── requirements_v12.18.txt      ← 依赖清单（v12.25 无新增依赖）
├── build_bat_user_manual.md     ← 示例输入（markdown 源文件）
├── build_bat_user_manual.jpg    ← 示例封面图
├── pic2/                        ← 示例图片/视频目录
├── files/                       ← 示例附件目录
├── env.bat                      ← 环境配置脚本
└── output.log                   ← 运行日志
```

运行后生成 `*.release.html`（如 `build_bat_user_manual.release.html`）。

---

## 🔍 常见问题（FAQ）

### Q：生成的 HTML 没有网络也能用吗？
**是的。** 所有本地和在线资源（图片、视频、附件）都会被下载并转为 base64 嵌入 HTML，唯一的限制是：**在线资源下载失败时会保留原始 URL**，这时需要网络。

### Q：公式显示为红色代码怎么办？
安装 `ziamath` 库：`pip install ziamath`。如果安装后仍显示红色，可能是公式语法不兼容。

### Q：如何跳过在线资源下载？
设置 `OFFLINE_MODE = True`（第 209 行），所有 http/https 资源都会被跳过，转换速度更快。

### Q：切换的主题会保留吗？
会。选择通过 `localStorage` 的 `md-html-theme` 键保存，刷新或下次打开同一浏览器仍保持；隐私模式下只能当前会话有效。想恢复默认深色，切换到深色即可。

### Q：为什么有的图片不能点击放大？
链接内的图片（`<a><img></a>`）优先保持链接跳转行为，不会被放大镜拦截；其余正文图片均可点击放大，按 ESC 或点击图片外区域关闭。

### Q：目录里的 ▶/▼ 是什么意思？
v12.25 的树形目录开关：▶ 表示分支已收拢，▼ 表示已展开。顶部「收拢目录 / 展开目录」按钮可一次性控制全部分支。

### Q：代码没有语言标签、不高亮怎么办？
确认 `AUTO_DETECT_CODE_LANG = True`（第 199 行）。脚本会对无标签代码块自动识别 C/C++/Python/JS/Java/Bash/SQL/JSON/HTML/XML；识别失败时保留原样，也可以手动给围栏加上语言，如 ` ```c `。

### Q：CSP 弹出了红色警告面板？
这表示有未授权的脚本或资源被浏览器成功拦截。如果你的文件没有被篡改，忽略即可。如果频繁出现，检查是否有外部资源没有转为 base64。

### Q：我改了什么让程序出错了？
大多数错误来自：1) 缩进错误（Python 对缩进敏感）；2) 字符串引号不匹配；3) `BASE_CSS` 中 CSS 语法错误。检查控制台输出的 `[ERROR]` 信息。

---

## 🧪 测试与验证

```bash
# 查看运行日志
cat output.log

# 浏览器端完整性校验
# 打开 .release.html，滚动到底部，看到：
# File Integrity SHA-256: xxxxx...
# 与控制台输出的 [BROWSER] xxxxx... 一致则文件完整
```

---

## 📝 版本历史摘要

| 版本 | 新增功能 |
|------|---------|
| v12.4 | 表格间距智能修复 |
| v12.5 | LaTeX 公式转换 |
| v12.7 | 附件卡片美化 + 下载进度条 |
| v12.12 | 在线资源离线嵌入（图片/视频/附件自动下载为 base64） |
| v12.13 | 修复代码块内 Markdown 语法被误转换 |
| v12.15 | CSP 安全防护 + inline onclick 迁移到 addEventListener |
| v12.17 | SSL 验证加固 + SHA256 完整性校验 + Trusted Types |
| v12.18 | 浏览器端完整性校验（Playwright 无头浏览器） |
| v12.19 | 行内代码反斜杠转义修复 + `~~删除线~~` 支持 + 代码排版微调 |
| v12.20 | 手机端阅读优化（`clamp()` 流体字号、媒体查询、侧边栏触控、刘海屏适配） |
| v12.21 | 图片全屏放大镜 + C/C++/Python 代码高亮增强 |
| v12.22 | 深色/浅色主题切换（GitHub Light / VS Code Light+，`localStorage` 记忆） |
| v12.23 | 代码块语言自动检测（10 种语言，`AUTO_DETECT_CODE_LANG` 开关） |
| v12.24 | 侧边栏目录支持 H4 级标题 |
| v12.25 | 侧边栏目录树形收拢/展开（一键按钮 + 单分支三角形） |

---

## 📖 给初学者的学习建议

1. **先跑起来，再读代码。** 找一个 `.md` 文件运行程序，看看生成的 HTML 长什么样，再回头对照源码。
2. **从 `main()` 开始读。** 第 3171 行 `main()` 是入口，它调用 `process_file()` → `replace_with_base64()` → `wrap_tables()`，再追加完整性校验并调用 Playwright，按这个主线追踪。
3. **善用 print 调试。** 在关键位置加 `print()` 输出变量值，理解数据如何流动。
4. **不要怕改坏。** 有 Git 版本控制，改坏了就 `git checkout -- README.md` 恢复。大胆尝试修改 CSS 颜色、字体大小。
5. **理解"分层"思想。** 这个程序分三层：Markdown 原文层 → BeautifulSoup DOM 层 → 最终 HTML 字符串层。每一层做不同的事情。
6. **关注安全。** 这个项目展示了真实世界中的安全实践（CSP、Trusted Types、完整性校验），虽然初学者可能觉得复杂，但这是专业软件的标配。
