# Repository guidance

## Project context

Posejdon is a prototype exploring an AI assistant for aquarium owners.
The product direction and requirements are still being discussed; do not treat
ideas in the product documents as approved implementation scope.

## Project scope

Posejdon is a hackathon project. Make sure all features are within the bounds of a vertical slice MVP. Not every edge case needs to be accounted for, focus on core functionality of the project.

## Working in this repository

- Read [the documentation index](docs/README.md) and relevant product documents
  before making product-facing changes.
- Keep implementation choices aligned with the user value and assumptions
  described in the user stories. Raise conflicts or unvalidated assumptions
  instead of silently turning them into requirements.
- Update product documentation when a code change materially changes a
  discussed capability, user outcome, or limitation.
- For aquarium health and water-quality guidance, present AI output as
  uncertain decision support, not a diagnosis or substitute for a qualified
  aquatic veterinarian. Make the evidence and uncertainty clear, and avoid
  unsafe treatment or dosing instructions.
- Prefer small, focused changes that fit the current project structure. Run
  the narrowest relevant checks available and report any validation limits.
