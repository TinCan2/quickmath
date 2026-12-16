# quickmath
This is a plugin for [micro](https://github.com/micro-editor/micro) text editor that translates text into Unicode mathematical characters. Inspired heavily by the [jlabbrev](https://github.com/masflam/jlabbrev/tree/master) plugin but geared more towards general mathematical input and not specifically aimed at julia code... This plugin also drops the requirement for the character `\` beginning mathematical input. The symbol list will be expanded as needed.

<div align="center">
  <video src="https://github.com/user-attachments/assets/62d4e131-8280-4e2c-b8d5-b951466af1eb" controls width="640"></video>
</div>

## Usage
The plugin is based solely on the `mathify` command which translates text input into mathematical characters depending on context. Using it after a character sequence `_` tries to subscriptify the sequence while using it after `^` tries to superscriptify it. Using it for any other character sequence tries to convert it to a character in the symbol lookup table found in `tables.lua`.
```
x_123    x₁₂₃          pi    π
x^456    x⁴⁵⁶          int   ∫
```  
Note that for using the command after `^` or `_` with some special sequences found in `tables.lua` transforms the previous character.
```
x^bar    x̅
x^hat    x̂
x_bar    x̲
```

The `mathify` command can be assigned to a shortcut to make typing much faster. This can be done by modifying the `bindings.json` file:

```json
{
  ...
  "Alt-Tab": "lua:quickmath.mathify",
}
```
