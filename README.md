# lid

Turn Mac sleep off or back on from the terminal.

`lid on` keeps the Mac awake with the lid closed. `lid off` turns normal sleep back on, so closing the lid sleeps the Mac again.

It is a small wrapper around `pmset -a disablesleep`, which sets the `SleepDisabled` power setting for every power source. While that is on, the Mac also will not idle-sleep.

## Install

```sh
sudo ./install.sh
```

The installer copies the command to `/usr/local/bin/lid` and allows your account to run `lid on`, `lid off`, `lid status`, and `lid toggle` as root without a password. Other commands still need a password.

## Use

```sh
lid on       # stay awake, including with the lid closed
lid off      # normal sleep again
lid status
lid toggle
```

A closed Mac that is not sleeping keeps running and can get warm. Turn lid off when you are done.

## Uninstall

```sh
sudo rm -f /usr/local/bin/lid /usr/local/bin/lid-awake /etc/sudoers.d/lidawake
```

## License

MIT
