"""Draw the session 11 figures on checks, as SVG with text kept as text.

    checks-two-kinds.svg   three farms, an embedded check inside the triads, the farmer's own variety as a fourth plot
    checks-choosing.svg    a pool of ten options, three of them checks
    checks-analysis.svg    from the farmer's answers to the ClimMob results, with illustrative numbers
    sampling-segment.svg   a stratified sample that keeps the share of women and men of the market segment
    agroecologies.svg      two agroecologies side by side, three locations each, the same number of farms in each
    environments.svg       an altitudinal gradient in three zones, two locations per zone, the same number of farms in each

Run from the repository root:
    python3 script/session11-checks.py
Writes assets/img/figures/11/<name>.svg and <name>.<lang>.svg for fr, es, pt, sw and nb.
"""
from xml.sax.saxutils import escape

OUT = 'assets/img/figures/11'
GRN, BUR, LT, MID, INK, GRY = '#34512f', '#6b4044', '#e6ede3', '#5f7f58', '#18231a', '#4b5a4e'
# Data colours: ColorBrewer Dark2, colour-blind safe for these roles. Options teal, check orange,
# local variety purple. Green and burgundy stay as the house colours for text and frames.
OPT, CHK, LOC, NEUT = '#1b9e77', '#d95f02', '#7570b3', '#666666'
OWN = [LOC, LOC, LOC]
FONT = "font-family=\"Inter, 'Helvetica Neue', Arial, sans-serif\""

