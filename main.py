import tkinter as tk
import subprocess
import os
import sys
from pathlib import Path


def openfile(window, editor_widget):
    try:
        # Use zenity for native file dialog
        result = subprocess.run([
            'zenity', 
            '--file-selection',
            '--title=Open File',
            '--file-filter=Text Files | *.txt',
            '--file-filter=Python Files | *.py',
            '--file-filter=All Files | *'
        ], capture_output=True, text=True)
        
        if result.returncode == 0:
            filepath = result.stdout.strip()
        else:
            return  # User cancelled
            
    except FileNotFoundError:
        # Fallback if zenity is not available
        print("Zenity not found, install it with: sudo apt install zenity")
        return
    
    if not filepath or not os.path.exists(filepath):
        return
    
    try:
        editor_widget.delete(1.0, tk.END)
        with open(filepath, 'r', encoding='utf-8') as f:
            content = f.read()
            editor_widget.insert(tk.END, content)
        
        filename = os.path.basename(filepath)
        window.title(f"{filename} - Bate")
    except Exception as e:
        print(f"Error opening file: {e}")


def saveasfile(window,editor_widget):
    content = editor_widget.get(1.0, tk.END)

    try:
        result = subprocess.run(['zenity',
                                '--file-selection',
                                '--save',
                                '--title="Save File'
                                ], capture_output=True, text=True)
        
        if result.returncode == 0:
            filepath = result.stdout.strip()
        else:
            return
        
    except FileNotFoundError as e:
        print(f"Zenity not Found: {e}")
        return
    
    if not filepath or os.path.exists(filepath):
            return
    
    try:
        with open(filepath,'w') as f:
            f.write(content)
    
    except Exception as e:
        print(e)

def get_icon_path():
    """Get the path to the icon file, works for both development and packaged versions"""
    if getattr(sys, 'frozen', False):
        # Running as PyInstaller bundle
        base_path = Path(sys._MEIPASS)
    else:
        # Running as script
        base_path = Path(__file__).parent
    
    return str(base_path / "assets" / "bate-logo.png")

def main():
    window = tk.Tk()
    window.title("Bate - Basic Ahh Text Editor")
    
    # Set window properties for desktop integration
    window.wm_title("Bate - Basic Ahh Text Editor")
    
    # Set window icon
    try:
        icon_path = get_icon_path()
        if os.path.exists(icon_path):
            icon = tk.PhotoImage(file=icon_path)
            window.iconphoto(True, icon)
    except Exception as e:
        print(f"Could not load icon: {e}")
    
    window.rowconfigure(0,minsize=30)
    window.columnconfigure(0,minsize=500)

    editor_widget = tk.Text(window, font="Noto 14")
    editor_widget.grid(row=0,column=0)

    menubar = tk.Menu(window)

    filemenu = tk.Menu(menubar,tearoff=0)

    filemenu.add_command(label="Open", command=lambda: openfile(window,editor_widget))
    filemenu.add_command(label="Save as", command=lambda: saveasfile(window, editor_widget))
 
    menubar.add_cascade(label="File", menu=filemenu)

    window.bind("<Control-s>", lambda x: saveasfile(window, editor_widget))
    window.bind("<Control-o>", lambda x: openfile(window, editor_widget))

    window.config(menu=menubar)

    window.mainloop()


main()
