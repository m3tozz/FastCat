#!/usr/bin/env bash

# CRLF line-ending fix block
if grep -q $'\r' "$0"; then
    # Script has CRLF, try to fix it
    if command -v dos2unix &>/dev/null; then
        dos2unix "$0"
    elif [[ "$(uname)" == "Darwin" ]] && command -v gsed &>/dev/null; then
        gsed -i 's/\r$//' "$0" # Use gsed on macOS if available
    elif [[ "$(uname)" == "Darwin" ]]; then
        sed -i '' 's/\r$//' "$0" # Use BSD sed on macOS
    else
        sed -i 's/\r$//' "$0" # Use GNU sed on Linux
    fi
    # Re-execute the script with the corrected line endings
    exec bash "$0" "$@"
fi

# Made By M3TOZZ

# Loader function
loader() {
  printf "\033[0m\nFastCat - FastFetch Theme Pack!\n[#####                     ] 25%%  completed.\r"
  sleep 0.3
  clear
  printf "\nFastCat - FastFetch Theme Pack!\n[###############       ] 75%%  completed.\r"
  sleep 0.2
  clear
  printf "\nFastCat - FastFetch Theme Pack!\n[####################] 100%%  completed.\r"
  sleep 0.2
}

# Theme directory mapping
THEMES=(
    [1]="Dragonball" [2]="One-Piece" [3]="Xenia" [4]="Creepy-Pumpkin" [5]="cat_scratch" [6]="Gruvbox" [7]="Dragon" [8]="Phoenix" [9]="Rei_Ayanami" [10]="agk_clan" [11]="aisaka" [12]="geass" [13]="hyprland" [14]="loli" [15]="pochita" [16]="ryuzaki" [17]="fluid_nature"
)

# Prompts the user to select the image rendering protocol with details.
# This is now called AFTER a theme is selected.
prompt_logo_protocol() {
    echo -e "\n\033[1;33mChoose the image rendering protocol for this theme:\033[0m"
    echo -e "-------------------------------------------------------------------"
    echo -e "\033[1;32m[1] auto\033[0m          - (Default) Tries to auto-detect. Works well on Kitty, Ghostty but can be unpredictable."
    echo -e "\033[1;32m[2] kitty\033[0m         - The standard Kitty protocol. Best for Kitty terminal."
    echo -e "\033[1;32m[3] kitty-direct\033[0m  - Fastest protocol. Supported by: WezTerm, Warp, Kitty (PNG only), Ghostty (PNG only)."
    echo -e "\033[1;32m[4] iterm\033[0m         - iTerm2 protocol. Supported by: iTerm2, WezTerm, Konsole."
    echo -e "\033[1;32m[5] sixel\033[0m         - For terminals with Sixel graphics support (e.g., foot, Contour)."
    echo -e "-------------------------------------------------------------------"

    local choice
    while true; do
        echo -ne "\e[1;33mm3tozz\e[0;31m@\033[1;34mfastcat\n\e[0;31m↳\e[1;36m " ; read choice
        case "$choice" in
            1) LOGO_PROTOCOL="auto"; break ;;
            2) LOGO_PROTOCOL="kitty"; break ;;
            3) LOGO_PROTOCOL="kitty-direct"; break ;;
            4) LOGO_PROTOCOL="iterm"; break ;;
            5) LOGO_PROTOCOL="sixel"; break ;;
            *) echo -e "\033[1;31mInvalid choice. Please try again.\033[0m" ;;
        esac
    done
    export LOGO_PROTOCOL
}

