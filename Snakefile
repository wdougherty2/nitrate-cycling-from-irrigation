rule build_dis:
    output: "package-data/dis.json"
    conda: "envs/snakemake.yaml"
    log: notebook="logs/build-dis.py.ipynb"
    notebook: "notebooks/build-dis.py.ipynb"

rule build_npf:
    input: "package-data/dis.json"
    output: "package-data/npf.json"
    conda: "envs/snakemake.yaml"
    log: notebook="notebooks/build-npf.py.ipynb"
    notebook: "notebooks/build-npf.py.ipynb"