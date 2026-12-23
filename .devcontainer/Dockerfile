FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

RUN apt-get update \
  && apt-get install -y --no-install-recommends just latexmk texlive-luatex chktex texlive-extra-utils \
  && rm -rf /var/lib/apt/lists/*
