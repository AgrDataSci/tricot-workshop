"""Draw two tricot designs as networks of options compared on the same farm.

Left, a balanced design: 9 options, 9 farms, 3 options per farm, each option on 3 farms.
Right, a check on every farm: the check on all 9 farms, the other 8 options on 2 or 3.
Run from the repository root: python3 script/balanced-network.py
Writes assets/img/figures/03/balanced-network.svg, with text kept as text so the
figure can be translated. Add a language to LABELS to write balanced-network.<lang>.svg.
"""
import itertools
import matplotlib.pyplot as plt
import networkx as nx

GREEN, BURGUNDY, INK, LINE = '#34512f', '#6b4044', '#18231a', '#9db596'
plt.rcParams['font.family'] = 'Inter'
plt.rcParams['svg.fonttype'] = 'none'
plt.rcParams['svg.hashsalt'] = 'tricot-workshop'

LABELS = {
    'en': {
        'check': 'Check',
        'balanced': 'Balanced',
        'balanced_sub': '9 options, 9 farms, every option on 3 farms',
        'every': 'Check on every farm',
        'every_sub': 'The check on 9 farms, the other options on 2 or 3',
    },
    'fr': {'check': 'Témoin', 'balanced': 'Équilibré', 'balanced_sub': '9 options, 9 fermes, chaque option dans 3 fermes',
           'every': 'Témoin dans chaque ferme', 'every_sub': 'Le témoin dans 9 fermes, les autres options dans 2 ou 3'},
    'es': {'check': 'Testigo', 'balanced': 'Balanceado', 'balanced_sub': '9 opciones, 9 fincas, cada opción en 3 fincas',
           'every': 'Testigo en cada finca', 'every_sub': 'El testigo en 9 fincas, las demás opciones en 2 o 3'},
    'pt': {'check': 'Testem.', 'balanced': 'Balanceado', 'balanced_sub': '9 opções, 9 propriedades, cada opção em 3',
           'every': 'Testemunha em cada propriedade', 'every_sub': 'A testemunha em 9 propriedades, as outras opções em 2 ou 3'},
    'sw': {'check': 'Kigezo', 'balanced': 'Uwiano sawa', 'balanced_sub': 'Chaguo 9, mashamba 9, kila chaguo katika mashamba 3',
           'every': 'Kigezo katika kila shamba', 'every_sub': 'Kigezo katika mashamba 9, chaguo nyingine katika 2 au 3'},
}

opts = list('ABCDEFGHI')
grid = [opts[0:3], opts[3:6], opts[6:9]]
# three parallel classes of the affine plane of order 3: rows, columns, one diagonal
balanced = [r for r in grid] + [list(c) for c in zip(*grid)] + \
           [[grid[i][(i + k) % 3] for i in range(3)] for k in range(3)]

entries = list('ABCDEFGH')
pairs = [('A', 'B'), ('C', 'D'), ('E', 'F'), ('G', 'H'), ('A', 'C'), ('B', 'D'), ('E', 'G'), ('F', 'H'), ('A', 'E')]



def graph(blocks):
    g = nx.Graph()
    for b in blocks:
        for x in b:
            g.add_node(x)
        for x, y in itertools.combinations(b, 2):
            w = g.get_edge_data(x, y, {'weight': 0})['weight']
            g.add_edge(x, y, weight=w + 1)
    count = {n: sum(n in b for b in blocks) for n in g.nodes}
    return g, count


def draw(ax, blocks, title, sub, center=None):
    g, count = graph(blocks)
    if center:
        others = [n for n in g.nodes if n != center]
        pos = nx.shell_layout(g, nlist=[[center], others])
    else:
        pos = nx.circular_layout(sorted(g.nodes))
    nx.draw_networkx_edges(g, pos, ax=ax, edge_color=LINE,
                           width=[2.2 * g[u][v]['weight'] for u, v in g.edges])
    colors = [BURGUNDY if n == center else GREEN for n in g.nodes]
    sizes = [700 + 330 * count[n] for n in g.nodes]
    nx.draw_networkx_nodes(g, pos, ax=ax, node_color=colors, node_size=sizes, edgecolors='white', linewidths=2)
    nx.draw_networkx_labels(g, pos, ax=ax, labels={n: f'{n}\n×{count[n]}' for n in g.nodes},
                            font_color='white', font_size=11, font_weight='bold', font_family='Inter')
    ax.text(0, 1.10, title, transform=ax.transAxes, fontsize=20, fontweight='bold', color=INK, va='bottom')
    ax.text(0, 1.04, sub, transform=ax.transAxes, fontsize=13, color='#4b5a4e', va='bottom')
    ax.set_axis_off()
    ax.margins(0.12)


for lang, L in LABELS.items():
    check_every = [[L['check'], a, b] for a, b in pairs]
    fig, axes = plt.subplots(1, 2, figsize=(14, 6.6), dpi=200)
    draw(axes[0], balanced, L['balanced'], L['balanced_sub'])
    draw(axes[1], check_every, L['every'], L['every_sub'], center=L['check'])
    fig.subplots_adjust(left=0.03, right=0.97, bottom=0.03, top=0.82, wspace=0.2)
    suffix = '' if lang == 'en' else '.' + lang
    fig.savefig(f'assets/img/figures/03/balanced-network{suffix}.svg', facecolor='white', metadata={'Date': None})
    plt.close(fig)
