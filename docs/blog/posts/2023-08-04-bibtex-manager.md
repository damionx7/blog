---
title: BibTeX Manager (Android)
date: 2023-08-04
authors: [dax7]
slug: bibtex-manager
categories: [Android, Developer]
---

After my futile attempt to search for bibtex manager for android devices, I ended up creating my own. This app is free to use and without ads and no data collection. 

> BibTex Manager with citations and bibliography support is inbuilt in my other application [Zettel Notes: Markdown Note taking app](https://www.zettelnotes.com/). Check it out!

<!-- more -->

<figure markdown>
  ![BibTeX Manager](../../assets/images/play-store-bibtex-manager.webp){ width="350" }
  <figcaption>BibTex Manager</figcaption>
</figure>

## How to setup

1. Install BibTex Manager from [Play Store](https://play.google.com/store/apps/details?id=org.eu.thedoc.bibtexmanager) or [my F-Droid](../../fdroid.md) repository.

2. Install [Better BibTeX (BBT) extension](https://github.com/retorquere/zotero-better-bibtex/) for [Zotero](https://www.zotero.org/)
3. Setup Auto Export for bibtex file
4. Synchronize bibtex file with android using [syncthing](https://syncthing.net/) or other sync service
5. Open BibTex Manager and select bibtex file.

## Additional Tips

1. Open attachement files (eg. PDF)
   - Synchronize zotero storage folder with android and set path substitution in BibTex manager
   - Click on PDF icon in item entry
2. Copy bibliography 
   - Select your preferred citation style (eg. APA, IEEE)
   - Click on item to open bibliography dialog