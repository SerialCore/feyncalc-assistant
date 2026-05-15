# QED Skill - Query Routing Guide

**Quick reference for routing user queries to specific examples in the QED Skill.**

---

## Quick Routes for Common Questions

### Query: "I need a simple tree-level example"
- **Route to**: `01-Bhabha-tree-level.m`
- **Why**: Canonical QED example, all techniques shown
- **Load size**: 322 lines
- **Difficulty**: Beginner
- **Next step**: `03-electron-positron-elastic.m` for simpler variant

### Query: "How do I compute 1-loop amplitudes?"
- **Route to**: `02-Electron-self-energy-1loop.m`
- **Why**: Clean 1-loop structure, self-energy
- **Load size**: 263 lines
- **Difficulty**: Intermediate
- **Or**: `10-electron-1loop-elastic.m` (more complex, 412 lines)

### Query: "How do I handle vacuum polarization?"
- **Route to**: `16-photon-1loop-selfenergy.m`
- **Why**: Photon self-energy, running α
- **Load size**: Varies
- **Difficulty**: Intermediate
- **Related**: `02-Electron-self-energy-1loop.m` for 1-loop structure first

### Query: "I need to compute g-2 (muon/electron anomalous moment)"
- **Route to**: `14-photon-1loop-triangle.m`
- **Why**: Triangle topology, precision physics
- **Load size**: Varies
- **Difficulty**: Advanced
- **Related**: `02-Electron-self-energy-1loop.m` for 1-loop structure first

### Query: "How do I do Compton scattering?"
- **Route to**: `07-electron-photon-compton.m`
- **Why**: Classic QED process, two channels
- **Load size**: 113 lines
- **Difficulty**: Beginner
- **Related**: `01-Bhabha-tree-level.m` for full workflow

### Query: "I need 2-loop calculations"
- **Route to**: `20-electron-2loop-self-energy.m` or `21-photon-2loop-self-energy.m`
- **Why**: 2-loop structure examples
- **Load sizes**: Varies
- **Difficulty**: Advanced
- **Prerequisites**: `02` and `16` first

### Query: "How do I handle pair production?"
- **Route to**: `06-pair-production.m`
- **Why**: e+e- pair creation process
- **Load size**: Varies
- **Difficulty**: Intermediate
- **Related**: `01-Bhabha-tree-level.m` for amplitude techniques

### Query: "What about elastic scattering?"
- **Route to**: `03-electron-positron-elastic.m`
- **Why**: Simpler version of Bhabha
- **Load size**: 103 lines
- **Difficulty**: Beginner
- **Next**: `10-electron-1loop-elastic.m` for 1-loop version

---

## Keywords → File Mapping

| Keyword | File | Load Lines | Difficulty | Process |
|---------|------|-----------|------------|---------|
| bhabha | 01 | 322 | Beginner | e+e- → γγ |
| tree-level | 01,03,07 | ~200 | Beginner | Various |
| tree | 01,03,07 | ~200 | Beginner | Various |
| self-energy | 02,16 | Varies | Intermediate | e/γ self |
| electron | 02,10 | Varies | Intermediate | e processes |
| photon | 16,20 | Varies | Intermediate | γ processes |
| 1-loop | 02,10,14,16,20,21 | Varies | Intermediate | Loop calc |
| loop | 02,10,14,16,20,21 | Varies | Intermediate | Loop calc |
| vacuum polarization | 16 | Varies | Intermediate | γ self-energy |
| running alpha | 16 | Varies | Intermediate | Precision |
| compton | 07 | 113 | Beginner | e+γ scatter |
| scattering | 01,03,07,10 | ~200 | Beginner | Various |
| g-2 | 14 | Varies | Advanced | Precision |
| anomalous moment | 14 | Varies | Advanced | Precision |
| pair production | 06 | Varies | Intermediate | e+e- creation |
| 2-loop | 20,21 | Varies | Advanced | 2-loop calc |
| elastic | 03,10 | ~200 | Beginner | e+e- elastic |
| precision | 14,16 | Varies | Advanced | High precision |
| cross section | 01,03,07 | ~200 | Beginner | Kinematics |
| amplitude | 01-21 | Various | Beginner | General |

---

## Learning Path Recommendations

