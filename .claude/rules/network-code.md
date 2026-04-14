---
paths:
  - "Server/**"
  - "Share/**"
  - "**/Net*"
  - "**/Message*"
  - "**/Actor*"
---

# Network Code Rules

## Server Authority
- Server is the single source of truth for all game state
- Client sends **intent** (I want to move/attack/use), server **validates and executes**
- Client shows predicted result immediately, corrects if server disagrees
- Never trust client-reported damage, position, or state changes

## Message Design
- Keep messages small: only send delta, not full state
- Version messages for backward compatibility during hot-update
- Rate-limit client messages (e.g., max 20 move messages/second)
- Validate all incoming message fields server-side

## KCP Best Practices
- Use KCP for real-time gameplay (movement, combat)
- Use TCP for non-time-critical operations (chat, inventory)
- Configure KCP: nodelay=1, interval=10, resend=2, nc=1 for low latency

## AOI (Area of Interest)
- Nine-grid algorithm for player visibility
- Only broadcast to players in the same or adjacent grid cells
- Enter/Leave/Move events scoped by AOI
- Grid cell size tuned to visibility range (e.g., 100m cells)

## Anti-Cheat at Network Level
- Server-side movement validation (max speed check)
- Server-side cooldown enforcement
- Sequence number for replay attack prevention
