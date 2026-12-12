const { test, describe } = require('node:test');
const assert = require('node:assert/strict');

describe('cps-labels (hexgrid-workspace)', () => {
    test('identifies CPS Subset structures and excludes other collections', async () => {
        const { isCpsStructure } = await import('../cps-labels.js');
        assert.equal(isCpsStructure('Eikosany'), true);
        assert.equal(isCpsStructure('2_6_Pentadekany'), true);
        assert.equal(isCpsStructure('4_6_Pentadekany'), true);
        assert.equal(isCpsStructure('1_6_Hexany'), true);
        assert.equal(isCpsStructure('5_6_Hexany'), true);
        assert.equal(isCpsStructure('0_6_Monany'), true);
        assert.equal(isCpsStructure('6_6_Monany'), true);
        assert.equal(isCpsStructure('Pentatonic'), false);
        assert.equal(isCpsStructure('Archytas_Enharmonic'), false);
    });

    test('formats unnumbered Eikosany subsets with #1-based index', async () => {
        const { formatCpsSetLabel } = await import('../cps-labels.js');
        assert.equal(
            formatCpsSetLabel('Eikosany', 0, 'Harmonic type {1, 3, 5}: (3·9·11, 1·9·11, 5·9·11)'),
            '#1 Harmonic type {1, 3, 5}: (3·9·11, 1·9·11, 5·9·11)'
        );
        assert.equal(
            formatCpsSetLabel('Eikosany', 29, 'Factors {5, 7, 9, 11}: (5·7·9, 7·9·11, 5·7·11, 5·9·11)'),
            '#30 Factors {5, 7, 9, 11}: (5·7·9, 7·9·11, 5·7·11, 5·9·11)'
        );
        assert.equal(
            formatCpsSetLabel('Eikosany', 1, 'Transposition by 11: (1·3·11, 1·7·11)'),
            '#2 Transposition by 11: (1·3·11, 1·7·11)'
        );
        assert.equal(
            formatCpsSetLabel('Eikosany', 11, '3)5 Dekany (does not contain 1): (3·5·9)'),
            '#12 3)5 Dekany (does not contain 1): (3·5·9)'
        );
    });

    test('replaces redundant numbered prefixes in CPS Subsets with #index', async () => {
        const { formatCpsSetLabel } = await import('../cps-labels.js');
        assert.equal(formatCpsSetLabel('Eikosany', 0, 'Dyany 1: (1·5·7, 3·5·7)'), '#1 (1·5·7, 3·5·7)');
        assert.equal(formatCpsSetLabel('2_6_Pentadekany', 59, 'Dyany 60: (7·11, 9·11)'), '#60 (7·11, 9·11)');
        assert.equal(formatCpsSetLabel('1_6_Hexany', 0, 'Pentany 1: (9, 5, 11, 3, 7)'), '#1 (9, 5, 11, 3, 7)');
        assert.equal(formatCpsSetLabel('0_6_Monany', 0, 'Monany 1: (∅)'), '#1 (∅)');
    });

    test('leaves non-CPS collection names unchanged', async () => {
        const { formatCpsSetLabel } = await import('../cps-labels.js');
        assert.equal(
            formatCpsSetLabel('Pentatonic', 0, 'Otonal (3∙11, 3∙9∙11, 3∙5∙11, 9∙11, 5∙11)'),
            'Otonal (3∙11, 3∙9∙11, 3∙5∙11, 9∙11, 5∙11)'
        );
        assert.equal(
            formatCpsSetLabel('Archytas_Enharmonic', 0, 'Archytas Enharmonic 1 (3∙5∙9, 5∙7, 9, 5∙9)'),
            'Archytas Enharmonic 1 (3∙5∙9, 5∙7, 9, 5∙9)'
        );
    });
});
