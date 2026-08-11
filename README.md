# Yihang's Notes

## Publish one note

Keep writing in the local Obsidian vault. To publish an updated or new note, run this from this repository:

```zsh
scripts/publish-note.zsh '3-Research/Notes/Topics/world model/Basic.md' 'World model'
```

The first argument is the note's path in the local Obsidian vault; the optional second argument decides its folder on the website. The script copies the Markdown file and attachments named `<note-name>-*` from `attach/imgs/`, commits, and pushes. GitHub Pages then deploys the update automatically.

For an image to appear on the website, embed it in the source note with Obsidian syntax such as `![[attach/imgs/Basic-1.png]]`.

## Quartz v5

> “[One] who works with the door open gets all kinds of interruptions, but [they] also occasionally gets clues as to what the world is and what might be important.” — Richard Hamming

Quartz is a set of tools that helps you publish your [digital garden](https://jzhao.xyz/posts/networked-thought) and notes as a website for free.

🔗 Read the documentation and get started: https://quartz.jzhao.xyz/

[Join the Discord Community](https://discord.gg/cRFFHYye7t)

## Sponsors

<p align="center">
  <a href="https://github.com/sponsors/jackyzha0">
    <img src="https://cdn.jsdelivr.net/gh/jackyzha0/jackyzha0/sponsorkit/sponsors.svg" />
  </a>
</p>
