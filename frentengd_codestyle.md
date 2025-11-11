# Frontend Code Style Guide

> Source: 
> Based on [Google HTML/CSS Style Guide](https://google.github.io/styleguide/htmlcssguide.html) and [Google JavaScript Style Guide](https://google.github.io/styleguide/jsguide.html)


## 1. General Principles

- 所有文件必须使用 UTF-8 编码  
- 文件名使用小写字母和中划线（例如：`contact-list.html`、`main-style.css`）  
- 每个页面文件顶部应包含说明注释  
- 避免使用内联样式和内联 JavaScript  
- 保持缩进一致（2 个空格）


## 2. HTML Style

- 使用语义化标签（例如 `<header>`, `<section>`, `<footer>`）  
- 每个标签闭合  
- 属性使用双引号，例如：`<input type="text" name="username">`  
- 使用一致的缩进层级  
- HTML 文件结构示例：
  ```html
  <!DOCTYPE html>
  <html lang="en">
    <head>
      <meta charset="UTF-8" />
      <title>Contacts App</title>
      <link rel="stylesheet" href="style.css" />
    </head>
    <body>
      <div id="app"></div>
      <script src="script.js"></script>
    </body>
  </html>
