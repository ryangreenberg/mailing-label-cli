# mailing-label-cli

`mailing-label-cli` generates PDFs for printing on labels. It can output the same content on each label or do a data merge ("mail merge") to output unique labels.

This CLI is a simple Ruby program that generates PDFs directly using the [Prawn](https://github.com/prawnpdf/prawn) library. You can adapt it for your own purposes by copying a single file.

## Usage

Run `bin/make-labels --help` for information on various options.

By default, `make-labels` will generate a debug sheet for the current template that can be printed and used to check the measurements.

Use `--template` to specify the output template to use.

To generate a PDF the same text content on each label, use `--content`.

To generate a PDF where each label's content comes from a TSV data source, use `--merge-data` with the input file path. Use `--format` to reference columns in the data. For example, use `%street` to output a column with the header `street`.

You can use Prawn inline styles in your format string, like `<font size='8'>Small</font>`. See "text/inline.rb" in the [Prawn manual](https://prawnpdf.org/manual.pdf) for information about supported formatting.

## HTML labels

`bin/make-html-labels` takes the same options as `make-labels` but writes a single self-contained HTML file that you print from a browser. Label content is HTML and can be styled with CSS, which is more flexible than Prawn's inline formatting. It uses only the Ruby standard library.

```sh
bin/make-html-labels \
    --merge-data addresses.tsv \
    --css style.css \
    --format '<div class="name">%name</div><div>%address</div><div>%city, %state %zip</div>'
```

- The page layout is generated from the same templates as `make-labels`, so `--template` works the same way.
- `--format` and `--content` are HTML. Values from the merge data are escaped. Elements that end up empty, like a country line on domestic addresses, are hidden.
- `--css FILE` adds your own stylesheet. `--font NAME:PATH` embeds a font you can reference with `font-family`.
- Content that is too big for its label is scaled down to fit (to 70% at most). When viewing the file in a browser, shrunk labels are outlined in orange and labels that still overflow are outlined in red. The outlines are not printed.
- Print at 100% scale with margins set to "None". Or use `--output labels.pdf` to have headless Chrome write a PDF (set `CHROME` if it can't be found).

Run `bin/make-html-labels --help` for all options.

## Examples
Each directory in `./examples` contains `run.sh` with a sample invocation of `make-labels`.

Run `bin/examples` to generate the output of all examples. To run a single example, `cd` to that directory, add the `bin` directory to the path, and run `run.sh`:

```sh
cd examples/debug
PATH="../../bin:$PATH" ./run.sh
```

## Related Software

- [WeasyPrint](https://pypi.org/project/weasyprint/). "WeasyPrint is a smart solution helping web developers to create PDF documents. It turns simple HTML pages into gorgeous statistical reports, invoices, tickets…"
- [Label Nation](https://code.librehq.com/kfogel/labelnation). "LabelNation is a command-line program for making labels: address labels, business cards, or anything else involving regularly-arranged rectangles on a printer-ready sheet"

## Acknowledgements

Some of the code in this tool is adapted from [prawn-labels](https://github.com/jordanbyron/prawn-labels).
