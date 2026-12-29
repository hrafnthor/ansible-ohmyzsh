# Default behavior when running 'just' without input
default:
  @just --choose

# Runs molecule testing with inputs
test *INPUTS:
  @molecule test {{INPUTS}}

# Tests all scenarios
test-all:
  @just test --all

# Test only installation
test-install *EXTRA:
  @just test --scenario-name install {{EXTRA}}
