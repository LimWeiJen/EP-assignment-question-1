import os

search_dir = "c:/Users/Lim Wei Jen/Downloads"
for root, dirs, files in os.walk(search_dir):
    if "EP assignment" not in root and root != search_dir:
        continue
    for file in files:
        if file.endswith(('.m', '.py', '.js', '.tex', '.html', '.txt', '.md')):
            try:
                with open(os.path.join(root, file), 'r', encoding='utf-8') as f:
                    content = f.read()
                    if 'g_c' in content or 'g(E)' in content or 'fF(E)' in content:
                        print(f"Match found in: {os.path.join(root, file)}")
            except:
                pass
