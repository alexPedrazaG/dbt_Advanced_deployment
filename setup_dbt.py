import os
import subprocess
from pathlib import Path
import yaml


def install_tools():
    print("Instalando herramientas necesarias...")

    packages = [
        "dbt-core",
        "dbt-snowflake"
    ]

    for package in packages:
        subprocess.check_call([
            "python",
            "-m",
            "pip",
            "install",
            package
        ])

    print("Herramientas instaladas correctamente")


def create_profile():

    dbt_folder = Path.home() / ".dbt"
    profile_file = dbt_folder / "profiles.yml"

    dbt_folder.mkdir(exist_ok=True)

    profile_name = "dbt_course"


    if profile_file.exists():

        with open(profile_file, "r") as file:
            profiles = yaml.safe_load(file) or {}

    else:
        profiles = {}


    if profile_name not in profiles:

        print("Creando perfil dbt...")

        profiles[profile_name] = {

            "target": "dev",

            "outputs": {

                "dev": {

                    "type": "snowflake",

                    "account": os.getenv("SNOW_ACCOUNT"),

                    "user": os.getenv("SNOW_USER"),

                    "password": os.getenv("SNOW_PASSWORD"),

                    "role": "ACCOUNTADMIN",

                    "database": "RAW",

                    "warehouse": "COMPUTE_WH",

                    "schema": "PUBLIC",

                    "threads": 4

                }

            }

        }


        with open(profile_file, "w") as file:
            yaml.dump(
                profiles,
                file,
                default_flow_style=False
            )

        print("profiles.yml creado")

    else:
        print("El perfil ya existe")


if __name__ == "__main__":

    install_tools()

    create_profile()

    print("Configuración inicial completada")