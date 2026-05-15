# QCD Skill - Query Routing Guide

**Quick reference for routing user queries to specific examples in the QCD Skill.**

---

## Quick Routes for Common Questions

### Query: "Show me basic QCD coloring/color algebra"
- **Route to**: `01-quark-gluon-scattering-tree.m`
- **Why**: Fundamental QCD example, color flows shown clearly
- **Load size**: 220 lines
- **Difficulty**: Beginner
- **Related**: `02-dilepton-quark-pair-prod.m` for simpler color

### Query: "I need to understand SU(3) color structure"
- **Route to**: `01-quark-gluon-scattering-tree.m` or `07-gluon-gluon-elastic.m`
- **Why**: Both show SUNF, SUNDelta, color sums
- **Load sizes**: 220 + varies lines
- **Difficulty**: Beginner to Intermediate
- **Simplicity**: 01 is simpler, 07 is more complex

### Query: "How do I compute the running coupling α_s?"
- **Route to**: `28-gluon-self-energy.m`
- **Why**: Shows β-function structure, running
- **Load size**: Varies
- **Difficulty**: Advanced
- **Related**: `29-quark-self-energy.m` for comparison

### Query: "I need quark-gluon scattering amplitude"
- **Route to**: `01-quark-gluon-scattering-tree.m`
- **Why**: Canonical q-g scattering
- **Load size**: 220 lines
- **Difficulty**: Beginner
- **Related**: `02-dilepton-quark-pair-prod.m` for different process

### Query: "How do I handle Drell-Yan processes?"
- **Route to**: `02-dilepton-quark-pair-prod.m`
- **Why**: Quark annihilation, s-channel
- **Load size**: Varies
- **Difficulty**: Intermediate
- **Use case**: Collider physics

### Query: "I need gluon-gluon scattering"
- **Route to**: `07-gluon-gluon-elastic.m`
- **Why**: Pure Yang-Mills, complex color
- **Load size**: Varies
- **Difficulty**: Intermediate
- **Related**: `01-quark-gluon-scattering.m` for simpler case first

### Query: "How does QCD renormalization work?"
- **Route to**: `30-qcd-1loop-renormalization.m`
- **Why**: Systematic renormalization with counter-terms
- **Load size**: Varies
- **Difficulty**: Advanced
- **Related**: `28-29` for self-energy examples first

### Query: "I need 2-loop QCD calculations"
- **Route to**: `34-gluon-2loop-self-energy.m`
- **Why**: 2-loop structure example
- **Load size**: Varies
- **Difficulty**: Advanced
- **Prerequisites**: `28-30` first

### Query: "What about ghost fields?"
- **Route to**: `01-quark-gluon-scattering-tree.m` or `31-ghost-propagators.m`
- **Why**: Ghost contributions in gauge fixing
- **Load size**: Varies
- **Difficulty**: Advanced
- **Related**: Color algebra basics first

### Query: "How do I handle color flow?"
- **Route to**: `01-quark-gluon-scattering-tree.m`
- **Why**: Explicit color flow through diagram
- **Load size**: 220 lines
- **Difficulty**: Beginner
- **Next**: `07-gluon-gluon-elastic.m` for complex color

---

## Keywords → File Mapping

| Keyword | File | Load Lines | Difficulty | Process |
|---------|------|-----------|------------|---------|
| quark-gluon | 01 | 220 | Beginner | q+g → q+g |
| qg | 01 | 220 | Beginner | q+g → q+g |
| color algebra | 01,07 | Varies | Beginner | Various |
| color | 01,07,31 | Varies | Beginner | Various |
| sun | 01,07 | Varies | Beginner | Various |
| tree-level | 01,02,07 | ~200 | Beginner | Various |
| tree | 01,02,07 | ~200 | Beginner | Various |
| drell-yan | 02 | Varies | Intermediate | q+qbar → l+l |
| dilepton | 02 | Varies | Intermediate | Pair creation |
| quark pair | 02 | Varies | Intermediate | q+qbar creation |
| gluon-gluon | 07 | Varies | Intermediate | g+g scattering |
| gg | 07 | Varies | Intermediate | g+g scattering |
| yang-mills | 07 | Varies | Intermediate | Pure gauge |
| self-energy | 28,29 | Varies | Intermediate | Loop corrections |
| gluon | 28 | Varies | Intermediate | g self-energy |
| quark | 29 | Varies | Intermediate | q self-energy |
| running coupling | 28,30 | Varies | Advanced | α_s running |
| beta function | 28,30 | Varies | Advanced | β-function |
| 1-loop | 28,29,30 | Varies | Intermediate | Loop calc |
| renormalization | 30 | Varies | Advanced | QCD renorm |
| counter-term | 30 | Varies | Advanced | CT structures |
| ghost | 31 | Varies | Advanced | Ghost fields |
| 2-loop | 34 | Varies | Advanced | 2-loop calc |
| amplitude | 01-34 | Various | Beginner | General |

---

## Learning Path Recommendations

### Path 1: Beginner QCD (No Loops)
1. `01-quark-gluon-scattering-tree.m` (220 lines, canonical)
2. `02-dilepton-quark-pair-prod.m` (varies lines, simpler color)
3. `07-gluon-gluon-elastic.m` (varies, complex color)

