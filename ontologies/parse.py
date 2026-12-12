import json
import os
from typing import Any
from typing import Dict
from typing import List
from typing import Sequence
from typing import Set

from owlready2 import World
from owlready2 import sync_reasoner
from owlready2.entity import ThingClass
from owlready2.namespace import Ontology

from esrf_ontologies.technique import get_all_techniques

ESRFET_NAME_ANNOTATIONS = ("label", "prefLabel", "altLabel")

# PaNET does not use skos:prefLabel.
PANET_NAME_ANNOTATIONS = ("label", "altLabel")


def load_ontology(*args) -> Ontology:
    owl_file = os.path.join(os.path.dirname(__file__), *args)
    # Separate worlds keep the ontologies independent of each other.
    return World().get_ontology(owl_file).load()


def get_ontology_version(ontology: Ontology) -> str:
    if ontology.metadata.versionInfo:
        version = ontology.metadata.versionInfo.first()
        if version:
            return version
    return "latest"


def get_all_subclasses(cls: ThingClass) -> Set[ThingClass]:
    subclasses = set(cls.subclasses())
    subclasses |= {
        eq_cls for eq_cls in cls.equivalent_to if isinstance(eq_cls, ThingClass)
    }
    for subclass in cls.subclasses():
        subclasses.update(get_all_subclasses(subclass))
    return subclasses


def get_subclass_tree(cls, path: str = None) -> Dict[str, ThingClass]:
    if not path:
        path = ""
    clsdict = dict()

    for subclass in cls.subclasses():
        sub_path = f"{path}/{subclass.name}"
        subclsdict = get_subclass_tree(subclass, sub_path)
        if subclsdict:
            clsdict.update(subclsdict)
        else:
            clsdict[sub_path] = subclass

    return clsdict


def get_names(cls: ThingClass, annotations: Sequence[str]) -> List[str]:
    names = []
    for annotation in annotations:
        for name in getattr(cls, annotation):
            name = name.strip()
            if name not in names:
                names.append(name)
    return names


def save_techniques(name: str, techniques: List[Dict[str, Any]]):
    json_file = os.path.normpath(
        os.path.join(
            os.path.dirname(__file__), "..", "src", "esrf_ontologies", "db", name
        )
    )
    techniques = sorted(techniques, key=lambda technique: technique["names"][0])
    with open(json_file, "w", encoding="utf-8") as f:
        json.dump(techniques, f, indent=2, ensure_ascii=False)


def get_esrfet_techniques():
    esrfet_prefix = "https://w3id.org/PaN/ESRFET"
    ontology = load_ontology("esrfet", "ESRFET.owl")
    version = get_ontology_version(ontology)

    with ontology:
        sync_reasoner(ontology.world)

    experimental_technique_base = ontology.search_one(
        iri=f"{esrfet_prefix}#experimental_technique"
    )

    techniques = []

    for cls in get_all_subclasses(experimental_technique_base):
        names = get_names(cls, ESRFET_NAME_ANNOTATIONS)
        description = "\n".join(cls.comment)
        techniques.append(
            {
                "iri": cls.iri.strip(),
                "names": names,
                "description": description,
                "versioned_iri": f"{esrfet_prefix}/{version}/#{cls.name}",
                "ontology_version": version,
            }
        )

    save_techniques("ESRFET.json", techniques)


def get_esrfet_building_blocks():
    ontology = load_ontology("esrfet", "ESRFET.owl")

    building_blocks = ontology.search_one(iri="f{esrfet_prefix}#technique_property")

    subclasses = get_subclass_tree(building_blocks)
    for name in subclasses:
        print(name)


def get_panet_techniques():
    ontology = load_ontology("panet", "PaNET.owl")

    xray_probe_class = ontology.search_one(
        iri="http://purl.org/pan-science/PaNET/PaNET01012"
    )

    techniques = []

    for cls in get_all_subclasses(xray_probe_class):
        names = get_names(cls, PANET_NAME_ANNOTATIONS)
        names = sorted(names, key=len)
        description = "\n".join(cls.comment)
        techniques.append({"iri": cls.iri, "names": names, "description": description})

    save_techniques("PaNET.json", techniques)


def generate_docs():
    docdir = os.path.join(os.path.dirname(__file__), "..", "doc")

    table = [
        {
            "Name": technique.primary_name,
            "Link": technique.versioned_iri,
            "Alternative names": ", ".join(technique.names[1:]),
            "Description": technique.description,
            "copyIRI": technique.iri,
        }
        for technique in sorted(
            get_all_techniques(), key=lambda technique: technique.names
        )
    ]

    with open(
        os.path.join(docdir, "_ext", "techniques.json"), "w", encoding="utf-8"
    ) as f:
        json.dump(table, f, indent=2, ensure_ascii=False)


if __name__ == "__main__":
    # get_esrfet_building_blocks()
    get_esrfet_techniques()
    get_panet_techniques()
    generate_docs()
