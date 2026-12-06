# ESRF Ontologies

The *ESRF Ontologies* project provides ontologies related to [ESRF](https://esrf.fr/) data acquisition,
and a Python package to work with them.

## Ontologies

The ESRF develops and maintains its own ontologies here. Community ontologies
they build on are included as copies of their upstream source.

| Ontology | Type | Description | Maintainer | Source |
|----------|------|-------------|------------|--------|
| *[ESRFET](https://w3id.org/PaN/ESRFET)* | ESRF | Experimental techniques used at the ESRF, connected to PaNET | [ESRF](https://esrf.fr/) | [this repository](https://github.com/pan-ontologies/esrf-ontologies/tree/main/ontologies/esrfet) |
| *ESRFFAIR* | ESRF | Experiment participation (work in progress) | [ESRF](https://esrf.fr/) | [this repository](https://github.com/pan-ontologies/esrf-ontologies/tree/main/ontologies/esrffair) |
| *[PaNET](https://doi.org/10.5281/zenodo.4806026)* | Community | Photon and neutron experimental techniques | [PaN Ontologies](https://github.com/pan-ontologies) (originally ExPaNDS) | copy of https://github.com/pan-ontologies/PaNET |
| *NeXus Ontology* | Community | NeXus data format definitions | [NIAC](https://www.nexusformat.org/NIAC.html), developed by [FAIRmat](https://www.fairmat-nfdi.eu/) | copy of https://github.com/nexusformat/NeXusOntology |

## Python API

The `esrf-ontologies` Python package generates technique metadata for ESRF data producers,
to be saved in [NeXus-compliant](https://www.nexusformat.org/) HDF5 and the [ESRF data portal](https://data.esrf.fr).

## Getting started

Install from PyPI:

```bash
pip install esrf-ontologies
```

Retrieve technique metadata for one or more techniques

```python
from esrf_ontologies import technique

technique_metadata = technique.get_technique_metadata("XAS", "XRF")
dataset_metadata = technique_metadata.get_dataset_metadata()
scan_metadata = technique_metadata.get_scan_metadata()
```

## Documentation

https://esrf-ontologies.readthedocs.io
