#!/bin/bash

# Check if ImageMagick is installed
# if ! command -v convert &> /dev/null; then
if ! command -v magick &> /dev/null; then
    echo "Error: ImageMagick is not installed. Please install ImageMagick and try again."
    exit 1
fi

# Default values
BLUR_RADIUS="0x3"
DIM_FACTOR="75"
OUTPUT=""

# Function to display usage
usage() {
    echo "Usage: $0 [-b blur_radius] [-d dim_factor] [-o output] input_image"
    echo "  -b  Set blur radius (default: 0x5)"
    echo "  -d  Set dim factor in percentage (default: 50)"
    echo "  -o  Specify the output (default: blurdim_<input>)"
    exit 1
}

# Parse options
while getopts "b:d:o:" opt; do
    case ${opt} in
        b) BLUR_RADIUS=$OPTARG ;;
        d) DIM_FACTOR=$OPTARG ;;
        o) OUTPUT=$OPTARG ;;
        *) usage ;;
    esac
done

shift $((OPTIND - 1))

INPUT=$1


if [ -z "$OUTPUT" ]; then
    OUTPUT="${INPUT%/*}/blurdim_${INPUT##*/}"
fi

# Apply blur and dimming
    # -scale 10% \
    # -resize 1000% \
magick "$INPUT" \
    -blur "$BLUR_RADIUS" \
    -fill black -colorize "$DIM_FACTOR" \
    "$OUTPUT"

echo "Image has been converted and saved as $OUTPUT"