### Path 1: Beginner QED (No Loops)
1. `01-Bhabha-tree-level.m` (322 lines, canonical)
2. `03-electron-positron-elastic.m` (103 lines, simpler)
3. `07-electron-photon-compton.m` (113 lines, different process)

**Total**: ~540 lines of tree-level QED

### Path 2: QED with 1-Loop
1. `01-Bhabha-tree-level.m` (tree setup)
2. `02-Electron-self-energy-1loop.m` (basic 1-loop)
3. `10-electron-1loop-elastic.m` (1-loop Bhabha)
4. `16-photon-1loop-selfenergy.m` (vacuum polarization)

**Total**: ~1000 lines of QED with loops

### Path 3: Precision Physics
1. `02-Electron-self-energy-1loop.m` (basics)
2. `16-photon-1loop-selfenergy.m` (vacuum polarization)
3. `14-photon-1loop-triangle.m` (g-2 calculation)
4. `20-electron-2loop-self-energy.m` (2-loop)

**Total**: ~1200+ lines for precision calculations

---

## Query Resolution Strategy

### Step 1: Extract Keywords
When user asks about QED, identify:
- Process: "bhabha", "compton", "pair production", "elastic"
- Loop level: "tree-level", "1-loop", "2-loop"
- Precision: "g-2", "running alpha", "vacuum polarization"
- Particle: "electron", "photon", "muon"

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

**After viewing 01-Bhabha-tree-level.m:**
- "Simpler example?" → `03-electron-positron-elastic.m`
- "Different process?" → `07-electron-photon-compton.m`
- "How do I add loops?" → `10-electron-1loop-elastic.m`

**After viewing 02-Electron-self-energy-1loop.m:**
- "What about photons?" → `16-photon-1loop-selfenergy.m`
- "Higher precision?" → `14-photon-1loop-triangle.m` (g-2)
- "2-loops?" → `20-electron-2loop-self-energy.m`

**After viewing 16-photon-1loop-selfenergy.m:**
- "How does running work?" → Read CURATORS_GUIDE.md (running coupling)
- "2-loop version?" → `21-photon-2loop-self-energy.m`

---

## Process Matrix

| Process | Tree | 1-Loop | 2-Loop | Example Files |
|---------|------|--------|--------|---|
| e+e- → γγ (Bhabha) | ✓ | ✓ | ✓ | 01, 10, 20 |
| e+e- → 2γ (elastic) | ✓ | ✓ | - | 03, 10 |
| eγ → eγ (Compton) | ✓ | ✓ | - | 07, 11 |
| e+e- → e+e- (pair prod) | ✓ | ✓ | - | 06, 12 |
| γ → e+e- (pair prod) | ✓ | ✓ | - | Related to 06 |
| γ self-energy (vac pol) | - | ✓ | ✓ | 16, 21 |
| e self-energy | - | ✓ | ✓ | 02, 20 |
| Vertex correction | - | ✓ | ✓ | Various 1-loop |
| g-2 (triangle) | - | ✓ | - | 14 |

---

## File Statistics

| File | Lines | Process | Loop Level | Difficulty |
|------|-------|---------|-----------|------------|
| 01 | 322 | Bhabha | Tree | Beginner |
| 02 | 263 | e self-energy | 1-loop | Intermediate |
| 03 | 103 | e+e- elastic | Tree | Beginner |
| 04+ | Various | Various | Varies | Intermediate+ |
| 06 | Varies | Pair production | Tree | Intermediate |
| 07 | 113 | Compton | Tree | Beginner |
| 10 | 412 | Bhabha 1-loop | 1-loop | Intermediate |
| 14 | Varies | g-2 triangle | 1-loop | Advanced |
| 16 | Varies | Photon self-energy | 1-loop | Intermediate |
| 20 | Varies | Bhabha 2-loop | 2-loop | Advanced |
| 21 | Varies | Photon 2-loop | 2-loop | Advanced |

**Total**: 21 QED examples covering tree, 1-loop, and 2-loop processes

---

## See Also

- **CURATORS_GUIDE.md** - Detailed physics problem mapping & precision topics
- **INDEX.json** - Searchable metadata with keywords & topics
- **examples/** - All 21 QED example files

---

**Last Updated**: 2026-05-15
