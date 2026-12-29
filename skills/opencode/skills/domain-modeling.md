---
name: domain-modeling
description: Model the domain to clarify scope, entities, relationships, and constraints. Use when the wayfinder map needs to surface the domain structure that a decision or spec depends on.
disable-model-invocation: true
---

Map the domain structure that a decision, spec, or change depends on. This skill surfaces:

- **Key entities** and their properties in the problem space
- **Relationships** between entities (who references whom, what triggers what)
- **Constraints** and business rules that shape valid options
- **Boundaries** of the domain (what's in vs. out of scope)

**When to use it:**

- At the start of a wayfinder effort (called alongside "grilling" to name the destination)
- When the fog of war section of the map feels too vague — domain modeling sharpens it
- Before prototyping, to ensure the artifact respects the domain shape
- When a decision feels "off" and you suspect it's because the domain isn't well understood

**How to run a round:**

1. Identify the core entity or concept the decision hinges on.
2. List its essential properties / attributes.
3. Trace relationships to other entities (aggregation, composition, association).
4. Surface invariants / business rules that constrain valid states.
5. Document what's deliberately out of scope for the domain.

**Output format:**
A structured domain model — typically a tree or graph description — that the wayfinder map's "Notes" section can reference. The model should be concise enough to fit in a few paragraphs but complete enough that a prototyping or implementation ticket can reason about it without constantly asking the user.

**Example:**

```text
Domain: Order Management

- **Order**: id, status, total, customer_id, created_at
  - *Relationships*: belongs to Customer (one-to-many), has many OrderLines (one-to-many)
  - *Invariants*: total = sum of OrderLine prices; status transitions: pending → confirmed → shipped → delivered → cancelled

- **Customer**: id, name, email, tier
  - *Relationships*: has many Orders (one-to-many)

- **OrderLine**: id, order_id, product_id, quantity, unit_price
  - *Constraints*: quantity > 0; unit_price > 0
```

**Integration with wayfinder:**

- The "Destination" section of the map should reference the domain model.
- "Not yet specified" entries that relate to entity definition, relationship clarity, or constraint discovery should be graduated into domain-modeling tickets.
- When closing a ticket, append a context pointer to the domain model in the map's "Decisions so far".
