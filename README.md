# Gentoo Linux Ebuild Overlay for Rhythm Games.

## NOTE

Anything that requires beatoraja 0.8.8 is currently unavailable. Due to upstream changes. See https://mocha-repository.info/download

### How to install?

```
emerge -av app-eselect/eselect-repository
eselect repository add rhythmrepo git https://codeberg.org/summernoway/rhythmrepo.git
emaint sync -r rhythmrepo
```
or 
```
emaint sync
```
to sync all repos on your system.

To install a package from this repo, simply install the package with portage. E.g.

```
emerge -av games-arcade/beatoraja
```

Note that you would likely have to unmask the package.

## To Do:

- jportaudio support for beatoraja + forks
- add stepmania/itgmania/outfox
- write documentation for packages, e.g. how i have file paths configured.