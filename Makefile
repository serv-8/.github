# SPDX-FileCopyrightText: Copyright Logically Magic Inc. <hello@logicallymagic.com>
# SPDX-FileCopyrightText: Copyright Hamid Jahanzad <Hamid@Jahanzad.com>
# SPDX-FileCopyrightText: Copyright Contributors to the Serv8
# SPDX-License-Identifier: Apache-2.0

# Makefile - serv-8/.github (the organisation profile repo)
#
# This repository carries no buildable code. It exists so GitHub renders
# profile/README.md on the organisation page, and so the org owns one place for
# the shared dependabot config and the group CI lane.
#
# `make help` is not decoration here: the shared docs-group lane validates this
# repository by running `make -n help`, so a repo without this file fails CI
# before it validates anything else. The targets below are the two checks worth
# running locally on a profile change.

SHELL := /bin/bash

PROFILE := profile/README.md

.PHONY: help check links clean

help: ## Show this help
	@echo "serv-8/.github (organisation profile)"
	@grep -E '^[a-z-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-10s\033[0m %s\n", $$1, $$2}'

check: ## Validate the profile and the workflow files
	@test -f $(PROFILE) || { echo "$(PROFILE) is missing - GitHub renders nothing without it"; exit 1; }
	@test -s $(PROFILE) || { echo "$(PROFILE) is empty"; exit 1; }
	@test -e .github/workflows/ci.yml || { echo "the CI caller is missing"; exit 1; }
	@test -e .github/dependabot.yml || { echo "the dependabot config is missing"; exit 1; }
	@test -e LICENSE || { echo "LICENSE is missing"; exit 1; }
	@test -e NOTICE || { echo "NOTICE is missing"; exit 1; }
	@echo "profile: present, $$(wc -l < $(PROFILE)) lines"
	@echo "repo: workflow, dependabot, licence, notice - all present"

links: ## Report relative links in the profile that point at nothing
	@found=0; \
	for target in $$(grep -oP '\]\(\K[^)h#][^)]*' $(PROFILE)); do \
		if [ ! -e "$$target" ]; then echo "dangling: $$target"; found=1; fi; \
	done; \
	test $$found -eq 0 && echo "links: every relative link resolves"

clean: ## No build artefacts - this repo has none
	@rm -rf .tmp
