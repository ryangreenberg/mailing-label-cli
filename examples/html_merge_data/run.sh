#!/bin/bash

set -eou pipefail

make-html-labels \
    --merge-data addresses.tsv \
    --css style.css \
    --format '<div class="name">%Name</div><div class="street">%Street</div><div class="city">%City, %State %Zip</div><div class="country">%Country</div>'
