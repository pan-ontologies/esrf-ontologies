# ESRF Ontologies

The *ESRF Ontologies* project provides ontologies related to [ESRF](https://esrf.fr/) data acquisition.

Ontologies provided in this repository:

| Ontology | Maintained by | Description | Upstream source |
|----------|---------------|-------------|-----------------|
| *ESRFET* | [ESRF](https://esrf.fr/) | Experimental techniques used at the ESRF, connected to [PaNET](https://doi.org/10.5281/zenodo.4806026). | [This repository](ontologies/esrfet/) |
| *ESRFFAIR* | [ESRF](https://esrf.fr/) | Experiment participation (work in progress). | [This repository](ontologies/esrffair/) |
| *PaNET* | [PaN Ontologies](https://github.com/pan-ontologies) (originally ExPaNDS) | Local copy of the upstream ontology. | https://github.com/pan-ontologies/PaNET |
| *NeXus Ontology* | [NIAC](https://www.nexusformat.org/NIAC.html), developed by [FAIRmat](https://www.fairmat-nfdi.eu/) | Local copy of the upstream ontology. | https://github.com/nexusformat/NeXusOntology |

Python API:

* Generate technique metadata for ESRF data producers to save in [NeXus-compliant](https://www.nexusformat.org/)
  HDF5 and the [ESRF data portal](https://data.esrf.fr).

## Getting started

Install from pypi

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
