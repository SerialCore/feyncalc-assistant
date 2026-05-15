# Tools Skill - Query Routing Guide

**Quick reference for routing user queries to specific examples in the Tools Skill.**

---

## Quick Routes for Common Questions

### Query: "How do I use LoopTools for 1-loop?"
- **Route to**: `02-LoopTools-1loop-integrals.m`
- **Why**: Complete LoopTools workflow, all integral types
- **Load size**: 180 lines
- **Difficulty**: Beginner
- **Use case**: Fast numerical 1-loop evaluation
- **Performance**: Excellent for quick calculations

### Query: "How do I reduce multi-loop integrals with FIRE?"
- **Route to**: `01-FIRE-ibp-reduction.m`
- **Why**: Full IBP workflow, topology to Master Integrals
- **Load size**: 200 lines
- **Difficulty**: Intermediate
- **Use case**: 2-3 loop calculations
- **Reference**: See `/references/FIRE_REFERENCE.md`

### Query: "What are Master Integrals?"
- **Route to**: `03-master-integral-topologies.m`
- **Why**: Topology classification and structure
- **Load size**: Varies
- **Difficulty**: Beginner
- **Related**: `01-FIRE-ibp-reduction.m` for reduction process

### Query: "How do I verify tensor decomposition?"
- **Route to**: `05-verify-tid-oneloop.m` (1-loop)
- **Why**: Simple TID verification at 1-loop
- **Load size**: Varies
- **Or**: `06-verify-tid-twoloop.m` (2-loop, more complex)
- **Or**: `07-verify-tid-threeloop.m` (3-loop)

### Query: "Show me a complex real-world calculation"
- **Route to**: `08-ew-higgs-decay.m`
- **Why**: Combines multiple tools, complete workflow
- **Complexity**: Advanced
- **Load size**: Varies
- **Combines**: LoopTools, FIRE, Package-X

### Query: "How do I use Kira for loop reduction?"
- **Route to**: `04-Kira-advanced-reduction.m`
- **Why**: Advanced reduction algorithms beyond FIRE
- **Load size**: Varies
- **Difficulty**: Advanced
- **Use case**: Complex multi-loop topologies
- **Speed**: Optimized for performance

### Query: "Can I use numerical methods instead of symbolic?"
- **Route to**: Check FIESTA tools or numerical integration
- **Why**: When symbolic reduction becomes slow/complex
- **Use case**: High-precision numerical results

### Query: "Which tool should I use for my problem?"
- **Route to**: See **Tool Selection Decision Tree** below
- **Why**: Depends on loop level, topology complexity, desired output

---

## Tool Selection Decision Tree

```
What's your loop level?
│
├─ 1-loop
│  ├─ Need exact symbolic? → LoopTools (02)
│  ├─ Need numerical precision? → LoopTools or FIESTA
│  └─ Need to verify? → TID (05)
│
├─ 2-3 loop
│  ├─ Need IBP reduction? → FIRE (01)
│  ├─ Need advanced algo? → Kira (04)
│  ├─ Need numerical? → FIESTA
│  └─ Need to verify? → TID (06)
│
├─ 3+ loop (complex)
│  ├─ Multi-scale topology? → FIRE (01) → Kira (04)
│  ├─ Verify reduction? → TID (07)
│  └─ High complexity? → Kira (04)
│
└─ Real problem?
   └─ See 08-ew-higgs-decay.m for full workflow
```

---

## Keywords → File Mapping

| Keyword | File | Load Lines | Difficulty | Tool |
|---------|------|-----------|------------|------|
| looptools | 02 | 180 | Beginner | LoopTools |
| 1-loop integral | 02 | 180 | Beginner | LoopTools |
| numerical | 02 | 180 | Beginner | LoopTools |
| fire | 01 | 200 | Intermediate | FIRE |
| ibp | 01 | 200 | Intermediate | FIRE |
| reduction | 01,04 | Varies | Intermediate | FIRE/Kira |
| master integral | 03 | Varies | Beginner | General |
| topology | 03 | Varies | Beginner | General |
| tensor | 05,06,07 | Varies | Intermediate | TID |
| tid | 05,06,07 | Varies | Intermediate | TID |
| verify | 05,06,07 | Varies | Beginner | TID |
| kira | 04 | Varies | Advanced | Kira |
| algorithm | 04 | Varies | Advanced | Kira |
| fiesta | Related | Varies | Intermediate | FIESTA |
| numerical evaluation | Related | Varies | Intermediate | FIESTA |
| package-x | 08 | Varies | Advanced | Package-X |
| higgs | 08 | Varies | Advanced | Multi-tool |
| loop | 01-08 | Various | Beginner+ | General |
| amplitude | 01-08 | Various | Beginner+ | General |

---

## Learning Path Recommendations

### Path 1: Beginner (1-Loop Evaluation)
1. `02-LoopTools-1loop-integrals.m` (180 lines, basic 1-loop)
2. `03-master-integral-topologies.m` (varies, understand topology)
3. `05-verify-tid-oneloop.m` (varies, verification)

**Total**: ~400+ lines for 1-loop evaluation

