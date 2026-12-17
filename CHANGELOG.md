# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- FPDI: new technique without semantic meaning.
- TEY-XAS: new technique.
- New `detected_electron_property` with `electron_count`.
- New `high_angular_resolution` equivalent to deprecated `high_precision_in_Q_space`.
- New `detected_photon_energy_window` with `full_photon_energy_window`, `partial_photon_energy_window` and `narrow_photon_energy_window`.
- New `high_detected_photon_energy_resolution`.
- XES: semantic definition.
- `rdfs:label` for all classes, object properties and individuals that had none.
- `rdfs:comment` for all classes and object properties that had none.
- New `characteristic_x-ray_emission` equivalent to deprecated `fluorescence` (IUPAC Gold Book).
- New `simultaneous_reference` equivalent to deprecated `simultanious_reference`.
- MACRO-, MICRO- and NANO-XAS, -XANES and -EXAFS, and MACRO-XRD: new techniques.
- LAUE, LAUE-MX and SMAD: new techniques.
- New `crystalline_sample`, `data_analysis` with `sad_analysis` and `mad_analysis`, and `analyses_data`.
- New `polychromatic_beam`, parent of `pink_beam` and `white_beam`.

### Changed

- KES, PB-XPCI, PCI, XGI and XSPCI: use `imaging` instead of the PaNET `imaging` technique.
- HR-XRPD: add `analyzer_crystal` and use `high_angular_resolution` instead of `high_precision_in_Q_space`.
- `soft_x-ray` and `hard_x-ray`: subclasses of `x-ray`.
- ED-XRF, EDS, FF-XRF, HERFD-XAS, MACRO-XRF, MICRO-XRF, NANO-XRF, PFY-XAS, PIXE, S-XRF, SIXES, TFY-XAS, TXRF, WDS, XES, XFCT and XRF: use `characteristic_x-ray_emission` instead of the deprecated `fluorescence`, with the same meaning.
- XGI: use `simultaneous_reference` instead of `simultanious_reference`.
- Vacuum ranges follow ISO 3529-1.
- `macro_sample_spatial_resolution`: more than 500 µm instead of more than 100 µm.
- `ramp_compression` and `shock_compression`: defined by the absence or presence of a shock front instead of strain rates.
- MACRO-XRF, MICRO-XRF, NANO-XRF, MICRO-XRD and NANO-XRD: labels and descriptions.
- MX, SMX, SAD, MAD, TR-MX and TR-SSX: semantic definition.
- SSX: requires `crystalline_sample`.
- MAD: description.

### Deprecated

- `high_precision_in_Q_space`: replaced by `high_angular_resolution`.
- `simultanious_reference`: replaced by `simultaneous_reference`.
- `fluorescence`: replaced by `characteristic_x-ray_emission`.

### Removed

- Unused `sample_spatial_resolution` data property (conflicted with the class of the same name).
- Unused data properties `sample_spatial_resolution_unit`, `atomic_distance_unit`, `atomic_distance_resolution_unit`, `energy_range_value` and `energy_range_unit`.
- Example individuals `example_photon_count` and `wrong`.
- Import of PaNET.

### Fixed

- Typo in `sample_spatial_resolution_achived_on_input`, renamed to `sample_spatial_resolution_achieved_on_input`.
- `S-XEOL`: preferred label.
- BioSAXS: add missing skos:prefLabel.
- `total_electrons`: no longer equivalent to `auger_electrons` or `photo_electrons`, it means all emitted electrons together.
- TFY-XAS, PFY-XAS and HERFD-XAS are no longer equivalent.
- SIXES: no longer inferred to be a child of HERFD-XAS.
- `absorption`: no longer equivalent to `atomic_core_excitation`.
- `small_length_scales`, `large_length_scales` and `ultra_large_length_scales`: the Q ranges agree with the d ranges (Q = 2π/d).

## [2.1.0]

### Added

- `get_technique`: get a single technique from a technique identifier.

### Changed

- `get_ontology_version` and `get_ontology_version_number` can be called without argument.
- `get_technique_metadata` and `get_techniques` now support both technique names and IRIs as input identifiers.

### Fixed

- ICAT metadata: avoid empty-string values.

## [2.0.0]

### Changed

- Changed ontology base IRI and all entity IRIs from http://purl.org/pan-science/ESRFET to https://w3id.org/PaN/ESRFET.
- Save technique metadata in HDF5 using the `/NXobject/identifierNAME-field` fields.
- Versioned IRI stored for the NeXus-compliant format instead of IRI.

### Added

- Test `owl:versionInfo` to follow `v.MAJOR.MINOR.PATCH` pattern. 
- `technique_pid_esrfet_version` added in ICAT metadata.

## [1.3.0]

### Added

- S-XEOL: new technique without semantic meaning.
- `versionIRI` in ESRFET.

## [1.2.0]

### Added

- Semantic properties: temperature and pressure regimes.
- Replace cryo (sample input) with cryogenic_temperature (sample_input_property).

- CT: new technique with semantic meaning.
- KES: new technique with semantic meaning.
- KESCT: new technique with semantic meaning.
- PB-XPCI: new technique with semantic meaning.
- PB-XPCT: new technique with semantic meaning.
- Cryo-EM: new technique with semantic meaning.
- Cryo-ET: new technique with semantic meaning.
- PCI: new technique with semantic meaning.
- TR-XSS: new technique with semantic meaning.
- XACT: new technique with semantic meaning.
- XAPCT: new technique with semantic meaning.
- XGI: new technique with semantic meaning.
- XGPCT: new technique with semantic meaning.
- XSPCI: new technique with semantic meaning.
- XSPCT: new technique with semantic meaning.

- HP-XRD: add semantic meaning.
- HT-XRD: add semantic meaning.
- HiP-CT: add semantic meaning.
- XCL: add semantic meaning.
- XHT: add semantic meaning.
- XNHT: add semantic meaning.
- XPCT: add semantic meaning.
- XRCT: add semantic meaning.

- XFCT: change comment.

## [1.1.0]

### Added

- VLM: add semantic meaning.
- SIXES: add semantic meaning.
- FS-XAS: add semantic meaning.
- FS-XANES: add semantic meaning.
- FS-EXAFS: add semantic meaning.
- FF-XAS: add semantic meaning.
- FF-XANES: add semantic meaning.
- FF-EXAFS: add semantic meaning.
- TR-MX: new technique without semantic meaning.
- TR-SSX: new technique without semantic meaning.
- GIWAXS: new technique with semantic meaning.
- GIXRD: add semantic meaning.

### Changes

- Use “X-ray”, with a lowercase r.

## [1.0.0]

### Added

- ESRFET ontology for experimental techniques at the ESRF.
- API for adding scan metadata to HDF5 and dataset metadata to the ESRF data portal.
- OWL Ontology transpilation for runtime performance.

[unreleased]: https://github.com/pan-ontologies/esrf-ontologies/compare/v2.1.0...HEAD
[2.1.0]: https://github.com/pan-ontologies/esrf-ontologies/compare/v2.0.0...v2.1.0
[1.3.0]: https://github.com/pan-ontologies/esrf-ontologies/compare/v1.3.0...v2.0.0
[1.3.0]: https://github.com/pan-ontologies/esrf-ontologies/compare/v1.2.0...v1.3.0
[1.2.0]: https://github.com/pan-ontologies/esrf-ontologies/compare/v1.1.0...v1.2.0
[1.1.0]: https://github.com/pan-ontologies/esrf-ontologies/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/pan-ontologies/esrf-ontologies/releases/tag/v1.0.0
