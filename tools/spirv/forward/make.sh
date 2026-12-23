#!/bin/sh
# make the module the forward pointer test collects.
#
# run by hand from anywhere: sh tools/spirv/forward/make.sh. the build never
# runs this. needs spirv-as.
set -e
cd "$(dirname "$0")"
spirv-as --target-env spv1.5 forward.spvasm -o forward.spv
