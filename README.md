# Territorial Inequality
This project develops a reproducible workflow for constructing spatial measures of state presence across subnational territories in Africa. The project uses geospatial data on physical and economic infrastructure from the US Geological Survey compilation of Mineral Industries and Related Infrastructure. These measures are calculated at the electoral constituency level using shapefiles. The resulting measures capture variation in state presence both within and across countries and their territories.

--- 

# Start Here

1. Create the project environment and install the required dependencies.

   ```bash
   make init
   ```

2. Load in the data. 

Download the data from the [USGS website](https://www.sciencebase.gov/catalog/item/607611a9d34e018b3201cbbf). Download the file named "Africa_GIS.gbd.zip". From [constituency shapefiles](https://github.com/bengelsma/Constituencies) download or pull the "AfricaConstituencies.zip" file.

To pull the file into the repository workspace, use:

```bash
git remote add constituencies https://github.com/bengelsma/Constituencies.git
git fetch constituencies
git checkout constituencies/main -- AfricaConstituencies.zip
```

3. Unzip files into the local repository. 

```bash
   unzip -q Africa_GIS.gdb.zip 
   unzip -q Shapefiles.zip 
```

---

# Basic workflow

The user can work in one of two ways:

1. Automated approach to calculate density measures or density measures and corresponding country plot. 

```bash
python run_density.py --country = COUNTRY --measure = INFRASTRUCTURE VARIABLE

python run_density_and_plot.py --country = COUNTRY --measure = INFRASTRUCTURE VARIABLE
```

2. Follow [Example.ipynb](Example.ipynb) for a guided notebook walkthrough.

The workflow consists of the following steps:

1. Use functions to calculate a specific infrastructure measure for a single country. The function `transportation_density` takes as input a country name and infrastructure layer name and returns a constituency-level measure of density (km/km^2) for the specified layer. The function does the following: 
- Standardize coordinate reference systems (CRSs) between GIS layer and country shapefile.
- Perform spatial joins between infrastructure and constituency boundaries.
- Calculate constituency-level measures of infrastructure density.
- Merge the measures with the corresponding constituency shapefile.
- Return a new shapefile for the specified country.

2. After calculating density measures, these measures can be compared using the `compare_density` and `compare_density_quant` functions to produce comparison plots and measures, respectively, between two transportation layers.

3. Alternatively, use `density_and_plot` to calculate and plot a given infrastructure measure for a single country.

As the user works along, tests can be run to confirm the code is working as expected. Use the following to confirm whether the software is working:

```
make test

```

