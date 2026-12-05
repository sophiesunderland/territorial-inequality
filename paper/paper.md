---
title: 'Calculating Territorial Inequality in Africa'
authors:
  - name: Sophie Sunderland
    affiliation: '1'
affiliations:
  - name: Department of Political Science, Michigan State University
    index: 1
---

# Summary

`territorialinequality` is a Python package for calculating constituency-level infrastructure measures for over 30 countries in Africa. It calculates and adds measures to each country constituency-level shapefile with a single function. It also allows for the comparison of both different infrastructure measures within a single country or measures between different countries. Finally, the package plots these measures using the country constituency-level shapefiles. 

This package is one of the first to both calculate infrastructure measures at the granular constituency-level as well as immediately save these calculated measures to an existing country shapefile. Since these measures are frequently used in both geospatial analysis and visualizations, having these measures saved to a shapefile eliminates any data merging that may have been necessary to prepare data for these analyses.

Theoretically, it is important for researchers to theorize about the uneveness of state presence both within and between countries and empirically, it is important for researchers to have access to measures in order to explore these theoretical questions of interest. This software makes a contribution in both areas. Since the unit of analysis is at the constituency level, it allows researchers to explore infrastructure and state presence at a very local level and to examine the variation in measures within a single country or between countries at a very granular level. It also makes these measures easy to calculate and visualize, eliminating many of the challenging steps that often hinder geospatial analyses.

# Statement of need

This software is designed primarily for political scientists, although any researchers focused on territory as a main independent or dependent variable may find it useful. In the political science field, it is becoming increasingly important for researchers to theorize about how the local environment is related to individuals' political attitudes and behavior. This requires researchers to have reliable data at the subnational level, often the constituency level. This software allows researchers to theorize regarding political outcomes at the local level by making measures available at the constituency level. 

Additionally, it is also of theoretical interest to explore variation within countries. For state presence, a given constituency may be abundant in one form of presence, such as roads, but lacking in another, such as railways. This comparison is relevant because it informs us about the specific nature of state presence in the area and shows that using only a single measure, such as only roads or only railways, leaves out meaningful information about that area. This software also addresses this problem by allowing researchers to compare state presence, proxied by infrastructure measures, within countries and even within the highly local constituency. The unit of analysis is flexible; researchers can use shapefiles to scale up to a desired administrative level, such as the region or province, or scale down to the constituency level.

Broadly, this software gives researchers the freedom to explore a number of theoretically relevant questions regarding state presence in Africa by providing empirically reliable and comparable measures of infrastructure across a consistent unit of analysis.

# State of the field

Contemporary African states are characterized by persistent, uneven patterns of state presence. A growing literature in political science 
has focused on the implications of uneven presence for political outcomes. Additionally, scholars have increasingly utilized spatial data to produce measures of presence for these analyses. For example, studies find that territories with less physical distance from urban centers, like regional or national capitals, receive better public service delivery and development outcomes  (Brinkerhoff, Wetterberg, and Wibbels 2018; Muller-Crepon 2023). Similarly, satellite data on nighttime lights shows a relationship between local economic development and referendum voting behavior (Xezonakis and Hartmann 2020). Other approaches use survey data based on respondents’ self-reported access to or experience with the state, rather than actual observed state presence (e.g. Kronke, Mattes, and Naidoo 2022). While these data allow for georeferenced measures of state presence, often at a highly local level. However, because these studies rely only on a single measure or on self-reported measures, they overlook alternative forms of presence within territories. Thus, these studies cannot capture any variation in types of presence within a given area. Further, many existing studies are also limited to a single country. `territorialinequality` will allow researchers to use verified data on multiple measures of state presence across multiple countries, addressing these limitations to existing studies. 

# Software design

`territorialinequality` is designed to start with the country constituency-level shapefile. These shapefiles already contain information on constituency names, coordinates, and geographic areas. The software performs a spatial merge using infrastructure coordinates to locate infrastructure within the constituency it belongs to. Then, it is simple to sum to length of the selected infrastructure (roads or railways) and divide by constituency area to produce constituency-level density measures. Additionally, all of these calculations (road or rail length, constituency area, density) are all saved to the original country shapefile and available to the researcher.

The workflow is designed to complete all of these steps using a single function. This streamlines calculations and eliminates the need to constantly loop over or merge data. By using the original country shapefile, the software ensures that all constituency names are already matched to the correct coordinates. Often, when using constituency names from a source other than the shapefile, the researcher must first check and correct names to ensure they match and can be merged to a shapefile. Instead, the software does not require any data cleaning and makes merging with other data files simple by retaining constituency coordinates and names.

