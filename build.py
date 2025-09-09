# Written in python because that's easy for people to read and use
# This doesn't do anything fancy, feel free to ignore it or do it yourself

import os
import subprocess
import shutil

base_directory = './src'
bin_directory = "./bin"

for item in os.listdir(base_directory):
    item_path = os.path.join(base_directory, item)
    
    if os.path.isdir(item_path):
        command = ['odin', "build", "." ,"-o=speed"]
        
        if os.path.exists(os.path.join(bin_directory, f"{item}.exe")):
            print(f"\rBuilding {item}... Removing old executable",end="")
            os.remove(os.path.join(bin_directory, f"{item}.exe"))
        print(f"\rBuilding {item}... Compiling              ",end="")
        subprocess.run(command, cwd=item_path)
        print(f"\rBuilding {item}... Moving                 ",end="")
        shutil.move(os.path.join(item_path,f"{item}.exe"),bin_directory)
        print(f"\rBuilding {item}... Finished!              ")
