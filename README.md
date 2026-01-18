# spellcheck

Lightweight spellchecker using the hunspell en_US dictionary.

## Usage
```
spellcheck [file_path] OR [directory] [extension]
```

Using a filepath:
```
spellcheck notes.txt
```

Using a directory:
```
spellcheck . .txt
```

## Dependencies

### Hunspell

[Hunspell](https://github.com/hunspell/hunspell) is *the* open source
spellchecking library. Installation dependes on the system on which it is to be
installed.

#### Windows
```pwsh
choco install hunspell.portable
```

#### Mac
```
brew install hunspell
```

#### Linux
```
sudo apt-get install hunspell
```

### en_US dictionary

After installing Hunspell, you must install the `en_US` dictionary.

#### Windows/Mac

1. Download the
[dictionary](https://github.com/wooorm/dictionaries/tree/main/dictionaries/en)
files (both files: `.dic` and `.aff`).
2. Place them in hunspell's dictionary SEARCH PATH.

- To add a new directory to the search path, add the directory to the `DICPATH`
environment variable.
- To view the search path, use `hunspell -D`:

#### Linux

Install directly from a package manager:
```
sudo apt-get install hunspell-en-us
```

