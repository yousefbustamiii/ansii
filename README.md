# ansii

**A small terminal tool for turning words into colored ASCII banners.**

Ansii renders text as six-row ANSI Shadow art, with a choice of 18 terminal
colors and an optional clipboard copy.

## Install

On macOS, install the latest published release with one command:

```sh
curl -fsSL https://ansii.is-a.dev/install.sh | bash
```

The installer downloads the prebuilt `ansii` release binary and places it in
`/usr/local/bin`. You do not need to install Swift or build the project.
If macOS asks for administrator permission, approve it to finish the install.

## Use

Start the guided prompts:

```text
ansii
```

Enter a word or phrase, choose a color, and Ansii prints the banner. It asks
before copying the plain banner to your clipboard.

```text
Your text
    |
    v
[ Choose a color ]
    |
    v
Six-row ASCII banner
    |
    v
[ Optional clipboard copy ]
```

## Requirements

- macOS
- An internet connection for installation
- A terminal that supports ANSI colors

## Releases and source

- [GitHub repository](https://github.com/yousefbustamiii/ansii)
- [Latest release](https://github.com/yousefbustamiii/ansii/releases/latest)
- [Installer script](./install.sh)

The installer uses the binary asset named `ansii` attached to the latest
GitHub release.

## License

Ansii is licensed under the Apache License, Version 2.0. See [LICENSE](./LICENSE).
