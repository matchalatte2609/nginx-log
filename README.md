# Nginx Log Analyzer

A bash script that analyzes Nginx access logs and provides a summary of key metrics.

Project URL: https://roadmap.sh/projects/nginx-log-analyser?fl=0

## Features

- Top 5 IP addresses with the most requests
- Top 5 most requested paths
- Top 5 response status codes
- Top 5 user agents

## Usage

```bash
./log_analyzer.sh <path_to_access.log>
```

## Example

```bash
./log_analyzer.sh access.log
```

Output:

```
--- Top 5 IP Addresses ---
    1000 178.128.94.113
     600 43.224.43.187
     ...

--- Top 5 most requested path ---
    1000 /
     600 /api/users
     ...

--- Top 5 most received status code ---
    1000 200
     600 404
     ...

--- Top 5 user agents ---
    1000 Mozilla/5.0 ...
     ...
```
