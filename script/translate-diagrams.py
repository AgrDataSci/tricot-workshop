"""Write translated copies of the hand-drawn diagrams whose words are SVG text.

Run from the repository root: python3 script/translate-diagrams.py
For each diagram and language it replaces the English words and writes
figure.<lang>.svg next to the English file. Plots and paper figures stay in English.
"""
WORDS = {
    'High reliability': {'fr': 'Fiabilité élevée', 'es': 'Alta confiabilidad', 'pt': 'Alta confiabilidade', 'sw': 'Uthabiti wa juu', 'nb': 'Høy reliabilitet'},
    'Low reliability': {'fr': 'Fiabilité faible', 'es': 'Baja confiabilidad', 'pt': 'Baixa confiabilidade', 'sw': 'Uthabiti mdogo', 'nb': 'Lav reliabilitet'},
    'High validity': {'fr': 'Validité élevée', 'es': 'Alta validez', 'pt': 'Alta validade', 'sw': 'Uhalali wa juu', 'nb': 'Høy validitet'},
    'Low validity': {'fr': 'Validité faible', 'es': 'Baja validez', 'pt': 'Baixa validade', 'sw': 'Uhalali mdogo', 'nb': 'Lav validitet'},
}
DIAGRAMS = ['assets/img/figures/02/reliability-validity-dartboards.svg', 'assets/img/figures/02/reliability-validity.svg']

for path in DIAGRAMS:
    svg = open(path, encoding='utf-8').read()
    for lang in ('fr', 'es', 'pt', 'sw', 'nb'):
        out = svg
        for en, tr in WORDS.items():
            out = out.replace(f'>{en}<', f'>{tr[lang]}<')
        out = out.replace('<svg ', f'<svg lang="{lang}" ', 1) if 'lang=' not in out[:300] else out
        with open(path[:-4] + f'.{lang}.svg', 'w', encoding='utf-8') as f:
            f.write(out)
