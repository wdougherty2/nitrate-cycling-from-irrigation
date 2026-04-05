# nitrate-cycling-from-irrigation
This is a project repo for my GLE 629 course. The main idea of this project is to synthetically model the effects that irrigation well pumping on the fate and transport of existing nitrate contamination in groundwater.

# Important notes
For now, everything is in terms of feet and days for length and time units


# General Idea
1. Make a very basic, low detail flow model to get a qualititative idea of working with flopy
2. Make jupyter notebooks to generate the package details for each package in that basic flow model
3. Use snakemake to drive inputs from the development notebooks into the flow model
4. Once the flow model is customizable and driveable w/Snakemake, start building transport packages and solver

