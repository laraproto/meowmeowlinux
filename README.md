# meowmeowlinux (very yes placeholder name)

Dumb immutable linux distro stuff in here, beware, for you may find stupid.

## Can this be used yet

No.

## Dependencies

Ensure you have `lzip` installed on your host system, as its required for certain tar sources to be pulled.

Buildstream is required here, in addition buildstream has to have requests, dulwich and tomlkit installed in it's environment, install them with the following commands:
```sh
pipx install buildstream
pipx inject buildstream requests dulwich tomlkit
```

For packaging, you will require the latest versions of [alus](https://github.com/Taxrosdev/ALUS) and [alus-bst](https://git.laratheprotogen.dev/meowmeowlinux/alus-bst). Be aware, that the development pace of these tools are quite fast, and you will likely need to update them frequently.
