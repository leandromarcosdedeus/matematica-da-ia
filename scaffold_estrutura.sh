#!/usr/bin/env bash
# Cria a estrutura de pastas e arquivos-base do projeto matematica-da-ia,
# conforme a seção 4.1 da trilha.
#
# Rodar de dentro da pasta do repositório clonado:
#   cd ~/Documents/matematica-da-ia
#   bash scaffold_estrutura.sh
#
# Depois, revisar os arquivos gerados, preencher o que falta, e:
#   git add .
#   git commit -m "Cria estrutura inicial de pastas"
#   git push

set -e

echo "==> Criando pastas de módulos..."
mkdir -p modulo-1-vetores
mkdir -p modulo-2-matrizes
mkdir -p modulo-3-autovalores
mkdir -p modulo-4-atencao
touch modulo-1-vetores/.gitkeep
touch modulo-2-matrizes/.gitkeep
touch modulo-3-autovalores/.gitkeep
touch modulo-4-atencao/.gitkeep

echo "==> Criando utils/ com graficos.py..."
mkdir -p utils
cat > utils/graficos.py << 'EOF'
"""
Funções de desenho reutilizadas entre os notebooks da trilha.

Cada função de visualização usada em mais de um notebook deve viver aqui,
em vez de ser duplicada célula a célula (seção 5, "Regras de escrita" da trilha).
"""

# Exemplo de assinatura a implementar no Módulo 2:
# def desenha_transformacao(A):
#     """Mostra a grade do plano antes e depois de aplicar a matriz A."""
#     raise NotImplementedError
EOF

echo "==> Criando dados/, animacoes/, rascunhos/..."
mkdir -p dados
mkdir -p animacoes
mkdir -p rascunhos
touch dados/.gitkeep
touch animacoes/.gitkeep
touch rascunhos/.gitkeep

echo "==> Criando referencias/ com referencias.bib vazio..."
mkdir -p referencias
touch referencias/referencias.bib

echo "==> Criando gestao/ com fichamentos/ e seminarios/..."
mkdir -p gestao/fichamentos
mkdir -p gestao/seminarios
touch gestao/fichamentos/.gitkeep
touch gestao/seminarios/.gitkeep
# Não mexe em gestao/diario.md se já existir (você já deve ter colocado o seu)
if [ ! -f gestao/diario.md ]; then
  echo "AVISO: gestao/diario.md não encontrado. Lembre de adicionar o arquivo que já foi gerado antes."
fi

echo "==> Criando USO_DE_IA.md (texto da seção 12.4 da trilha)..."
cat > USO_DE_IA.md << 'EOF'
# Política de uso de IA generativa

- **Permitido:** depurar código; prototipar visualizações (reescrevendo e
  entendendo o código antes de usar); sugerir analogias; revisar gramática e
  clareza.
- **Não permitido:** usar a IA como fonte de conteúdo teórico ou citá-la como
  referência; gerar notebooks inteiros; inventar referências.
- **Obrigatório:** declarar, na última célula de cada notebook, como a IA foi
  usada; conferir toda sugestão na literatura.

## Registro de erros

Quando uma IA der explicação errada ou imprecisa sobre um conceito do
projeto, anotar em `gestao/erros-de-ia.md` (pergunta, resposta, erro, fonte
correta). Esse registro pode virar uma seção do produto bibliográfico.
EOF

echo "==> Criando LICENSE-CONTEUDO.md (CC BY 4.0)..."
cat > LICENSE-CONTEUDO.md << 'EOF'
# Licença do conteúdo

Os textos, notebooks (conteúdo explicativo) e figuras deste repositório são
licenciados sob **CC BY 4.0** (Creative Commons Attribution 4.0
International).

Isso significa que qualquer pessoa pode compartilhar e adaptar este material,
inclusive para fins comerciais, desde que dê o crédito apropriado.

Veja o texto completo da licença em:
https://creativecommons.org/licenses/by/4.0/deed.pt-br

O **código** (arquivos .py e células de código dos notebooks) segue a
licença MIT, descrita no arquivo LICENSE.
EOF

echo "==> Criando CITATION.cff (preencher URL e data depois do Release v1.0)..."
cat > CITATION.cff << 'EOF'
cff-version: 1.2.0
message: "Se você usar este material, por favor cite-o da seguinte forma:"
title: "A Matemática da Inteligência Artificial: explorando a Álgebra Linear por trás dos algoritmos"
authors:
  - family-names: "Marcos de Deus"
    given-names: "Leandro"
  - family-names: "Kely de Melo"
    given-names: "Maísa"
date-released: 2027-08-20
url: "https://github.com/leandromarcosdedeus/matematica-da-ia"
license: "CC-BY-4.0"
EOF

echo "==> Criando requirements.txt (placeholder — gerar de verdade com pip freeze)..."
cat > requirements.txt << 'EOF'
# Gerar com: pip freeze > requirements.txt (dentro do venv ativado)
# Placeholder inicial com o essencial da ME0:
numpy
matplotlib
plotly
jupyter
EOF

echo "==> Criando glossario.md com cabeçalho e os dois termos de exemplo da trilha..."
cat > glossario.md << 'EOF'
# Glossário didático

Cada termo tem quatro campos: Termo (PT), Termo (EN), Definição formal,
Tradução acessível. Atualizado a cada notebook publicado.

## Produto interno

- **EN:** Inner product
- **Definição formal:** Função que associa a dois vetores um escalar, com
  simetria, linearidade e positividade.
- **Tradução acessível:** Um número que diz o quanto dois vetores "apontam
  para o mesmo lado".

## Embedding

- **EN:** Embedding
- **Definição formal:** Representação de um objeto como vetor de R^n
  aprendida por um modelo.
- **Tradução acessível:** O "endereço" de um texto num espaço de
  significados.
EOF

echo "==> Criando _quarto.yml e index.qmd (esqueleto mínimo)..."
cat > _quarto.yml << 'EOF'
project:
  type: website

website:
  title: "A Matemática da Inteligência Artificial"
  navbar:
    left:
      - href: index.qmd
        text: Início

format:
  html:
    theme: cosmo
    toc: true
EOF

cat > index.qmd << 'EOF'
---
title: "A Matemática da Inteligência Artificial"
subtitle: "Explorando a Álgebra Linear por trás dos algoritmos"
---

Bem-vindo(a). Este site reúne os notebooks produzidos na trilha de
iniciação científica de Leandro Marcos de Deus, sob orientação da
Profa. Maísa Kely de Melo (IFMG Campus Formiga).

## Para quem é este material

(preencher na ME5, seção 11.1)

## Ordem sugerida de leitura

(preencher na ME5 — mapa dos 4 módulos)

## Como citar

Ver arquivo `CITATION.cff` ou o selo de DOI no README.
EOF

echo ""
echo "==> Pronto. Estrutura criada. Revise os arquivos gerados antes de commitar:"
echo ""
git status --short