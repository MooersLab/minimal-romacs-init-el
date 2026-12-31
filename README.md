![Version](https://img.shields.io/static/v1?label=romacs-init-el&message=0.1.1&color=brightgreen)
![License: gpl-3.0](https://img.shields.io/badge/License-GPL%20v3-blue.svg)

# Initialization file for Romacs to make it look like GNU Emacs 

This configuration focuses on writing research papers more than coding.
It supports both activities with Org mode and LaTeX.
It includes my [latex-babel]() package that supports literate programming in LaTeX.

I am not aware of any publishers that accept manuscripts written in Org.
You must upload a TeX file exported from Org mode.
These exported files often contain excess LaTeX cruft that must be manually deleted for publishers' manuscript submission software to accept them.
This is an error-prone process.

Publishers often insist that you use their LaTeX template, so exporting from Org mode adds the extra pain of copying and pasting paragraphs one at a time from the exported text file into the publisher's LaTeX template.
It seems to me that it is simpler to write the manuscript in LaTeX from the beginning.
There hasn't really been much difference in the amount of hypertext involved in LaTeX compared to Org mode, so I don't think Org mode has much of an advantage here.

In contrast, I use a writing log to record my thinking about my writing project.
I also include correspondence and other metadata related to the writing project in the writing log.
I think Org-mode is well suited for this kind of activity.
I have templates for this writing log on MooersLab in both \LaTeX and Org-mode.

I can tolerate switching between Org mode and LaTeX.
In a certain sense, working in these two kinds of documents keeps that work separated and more isolated.
I like that because I want to focus on one thing at a time without distraction.

I deployed James Cherti's [minimal-emacs](https://github.com/jamescherti/minimal-emacs.d), after adapting it for [Romacs](https://github.com/romacs-org/romacs).

Romacs is a rewrite of Emacs; it replaces Emacs's C and C++ core with Rust.
Romacs includes some built-in features that required external packages with GNU Emacs.
My port to Romacs reduced the number of external packages from 334 to 279.
In contrast, my port to Neomacs retained almost all of my GNU Emacs packages.
In this respect, Romacs is different from Neomacs, 
which seems to strive to be a more faithful port of core Emacs to Rust.

Romacs promises to enable GPU and multithreading support.
Although this package is alpha, I find it stable enough for daily use.

This deployment includes my customizations and package configurations.
I am using this on a 2024 MacBook Pro with an M4 chip.
I spent several hours porting my Emacs32 configuration files to Romacs.
The packages are managed with `use-package` and the built-in `package.el`.

My configuration includes code to generate a mode line that Romacs lacks out of the box.
I also include configuration of a tab bar and menu bar.
They are squished together on the same line at the top of the buffer.
The menu bar is still buggy.

There are no Romacs pull-down menus on the system toolbar in macOS.
Nonetheless, you can still access the wonders of the anju package via pop-up menus activated with a mouse click in a buffer.
Essentially, I have recreated my Emacs home environment inside Romacs to feel like the GNU Emacs I love while enjoying Romacs's enhanced speed.
I am posting these files to save others time.

If you want a truly fresh restart with Emacs, I recommend focusing first on what Romacs already includes.
For example, it has a built-in Chromium web browser, so you can finally enjoy YouTube videos inside an Emacs buffer without installing extra software.
It has a great built-in PDF reader.
It has a built-in version of tree sitter.
You might find that you will not need to import that many packages to support your existing workflows


# Demonstrations

I recorded these GIFs in Romacs with the configuration in this repository.

## Moorhen beside an org-mode file

[Moorhen](https://moorhen.org) displays the crystal structure of T4 lysozyme from Protein Data Bank entry [1LW9](https://www.rcsb.org/structure/1LW9) in Romacs' built-in browser.
Click the molecule and drag with the mouse to rotate the model.
The browser needs the `--with-cef` option in the installation command below.
Moorhen is a separate program and is not included in this repository.

![The structure of T4 lysozyme, 1LW9, rotates in Moorhen in the romacs browser beside an org-mode file.](images/moorhen-1lw9.gif)

## Folding the sections of a LaTeX file

These demos are using the [latex-fold-subsection](https://github.com/MooersLab/latex-fold-subsection-el) package.

`C-c f 1` shows only the sections, and `C-c f 2` adds the subsections.
`C-c f n` moves to the next heading, `C-c f t` opens or closes one block, and `C-c f a` shows all of the text again.

![The sections and subsections of a LaTeX file are folded and unfolded.](images/latex-folding.gif)

## Inserting a citation

`C-c b` searches the BibTeX library with citar and inserts the chosen citation.

![A citation is found by author name and inserted in an org-mode file.](images/insert-citation.gif)

## Capturing a DOI from an open PDF

Hold `Control` and `Option`, and drag a box around the DOI in a PDF that is open in romacs.
[Tesseract](https://github.com/tesseract-ocr/tesseract) reads the box through the [tesseract.el](https://github.com/SebastianMeisel/tesseract.el) package, and the DOI is copied to the clipboard.
`C-c C-g` then opens its prompt with the DOI already filled in, so there is no need to paste it.
After you choose the BibTeX file and the folder for the PDF, org-ref adds the BibTeX entry and downloads the PDF if it can find a copy that you may access.
Tesseract can misread a character, so the DOI is checked against the text of the PDF when the PDF has any.
A scanned page has no such text, so compare the copied DOI with the page.
A box without a DOI copies all of the text that it contains.
This demo needs the `tesseract` program, which `brew install tesseract` installs.

![A box is dragged around the DOI of an open article, and its BibTeX entry and PDF are retrieved.](images/doi-capture.gif)

The article in this demo is by [Mondal and coauthors (2018)](https://doi.org/10.1371/journal.pcbi.1006180) and has a Creative Commons Attribution License.

## Adding a linked note

`M-x autoslip-roam-insert-next-child` suggests the next folgezettel address, creates the child note, and links the parent and child notes to each other. The package [autoslip-roam](https://github.com/MooersLab/autoslip-roam) implements a folgezettel approach to organizing a zettelkasten. It supports the autogeneration of backlinks. It was inspired by Niklas Luhmann's writings on his use of zettelkastens.

![Note 1.2b is created as a child of note 1.2, with a link back to its parent.](images/linked-note.gif)

# Installing romacs

I installed romacs with curl as follows:

```bash
curl -fsSL https://romacs.org/install.sh | bash -s -- --with-cef --with-mpv
```

# Starting Romacs

Enter `romacs` in the terminal or double-click on the icon in the `/Applications` folder.

# Warning

It is not a good idea to open the same document in different flavors of Emacs at the same time.

# Installing this configuration

This configuration differs from my previous ones in that I switched from using straight to use-package.
The `:vc` option in the latter package negates the need to continue using straight for package management.

Romacs reads its configuration from `~/.config/romacs`, so clone the repository to that folder.
If you already have a folder with that name, move it elsewhere first.

```bash
git clone https://github.com/MooersLab/minimal-romacs-init-el.git ~/.config/romacs
```

Then start romacs by entering `romacs` in the terminal.

The first start needs an internet connection because it installs 280 packages.
This took about 4 minutes on my computer.
Later starts skip this step.

You may see error messages about a missing `~/org-roam` folder and a missing `global.bib` file.
They do not stop the startup.
See below the section on file paths.

Git must be installed beforehand because about 50 of the packages are cloned from sites such as GitHub.
Several packages also call external programs, such as aspell, fswatch, and ltex-ls-plus.
You can install these programs with Homebrew or MacPorts.
A package whose program is missing reports this in the `*Messages*` or `*Warnings*` buffer.

# Files

| File                           | Purpose                                                                                      |
|--------------------------------|----------------------------------------------------------------------------------------------|
| `init.el`                      | The file that romacs reads first. Sets the package archives and loads the other files.       |
| `base-settings.el`             | Basic settings taken from the `init.el` of minimal-emacs.d. Do not edit this file.           |
| `post-init.el`                 | My customizations and package configurations. Edit this file.                                |
| `custom-vars.el`               | Choices saved by `M-x customize`. romacs rewrites this file.                                 |
| `compat/`                      | Libraries that romacs left out but some packages still need, mostly copied from GNU Emacs.   |
| `private-post-init.el.example` | Template for your own private settings. See the next section.                                |
| `images/`                      | The GIFs shown in this README.                                                               |
| `.gitignore`                   | Keeps private files and generated files out of the repository.                               |

romacs does not use the `early-init.el`, `pre-init.el`, and other startup files of minimal-emacs.d.
The settings that I needed from them are in `init.el`.

`init.el` loads `base-settings.el` and then `post-init.el`.
`post-init.el` loads `custom-vars.el` and, when it is present, `private-post-init.el`.

To update the packages, run `M-x package-upgrade-all` for those from the archives and `M-x package-vc-upgrade-all` for those cloned from GitHub and similar sites.

# Keeping personal settings in a private file

Some settings only make sense on one computer.
Examples are packages that I am still developing and load from a local folder, paths to my own notes and data, and my e-mail address.
These settings do not belong in a shared file.
A reader would have to find them and comment them out before Emacs would start.

I keep such settings in a second file, `private-post-init.el`, that is not in this repository.
`post-init.el` loads this file when it is present and skips it when it is absent.
The loader sits after the message `Start loading user-made packages.` in `post-init.el`.

- When the file is absent, Emacs prints `No private-post-init.el found. Skipping private configuration.` and continues.
- When the file is present, Emacs prints `Loaded private-post-init.el.` after loading it.
- When the file contains an error, Emacs shows a warning and continues with the rest of `post-init.el`.

As a result, this configuration starts without any private file, and you do not need to comment out any of my lines.

## Using the example file

To add your own private settings, copy the example and edit the copy.

```bash
cp private-post-init.el.example private-post-init.el
```

Every form in the example is commented out, so the copy does nothing until you edit it.
The file has two sections.

| Section | When it runs                                                        | Use it for                                                                 |
|---------|---------------------------------------------------------------------|----------------------------------------------------------------------------|
| EARLY   | At the point where `post-init.el` loads the file.                   | Local packages and settings that do not depend on other packages.          |
| LATE    | From `after-init-hook`, after all of `post-init.el` has loaded.     | Code that needs packages configured later, such as transient or hydra.     |

Place a setting for a package that `post-init.el` configures inside `with-eval-after-load`.
The example shows this for ebib.

## Keeping the private file private

Do not add `private-post-init.el` to a public repository.
The `.gitignore` file already excludes it.
That file ignores everything in this folder except the files listed in it, because romacs and its packages also store histories and databases here.
To track another file, add a line for it to `.gitignore`.
I keep my own private file in a separate private repository.

# Paths that you will want to change

`post-init.el` still contains paths that point to folders on my computer.
None of them stops Emacs from starting, but the features that use them will not work until you change them.
Search `post-init.el` for these strings.

| Path                          | Used for                                              |
|-------------------------------|-------------------------------------------------------|
| `~/org`                       | Task files, project registry, and project logs.       |
| `~/org-roam`                  | The org-roam zettelkasten.                            |
| `~/globalbibtex/global.bib`   | The main BibTeX library.                              |
| `~/0papersLabeled`            | Article PDFs named by citekey.                        |
| `~/0booksLabeled`             | Book PDFs named by citekey.                           |
| `~/e30fewpackages`            | Snippets, tree-sitter grammars, language servers, and a word list from my earlier Emacs 30 setup. |
| `~/minimal-emacs.d`           | The list of news feeds for elfeed and the folder where Whisper is installed. |
| `~/2026words`                 | My daily writing files.                               |
| `~/6003TimeTracking`          | The time-tracking database.                           |
| `~/Howm`                      | Notes for howm.                                       |
| `~/languagetool-data`         | The n-gram data for LanguageTool.                     |
| `~/.nvm/versions/node`        | Node.js programs, such as textlint and Claude Code.   |
| `/opt/local/bin`              | Python and Jupyter from MacPorts.                     |
| `/opt/homebrew/bin/node`      | Node.js from Homebrew.                                |
| `/usr/local/texlive/2025`     | TeX Live.                                             |

Also search for `mp312`, which is the name of my Jupyter kernel, and replace it with yours.

# Grammar checking sends your text to LanguageTool

The `grammar-card` package is on by default in Org, Markdown, LaTeX, and text buffers.
It sends the text to the LanguageTool website and needs an account there.
Set these variables in `~/.zshenv` to use your account.

```bash
export LANGUAGETOOL_USERNAME="you@example.org"
export LANGUAGETOOL_API_KEY="your-key"
```

If you do not want your text sent to this website, remove the `:hook` line from the `grammar-card` block in `post-init.el`.
You can also set `grammar-card-server-url` to a LanguageTool server on your own computer.


# Features

My configuration supports the heavy use of these features:

- Speech-to-Text: Use of Whisper for dictation into Emacs and for processing audio files from DVRs.
- org-mode for writing project log files for tracking plans, decisions, correspondence, and progress.
- LaTeX with org-mode-like functions for writing research papers.
- Use of my four-digit folder indexing system for project management. The numbers enable rapid navigation between folders and opening of writing log file and manuscript files.
- autoslip-roam: my implementation of folgezettels on top of org-roam. It automates backlink creation, thereby saving time.
- citar for bibliographic management.
- org-ref for BibTeX and PDF retrieval, auto-renaming, and auto-filing.

In LaTeX buffers, the `C-c f` prefix folds and unfolds sections with my [latex-fold-subsections](https://github.com/MooersLab/latex-fold-subsection-el) package.

# Update history

| Version | Date       | Changes                                                                                                          |
|---------|------------|------------------------------------------------------------------------------------------------------------------|
| 0.1.0   | 2026-12-30 | First release. |
| 0.1.1   | 2026-12-31 | Addition of Giffs to README.md and further edits. |

# Sources of funding

- NIH: R01 CA242845
- NIH: P30 CA225520 (PI: R. Mannel)
- NIH: P20 GM103640 and P30 GM145423 (PI: A. West)

# Author

Blaine Mooers, Department of Biochemistry and Physiology, University of Oklahoma Health Sciences Center, blaine-mooers@ou.edu.
