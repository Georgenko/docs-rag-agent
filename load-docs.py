from pathlib import Path

pages = []
for path in Path("docs-final").rglob("*.md*"):  # matches .md and .mdx
    pages.append({
        "source": str(path),
        "product": path.parts[1],  # "langchain" or "langgraph"
        "text": path.read_text(encoding="utf-8"),
    })
print(len(pages))
print(pages[0])
