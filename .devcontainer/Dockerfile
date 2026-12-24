FROM mcr.microsoft.com/devcontainers/base:resolute

RUN apt-get update \
  && apt-get install --yes --no-install-recommends just texlive-full \
  && rm -rf /var/lib/apt/lists/*

USER vscode
WORKDIR /home/vscode

RUN mkdir -p .config/git \
  && echo ".vscode/*" >> .config/git/ignore \
  && echo "*.code-workspace" >> .config/git/ignore \
  && echo ".history/" >> .config/git/ignore