### Path 2: Multi-Loop Reduction
1. `01-FIRE-ibp-reduction.m` (200 lines, IBP basics)
2. `03-master-integral-topologies.m` (topology structure)
3. `06-verify-tid-twoloop.m` (2-loop verification)

**Total**: ~500+ lines for 2-loop reduction

### Path 3: Advanced Reduction
1. `01-FIRE-ibp-reduction.m` (FIRE basics)
2. `04-Kira-advanced-reduction.m` (advanced algorithms)
3. `07-verify-tid-threeloop.m` (3-loop verification)

**Total**: ~600+ lines for advanced techniques

### Path 4: Production Workflow
1. `01-FIRE-ibp-reduction.m` (reduction strategy)
2. `02-LoopTools-1loop-integrals.m` (1-loop evaluation)
3. `04-Kira-advanced-reduction.m` (complex topologies)
4. `08-ew-higgs-decay.m` (complete workflow)

**Total**: ~1000+ lines for real-world calculations

---

## Query Resolution Strategy

### Step 1: Extract Keywords
When user asks about tools, identify:
- Tool: "looptools", "fire", "kira", "fiesta", "package-x"
- Task: "reduction", "evaluation", "verification", "topology"
- Loop level: "1-loop", "2-loop", "3-loop", "multi-loop"
- Method: "ibp", "tensor decomposition", "numerical"

### Step 2: Match to File
Use keyword → file mapping and decision tree above

### Step 3: Provide Info
Return:
- Filename
- Title
- Line count
- Difficulty level
- Tool coverage
- Related examples

### Step 4: Load Selected File
User chooses → Load ONLY that file

---

## Common Follow-Up Questions

**After viewing 02-LoopTools-1loop-integrals.m:**
- "How do I reduce multi-loop?" → `01-FIRE-ibp-reduction.m`
- "Understand topology first?" → `03-master-integral-topologies.m`
- "Need to verify?" → `05-verify-tid-oneloop.m`

**After viewing 01-FIRE-ibp-reduction.m:**
- "What are topologies?" → `03-master-integral-topologies.m`
- "Verify this?" → `06-verify-tid-twoloop.m`
- "Advanced algorithm?" → `04-Kira-advanced-reduction.m`
- **Reference**: Check `/references/FIRE_REFERENCE.md` for FIRE details

**After viewing 04-Kira-advanced-reduction.m:**
- "Back to basics?" → `01-FIRE-ibp-reduction.m`
- "Real application?" → `08-ew-higgs-decay.m`
- "3-loop verification?" → `07-verify-tid-threeloop.m`

---

## Tool Coverage Matrix

| Tool | Purpose | Loop Level | Difficulty | Example |
|------|---------|-----------|------------|---------|
| LoopTools | Numerical 1-loop | 1-loop | Beginner | 02 |
| FIRE | Symbolic reduction | 2-3 loop | Intermediate | 01 |
| Kira | Advanced reduction | Multi-loop | Advanced | 04 |
| TID | Tensor verification | 1-3 loop | Intermediate | 05,06,07 |
| FIESTA | Numerical eval | Multi-loop | Advanced | Related |
| Package-X | Automated calc | Multi-tool | Advanced | 08 |

---

## File Statistics

| File | Tool(s) | Loop Level | Lines | Difficulty |
|------|---------|-----------|-------|------------|
| 01 | FIRE | 2-3 loop | 200 | Intermediate |
| 02 | LoopTools | 1-loop | 180 | Beginner |
| 03 | General | - | Varies | Beginner |
| 04 | Kira | Multi-loop | Varies | Advanced |
| 05 | TID | 1-loop | Varies | Intermediate |
| 06 | TID | 2-loop | Varies | Intermediate |
| 07 | TID | 3-loop | Varies | Advanced |
| 08 | Multi | Various | Varies | Advanced |

**Total**: 8 tools examples covering 1-loop to 3-loop calculations

---

## Tool References

For detailed tool documentation, see:
- **FIRE_REFERENCE.md** - IBP reduction guide (167 lines)
- **LOOPTOOLS_REFERENCE.md** - 1-loop integral guide (156 lines)

Both in `/references/` directory

---

## Performance Comparison

| Tool | Speed | Accuracy | Complexity | Best For |
|------|-------|----------|-----------|----------|
| LoopTools | ⚡⚡⚡ Fast | High | Low | Quick 1-loop |
| FIRE | ⚡⚡ Medium | Very High | Medium | 2-3 loop |
| Kira | ⚡⚡ Medium | Very High | High | Complex topology |
| TID | ⚡ Slow | Verification | Medium | Verification |
| FIESTA | ⚡⚡ Medium | Numerical | High | Numerical eval |
| Package-X | ⚡ Slow | Automated | Low | Automation |

---

## See Also

- **CURATORS_GUIDE.md** - Tool selection decision tree & detailed guide
- **INDEX.json** - Searchable metadata with keywords & topics
- **examples/** - All 8 tools example files
- **references/FIRE_REFERENCE.md** - FIRE IBP guide
- **references/LOOPTOOLS_REFERENCE.md** - LoopTools 1-loop guide

---

**Last Updated**: 2026-05-15
