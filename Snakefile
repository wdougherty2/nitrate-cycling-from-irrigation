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
        "package-data/chd.json",
        "package-data/ic.json"
    conda: "envs/snakemake.yaml"
    log: notebook="log/build-bcs.py.ipynb"
    notebook: "notebooks/build-bcs.py.ipynb"

rule build_basic_model:
    input:  "package-data/chd.json",
            "package-data/dis.json",
            "package-data/ghb.json",
            "package-data/npf.json",
            "package-data/sto.json",
            "package-data/tdis.json",
            "package-data/ic.json",
            "package-data/uzf.json",
            "package-data/wel.json"
    conda: "envs/snakemake.yaml"
    log: notebook="log/build-basic-model.py.ipynb"
    notebook: "notebooks/build-basic-model.py.ipynb"

rule build_wel_and_uzf:
    input:  "inputs/wel.csv",
            "inputs/uzf.csv",
            "inputs/spds.csv",
            "package-data/dis.json",
            "package-data/sto.json"
    output: "package-data/wel.json",
            "package-data/uzf.json",
            "package-data/mvr.json"
    conda: "envs/snakemake.yaml"
    log: notebook='log/build-wel-and-uzf.py.ipynb'
    notebook: "notebooks/build-wel-and-uzf.py.ipynb"