# Applies a visual theme by modifying the config on the fly.
# Arguments: $1 = Theme folder name
apply_visual_theme() {
    local theme_dir="$1"
    local config_dest_path="$HOME/.config/fastfetch"

    loader

    # Clean up old config and fastfetch image cache
    rm -rf "$config_dest_path"
    rm -rf "$HOME/.cache/fastfetch/images"
    mkdir -p "$config_dest_path"

    # Copy theme files
    cp -r "$theme_dir/fastfetch/"* "$config_dest_path/"

    local target_config_file="$config_dest_path/config.jsonc"

    # Use a contextual sed command to only modify the type within the "logo" block.
    # Use an explicit if/else for sed to avoid backup file issues on macOS.
    if [[ "$(uname)" == "Darwin" ]]; then
        # For BSD sed on macOS
        sed -i '' '/"logo": {/,/}/s/"type": ".*"/"type": "'"$LOGO_PROTOCOL"'"/' "$target_config_file"
        sed -i '' "s|\"source\": \"|\"source\": \"$config_dest_path/|g" "$target_config_file"
    else
        # For GNU sed on Linux
        sed -i '/"logo": {/,/}/ s/"type": ".*"/"type": "'"$LOGO_PROTOCOL"'"/' "$target_config_file"
        sed -i "s|\"source\": \"|\"source\": \"$config_dest_path/|g" "$target_config_file"
    fi

    clear
    echo "Running fastfetch with the new theme. Errors (if any) will be shown below:"
    fastfetch --show-errors
}

# --- Main Script Flow ---

