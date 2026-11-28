# Boreal

Personal desktop theme and shell customization for Omarchy, built with Qt Quick/QML and Quickshell.

Boreal includes a custom top bar and app menu, a semicircular workspace selector, system indicators, a task panel and shortcuts to the clipboard and reminders. A single panel window per monitor handles input across the top bar. The gaps between components pass through mouse events.

- `plugins/` contains the QML components, plugin manifests and JavaScript models.
- `theme/` contains the appearance configuration for the shell, terminals and editors. Use your own wallpaper.
- `palette.json` records the theme's color palette.

This repository is a source snapshot for the Omarchy desktop. The shell components use Omarchy's services and plugin APIs and require a compatible Omarchy and Quickshell environment.

## Model checks

From the repository root, with Node.js:

```sh
node plugins/nacho.boreal-wheel/tests/model.test.js
node plugins/nacho.boreal-tasks/tests/safety.test.js
```

## Credits

The bar and menu adapt components from [Omarchy](https://github.com/omacom/omarchy). The original MIT notice is in [LICENSE.omarchy](LICENSE.omarchy). The task panel adapts [Omado](https://github.com/Maduki-tech/Omado), with its original license and adaptation details in the task plugin directory.
