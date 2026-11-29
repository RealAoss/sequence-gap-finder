# Sequence Gap Finder

Identify missing integer ranges between recorded sequence numbers.

## Run

In Windows PowerShell 5.1 or PowerShell 7+ (both verified), run `./run.ps1 -InputFile ./example.txt`. Pass `-OutputFile ./result.txt` to save to a new file. Existing output files are protected.

## Example

Integers separated by commas or whitespace. The bundled example output includes:

```text
103 to 104
106 to 107
```

Ranges are printed as `A to B` (for example `-4 to -3`). When every input number has the same zero-padded width (`001, 003`), missing numbers keep that width (`002`).

## Limitations

Input records are read from a UTF-8 text file. Blank lines are skipped.

## Development

See [CONTRIBUTING.md](CONTRIBUTING.md) for checks and [CHANGELOG.md](CHANGELOG.md) for changes.

## License

[MIT License](LICENSE). Copyright (c) 2026 sequence-gap-finder contributors.