T = {
 'en': dict(agro=(('Central zone', 'Semi-arid'), ('Lake zone', 'Sub-humid')), loc='Location', farm1='Farm', zones=('Lowland', 'Midland', 'Highland'), route='Shortest route between locations', nfarms='{n} farms', seg='Market segment', seg_sub='70% women', samp='Sample', samp_sub='70% women, as in the segment', women='Women', men='Men', of='of', tot1='300 farms × 4 rankings', tot2='= 1,200 rankings, one model', plus3='+ 3 pairs with Local', c3b='All farms together', k4='4 rankings per farmer, one model', worth='Log-worth, check = 0', farm='Farm', check='Check', own='Own variety', ranked='Ranked best to worst', better='Better or worse?',
            k_new='New option', k_check='Embedded check', k_own='Local check, the farmer’s own variety',
            pool='Ten options, three of them checks', market='Market check', landrace='Popular landrace', release='Release 2022',
            new='New', from_tpp='Checks come from the TPP benchmarks',
            c1='What the farmer says', c2='What ClimMob builds', c3='What you read',
            best='Best', worst='Worst', mine='than mine', bt='better', wo='worse',
            ranking='Ranking', pairs='Pairs with Local', p1='Chance of beating the check', p2='Better than own variety',
            illus='Illustrative numbers'),
 'fr': dict(dec=',', agro=(('Zone centrale', 'Semi-aride'), ('Zone des lacs', 'Subhumide')), loc='Site', farm1='Ferme', zones=('Basse altitude', 'Altitude moyenne', 'Haute altitude'), route='Itinéraire le plus court entre les sites', nfarms='{n} fermes', seg='Segment de marché', seg_sub='70 % de femmes', samp='Échantillon', samp_sub='70 % de femmes, comme dans le segment', women='Femmes', men='Hommes', of='sur', tot1='300 fermes × 4 classements', tot2='= 1 200 classements, un modèle', plus3='+ 3 paires avec Local', c3b='Toutes les fermes ensemble', k4='4 classements par agriculteur, un modèle', worth='Log-valeur, témoin = 0', colon=' : ', farm='Ferme', check='Témoin', own='Sa variété', ranked='Classées de la meilleure à la pire', better='Meilleure ou pire ?',
            k_new='Nouvelle option', k_check='Témoin intégré', k_own='Témoin local, la variété de l’agriculteur',
            pool='Dix options, dont trois témoins', market='Témoin du marché', landrace='Variété locale populaire', release='Homologuée 2022',
            new='Nouv.', from_tpp='Les témoins viennent des références du TPP',
            c1='Ce que dit l’agriculteur', c2='Ce que construit ClimMob', c3='Ce que vous lisez',
            best='Meilleure', worst='Pire', mine='que la mienne', bt='meilleure', wo='pire',
            ranking='Classement', pairs='Paires avec Local', p1='Probabilité de battre le témoin', p2='Meilleure que sa variété',
            illus='Chiffres d’illustration'),
 'es': dict(dec=',', agro=(('Zona central', 'Semiárida'), ('Zona del lago', 'Subhúmeda')), loc='Sitio', farm1='Finca', zones=('Tierras bajas', 'Zona media', 'Tierras altas'), route='Ruta más corta entre los sitios', nfarms='{n} fincas', seg='Segmento de mercado', seg_sub='70% mujeres', samp='Muestra', samp_sub='70% mujeres, como en el segmento', women='Mujeres', men='Hombres', of='de', tot1='300 fincas × 4 clasificaciones', tot2='= 1.200 clasificaciones, un modelo', plus3='+ 3 pares con Local', c3b='Todas las fincas juntas', k4='4 clasificaciones por agricultor, un modelo', worth='Log-valor, testigo = 0', farm='Finca', check='Testigo', own='Su variedad', ranked='Clasificadas de mejor a peor', better='¿Mejor o peor?',
            k_new='Opción nueva', k_check='Testigo integrado', k_own='Testigo local, la variedad del agricultor',
            pool='Diez opciones, tres de ellas testigos', market='Testigo de mercado', landrace='Criolla popular', release='Liberada 2022',
            new='Nueva', from_tpp='Los testigos salen de las referencias del TPP',
            c1='Lo que dice el agricultor', c2='Lo que construye ClimMob', c3='Lo que usted lee',
            best='Mejor', worst='Peor', mine='que la mía', bt='mejor', wo='peor',
            ranking='Clasificación', pairs='Pares con Local', p1='Probabilidad de superar al testigo', p2='Mejor que su variedad',
            illus='Números ilustrativos'),
 'pt': dict(dec=',', agro=(('Zona central', 'Semiárida'), ('Zona do lago', 'Subúmida')), loc='Local', farm1='Propriedade', zones=('Baixada', 'Altitude média', 'Terras altas'), route='Rota mais curta entre os locais', nfarms='{n} propriedades', seg='Segmento de mercado', seg_sub='70% mulheres', samp='Amostra', samp_sub='70% mulheres, como no segmento', women='Mulheres', men='Homens', of='de', tot1='300 propriedades × 4 rankings', tot2='= 1.200 rankings, um modelo', plus3='+ 3 pares com Local', c3b='Todas as propriedades juntas', k4='4 rankings por agricultor, um modelo', worth='Log-valor, testemunha = 0', check_plot='Testem.', farm='Propriedade', check='Testemunha', own='Sua variedade', ranked='Classificadas da melhor à pior', better='Melhor ou pior?',
            k_new='Opção nova', k_check='Testemunha integrada', k_own='Testemunha local, a variedade do agricultor',
            pool='Dez opções, três delas testemunhas', market='Testemunha de mercado', landrace='Crioula popular', release='Lançada 2022',
            new='Nova', from_tpp='As testemunhas vêm das referências do TPP',
            c1='O que o agricultor diz', c2='O que o ClimMob monta', c3='O que você lê',
            best='Melhor', worst='Pior', mine='que a minha', bt='melhor', wo='pior',
            ranking='Ranking', pairs='Pares com Local', p1='Chance de superar a testemunha', p2='Melhor que a sua variedade',
            illus='Números ilustrativos'),
 'sw': dict(agro=(('Kanda ya Kati', 'Nusu kame'), ('Kanda ya Ziwa', 'Unyevu wa wastani')), loc='Eneo', farm1='Shamba', zones=('Nyanda za chini', 'Nyanda za kati', 'Nyanda za juu'), route='Njia fupi zaidi kati ya maeneo', nfarms='mashamba {n}', seg='Kundi la soko', seg_sub='Wanawake 70%', samp='Sampuli', samp_sub='Wanawake 70%, kama katika kundi', women='Wanawake', men='Wanaume', of='kati ya', tot1='Mashamba 300 × upangaji 4', tot2='= upangaji 1,200, modeli moja', plus3='+ jozi 3 na Local', c3b='Mashamba yote pamoja', k4='Upangaji 4 kwa kila mkulima, modeli moja', worth='Log ya thamani, kigezo = 0', farm='Shamba', check='Kigezo', own='Aina yake', ranked='Zimepangwa bora hadi mbaya', better='Bora au mbaya?',
            k_new='Chaguo jipya', k_check='Kigezo ndani ya usanifu', k_own='Kigezo cha kienyeji, aina ya mkulima',
            pool='Chaguo kumi, vigezo vitatu kati yake', market='Kigezo cha soko', landrace='Kienyeji inayopendwa', release='Iliyoidhinishwa 2022',
            new='Jipya', from_tpp='Vigezo hutoka kwenye viwango vya TPP',
            c1='Anachosema mkulima', c2='Anachojenga ClimMob', c3='Unachosoma',
            best='Bora', worst='Mbaya', mine='kuliko yangu', bt='bora', wo='mbaya',
            ranking='Upangaji', pairs='Jozi na Local', p1='Uwezekano wa kushinda kigezo', p2='Bora kuliko aina yake',
            illus='Namba za mfano'),
 'nb': dict(dec=',', agro=(('Central-sonen', 'Halvtørr'), ('Lake-sonen', 'Halvfuktig')), loc='Sted', farm1='Gård', zones=('Lavland', 'Middels høyde', 'Høyland'), route='Korteste rute mellom stedene', nfarms='{n} gårder', seg='Markedssegment', seg_sub='70 % kvinner', samp='Utvalg', samp_sub='70 % kvinner, som i segmentet', women='Kvinner', men='Menn', of='av', tot1='300 gårder × 4 rangeringer', tot2='= 1 200 rangeringer, én modell', plus3='+ 3 par med Local', c3b='Alle gårdene sammen', k4='4 rangeringer per bonde, én modell', worth='Log-verdi, målesort = 0', farm='Gård', check='Målesort', own='Egen sort', ranked='Rangert fra best til dårligst', better='Bedre eller dårligere?',
            k_new='Nytt alternativ', k_check='Innebygd målesort', k_own='Lokal målesort, bondens egen sort',
            pool='Ti alternativer, tre av dem målesorter', market='Markedssort', landrace='Populær landsort', release='Godkjent 2022',
            new='Ny', from_tpp='Målesortene kommer fra referansene i TPP',
            c1='Hva bonden sier', c2='Hva ClimMob bygger', c3='Hva du leser',
            best='Best', worst='Dårligst', mine='enn min', bt='bedre', wo='dårligere',
            ranking='Rangering', pairs='Par med Local', p1='Sjanse for å slå målesorten', p2='Bedre enn egen sort',
            illus='Tall til illustrasjon'),
}


