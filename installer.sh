#!/bin/bash
install_openseeface() {
    echo "1. Cloning the repo.."
    git clone https://github.com/emilianavt/OpenSeeFace
    cd OpenSeeFace
    echo "2. Creating python environment 'openseeface'.."
    python3 -m venv openseeface
    echo "3. Activating 'openseeface' python environment.."
    source openseeface/bin/activate
    echo "4. Installing python dependencies on the 'openseeface' environment.."
    pip install onnxruntime opencv-python pillow numpy
    add_video_permissions_to_user
    echo "6. Copying the 'launcher.sh' file into the OpenSeeFace program folder."
    cp "../launcher.sh" launcher.sh
    echo "7. Making 'launcher.sh' executable."
    chmod +x launcher.sh
    read -p "Done!. Have fun!" goodbye
}
add_video_permissions_to_user() {
    my_groups=$(groups)
    the_video_permission=" video "
    if [[ "$my_groups" == *"$the_video_permission"* ]]; then
        echo "5. Your current user $USER has the required video permissions already."
    else
        echo "5. Your current user $USER has NOT the required video permissions."
        read -p "Add video permissions to user?"$'\n'"y=yes n=no: " should_add_permissions
        if [[ $should_add_permissions == "y" ]]; then
            echo "5. Adding video permissions to user.."
            sudo usermod -aG video $USER
            echo "Now your user has these permissions:"
            groups
        elif [[ $should_add_permissions == "n" ]]; then
            echo "You have choosen to not give your users video permission even while it doesn't have them. This can give you problems while handling your webcams.."
        else
            echo "That option is not valid. "$'\n'"type 'y' for yes or 'n' for no."
            add_video_permissions_to_user
        fi
    fi
}
install_openseeface