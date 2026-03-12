KDIR ?= /lib/modules/$(shell uname -r)/build
export KBUILD_EXTMOD := $(realpath $(dir $(lastword $(MAKEFILE_LIST))))
export KBUILD_EXTMOD_OUTPUT := $(KBUILD_EXTMOD)/build
include $(KDIR)/Makefile