# The main banner function only displays the menu.
banner() {
  echo -e '\033[0;36m
\033[0;31m______        _   _____       _   
\033[0;33m|  ___|      | | /  __ \     | |  
\033[0;34m| |_ __ _ ___| |_| /  \/ __ _| |_ 
\033[0;35m|  _/ _` / __| __| |    / _` | __|\033[0;31mVisuals-Themes
\033[0;36m| || (_| \__ \ |_| \__/\ (_| | |_ 
\033[0;31m\_| \__,_|___/\__|\____/\__,_|\__| \n    
\e[1;34m[01] \e[0;32mDragonball \e[1;35m[02] \e[0;32mOne-Piece \e[1;31m[03] \e[0;32mXenia
\e[1;37m[04] \e[0;32mCreepy-Pumpkin \e[1;33m[05] \e[0;32mCat_Scratch \e[1;35m[06] \e[0;32mGruvbox
\e[1;35m[07] \e[0;32mDragon \e[1;31m[08] \e[0;32mPhoenix \e[38;2;123;143;204m[09] \e[0;32mRei_Ayanami
\e[1;34m[10] \e[0;32mAgk_Clan \e[1;35m[11] \e[0;32mAisaka \e[1;31m[12]\e[0;32mGeass
\e[1;37m[13] \e[0;32mHyprland \e[1;33m[14] \e[0;32mLoli \e[1;35m[15] \e[0;32mPochita \e[1;34m[16] \e[0;32mRyuzaki
\e[1;34m[17] \e[0;32mfluid_nature \e\e[38;2;163;164;146m[18] \e[0;32mA2\e
\e[3m\e[92mThese themes require an image-supporting terminal emulator.\e[0m
\033[1;31m[P]Preview [x]Exit  [00]Menu  [D]Default-Theme
'
}

# The main loop now handles the complete interaction flow.
while true; do
    clear
    banner
    echo -ne "\e[1;33mm3tozz\e[0;31m@\033[1;34mfastcat\n\e[0;31m↳\e[1;36m " ; read islem

    case "$islem" in
        1|01)
            prompt_logo_protocol
            apply_visual_theme "Dragonball"
            break
            ;;
        2|02)
            prompt_logo_protocol
            apply_visual_theme "One-Piece"
            break
            ;;
        3|03)
            prompt_logo_protocol
            apply_visual_theme "Xenia"
            break
            ;;
        4|04)
            prompt_logo_protocol
            apply_visual_theme "Creepy-Pumpkin"
            break
            ;;
        5|05)
            prompt_logo_protocol
            apply_visual_theme "cat_scratch"
            break
            ;;
        6|06)
            prompt_logo_protocol
            apply_visual_theme "Gruvbox"
            break
            ;;
        7|07)
            prompt_logo_protocol
            apply_visual_theme "Dragon"
            break
            ;;
        8|08)
            prompt_logo_protocol
            apply_visual_theme "Phoenix"
            break
            ;;
	    9|09)
	        prompt_logo_protocol
	        apply_visual_theme "Rei_Ayanami"
	        break
	        ;;
        10|10)
            prompt_logo_protocol
            apply_visual_theme "agk_clan"
            break
            ;;
        11|11)
            prompt_logo_protocol
            apply_visual_theme "aisaka"
            break
            ;;
        12|12)
            prompt_logo_protocol
            apply_visual_theme "geass"
            break
            ;;
        13|13)
            prompt_logo_protocol
            apply_visual_theme "hyprland"
            break
            ;;
        14|14)
            prompt_logo_protocol
            apply_visual_theme "loli"
            break
            ;;
        15|15)
            prompt_logo_protocol
            apply_visual_theme "pochita"
            break
            ;;
        16|16)
            prompt_logo_protocol
            apply_visual_theme "ryuzaki"
            break
            ;;
        17|17)
            prompt_logo_protocol
            apply_visual_theme "fluid_nature"
            break
            ;;
        18|18)
            prompt_logo_protocol
            apply_visual_theme "a2"
            break
            ;;
        00)
            cd ..
            bash ./fastcat.sh -s
            break
            ;;
        P|p)
            # Ask for protocol once, then stay in preview loop
            prompt_logo_protocol
            while true; do
                clear
                echo -e "\033[1;33m--- Preview Mode (Protocol: $LOGO_PROTOCOL) -----------------------\033[0m"
                for key in $(echo "${!THEMES[@]}" | tr ' ' '\n' | sort -n); do
                    echo -e "  \e[1;34m[$key]\e[0;32m ${THEMES[$key]}\033[0m"
                done
                echo -e "\033[1;33m-------------------------------------------------------------------\033[0m"
                echo -e "\033[0;36mType a number to preview · [C] change protocol · [Q] return to menu\033[0m"
                echo -ne "\e[1;33mm3tozz\e[0;31m@\033[1;34mfastcat \033[1;31m(preview)\n\e[0;31m↳\e[1;36m "
                read -r preview_input

                case "$preview_input" in
                    Q|q)
                        clear
                        break
                        ;;
                    C|c)
                        prompt_logo_protocol
                        ;;
                    ''|*[!0-9]*)
                        echo -e "\033[1;31mInvalid input!\033[0m"
                        sleep 1
                        ;;
                    *)
                        choice=$((10#$preview_input))
                        if [[ -n "${THEMES[$choice]+x}" ]]; then
                            local_theme="${THEMES[$choice]}"
                            tmp_dir=$(mktemp -d)
                            config="$tmp_dir/config.jsonc"
                            cp -r "$local_theme/fastfetch/"* "$tmp_dir/"
                            if [[ "$(uname)" == "Darwin" ]]; then
                                sed -i '' '/"logo": {/,/}/s/"type": ".*"/"type": "'"$LOGO_PROTOCOL"'"/' "$config"
                                sed -i '' "s|\"source\": \"|\"source\": \"$tmp_dir/|g" "$config"
                            else
                                sed -i '/"logo": {/,/}/ s/"type": ".*"/"type": "'"$LOGO_PROTOCOL"'"/' "$config"
                                sed -i "s|\"source\": \"|\"source\": \"$tmp_dir/|g" "$config"
                            fi
                            clear
                            echo -e "\033[1;33m--- Preview: $local_theme (not applied) ---\033[0m"
                            fastfetch --config "$config" --show-errors
                            echo -e "\n\033[1;33m--- End of Preview ---\033[0m"
                            echo -e "\033[0;36mPress any key to continue...\033[0m"
                            read -r -n1
                            rm -rf "$tmp_dir"
                        else
                            echo -e "\033[1;31mTheme #$choice not found!\033[0m"
                            sleep 1
                        fi
                        ;;
                esac
            done
            ;;
        D|d)
            echo -e "\n\033[1;33mWarning: There is no 'default' for visual themes.\033[0m"
            sleep 2
            ;;
        x|X)
            clear
            echo -e "\033[1;31mGoodbye!\033[0m"
            exit 1
            ;;
        *)
            echo -e "\n\033[1;31mInvalid selection!\033[0m"
            sleep 1
            ;;
    esac
done