def txt(x, y, s, size=18, fill=INK, weight=400, anchor='start'):
    return (f'<text x="{x}" y="{y}" font-size="{size}" fill="{fill}" font-weight="{weight}" '
            f'text-anchor="{anchor}" {FONT}>{escape(s)}</text>')


def plot(x, y, label, fill, size=78, dashed=False, fsize=20):
    dash = ' stroke-dasharray="7 5"' if dashed else ''
    stroke = INK if dashed else 'white'
    out = f'<rect x="{x}" y="{y}" width="{size}" height="{size}" rx="8" fill="{fill}" stroke="{stroke}" stroke-width="2.5"{dash}/>'
    lines = label.split('\n')
    for i, ln in enumerate(lines):
        yy = y + size / 2 + 7 + (i - (len(lines) - 1) / 2) * (fsize + 2)
        out += txt(x + size / 2, yy, ln, fsize, 'white', 700, 'middle')
    return out


def svg(w, h, body):
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" width="{w}" height="{h}">'
            f'<rect width="{w}" height="{h}" fill="white"/>{body}</svg>\n')


def two_kinds(L):
    ckp = L.get('check_plot', L['check'])
    farms = [['A', 'B', ckp], [ckp, 'C', 'D'], ['A', 'C', 'D']]
    import textwrap
    rk = textwrap.wrap(L['ranked'], 22)
    e = 25 * (len(rk) - 1)
    b = ''
    for k, opts in enumerate(farms):
        x0 = 30 + k * 330
        b += f'<rect x="{x0}" y="20" width="300" height="{420 + e}" rx="16" fill="{LT}"/>'
        b += txt(x0 + 150, 60, f"{L['farm']} {k + 1}", 28, GRN, 800, 'middle')
        for j, o in enumerate(opts):
            b += plot(x0 + 18 + j * 92, 80, o, CHK if o == ckp else OPT, fsize=min(21, 128 / len(o)) if o == ckp else 30)
        b += f'<path d="M{x0 + 22} 172 v10 h256 v-10" fill="none" stroke="{GRY}" stroke-width="2"/>'
        for i, t in enumerate(rk):
            b += txt(x0 + 150, 210 + i * 25, t, min(23, 270 / (0.52 * len(t))), GRY, 400, 'middle')
        y1 = 222 + e
        b += f'<line x1="{x0 + 150}" y1="{y1}" x2="{x0 + 150}" y2="{300 + e}" stroke="{GRY}" stroke-width="2" stroke-dasharray="4 4"/>'
        bt = textwrap.wrap(L['better'], 10)
        for i, t in enumerate(bt):
            b += txt(x0 + 160, 262 + e - 12 * (len(bt) - 1) + i * 25, t, min(22, 138 / (0.52 * len(t))), GRY, 400, 'start')
        b += plot(x0 + 96, 308 + e, L['own'].replace(' ', '\n', 1), OWN[k], size=108, dashed=True, fsize=21)
    y = 480 + e
    keys = [(OPT, L['k_new'], False), (CHK, L['k_check'], False), (LOC, L['k_own'], True)]
    x = 40
    for c, s, d in keys:
        dash = ' stroke-dasharray="5 4" stroke="#18231a" stroke-width="2"' if d else ''
        b += f'<rect x="{x}" y="{y}" width="26" height="26" rx="5" fill="{c}"{dash}/>'
        if x + 40 + len(s) * 13 > 1000:
            x, y = 40, y + 40
            b = b[:b.rindex('<rect')] + f'<rect x="{x}" y="{y}" width="26" height="26" rx="5" fill="{c}"{dash}/>'
        b += txt(x + 36, y + 22, s, 24, INK)
        x += 70 + len(s) * 13
    return svg(1020, y + 50, b)


