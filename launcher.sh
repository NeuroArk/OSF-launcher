#!/bin/bash
source openseeface/bin/activate
all_cameras=($(ls "/sys/class/video4linux/"))
total_cameras=${#all_cameras[@]}
select_camera() {
    echo "You have these cameras: "
    for ((i=0; i<$total_cameras; i++))
    do
        echo "$i"
    done
    read -p "Choose one to track: " selected_camera
    start_tracking
}
start_tracking() {
    if [[ $selected_camera =~ ^[0-9]+$ ]]; then
        if [[ $selected_camera -ge 0 && $selected_camera -lt $total_cameras ]]; then
            read -p "Set the port (type a number for the desired port "$'\n'"Or type any text to the default '94345' port): " selected_port
            if [[ $selected_port =~ ^[0-9]+$ ]]; then
                osf_port=$selected_port
            else
                osf_port=94345
            fi
            echo "Starting camera $selected_camera tracking on IP 127.0.0.1 and port $osf_port"
            python facetracker.py -c $selected_camera -i 127.0.0.1 -p $osf_port -W 1280 -H 720 --discard-after 0 --scan-every 0 --no-3d-adapt 1 --max-feature-updates 900
        else
            echo "That camera doesn't exist!"
            select_camera
        fi
    else
        echo "That is not a number!"
        select_camera
    fi
}
select_camera