**Total**: ~500+ lines of tree-level QCD

### Path 2: QCD with Color Algebra
1. `01-quark-gluon-scattering-tree.m` (color basics)
2. `07-gluon-gluon-elastic.m` (complex color)
3. `31-ghost-propagators.m` (gauge fixing & ghosts)

**Total**: ~600+ lines focused on color structure

### Path 3: QCD with 1-Loop
1. `01-quark-gluon-scattering-tree.m` (tree setup)
2. `28-gluon-self-energy.m` (gluon 1-loop)
3. `29-quark-self-energy.m` (quark 1-loop)
4. `30-qcd-1loop-renormalization.m` (renormalization)

**Total**: ~900+ lines with loop calculations

### Path 4: Advanced QCD
1. `28-gluon-self-energy.m` (gluon loop)
2. `29-quark-self-energy.m` (quark loop)
3. `30-qcd-1loop-renormalization.m` (renormalization)
4. `34-gluon-2loop-self-energy.m` (2-loop structure)

**Total**: ~1000+ lines for advanced topics

---

## Query Resolution Strategy

### Step 1: Extract Keywords
When user asks about QCD, identify:
- Process: "quark-gluon", "drell-yan", "gluon-gluon"
- Color: "color algebra", "SU(3)", "color flow", "ghost"
- Loop level: "tree-level", "1-loop", "2-loop"
- Technique: "running coupling", "renormalization", "beta function"

### Step 2: Match to File
Use keyword → file mapping above

### Step 3: Provide Info
Return:
- Filename
- Title
- Line count
- Difficulty level
- Related examples (for learning paths)

### Step 4: Load Selected File
User chooses → Load ONLY that file

---

## Common Follow-Up Questions

**After viewing 01-quark-gluon-scattering-tree.m:**
- "More complex color?" → `07-gluon-gluon-elastic.m`
- "Different process?" → `02-dilepton-quark-pair-prod.m`
- "Add loops?" → `28-gluon-self-energy.m` or `29-quark-self-energy.m`

**After viewing 28-gluon-self-energy.m:**
- "Quark version?" → `29-quark-self-energy.m`
- "Renormalization?" → `30-qcd-1loop-renormalization.m`
- "2-loop?" → `34-gluon-2loop-self-energy.m`

**After viewing 30-qcd-1loop-renormalization.m:**
- "Beta function details?" → Read CURATORS_GUIDE.md (renormalization section)
- "2-loop?" → `34-gluon-2loop-self-energy.m`

---

## Process Matrix

| Process | Tree | 1-Loop | 2-Loop | Example Files |
|---------|------|--------|--------|---|
| q+g → q+g (scattering) | ✓ | ✓ | ✓ | 01, 23, 28 |
| q+qbar → l+l (Drell-Yan) | ✓ | ✓ | ✓ | 02, 24, 29 |
| g+g → g+g (elastic) | ✓ | ✓ | ✓ | 07, 25, 34 |
| q+q → q+q | ✓ | ✓ | - | 03, 26 |
| g self-energy | - | ✓ | ✓ | 28, 34 |
| q self-energy | - | ✓ | ✓ | 29, 32 |
| Vertex correction | - | ✓ | ✓ | Various 1-loop |
| Box diagram | - | ✓ | ✓ | Various 1-loop |
| Ghost contributions | ✓ | ✓ | ✓ | 31 |
| Renormalization | - | ✓ | ✓ | 30 |
| Beta function | - | ✓ | ✓ | 28, 30 |

---

## Color Structure Coverage

| Structure | File | Complexity | Use Case |
|-----------|------|-----------|----------|
| Simple SU(3) | 01, 02 | Basic | q-g, dilepton |
| Complex SU(3) | 07 | Advanced | g-g with many flows |
| Ghost fields | 31 | Advanced | Gauge fixing |
| Color flow | 01, 07 | Beginner+ | Amplitude structure |
| SUNF algebra | 01, 07 | Beginner+ | Color calculations |

---

## File Statistics

| File | Lines | Process | Loop Level | Difficulty | Color Level |
|------|-------|---------|-----------|------------|-------------|
| 01 | 220 | q+g → q+g | Tree | Beginner | Basic |
| 02 | Varies | Drell-Yan | Tree | Intermediate | Simple |
| 07 | Varies | g+g → g+g | Tree | Intermediate | Complex |
| 28 | Varies | g self-energy | 1-loop | Intermediate | Advanced |
| 29 | Varies | q self-energy | 1-loop | Intermediate | Advanced |
| 30 | Varies | Renormalization | 1-loop | Advanced | - |
| 31 | Varies | Ghost prop | 1-loop+ | Advanced | - |
| 34 | Varies | g 2-loop | 2-loop | Advanced | - |

**Total**: 34 QCD examples covering tree, 1-loop, 2-loop processes

---

## See Also

- **CURATORS_GUIDE.md** - Detailed physics problem mapping & color algebra
- **INDEX.json** - Searchable metadata with keywords & topics
- **examples/** - All 34 QCD example files

---

**Last Updated**: 2026-05-15
