# rules_cdk8s smoke

this example project can be used for reference and is also used in presubmits.

some notes:
- `package.json` is not required to use `rules_cdk8s`; instead, it is helpful for your IDE.
- external dependencies are allowed; use [rules_js](https://github.com/aspect-build/rules_js) dependency format. cdk8s from npm is auto-included.
