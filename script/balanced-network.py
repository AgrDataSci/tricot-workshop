"""Draw two tricot designs as networks of options compared on the same farm.

Left, a balanced design: 9 options, 9 farms, 3 options per farm, each option on 3 farms,
one of them the check.
Right, a check on every farm: the check on all 9 farms, the other 8 options on 2 or 3.
Also writes assets/img/figures/11/check-embedded.svg: the balanced design with
three of the nine options as checks, as recommended in the trial types table.
Run from the repository root: python3 script/balanced-network.py
Text is kept as text so the figures can be translated. Add a language to LABELS
to write balanced-network.<lang>.svg and check-embedded.<lang>.svg.
"""
import itertools
import matplotlib.pyplot as plt
import networkx as nx

# Data colours from ColorBrewer Dark2, colour-blind safe: options teal, checks orange
GREEN, BURGUNDY, INK, LINE = '#1b9e77', '#d95f02', '#18231a', '#bdbdbd'
plt.rcParams['font.family'] = 'Inter'
plt.rcParams['svg.fonttype'] = 'none'
plt.rcParams['svg.hashsalt'] = 'tricot-workshop'

LABELS = {
    'en': {
        'option': 'Test option',

        'embedded': 'Checks embedded in the design',
        'embedded_sub': '9 options, 3 of them checks, every option on 3 farms',
        'check': 'Check',
        'balanced': 'Balanced',
        'balanced_sub': '9 farms, the check and every option on 3',
        'every': 'Check on every farm',
        'every_sub': 'The check on 9 farms, the other options on 2 or 3',
    },
    'fr': {'option': 'Option testée', 'embedded': 'Témoins intégrés au dispositif', 'embedded_sub': '9 options dont 3 témoins, chaque option dans 3 fermes',
           'check': 'Témoin', 'balanced': 'Équilibré', 'balanced_sub': '9 fermes, le témoin et chaque option dans 3',
           'every': 'Témoin dans chaque ferme', 'every_sub': 'Le témoin dans 9 fermes, les autres options dans 2 ou 3'},
    'es': {'option': 'Opción evaluada', 'embedded': 'Testigos integrados en el diseño', 'embedded_sub': '9 opciones, 3 de ellas testigos, cada opción en 3 fincas',
           'check': 'Testigo', 'balanced': 'Balanceado', 'balanced_sub': '9 fincas, el testigo y cada opción en 3',
           'every': 'Testigo en cada finca', 'every_sub': 'El testigo en 9 fincas, las demás opciones en 2 o 3'},
    'pt': {'option': 'Opção avaliada', 'embedded': 'Testemunhas integradas ao delineamento', 'embedded_sub': '9 opções, 3 delas testemunhas, cada opção em 3 propriedades',
           'check': 'Testem.', 'balanced': 'Balanceado', 'balanced_sub': '9 propriedades, a testemunha e cada opção em 3',
           'every': 'Testemunha em cada propriedade', 'every_sub': 'A testemunha em 9 propriedades, as outras opções em 2 ou 3'},
    'sw': {'option': 'Chaguo linalojaribiwa', 'embedded': 'Vigezo ndani ya usanifu', 'embedded_sub': 'Chaguo 9, vigezo 3 kati yake, kila chaguo katika mashamba 3',
           'check': 'Kigezo', 'balanced': 'Uwiano sawa', 'balanced_sub': 'Mashamba 9, kigezo na kila chaguo katika 3',
           'every': 'Kigezo katika kila shamba', 'every_sub': 'Kigezo katika mashamba 9, chaguo nyingine katika 2 au 3'},
    'nb': {'option': 'Testet alternativ', 'embedded': 'Målesorter bygget inn i designet', 'embedded_sub': '9 alternativer, 3 av dem målesorter, hvert alternativ på 3 gårder',
           'check': 'Målesort', 'balanced': 'Balansert', 'balanced_sub': '9 gårder, målesorten og hvert alternativ på 3',
           'every': 'Målesort på hver gård', 'every_sub': 'Målesorten på 9 gårder, de andre alternativene på 2 eller 3'},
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


def draw(ax, blocks, title, sub, center=None, checks=(), big=1.0, tsize=28, ssize=20, wrap=60):
    g, count = graph(blocks)
    if center:
        others = [n for n in g.nodes if n != center]
        pos = nx.shell_layout(g, nlist=[[center], others])
    else:
        pos = nx.circular_layout(sorted(g.nodes))
    nx.draw_networkx_edges(g, pos, ax=ax, edge_color=LINE,
                           width=[2.2 * g[u][v]['weight'] for u, v in g.edges])
    colors = [BURGUNDY if n == center or n in checks else GREEN for n in g.nodes]
    sizes = [(1100 + 520 * count[n]) * big ** 2 for n in g.nodes]
    nx.draw_networkx_nodes(g, pos, ax=ax, node_color=colors, node_size=sizes, edgecolors='white', linewidths=2)
    # a word label, such as Check, gets a smaller font on a node of ordinary size
    small = {n for n in g.nodes if len(n) > 1 and count[n] < 6}
    for keep, fs in ((lambda n: n not in small, 18), (lambda n: n in small, 11)):
        nx.draw_networkx_labels(g, pos, ax=ax, labels={n: f'{n}\n×{count[n]}' for n in g.nodes if keep(n)},
                                font_color='white', font_size=fs * big, font_weight='bold', font_family='Inter')
    import textwrap
    sub = '\n'.join(textwrap.wrap(sub, wrap))
    n = sub.count('\n') + 1
    ax.annotate(sub, (0, 1), xycoords='axes fraction', xytext=(0, 14), textcoords='offset points',
                fontsize=ssize, color='#4b5a4e', va='bottom', linespacing=1.15)
    ax.annotate(title, (0, 1), xycoords='axes fraction', xytext=(0, 14 + n * ssize * 1.2 + 8), textcoords='offset points',
                fontsize=tsize, fontweight='bold', color=INK, va='bottom')
    ax.set_axis_off()
    ax.margins(0.09)


for lang, L in LABELS.items():
    check_every = [[L['check'], a, b] for a, b in pairs]
    fig, axes = plt.subplots(1, 2, figsize=(14, 7.2), dpi=200)
    # the same balanced design, with option I as the check: like any option, on 3 farms
    balanced_check = [[L['check'] if x == 'I' else x for x in b] for b in balanced]
    draw(axes[0], balanced_check, L['balanced'], L['balanced_sub'], checks=(L['check'],), wrap=34, big=1.3)
    draw(axes[1], check_every, L['every'], L['every_sub'], center=L['check'], wrap=34, big=1.3)
    fig.subplots_adjust(left=0.03, right=0.97, bottom=0.03, top=0.74, wspace=0.2)
    suffix = '' if lang == 'en' else '.' + lang
    fig.savefig(f'assets/img/figures/03/balanced-network{suffix}.svg', facecolor='white', metadata={'Date': None})
    plt.close(fig)

    fig, ax = plt.subplots(figsize=(7.4, 7.4), dpi=200)
    draw(ax, balanced, L['embedded'], L['embedded_sub'], checks=('C', 'E', 'G'), big=1.2, tsize=26, ssize=20, wrap=38)
    from matplotlib.lines import Line2D
    keys = [Line2D([], [], marker='o', ls='', ms=20, color=c, label=t) for c, t in ((GREEN, L['option']), (BURGUNDY, L['check']))]
    ax.legend(handles=keys, loc='upper left', bbox_to_anchor=(0, -0.01), ncol=2, frameon=False, fontsize=20,
              handletextpad=0.3, columnspacing=1.2, prop={'family': 'Inter', 'size': 20})
    fig.subplots_adjust(left=0.03, right=0.97, bottom=0.10, top=0.76)
    fig.savefig(f'assets/img/figures/11/check-embedded{suffix}.svg', facecolor='white', metadata={'Date': None})
    plt.close(fig)
