# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Purpose

This repository is a minimal Docker deployment configuration for [n8n](https://n8n.io/), a workflow automation tool, hosted on [Render](https://render.com/). The entire codebase is a single `Dockerfile`.

## Architecture

The `Dockerfile` extends the official `n8nio/n8n` image and exposes port `5678` (n8n's default web UI port). Render picks up this Dockerfile and builds/runs it as a web service.

## Common Commands

**Build the image locally:**
```bash
docker build -t n8n-render .
```

**Run locally:**
```bash
docker run -p 5678:5678 n8n-render
```
Then access n8n at `http://localhost:5678`.

**Run with persistent data:**
```bash
docker run -p 5678:5678 -v n8n_data:/home/node/.n8n n8n-render
```

## Upgrading n8n

To upgrade, change the image tag in `Dockerfile`:
```dockerfile
FROM n8nio/n8n:<new-version>
```
Check available versions at the [n8n Docker Hub page](https://hub.docker.com/r/n8nio/n8n/tags).
