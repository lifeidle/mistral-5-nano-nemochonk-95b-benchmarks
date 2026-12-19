# 交接 · Mistral 5 Nano Benchmarks

## 仓定位
Mistral 5 Nano (NemoChonk-Nano-95B-A7B) 的引擎 x 量化 x 硬件实测仓，结构与 `qwen4-35b-a3b-benchmarks` 一致。

## 数据流
`assets/matrix3d/data.json`（单一数据源） → gen_matrix3d_overview / html / hardware_map / hardware_guide_html / speed_chart → PNG（svg_to_png）。
`assets/decision/data.json` → gen_decision_html / gen_panorama_svg。

## 红线
- 绝不运行 gen_matrix3d.py（会覆盖手工修正的 data.json）
- 聚合吞吐与单流永不混排
- 衍生权重标 ⚠，不进原版区间统计
- 中英同步、图表明暗双版本 + 仓库地址水印

## 推送
`python .workbuddy/tools/push_repo.py --apply --msg "..."` → `verify_by_tree.py`（期望 ALL MATCH）
