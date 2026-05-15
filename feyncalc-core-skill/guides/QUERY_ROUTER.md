# Core Skill - Query Routing Guide

**Quick reference for routing user queries to specific examples in the Core Skill.**

---

## Quick Routes for Common Questions

### Query: "How do I do 4-vector algebra?"
- **Route to**: `01-lorentz-vectors-metrics.m`
- **Why**: Covers FVD, SPD, scalar products, contractions
- **Load size**: 191 lines
- **Difficulty**: Beginner
- **Related**: `03-kinematics-setup.m` for full workflow

### Query: "How do I compute Dirac traces?"
- **Route to**: `02-dirac-spinors.m`
- **Why**: Full coverage of DiracMatrix, Spinor, DiracTrace
- **Load size**: 228 lines
- **Difficulty**: Beginner
- **Related**: `01-lorentz-vectors-metrics.m` for indices first

### Query: "How do I set up kinematics for a process?"
- **Route to**: `03-kinematics-setup.m`
- **Why**: Mandelstam setup, on-shell conditions, constraints
- **Load size**: 263 lines
- **Difficulty**: Intermediate
- **Related**: `01-lorentz-vectors-metrics.m` basics first

### Query: "What are FeynCalc's internal structures?"
- **Route to**: `04-data-structures.m`
- **Why**: LorentzIndex, CartesianIndex, SUNIndex, FeynAmpDenominator
- **Load size**: 276 lines
- **Difficulty**: Beginner
- **Related**: `01-02-03` as prerequisites

### Query: "How do I do a 1-loop calculation?"
- **Route to**: `05-phi4-oneloop-basic.m` (scalar) or `07-yukawa-renormalization.m` (fermion)
- **Why**: Both show 1-loop structure
- **Load sizes**: 169-304 lines
- **Difficulty**: Intermediate
- **Related**: `01-04` first

### Query: "How does renormalization work?"
- **Route to**: `06-phi3-renormalization.m` (introductory) → `07-yukawa-renormalization.m` (advanced)
- **Why**: Counter-terms, divergences, beta functions
- **Load sizes**: 229 + 304 lines
- **Difficulty**: Intermediate → Advanced
- **Related**: `05` for context

### Query: "What are Yukawa interactions?"
- **Route to**: `07-yukawa-renormalization.m`
- **Why**: Fermion-scalar coupling with renormalization
- **Load size**: 304 lines
- **Difficulty**: Intermediate
- **Related**: `06` for scalar version

### Query: "How do I use FeynRules?"
- **Route to**: `08-feynrules-integration.m`
- **Why**: Loading and using FeynRules models in FeynCalc
- **Load size**: 220 lines
- **Difficulty**: Advanced
- **Related**: `01-07` as fundamentals

---

## Keywords → File Mapping

| Keyword | File | Load Lines | Difficulty |
|---------|------|-----------|------------|
| 4-vector | 01 | 191 | Beginner |
| lorentz | 01 | 191 | Beginner |
| vector | 01 | 191 | Beginner |
| scalar product | 01 | 191 | Beginner |
| spinor | 02 | 228 | Beginner |
| dirac | 02 | 228 | Beginner |
| gamma matrix | 02 | 228 | Beginner |
| trace | 02 | 228 | Beginner |
| kinematics | 03 | 263 | Intermediate |
| mandelstam | 03 | 263 | Intermediate |
| on-shell | 03 | 263 | Intermediate |
| data structures | 04 | 276 | Beginner |
| index | 04 | 276 | Beginner |
| 1-loop | 05,07 | 169-304 | Intermediate |
| loop | 05,07 | 169-304 | Intermediate |
| renormalization | 06,07 | 229-304 | Intermediate |
| counter-term | 06,07 | 229-304 | Intermediate |
| beta function | 07 | 304 | Intermediate |
| yukawa | 07 | 304 | Intermediate |
| feynrules | 08 | 220 | Advanced |
| model | 08 | 220 | Advanced |

---

## Learning Path Recommendations

### Path 1: Absolute Beginner
1. `01-lorentz-vectors-metrics.m` (191 lines, 4-vector algebra)
2. `02-dirac-spinors.m` (228 lines, spinor algebra)
3. `04-data-structures.m` (276 lines, FeynCalc internals)
4. `03-kinematics-setup.m` (263 lines, process setup)

**Total**: ~960 lines of foundational knowledge

### Path 2: Loop Calculations
1. `01-lorentz-vectors-metrics.m` (basics)
2. `03-kinematics-setup.m` (setup)
3. `05-phi4-oneloop-basic.m` (scalar 1-loop)
4. `07-yukawa-renormalization.m` (fermion 1-loop + renormalization)

**Total**: ~960 lines focused on loops

### Path 3: Advanced User
1. `06-phi3-renormalization.m` (renormalization intro)
2. `07-yukawa-renormalization.m` (fermion renormalization)
3. `08-feynrules-integration.m` (model building)

**Total**: ~750 lines for advanced techniques

---

## Query Resolution Strategy

### Step 1: Extract Keywords
When user asks a question, identify key terms:
- Physics concepts: "lorentz", "dirac", "spinor", "trace"
- Calculations: "1-loop", "renormalization", "amplitude"
- Tools: "feynrules", "data structures", "kinematics"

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

**After viewing 01-lorentz-vectors-metrics.m:**
- "How do I extend this?" → `02-dirac-spinors.m`
- "What about indices?" → `04-data-structures.m`
- "How do I use this in a process?" → `03-kinematics-setup.m`

**After viewing 05-phi4-oneloop-basic.m or 07-yukawa-renormalization.m:**
- "How do I renormalize?" → `06-phi3-renormalization.m` or `07-yukawa-renormalization.m`
- "What's a simpler example?" → `01-lorentz-vectors-metrics.m`
- "How do I verify results?" → Read CURATORS_GUIDE.md (verification section)

---

## File Statistics

| File | Lines | Topics | Keywords |
|------|-------|--------|----------|
| 01 | 191 | Lorentz algebra, 4-vectors | 4: 4-vector, lorentz, vector, scalar-product |
| 02 | 228 | Dirac algebra, spinors | 5: spinor, dirac, gamma, trace, fermion |
| 03 | 263 | Kinematics, Mandelstam | 4: kinematics, mandelstam, on-shell, process |
| 04 | 276 | Data structures, indices | 3: data-structures, index, internal |
| 05 | 169 | Scalar 1-loop | 2: 1-loop, scalar |
| 06 | 229 | Renormalization | 3: renormalization, counter-term, divergence |
| 07 | 304 | Yukawa + renormalization | 5: yukawa, fermion, renormalization, beta, 1-loop |
| 08 | 220 | FeynRules integration | 3: feynrules, model, external |

**Total**: 1,880 lines across 8 files

---

## See Also

- **CURATORS_GUIDE.md** - Detailed physics problem mapping & learning guides
- **INDEX.json** - Searchable metadata with keywords & topics
- **examples/** - All example files

---

**Last Updated**: 2026-05-15
