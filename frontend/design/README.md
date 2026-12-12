# Design

The tokens and general rules are in `guides/frontend.md`. This product's specifics:

- **Calm admin:** neutral surfaces; status colours for the campaign states (draft grey,
  scheduled blue, sending animated accent, sent green, paused amber) always with a label.
- **Numbers:**
  - rates with one decimal and the absolute counts in a tooltip;
  - "opens" labelled "≈" with an info tooltip about privacy protection.
- **Send button:**
  - a confirmation dialog stating the audience size and the from address;
  - typing the count for audiences > 10,000.
- **Public pages:**
  - the sender's logo and colours;
  - very simple and fast;
  - readable without JavaScript;
  - the unsubscribe confirmation is kind, with an undo.
