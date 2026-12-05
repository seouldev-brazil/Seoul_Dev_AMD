# Contributing / Como contribuir

Obrigado por contribuir com o **Seoul Dev AMD**!

## Antes de abrir um Pull Request

- Abra uma Issue descrevendo o defeito ou a melhoria proposta.
- Faça alterações pequenas e revisáveis; evite misturar correções de shader, memória e ferramentas no mesmo PR.
- Inclua documentação de teste reproduzível: modelo da GPU, VRAM, driver, Windows, Shader Model reportado, passos, resultado esperado e resultado observado.
- Separe claramente **testes sintéticos** de desempenho ou compatibilidade com aplicações reais.
- Não informe FPS estimado como resultado medido; forneça logs medidos e condições de execução.
- Preserve direitos autorais e licenças de qualquer código derivado. Consulte `docs/PROVENANCE.md`.
- Nunca envie arquivos proprietários de jogos, builds vazadas, chaves, executáveis, dumps de memória ou dados pessoais.

## Areas of interest

- HLSL / DXC compilation, validation and shader translation
- D3D12 buffer creation, barriers, descriptor heaps, PSO compatibility
- GPU memory budgets, texture residency, upload scheduling
- AMD Polaris hardware validation and regression testing
- Benchmark methodology, correctness checks, and documentation

## Proposed PR description

**Purpose:** What problem does this address?

**Provenance/license:** Original code or upstream URL, commit, license?

**Reproduction:** Minimal scene, commands, and relevant logs.

**Validation:** GPU/driver/OS, pass/fail, image/readback comparisons, memory measurements.

**Known limitations:** What is not implemented or tested?

## Português
Contribuições são bem-vindas em português ou inglês. Não é necessário apresentar uma solução pronta: relatórios técnicos verificáveis também ajudam muito.