# Research impact

One contribution of this software is ensuring reproducible constituency-level measures for over 30 countries in Africa. Since a researcher may use infrastructure measures in multiple research projects, this software will produce the same measures if used repeatedly for different projects. It is also flexible. Researchers can select which combination of infrastructure measures and countries they wish to calculate, allowing the software to be adapatable to their specific research question. The measures can be easily used as either independent or dependent variables, again being flexible to how the researcher plans to incorporate infrastructure measures into their project.

# Project evolution and lessons learned

## Module 1 (Intro to Modeling)
From Module 1, I learned how to take my code and turn it into reproducible functions. I have written basic functions in the past, but never taken the extra step to save them into scripts and import the scripts as my own modules. This usually means I am running the same code repeatedly whenever I update my analyses. Using modules with my functions within them saves lots of time and keeps the code more organized. I also learned to feel confident using git and Github. I've had an account for many years, but never used Github to store my code because I wasn't sure how to push, pull, fork, and so on from repositories. This means that I usually end up with dozens of code scripts with titles such as "version 2", "version 2.2" etc. and it is hard to identify exactly what is changing between each script and where the most recent script lives. Using Github has made a huge difference in keeping track of changes in my code and keeping it organized.

The most relevant skills to my project have been creating and importing my own modules. The main workflow of my project utilizes pre-defined functions to loop over multiple countries and layers in two separate datasets. Turning the code into a function, and then into a library, allows me to keep these baseline functions in a separate file. I can then import the relevant function depending on the calculation I want to make and preview results in a separate notebook. You can see this workflow in practice in my notebooks. 

## Module 2 (Analytical Modeling)
From Module 2, I learned how to use symbolic tools in analytical models. I have used python to write numerical models, but not symbolic models. I like the in-class activities designed to help us think about model behavior, model fit, and parameters. This relates to the work I do in my own field, so it was intuitive and I felt comfortable working through the different activities. I do not plan to implement anything from this module into my project because I am not estimating any kind of model. 

While not directly related to Module 2, I have started to use environments and project directories in all of my research projects, including projects outside of this class. This has allowed me to keep my code organized and to share code with colleagues easily. 

## Module 3 (Physical Modeling)
From Module 3, I learned about connecting physical assumptions to modeling behavior. My project is very physical-focus and it was interesting to see other applications of physical modeling. Given my discipline, some of the approaches (e.g. waves) are not as relevant, but other models, such as SIR, can be adapted to political science questions. 

A core theme to emerge from this module was understanding the assumptions that are going into the model you create and the importance of parameters. While I'm not necessarily modeling anything, it was important to think about the best way to measure road and rail length in each constituency. A simple length measure would make comparison more difficult, whereas the density measure I decided on standardizes comparisons both within and between countries.

## Module 4 (Data-Driven Modeling)
From Module 4, I learned about building predictive models based on observational data. I found this module to be the most interesting so far. I work primarily with observational data, where my goal is to identify correlations or other patterns between variables. It strongly relates to the research I do. I also liked the opportunity to practice more with the HPCC. I have used array to send multiple jobs at the same time, but only for one extra practice. I'm happy to feel increasingly confident as we do more assignments using the HPCC.

For my project specifically, there is a strong data-driven component. I am using observed data to calculate infrastructure measures, and the goal is for these measures to be added into data-driven models to identify patterns between infrastructure and political outcomes. For example, in an applied project, I use road density as a control variable in my analysis of roadblocks and beliefs about state presence in electoral autocracies throughout Africa.

# AI usage disclosure

No AI tools were used in the development of this software.

# Acknowledgements

Thank you to Prof. Colbry for the code checks and helpful suggestions on how to improve this software throughout the course.

# References

Brinkerhoff, Derick W, Anna Wetterberg, and Erik Wibbels (2018). “Distance, services, and citizen perceptions of the state in rural Africa”. In: Governance 31.1, pp. 103–124.

Kronke, Matthias, Robert B Mattes, and Vinothan Naidoo (2022). Mapping state capacity in Africa: Professionalism and reach. Tech. rep. Afrobarometer Working Paper No.190.

Muller-Crepon, Carl (2023). “State reach and development in Africa since the 1960s: new data and analysis”. In: Political Science Research and Methods 11.3, pp. 663–672

Xezonakis, Georgios and Felix Hartmann (2020). “Economic downturns and the Greek referendum of 2015: Evidence using night-time light data”. In: European Union Politics 21.3, pp. 361–382.

