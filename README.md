# Seoul Dev AMD

**Experimental graphics compatibility research for AMD GPUs — community collaboration.**

> **Status: early research.** This is **not** a game launcher, game port, or proof of compatibility with any commercial game. No game files, proprietary shaders, executables, encryption keys, or game assets are distributed here.

[Português](#português) · [English](#english)

## Português

O **Seoul Dev AMD** é um espaço comunitário para pesquisar compatibilidade gráfica em GPUs AMD, especialmente placas antigas da família **Polaris** (RX 550, RX 560, RX 570, RX 580).

### Objetivos
- Investigar alternativas **Compute Shader → buffers de geometria → Vertex/Pixel Shader** quando Mesh Shaders nativos não estão disponíveis.
- Medir corretamente consumo de RAM/VRAM, criação de PSOs e gargalos de streaming.
- Desenvolver testes **independentes e reproduzíveis** em HLSL / DirectX 12.
- Experimentar técnicas de upscaling e otimização, com licenças verificadas.
- Aceitar contribuições da comunidade por meio de Issues e Pull Requests.

### O que existe neste repositório
- `shaders/PolarisGeometry.hlsl`: exemplo independente de triângulo gerado por Compute Shader e renderizado via Vertex/Pixel Shader, com caminho VS direto de referência.
- `scripts/compile-shaders.ps1`: compilação local dos entry points usando o DXC instalado no Windows.
- `tools/GpuSnapshot.ps1`: informações básicas de GPU e memória sem coleta automática ou upload.
- `docs/ROADMAP.md`: etapas planejadas e critérios de validação.

**Importante:** esses shaders são apenas componentes de estudo; é necessário um aplicativo host D3D12 para criar buffers, estados de recurso, PSOs e realizar a rasterização. O exemplo não é um fallback genérico de Mesh Shaders e não foi apresentado como tal.

### Participação
Leia [CONTRIBUTING.md](CONTRIBUTING.md), abra uma Issue com GPU, driver, versão do Windows, código mínimo reproduzível e resultados observados. Não publique arquivos de jogos nem dados sensíveis.

### Procedência e licença
Código disponibilizado neste repositório deve ter procedência e licença verificáveis. Veja [docs/PROVENANCE.md](docs/PROVENANCE.md). O material **independente desenvolvido para este repositório** está sob **GPL-3.0-or-later**; veja [LICENSE](LICENSE). Não há código-fonte de MiniVI/VIctory importado neste primeiro checkpoint.

## English

**Seoul Dev AMD** is a community research repository for graphics compatibility on AMD GPUs, with an initial focus on legacy Polaris devices.

The initial release contains independent HLSL geometry experiments, a local DXC build helper, basic GPU diagnostics, and contribution guidelines. It does **not** establish game compatibility, provide a working mesh-shader translator, or include proprietary assets.

Contributors are welcome to open reproducible issues and submit narrowly scoped pull requests. Please respect license provenance and never submit copyrighted game binaries/assets or private data.

## Current validation status
- **Independent example shaders:** source published; community compilation/testing pending.
- **Generic Mesh Shader fallback:** not implemented here.
- **Benchmarks/FPS improvements:** not established for this public repository.
- **Commercial game support:** not claimed.

Maintained as a separate public community project. Internal/private development remains separate.
