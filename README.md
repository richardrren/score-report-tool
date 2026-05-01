# 小题分模板与个人分析报告生成工具

这是一个 Windows 桌面程序，不使用网页形式。它可以读取试卷细目表，生成小题分填写模板，再根据已填写模板批量生成学生 PDF 个人分析报告。

## 安装与运行

### Windows

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
python main.py
```

### Linux / 统信UOS

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python main.py
```

## 打包 exe

### Windows

优先使用目录版打包，依赖和字体资源更稳定：

```powershell
.\scripts\build_exe.ps1
```

生成结果在 `dist/ScoreReportTool/`。

如果确实需要单文件 exe：

```powershell
.\scripts\build_exe.ps1 -OneFile
```

### Linux / 统信UOS

```bash
chmod +x scripts/build_app.sh
./scripts/build_app.sh
```

生成结果在 `dist/ScoreReportTool_linux/`。

## 使用流程

1. 在"细目表与模板"中选择细目表，程序会校验 `题号`、`题型`、`核心考点`、`分值`、`难度等级`、`易错点` 六列。
2. 点击"生成并保存小题分模板"，发给用户填写。
3. 用户填写后，在"成绩上传与校验"中选择成绩表并点击"读取并分析"。
4. 在"报告生成"中选择输出文件夹，点击"批量生成个人 PDF"。
5. 如需 AI 建议，在"OpenAI配置"中填写 API Key、Base URL、模型名。模型名为自由输入，不提供下拉选项。

AI 调用失败不会中断报告生成，程序会自动使用本地规则建议。
