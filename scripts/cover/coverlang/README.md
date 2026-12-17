# coverlang
Python parser for CoVer's contract language, **generated** from CoVerLang's grammar
(`external/CoVerLang/Grammars/ContractLexer.g4`, `ContractParser.g4`, revision `57ed46f`)
with the ANTLR tool shipped in CoVerLang (`Externals/antlr-4.13.2-complete.jar`).

Don't edit these files. To regenerate (needs Java): `make coverlang-parser`.
Runtime in the container: `python3 -m pip install antlr4-python3-runtime==4.13.2`.
Used by `scripts/cover/until_functions.py`.