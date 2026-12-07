# Animal shelter database

From `cpsc304_project`, run `npm ci`. In an empty Oracle schema, run `tableinit.sql` followed by `datainit.sql` in SQLcl or SQL*Plus to create the tables and load the sample data.

For React development, run `npm --prefix frontend start` alongside the backend. Set `SHELTER_BACKEND_URL` on the frontend process if the backend uses a different port.

The React and basic browser interfaces can list and add animals. An insert must reference an existing shelter and, when supplied, an existing foster. The API is available under `/api`.
