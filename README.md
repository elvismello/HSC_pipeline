# Comments

This repository is intended to create an environment fit for using the binary package for reducing data from the Hyper Suprime-CAM. It uses Docker for setting up an isolated environment, enabling the use of outdated packages and is based on the [LSST CentOS](https://hub.docker.com/r/lsstsqre/centos) docker image from week 33 in 2021 (`docker.io/lsstsqre/centos:7-stack-lsst_distrib-w_2021_33`).



## Useful commands

Command for manually setting up the environment
```bash
    docker compose up -d
```

Command for entering the docker container interactively
```bash
    docker exec -it hscpipe_env bash
```



# General folder info

The intended structure for this repository when used should look like 

```
HSC_pipepine
|-- data_reduction
|   `-- <folder intended for data_reduction>
`-- misc
    |-- STRAY_LIGHT
    `-- hscpipe
```


## misc

Holds all programs and possible scripts needed to run the environment (except for `star_docker.sh` and `enter_container.sh`).

### /misc/hscpipe

Here should go the `hscpipe` compiled program for the entire pipeline created for reducing Hyper Suprime-CAM data downloaded [here](https://hscdata.mtk.nao.ac.jp/hsc_bin_dist/hscpipe/8.4/hscPipe-8.4-centos-7-x86_64.v4.tar.xz) from the [installation manual](https://hsc.mtk.nao.ac.jp/pipedoc/pipedoc_8_e/install_env_e/install.html#install).

I couldn't get the build script to work in Ubuntu 24 given the really outdated packages, so I decided to run Docker instead.


## data_reduction

Placeholder for now. Test folder for data_reduction. I may end up linking it into another folder or mounting an FTP server here.

# Running the docker

Just using `docker compose up` in the root folder should be enough for running the lsst image and mounting everything that's needed.