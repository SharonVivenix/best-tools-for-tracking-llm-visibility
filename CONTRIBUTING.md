# Contributing

The most useful contribution is a corrected plan fact with a link to the vendor page that shows it.

## Change the data, then regenerate

1. Edit `tools.csv`. One row per tool, entry plan only, 14 comma separated fields, no commas inside a field.
2. Allowed values: `collection` is interface, api, mixed or unpublished. `refresh` is daily, weekly, on demand or unpublished. `action` is report, briefs, content, execution, crawler or data.
3. Leave a field empty or `unpublished` when the vendor does not say. Do not guess.
4. Run `sh validate.sh`, `./render.sh --write`, then `sh tests/run.sh`.
5. Open a pull request and include the vendor link.

## Accepted

* Price, plan, engine, refresh or collection changes with a source link.
* A new tool whose pricing page lets the entry plan columns be filled in.

## Not accepted

* Affiliate or tracking links.
* Review scores and star ratings.
* Currency conversion. Keep the currency the vendor publishes.
