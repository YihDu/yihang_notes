# 世界模型的概念

## 起点：World Models

- Ha & Schmidhuber (2018), *World Models*
- 提出 world model 的概念。
- 用生成的环境代替实际环境，让 agent 在「梦境中」学习、在脑内模拟未来，从而避免与真实环境交互的各种问题。

$$
\text{World Model} = \text{VAE} + \text{MDN-RNN}
$$

以及 $Controller$。

![[Basic-1.png]]

## VAE：压缩得到现在的世界状态

$$
z_t = E(x_t)
$$

- 从像素到 latent；后续变为预测 latent，学到 **什么信息是世界状态的重要组成部分**。
- 这一思想一直延续。

> Note
> - 这里的 input 是环境连续产生的 observation。
> - 一个 $t$ 对应一个画面。

## MDN-RNN：预测未来

Mixture Density Network–RNN

$$
p(z_{t+1} \mid z_t, a_t)
$$

- 输出概率分布。

## Controller：决定行动

$$
a_t = \pi(z_t)
$$

- Linear layer。
- 一个小型 policy network。

## Work in *Dream*

```
z_t → MDN-RNN → imagined z_{t+1} → imagined reward → update controller
```

- 实现了在 latent 空间模拟。

## 从 *World Models* 到后续发展

这篇 paper 给出了 world model 的基本范式：

```text
observation → representation → dynamics → decision
```

- **Representation**：如何把高维 observation 压缩为适合预测的 state / latent？
- **Dynamics**：如何在 latent space 中建模未来，以及其中的不确定性？
- **Decision**：如何利用模型进行 planning 或 policy learning，而不只是在真实环境中试错？

后续 world model 的工作大多都在强化这三部分，或让它们变成 end-to-end 的联合学习。

> 核心转变：不直接从 observation 到 action；先学习一个可预测、可想象的世界，再在其中学习决策。