def choosing(L):
    b = txt(30, 40, L['pool'], 24, INK, 800)
    labels = [(f"{L['new']} {i}", OPT) for i in range(1, 8)]
    labels[1:1] = [(L['market'], CHK)]
    labels[5:5] = [(L['landrace'], CHK)]
    labels.append((L['release'], CHK))
    for i, (s, c) in enumerate(labels):
        x, y = 30 + (i % 5) * 190, 70 + (i // 5) * 130
        b += f'<rect x="{x}" y="{y}" width="172" height="110" rx="12" fill="{c}"/>'
        words = s.split(' ')
        lines = [s] if len(s) <= 13 or len(words) == 1 else [' '.join(words[:len(words) // 2 + len(words) % 2]), ' '.join(words[len(words) // 2 + len(words) % 2:])]
        for k, ln in enumerate(lines):
            b += txt(x + 86, y + 62 + (k - (len(lines) - 1) / 2) * 26, ln, 21, 'white', 700, 'middle')
    b += txt(30, 360, L['from_tpp'], 20, GRY)
    return svg(980, 380, b)


def analysis(L):
    b = ''
    # farm cards stacked behind the first panel, to show it is one farm of many
    for dx, shade in ((24, '#c9d6c4'), (12, '#d7e2d3')):
        b += f'<rect x="{20 + dx}" y="{20 + dx}" width="310" height="492" rx="16" fill="{shade}"/>'
    cols = [(20, L['c1']), (360, L['c2']), (700, L['c3b'])]
    for x, t in cols:
        b += f'<rect x="{x}" y="20" width="310" height="492" rx="16" fill="{LT}"/>'
        b += txt(x + 155, 60, t, min(27, 27 * 19 / len(t)), GRN, 800, 'middle')
    for x in (338, 678):
        b += f'<path d="M{x} 255 l14 0 m-7 -8 l8 8 l-8 8" fill="none" stroke="{GRN}" stroke-width="4"/>'
    ck = L['check']
    ckp = L.get('check_plot', ck)
    # farmer, farm 1 of many
    b += txt(175, 88, f"{L['farm']} 1 {L['of']} 300", 22, GRY, 700, 'middle')
    for j, (o, c) in enumerate([('A', OPT), ('B', OPT), (ckp, CHK)]):
        b += plot(48 + j * 88, 104, o, c, size=72, fsize=min(19, 118 / len(o)) if c == CHK else 24)
    b += txt(40, 216, f"{L['best']}{L.get('colon', ': ')}B", 25, INK, 700)
    b += txt(40, 248, f"{L['worst']}{L.get('colon', ': ')}{ck}", 25, INK, 700)
    for k, (o, v) in enumerate([('A', L['bt']), ('B', L['bt']), (ck, L['wo'])]):
        line = f"{o}{L.get('colon', ': ')}{v} {L['mine']}"
        b += txt(40, 296 + k * 34, line, min(23, 23 * 21 / len(line)), INK)
    b += plot(115, 396, L['own'].replace(' ', '\n', 1), OWN[0], size=96, dashed=True, fsize=19)
    # climmob, one row per farm
    def farm(y, n, r):
        out = txt(380, y, f"{L['farm']} {n}", 20, GRY, 700)
        return out + txt(380, y + 32, r, min(28, 28 * 12 / len(r)), INK, 700)
    b += farm(100, 1, f"B > A > {ckp}")
    for k, pr in enumerate(['A > Local, B > Local,', f'Local > {ckp}']):
        b += txt(380, 160 + k * 25, pr, 21, GRY)
    b += farm(222, 2, f"{ckp} > C > D")
    b += txt(380, 278, L['plus3'], min(21, 21 * 23 / len(L['plus3'])), GRY)
    b += farm(316, 3, "A > D > C")
    b += txt(515, 386, '⋮', 26, GRY, 700, 'middle')
    b += f'<line x1="380" y1="400" x2="650" y2="400" stroke="{GRY}" stroke-width="1.5"/>'
    b += txt(380, 434, L['tot1'], min(23, 23 * 21 / len(L['tot1'])), INK, 700)
    b += txt(380, 464, L['tot2'], min(21, 21 * 24 / len(L['tot2'])), GRY)
    # results: worth of every item on one scale, Local and the check included
    b += txt(716, 102, L['worth'], min(23, 23 * 23 / len(L['worth'])), GRY, 700)
    # log-worth with the check as reference, as plotted by gosset for a PlackettLuce model
    items = [('B', 0.63, 0.20, OPT), ('A', 0.41, 0.22, OPT), ('Local', 0.22, 0.12, OWN[0]),
             (L.get('check_plot', ck), 0.0, 0.0, CHK), ('C', -0.47, 0.24, OPT)]
    x0, x1, lo, hi = 812, 995, -0.9, 1.0
    sx = lambda v: x0 + (v - lo) / (hi - lo) * (x1 - x0)
    top, bot = 124, 428
    b += f'<rect x="{x0}" y="{top}" width="{x1 - x0}" height="{bot - top}" fill="white" stroke="{INK}" stroke-width="1.5"/>'
    b += f'<line x1="{sx(0):.1f}" y1="{top}" x2="{sx(0):.1f}" y2="{bot}" stroke="#bbbbbb" stroke-width="2"/>'
    for t in (-0.5, 0, 0.5):
        b += f'<line x1="{sx(t):.1f}" y1="{bot}" x2="{sx(t):.1f}" y2="{bot + 6}" stroke="{INK}" stroke-width="1.5"/>'
        b += txt(sx(t), bot + 30, f'{t:g}'.replace('.', L.get('dec', '.')).replace('-', '−'), 22, INK, 400, 'middle')
    for k, (o, v, se, c) in enumerate(items):
        yy = top + 32 + k * 60
        b += txt(x0 - 10, yy + 8, o, min(23, 23 * 6 / len(o)), INK, 700, 'end')
        if se:
            b += f'<line x1="{sx(v - se):.1f}" y1="{yy}" x2="{sx(v + se):.1f}" y2="{yy}" stroke="{INK}" stroke-width="2.5"/>'
        b += f'<circle cx="{sx(v):.1f}" cy="{yy}" r="11" fill="{c}" stroke="{INK}" stroke-width="1.5"/>'
    b += txt(855, 500, L['illus'], 20, GRY, 400, 'middle')
    return svg(1030, 546, b)


def person(x, y, c, ring=False):
    out = ''
    if ring:
        out += f'<rect x="{x - 26}" y="{y - 30}" width="52" height="78" rx="12" fill="none" stroke="{INK}" stroke-width="2.5"/>'
    out += f'<circle cx="{x}" cy="{y - 6}" r="13" fill="{c}"/>'
    out += f'<rect x="{x - 17}" y="{y + 10}" width="34" height="32" rx="10" fill="{c}"/>'
    return out


def sampling(L):
    W, M = CHK, OPT
    b = f'<rect x="20" y="20" width="440" height="430" rx="16" fill="{LT}"/>'
    b += txt(240, 64, L['seg'], 30, GRN, 800, 'middle')
    b += txt(240, 98, L['seg_sub'], 24, GRY, 700, 'middle')
    # 20 people, 14 women and 6 men, mixed; the ringed ones are sampled, 7 women and 3 men
    men = {2, 6, 9, 11, 14, 18}
    sexes = ''.join('M' if i in men else 'W' for i in range(20))
    picked = {1, 3, 8, 10, 12, 15, 17, 6, 14, 18}
    for i, sx in enumerate(sexes):
        x, y = 80 + (i % 5) * 80, 148 + (i // 5) * 76
        b += person(x, y, W if sx == 'W' else M, ring=i in picked)
    b += f'<path d="M470 235 h70 m-12 -10 l12 10 l-12 10" fill="none" stroke="{GRN}" stroke-width="4"/>'
    b += f'<rect x="555" y="20" width="430" height="430" rx="16" fill="{LT}"/>'
    b += txt(770, 64, L['samp'], 30, GRN, 800, 'middle')
    b += txt(770, 98, L['samp_sub'], min(24, 24 * 27 / len(L['samp_sub'])), GRY, 700, 'middle')
    for i in range(7):
        b += person(615 + (i % 4) * 75, 150 + (i // 4) * 90, W)
    for i in range(3):
        b += person(615 + i * 75, 350, M)
    for k, (c, t) in enumerate(((W, L['women']), (M, L['men']))):
        b += f'<rect x="{40 + k * 220}" y="472" width="26" height="26" rx="6" fill="{c}"/>'
        b += txt(76 + k * 220, 496, t, 26, INK)
    return svg(1000, 510, b)


def farm_card(x, y, gap, L):
    """A card of 12 farm squares above a location at (x, y), its bottom gap px above the dot.
    A label too long for one line at 20 px or more goes on two lines."""
    lab = L['nfarms'].format(n=12)
    size = lambda t: min(23, 124 / (0.58 * len(t)))
    lines = [lab] if size(lab) >= 20 else lab.split(' ', 1)
    h = 60 + 26 * len(lines)
    top = y - gap - h
    out = f'<rect x="{x - 66}" y="{top:.1f}" width="132" height="{h}" rx="8" fill="white" stroke="#d5ddd2"/>'
    for i, t in enumerate(lines):
        out += txt(x, top + 26 + i * 25, t, min(22, size(t)), INK, 700, 'middle')
    for k in range(12):
        fx, fy = x - 58 + (k % 6) * 20, top + 12 + 26 * len(lines) + (k // 6) * 20
        out += f'<rect x="{fx}" y="{fy:.1f}" width="14" height="14" rx="3" fill="{OPT}"/>'
    out += f'<line x1="{x}" y1="{top + h:.1f}" x2="{x}" y2="{y - 14:.1f}" stroke="{GRY}" stroke-width="1.5"/>'
    return out


def environments(L):
    import math
    W, H, X0, X1, BASE = 1000, 560, 20, 980, 500
    Y0, PX = 480, 360 / 2400            # y of 200 m, pixels per metre

    def ya(alt):
        return Y0 - (alt - 200) * PX

    def ground(x):
        u = (x - X0) / (X1 - X0)
        return Y0 - 20 - 330 * u ** 1.25 + 34 * math.sin(u * 15) * (0.25 + u) - 14 * math.sin(u * 37)

    xs = list(range(X0, X1 + 1, 3))
    terrain = f'M{X0} {BASE} ' + ' '.join(f'L{x} {ground(x):.1f}' for x in xs) + f' L{X1} {BASE} Z'
    b = '<defs><clipPath id="terr"><path d="' + terrain + '"/></clipPath></defs>'
    b += f'<rect x="{X0}" y="20" width="{X1 - X0}" height="{BASE - 20}" fill="#f4f7f3"/>'
    cuts = (900, 1700)
    bands = ((ya(cuts[0]), BASE, '#a9c39f'), (ya(cuts[1]), ya(cuts[0]), '#7fa274'), (20, ya(cuts[1]), '#55784d'))
    for top, bot, c in bands:
        b += f'<rect x="{X0}" y="{top:.1f}" width="{X1 - X0}" height="{bot - top:.1f}" fill="{c}" clip-path="url(#terr)"/>'
    for alt in cuts:
        y = ya(alt)
        b += f'<line x1="{X0}" y1="{y:.1f}" x2="{X1}" y2="{y:.1f}" stroke="#9aa898" stroke-width="1.5" stroke-dasharray="3 5"/>'
        b += f'<line x1="{X0}" y1="{y:.1f}" x2="{X1}" y2="{y:.1f}" stroke="white" stroke-opacity="0.7" stroke-width="1.5" stroke-dasharray="3 5" clip-path="url(#terr)"/>'
        lab = f'{alt:,} m'.replace(',', ' ')
        b += txt(X0 + 8, y - 8, lab, 22, GRY) if alt > 1000 else txt(X1 - 8, y - 8, lab, 22, 'white', 700, 'end')
    b += f'<path d="M{X0} {ground(X0):.1f} ' + ' '.join(f'L{x} {ground(x):.1f}' for x in xs) + f'" fill="none" stroke="{GRN}" stroke-width="2"/>'
    labs = ((300, BASE - 22), (640, ya(cuts[0]) - 18), (860, ya(cuts[1]) - 18))
    for z, (lx, ly) in zip(L['zones'], labs):
        b += txt(lx, ly, z, min(30, 30 * 11 / len(z)), 'white', 800, 'middle')
    sites = [100, 240, 440, 580, 760, 905]
    route = ' '.join(f'L{x} {ground(x) - 4:.1f}' for x in xs if sites[0] <= x <= sites[-1])
    b += f'<path d="M{route[1:]}" fill="none" stroke="{INK}" stroke-opacity="0.6" stroke-width="2.5" stroke-dasharray="8 6"/>'
    for x in sites:
        y = ground(x)
        b += farm_card(x, y, 46, L)
        b += f'<circle cx="{x}" cy="{y:.1f}" r="14" fill="{NEUT}" stroke="white" stroke-width="3"/>'
    ly = BASE + 44
    b += f'<circle cx="40" cy="{ly - 9}" r="13" fill="{NEUT}"/>'
    b += txt(62, ly, L['loc'], 25, INK)
    b += f'<rect x="{86 + len(L["loc"]) * 14}" y="{ly - 18}" width="18" height="18" rx="4" fill="{OPT}"/>'
    b += txt(112 + len(L['loc']) * 14, ly, L['farm1'], 25, INK)
    x = 160 + (len(L['loc']) + len(L['farm1'])) * 14
    b += f'<line x1="{x}" y1="{ly - 9}" x2="{x + 50}" y2="{ly - 9}" stroke="{GRY}" stroke-width="2.5" stroke-dasharray="8 6"/>'
    b += txt(x + 62, ly, L['route'], min(25, (980 - x - 62) / (0.55 * len(L['route']))), GRY)
    return svg(W, H, b)

def agroecologies(L):
    import math
    W, H, BASE = 1000, 560, 500
    b = ''
    fills = (('#f6f1e4', '#d8c39a', '#b49a66'), ('#eef4ef', '#8fb283', '#5a7d52'))
    sites_all = []
    for k, ((name, sub), (sky, land, edge)) in enumerate(zip(L['agro'], fills)):
        a = 20 + k * 490
        e = a + 470

        def ground(x, a=a, k=k):
            u = (x - a) / 470
            return 380 + 16 * math.sin(u * 7 + k * 2) + 8 * math.sin(u * 19)

        xs = list(range(a, e + 1, 3))
        b += f'<rect x="{a}" y="20" width="470" height="{BASE - 20}" fill="{sky}"/>'
        b += f'<path d="M{a} {BASE} ' + ' '.join(f'L{x} {ground(x):.1f}' for x in xs) + f' L{e} {BASE} Z" fill="{land}"/>'
        b += f'<path d="M{a} {ground(a):.1f} ' + ' '.join(f'L{x} {ground(x):.1f}' for x in xs) + f'" fill="none" stroke="{edge}" stroke-width="2"/>'
        b += txt(a + 235, 64, name, 32, GRN, 800, 'middle')
        b += txt(a + 235, 100, sub, 25, GRY, 400, 'middle')
        if k == 1:
            b += f'<ellipse cx="{a + 330}" cy="465" rx="110" ry="18" fill="#7fa9c4"/>'
        else:
            for tx in (a + 160, a + 315):
                ty = ground(tx) + 50
                b += f'<line x1="{tx}" y1="{ty}" x2="{tx}" y2="{ty - 62}" stroke="#6e5a38" stroke-width="4"/>'
                b += f'<line x1="{tx}" y1="{ty - 40}" x2="{tx - 14}" y2="{ty - 60}" stroke="#6e5a38" stroke-width="3"/>'
                b += f'<ellipse cx="{tx}" cy="{ty - 66}" rx="34" ry="9" fill="#7d8443"/>'
        sites = [a + 85, a + 235, a + 385]
        for x in sites:
            sites_all.append((x, ground(x)))
    path = ' '.join(('M' if i == 0 else 'L') + f'{x} {y - 4:.1f}' for i, (x, y) in enumerate(sites_all))
    b += f'<path d="{path}" fill="none" stroke="{INK}" stroke-opacity="0.6" stroke-width="2.5" stroke-dasharray="8 6"/>'
    for x, y in sites_all:
        b += farm_card(x, y, 104, L)
        b += f'<circle cx="{x}" cy="{y:.1f}" r="14" fill="{NEUT}" stroke="white" stroke-width="3"/>'
    ly = BASE + 44
    b += f'<circle cx="40" cy="{ly - 9}" r="13" fill="{NEUT}"/>'
    b += txt(62, ly, L['loc'], 25, INK)
    b += f'<rect x="{86 + len(L["loc"]) * 14}" y="{ly - 18}" width="18" height="18" rx="4" fill="{OPT}"/>'
    b += txt(112 + len(L['loc']) * 14, ly, L['farm1'], 25, INK)
    x = 160 + (len(L['loc']) + len(L['farm1'])) * 14
    b += f'<line x1="{x}" y1="{ly - 9}" x2="{x + 50}" y2="{ly - 9}" stroke="{GRY}" stroke-width="2.5" stroke-dasharray="8 6"/>'
    b += txt(x + 62, ly, L['route'], min(25, (980 - x - 62) / (0.55 * len(L['route']))), GRY)
    return svg(W, H, b)

for lang, L in T.items():
    sfx = '' if lang == 'en' else '.' + lang
    for name, fn in (('checks-two-kinds', two_kinds), ('checks-choosing', choosing), ('checks-analysis', analysis),
                     ('sampling-segment', sampling), ('environments', environments), ('agroecologies', agroecologies)):
        open(f'{OUT}/{name}{sfx}.svg', 'w').write(fn(L))
print('wrote checks-two-kinds, checks-choosing, checks-analysis, sampling-segment, environments and agroecologies in six languages')
