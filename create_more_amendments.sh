#!/bin/bash

echo "Creating additional sample amendments..."

amendments=(
  '{"title": "Artificial Intelligence Ethics and Regulation Amendment", "description": "This amendment establishes ethical guidelines for AI development and deployment, mandates algorithmic transparency, prohibits discriminatory AI systems, and creates oversight bodies for AI governance in critical sectors like healthcare, criminal justice, and employment.", "number": 34, "date_proposed": "2024-08-20"}'
  '{"title": "Universal Internet Access Amendment", "description": "This amendment recognizes internet access as a fundamental utility and human right, mandates government provision of basic broadband infrastructure, prohibits internet censorship except in specific legal circumstances, and ensures net neutrality protections.", "number": 35, "date_proposed": "2024-08-20"}'
  '{"title": "Mental Health Parity and Access Amendment", "description": "This amendment guarantees equal treatment and coverage for mental health services, establishes the right to mental health care without discrimination, mandates mental health education in schools, and creates nationwide crisis intervention systems.", "number": 36, "date_proposed": "2024-08-20"}'
  '{"title": "Electoral Integrity and Reform Amendment", "description": "This amendment establishes uniform national voting standards, mandates paper ballot backups, creates independent redistricting commissions, implements ranked-choice voting for federal elections, and establishes public campaign financing options.", "number": 37, "date_proposed": "2024-08-20"}'
  '{"title": "Corporate Accountability and Transparency Amendment", "description": "This amendment limits corporate political spending, mandates corporate tax transparency, establishes environmental and social responsibility requirements for large corporations, and creates stronger whistleblower protections for corporate misconduct.", "number": 38, "date_proposed": "2024-08-20"}'
  '{"title": "Right to Food Security Amendment", "description": "This amendment establishes food as a fundamental human right, mandates sustainable agriculture practices, creates programs to eliminate food deserts, ensures school meal programs, and regulates food industry practices to promote public health.", "number": 39, "date_proposed": "2024-08-20"}'
  '{"title": "National Infrastructure Modernization Amendment", "description": "This amendment mandates federal investment in critical infrastructure including renewable energy grids, high-speed rail, broadband networks, and climate-resilient transportation systems, while creating jobs and promoting economic development.", "number": 40, "date_proposed": "2024-08-20"}'
  '{"title": "Senior Citizens Rights and Protection Amendment", "description": "This amendment strengthens Social Security guarantees, protects against age discrimination, ensures affordable senior housing, mandates elder abuse prevention programs, and guarantees dignity in aging through comprehensive senior care services.", "number": 41, "date_proposed": "2024-08-20"}'
  '{"title": "Youth Rights and Future Generations Amendment", "description": "This amendment establishes specific rights for minors including protection from exploitation, quality education access, safe learning environments, youth political participation pathways, and consideration of future generations in policy decisions.", "number": 42, "date_proposed": "2024-08-20"}'
  '{"title": "Criminal Justice Reform and Rehabilitation Amendment", "description": "This amendment emphasizes rehabilitation over punishment, eliminates private prisons, establishes restorative justice programs, mandates police accountability measures, and ensures equal justice regardless of economic status.", "number": 43, "date_proposed": "2024-08-20"}'
)

for amendment in "${amendments[@]}"; do
  echo "Creating amendment..."
  curl -X POST "http://localhost:80/api/ammendments/create" \
    -H "Content-Type: application/json" \
    -d "$amendment"
  echo -e "\n---"
  sleep 0.5
done

echo -e "\nAll additional amendments created successfully!"
