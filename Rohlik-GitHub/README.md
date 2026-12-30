# Rohlik 电商销量预测与仓库经营分析

基于 [Rohlik Kaggle 竞赛](https://www.kaggle.com/competitions/rohlik-sales-forecasting-challenge-v2) 数据的个人复现项目。目标是预测商品未来 14 天销量，并分析仓库预测误差。

## 工作流程

Python 清洗与特征工程 → XGBoost 加权训练 → SQLite / SQL 汇总 → Power BI 看板 → AI 辅助经营摘要与人工核对。

## 文件

- `notebooks/forecasting.ipynb`：根据复现过程整理的验证实验，按聊天记录重新整理的实验流程。
- `sql/analysis.sql`：基于 `validation_results` 表的汇总查询。
- `reports/项目报告.md`：项目背景、结果和局限。
- `powerbi/`、`images/`：用于放置经确认的看板和截图。

## 运行

从竞赛 Data 页面按平台要求下载数据。将 `sales_train.csv`、`inventory.csv`、`calendar.csv`、`test_weights.csv` 放入本地 `data/`，测试预测还需要 `sales_test.csv` 和 `solution.csv`。在项目根目录运行 `pip install -r requirements.txt`，启动 JupyterLab，打开 Notebook 并将 `DATA_DIR` 改为数据目录。Notebook 使用约 400 万行数据，训练需要较多内存和时间。

## 结果与口径

个人实验曾在 2024-05-20 至 2024-06-02 验证期得到普通 XGBoost WMAE 29.43、加权训练 29.24。此处 WMAE 按样本权重总和归一化。验证窗口参与模型选择，成绩不能直接与竞赛私榜比较。重新运行的结果以实际输出为准。

当前目录包含 powerbi/powerbi1.pbix 看板副本。发布前检查其内嵌数据授权及路径。原始数据和预测明细不随仓库发布。请遵守竞赛数据使用条款。

## 文件来源说明
Notebook 根据对话重建，包含数据检查、特征、模型对比、回测和预测。已检查代码语法，尚未运行全量训练。Power BI 文件来自 D:/powerbi/powerbi1.pbix，原文件保持不变。
