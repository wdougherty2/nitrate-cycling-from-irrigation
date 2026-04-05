rule build_dis:
    output: "package-data/dis.json"
    conda: "envs/snakemake.yaml"
    log: notebook="log/build-dis.py.ipynb"
    notebook: "notebooks/build-dis.py.ipynb"

rule build_npf:
    input: "package-data/dis.json"
    output: "package-data/npf.json"
    conda: "envs/snakemake.yaml"
    log: notebook="log/build-npf.py.ipynb"
    notebook: "notebooks/build-npf.py.ipynb"

rule build_tdis:
    input: "inputs/spds.csv",
           "package-data/dis.json"
    output: "package-data/tdis.json",
            "package-data/sto.json"
    conda: "envs/snakemake.yaml"
    log: notebook="log/build-tdis.py.ipynb"
    notebook: "notebooks/build-tdis.py.ipynb"

rule build_bcs:
    input:"package-data/dis.json",
          "package-data/tdis.json",
          "package-data/sto.json"
    output:
        "package-data/ghb.json",
        "package-data/chd.json"
    conda: "envs/snakemake.yaml"
    log: notebook="log/build-bcs.py.ipynb"
    notebook: "notebooks/build-bcs.py.ipynb"