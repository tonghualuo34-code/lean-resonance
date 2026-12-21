# 从一致有界原理到共鸣现象

若一列连续线性算子的范数无界，能否找到**同一个输入**，使它在这列算子下的像也无界？[Lean 证明](Resonance.lean)给出了肯定答案。这是学习如何在 Mathlib 中使用一致有界原理（Banach–Steinhaus 定理）的例子。

## 从课本到 Lean

设 $E$ 是实 Banach 空间，$F$ 是实赋范空间。对每个自然数 $n$，$T_n$ 都是从 $E$ 到 $F$ 的连续线性映射。在 Lean 中，这列算子的类型写作 `ℕ → E →L[ℝ] F`。

| 数学意思 | Lean 表述 |
| --- | --- |
| 给定任意实数上界，总有一个算子的范数超过它 | `∀ M : ℝ, ∃ n, M < ‖T n‖` |
| 可以先固定一个向量，再对每个上界找到相应的算子 | `∃ x : E, ∀ M : ℝ, ∃ n, M < ‖T n x‖` |

第一行比较的是**算子范数**。第二行比较的是**向量的范数**。结论允许指标 $n$ 随上界变化，但向量 $x$ 必须始终相同。

## 证明

1. 用 `by_contra!` 否定结论。此时假设 `pointwise` 表示每个向量都有自己的上界，对所有指标成立。
2. 对这个假设应用 Mathlib 的 [banach_steinhaus](https://github.com/leanprover-community/mathlib4/blob/v4.34.1/Mathlib/Analysis/Normed/Operator/BanachSteinhaus.lean)。定义域的完备性在这里用到。得到统一常数 `bound`，并且对每个指标都有 `‖T n‖ ≤ bound`。
3. 把 `bound` 代入题设，得到某个指标满足 `bound < ‖T n‖`。这与上一步对同一指标给出的不等式矛盾。

## 运行

安装 Lean 工具链管理器 elan 后，在仓库根目录运行：

```sh
lake exe cache get
lake build
```

工具链由 `lean-toolchain` 指定为 Lean 4.34.1，依赖版本记录在 `lake-manifest.json` 中。在安装 Lean 4 扩展的 VS Code 中打开本目录，将光标放在每一步证明后，可查看假设和待证目标。

## 选题与证明思路

这个选题来自我学习实变函数时对共鸣定理的一个疑问：如果一列算子的范数无界，为什么能找到**同一个向量**，使它在这些算子下的像也无界？

关键在于“同一个”。假设找不到这样的向量，那么对每个固定的向量，都能找到一个上界。这个上界可以随向量变化。此时，Mathlib 中的一致有界原理（`banach_steinhaus`）给出所有算子范数的统一上界，与题设矛盾。
