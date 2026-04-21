# OSF-launcher
Launching OpenSeeFace as service on Linux is way to much of a hassle, given that you have to create and install a python environment in order to install the dependencies, and active it each time you want to launch the program, also find the webcam that you will use, and on top of it all, the program has a lot of launch parameters that you have to understand and configure first; and that is why I made a pretty simple script `launcher.sh` to save you this part and launch OpenSeeFace with a single click.

This mini-script just read the number of cams you have and prompts you to pick one in the linux terminal, to launch it with the default parameters.

Also, I included another file, the `installer.sh` that clones the OpenSeeFace repository, install the required dependencies, and set the video permissions to your current user in order to launch OpenSeeFace on linux without problems.

# Overview
[VSeeFace](https://www.vseeface.icu/) is a puppeteering program that works with [VRM](https://vrm.dev/en/how_to_make_vrm/) models and allows you to get your face webcam input and convert it on data that will be used to animate the model. This program is great and free, and it works perfectly fine on windows, but, on linux it tells another story. 

Launching VseeFace on linux can be challenging, and its complexity can be discouraging, because Wine and Proton has a lot of problems, limitations and bottlenecks while handling the camera permissions and access to its data.
That is exactly why, the author also have shared the program [OpenSeeFace](https://github.com/emilianavt/OpenSeeFace/) in GitHub, which capture the webcam input, transforms it into face animation data, and broadcast it on the local network. This allows to several other programs (including VSeeFace) to work with its data and animate their avatars.

# Usage
Just click set the permissions of both the `installer.sh` and `launcher.sh` to be launched as an application.
If you don't know how to do that, just go to the folder in where you have the scripts, open the terminal and type:

    chmod +x installer.sh && chmod +x launcher.sh

After that, just launch the `installer.sh` first and after it finish just move inside the folder and launch the `launcher.sh` file. 
You can do this by: 
1. **Visually**. Open the OpenSeeFace folder that was created and click the right mouse button after selecting the `launcher.sh` file.
2. **By command line**. Just paste this command on the terminal:

    cd OpenSeeFace && source ./launcher.sh

This will prompt you to choose a camera with a number, just pick one to test it. Afterwards it will ask you to type the desired port or use the default one (94345). If the chosen camera isn't working, just try it with another one and test which one is the cam that you want to use (the webcam light will turn on).
**Note**: Not all cameras shown in the prompt actually works, I have found that some of them are just some kind of placeholder that the O.S. creates by itself.

That's it. Have fun!.