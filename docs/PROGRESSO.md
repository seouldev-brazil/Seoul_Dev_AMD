# Progresso técnico — Seoul Dev AMD

Atualização: 05/12/2026.

Este histórico resume resultados do laboratório privado Polaris, em AMD Radeon RX 550 4 GB. Não significa que todos os componentes já estejam disponíveis neste repositório público. Os resultados são registros internos de testes, ainda sem reprodução independente pela comunidade.

| Área | Avanço registrado |
|---|---|
| Geometria D3D12 | Caminhos experimentais Compute + Vertex/Pixel e Direct VS de referência. |
| Galeria texturizada | 96 comparações em duas câmeras, zero divergências de pixels no teste registrado em 03/12. |
| FSR 1.0 | Composição e controles de resolução/nitidez testados em laboratório. |
| Memória de shaders | Compartilhamento de containers imutáveis entre variantes, mantendo traduções independentes. |
| Filas de PSO | Limitação de trabalho especulativo sob pressão de memória, preservando pedidos efetivos. |
| Criação de PSOs | Casos sintéticos de incompatibilidade de blend e assinatura de recursos identificados e corrigidos. |
| Readback de geometria | 18.432 vértices por câmera, duas câmeras, UVs exatas, normais dentro da tolerância; teste aprovado em 05/12. |

## Checkpoints locais adicionais

Resultados relatados na sessão de desenvolvimento de 05/12, ainda não reproduzidos neste repositório público:

- `d4da898`: rasterização de galeria na RX 550, 20/20 repetições aprovadas, zero bytes divergentes entre os caminhos comparados.
- `60c054e`: controle adaptativo de prefetch sob pressão de memória; seis testes de residência aprovados e compilação release concluída.
- Estes identificadores pertencem à árvore de trabalho local, não ao histórico público atual.

## Observações de execução experimental — 04/12/2026

Relato do mantenedor em AMD RX 550 4 GB, Intel Core i5-8500 e 16 GB RAM, com runtime experimental local (checkpoint f056e27). Leituras instantâneas do contador na tela, não médias de benchmark:

| Etapa | Resultado observado |
|---|---|
| Carregamento e ilustração colorida | Aproximadamente 30 FPS |
| Créditos e imagens coloridas da introdução | Aproximadamente 4–8 FPS |
| Trechos com tela preta | Aproximadamente 3–9 FPS |
| Legendas | Visíveis |
| Áudio | Reproduzido em alguns trechos, com interrupções |

Houve apresentação de imagens coloridas, créditos e legendas, além de áudio intermitente. A conclusão da introdução e a entrada em gameplay 3D não foram confirmadas. Os valores são observações locais, não resultados reproduzidos pelo projeto público nem garantia de compatibilidade. Nenhum arquivo proprietário é disponibilizado.

## Limitações

Não há comprovação de fallback genérico para Mesh Shaders, gameplay, compatibilidade com jogos comerciais ou ganho de FPS em jogos. Não são distribuídos arquivos proprietários, executáveis de jogos ou dumps. Os resultados sintéticos não devem ser interpretados como benchmarks de gameplay.

## Próximos passos

1. Disponibilizar fontes e testes independentes reproduzíveis, após revisão de procedência e licença.
2. Implementar e validar um host D3D12 público para os exemplos HLSL.
3. Medir memória, filas, tempos de GPU e equivalência de imagens em cargas independentes.
4. Investigar tradução de semânticas de Mesh Shaders para hardware sem suporte nativo, explicitando casos não suportados.
5. Solicitar reprodução comunitária em RX 550, RX 560, RX 570, RX 580 e RDNA.

Contribuições: consulte [CONTRIBUTING.md](../CONTRIBUTING.md) e [ROADMAP.md](ROADMAP.md).
