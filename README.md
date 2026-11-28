
# SSD Doctor

### Storage diagnostics and data integrity verification

Developed by MeezoLabs (@meezokara)

![Status](https://img.shields.io/badge/Status-In%20Development-blue)
![Version](https://img.shields.io/badge/Version-0.1.0%20Planned-orange)
![License](https://img.shields.io/badge/License-MIT-green)
![Platform](https://img.shields.io/badge/Platform-Windows-0078D4)
![PowerShell](https://img.shields.io/badge/PowerShell-5391FE)

---

## Overview

SSD Doctor is an open-source storage diagnostic toolkit
designed to simplify the assessment, troubleshooting and
integrity verification of computer storage devices.

The project originated from a real-world troubleshooting
case involving an older Intel 256 GB NVMe SSD experiencing
hardware I/O errors, formatting failures and unusually
slow transfer speeds.

SSD Doctor aims to transform manual diagnostic procedures
into an accessible, automated software solution.

## Project Objectives

- Identify physical storage devices.
- Retrieve hardware and partition information.
- Assess reported storage health.
- Detect Windows storage-related errors.
- Perform controlled read and write tests.
- Verify data integrity using SHA-256 checksums.
- Generate structured diagnostic reports.
- Assist technicians with troubleshooting.
- Provide non-destructive diagnostics by default.

## Planned Features

| Feature | Status |
|---|---|
| Physical disk detection | Planned |
| Hardware identification | Planned |
| Partition inspection | Planned |
| Storage capacity analysis | Planned |
| SMART diagnostics | Planned |
| Windows event log analysis | Planned |
| Read and write testing | Planned |
| SHA-256 integrity verification | Planned |
| Full capacity testing | Planned |
| Resumable testing | Planned |
| Diagnostic reports | Planned |
| Graphical user interface | Planned |
| Offline AI integration | Planned |

## Supported Storage Devices

Target device types include:

- NVMe SSDs
- SATA SSDs
- Mechanical hard drives
- External USB storage
- USB flash drives

Diagnostic availability will depend on hardware,
drivers and storage controller compatibility.

## Development Roadmap

### v0.1 - Storage Detection

- [ ] Detect physical storage devices
- [ ] Retrieve device specifications
- [ ] Identify internal and external drives
- [ ] Display storage capacity
- [ ] Inspect partitions and volumes

### v0.2 - Health Assessment

- [ ] Retrieve available SMART information
- [ ] Analyse Windows storage events
- [ ] Identify reported hardware errors
- [ ] Generate preliminary health assessments

### v0.3 - Integrity Testing

- [ ] Implement controlled write tests
- [ ] Implement read verification
- [ ] Calculate SHA-256 checksums
- [ ] Measure transfer performance

### v0.4 - Full Capacity Verification

- [ ] Test available storage capacity
- [ ] Generate checksum manifests
- [ ] Support interrupted test resumption
- [ ] Verify data after power cycling

### v0.5 - Diagnostic Reporting

- [ ] Generate structured reports
- [ ] Export CSV and JSON results
- [ ] Document diagnostic limitations
- [ ] Produce technician recommendations

### v0.6 - Graphical Interface

- [ ] Develop desktop interface
- [ ] Implement device selection
- [ ] Add diagnostic dashboards
- [ ] Display testing progress

### v0.7 - Artificial Intelligence

- [ ] Integrate local AI models
- [ ] Interpret diagnostic reports
- [ ] Explain detected storage errors
- [ ] Recommend troubleshooting procedures

### v0.8 - Portable Tech Lab Integration

- [ ] Integrate with Tech Lab OS
- [ ] Support portable operation
- [ ] Implement central launcher compatibility

### v0.9 - Quality Assurance

- [ ] Test supported hardware
- [ ] Improve error handling
- [ ] Complete documentation
- [ ] Resolve identified defects

### v1.0 - Stable Release

- [ ] Complete safety validation
- [ ] Publish stable software release
- [ ] Establish ongoing maintenance procedures

## Technology Stack

Planned technologies:

- PowerShell
- Python
- Windows Management Instrumentation
- Windows Storage Management
- SHA-256 cryptographic hashing
- CSV and JSON
- Local artificial intelligence

## Safety Principles

SSD Doctor is designed around the following principles:

1. Non-destructive diagnostics by default.
2. Explicit confirmation before write operations.
3. Verification of the selected storage device.
4. Protection of operating system drives.
5. Transparent reporting of diagnostic limitations.
6. No automatic formatting or partition deletion.
7. Responsible handling of user information.

A successful diagnostic test does not guarantee future
storage reliability or remaining device lifespan.

Always maintain independent backups of important data.

## Project Structure

    ssd-doctor/
    |-- src/
    |-- gui/
    |-- docs/
    |-- tests/
    |-- examples/
    |-- assets/
    |-- README.md
    |-- LICENSE
    |-- CHANGELOG.md

## Current Status

SSD Doctor is currently in its initial development stage.

Functional modules will be introduced progressively,
tested and documented before stable release.

## Related Projects

Portable Tech Lab:
https://github.com/meezokara/portable-tech-lab

## Contributing

Suggestions, bug reports, documentation improvements
and code contributions are welcome as the project develops.

## License

Original project code is released under the MIT License,
subject to the terms of the LICENSE file.

## Developer

MeezoLabs
https://github.com/meezokara

---

### Build. Experiment. Solve.
