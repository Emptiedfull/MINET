#!/bin/bash

echo "Creating sample amendments..."

curl -X POST "http://localhost:80/api/ammendments/create" \
  -H "Content-Type: application/json" \
  -d '{"title": "Digital Privacy Protection Amendment", "description": "This amendment establishes fundamental digital privacy rights for all citizens, including protection against unauthorized data collection, the right to data portability, and mandatory consent for personal information use.", "number": 28, "date_proposed": "2024-08-20"}'

echo -e "\n---"

curl -X POST "http://localhost:80/api/ammendments/create" \
  -H "Content-Type: application/json" \
  -d '{"title": "Environmental Protection and Climate Action Amendment", "description": "This amendment mandates government action on climate change, establishes the right to a clean environment, and requires environmental impact assessments for all major infrastructure projects.", "number": 29, "date_proposed": "2024-08-20"}'

echo -e "\n---"

curl -X POST "http://localhost:80/api/ammendments/create" \
  -H "Content-Type: application/json" \
  -d '{"title": "Universal Healthcare Access Amendment", "description": "This amendment guarantees healthcare as a fundamental right for all citizens, establishing a framework for universal healthcare coverage and ensuring equal access to medical services regardless of economic status.", "number": 30, "date_proposed": "2024-08-20"}'

echo -e "\n---"

curl -X POST "http://localhost:80/api/ammendments/create" \
  -H "Content-Type: application/json" \
  -d '{"title": "Right to Quality Education Amendment", "description": "This amendment establishes free, quality education as a constitutional right from primary through higher education, including vocational training and lifelong learning opportunities.", "number": 31, "date_proposed": "2024-08-20"}'

echo -e "\n---"

curl -X POST "http://localhost:80/api/ammendments/create" \
  -H "Content-Type: application/json" \
  -d '{"title": "Modern Workers Rights Amendment", "description": "This amendment updates labor protections for the modern economy, including remote work rights, gig worker protections, mandatory living wages, and the right to organize in digital spaces.", "number": 32, "date_proposed": "2024-08-20"}'

echo -e "\n---"

curl -X POST "http://localhost:80/api/ammendments/create" \
  -H "Content-Type: application/json" \
  -d '{"title": "Housing as a Human Right Amendment", "description": "This amendment recognizes adequate housing as a fundamental human right and establishes government obligations to prevent homelessness and ensure affordable housing availability for all citizens.", "number": 33, "date_proposed": "2024-08-20"}'

echo -e "\nAll amendments created successfully!"
