#!/usr/bin/env -S bash -i
# set -euox pipefail
. $(dirname $0)/.env
~/.bashrc.d/dirs.sh
YANDEX_PROFILE=~/.config/yandex-browser-beta/Default/
YANDEX_BIN="yandex-browser-beta --variations-override-country=us --lang=en-US --new-window"
CHROME_PROFILE=~/.config/google-chrome/Default/
CHROME_BIN="google-chrome --no-first-run --no-default-browser-check --hide-crash-restore-bubble --profile-directory=Default --new-window" 
CLOUD_DIR=$(echo exit | cloud.sh 2)

MENU="
Choose discipline:
1. Algebra
2. Algebra lab
3. Geometry
4. Geometry lab
5. Probability
6. Probability lab
7. Physics
8. Physics lab
9. Biology
10. Biology lab
11. Geography
12. Geography lab
21. ACE (Associate Cloud Engineer)
31. Browser USE
32. Browser USE lab
33. Playwright
34. Playwright lab
35. UV astral
36. UV astral lab
50. Introduction to Kubernetes (LFS158)
51. Introduction to Kubernetes lab
"

pkill -f "google-chrome" || true

rm -rf ~/.config/google-chrome/Default/Sessions/* \
       ~/.config/google-chrome/Default/Current* \
       ~/.config/google-chrome/Default/Last*
sed -i 's/"exit_type":"Crashed"/"exit_type":"Normal"/g; s/"exited_cleanly":false/"exited_cleanly":true/g; s/"restore_on_startup":1/"restore_on_startup":5/g' ~/.config/google-chrome/Default/Preferences

if [ -z "$1" ]; then
    echo "$MENU"
    read -p "Enter the number of your choice: " choice
else
    choice=$1
fi

case $choice in
    1)
        algebra.wiki && code .
        $CHROME_BIN $CLOUD_DIR/Алгебра/07.pdf $PWD/Home.md &
        ;;
    2)  
        algebra && code .  
        $CHROME_BIN $CLOUD_DIR/Алгебра/07.pdf $PWD.wiki/Home.md &
        ;;
    3)
        geometry.wiki && code .  
        $CHROME_BIN $PWD/Home.md $CLOUD_DIR/Геометрия/07-09.pdf&
        ;;
    4)
        geometry && code .  
        $CHROME_BIN $PWD.wiki/Home.md $CLOUD_DIR/Геометрия/07-09.pdf&
        ;;
    5)
        probability.wiki && code .  
        $CHROME_BIN $CLOUD_DIR/ТерВер/07-09_1.pdf $PWD/Home.md &
        ;;
    6)
        probability && code .  
        $CHROME_BIN $CLOUD_DIR/ТерВер/07-09_1.pdf $PWD.wiki/Home.md &
        ;;
    7)
        physics.wiki && code .  
        $CHROME_BIN $CLOUD_DIR/Физика/07.pdf $PWD/Home.md &
        ;;
    8)
        physics && code .  
        $CHROME_BIN $CLOUD_DIR/Физика/07.pdf $PWD.wiki/Home.md &
        ;;
    9)
        biology.wiki && code .  
        $CHROME_BIN $CLOUD_DIR/Биология/06.pdf $PWD/Home.md &
        ;;
    10)
        biology && code . 
        $CHROME_BIN $CLOUD_DIR/Биология/06.pdf $PWD.wiki/Home.md &
        ;;
    11)
        geography.wiki && code . 
        $CHROME_BIN $CLOUD_DIR/География/06.pdf $PWD/Home.md &
        ;;
    12)
        geography && code . 
        $CHROME_BIN $CLOUD_DIR/География/06.pdf $PWD.wiki/Home.md &
        ;;
    21)
        ## ACE (Associate Cloud Engineer)
        ace.wiki && git pull && code .
        $CHROME_BIN https://skills.google $PWD/home.md &
        ;;
    31)
        ## Browser USE
        browser.wiki && git pull && code .
        $CHROME_BIN https://docs.browser-use.com/open-source/introduction $PWD/home.md &
        ;;
    32)
        ## Browser USE LAB
        browser && git pull && code .
        $CHROME_BIN https://docs.browser-use.com/open-source/introduction $PWD.wiki/home.md &
        ;;
    33)
        ## Playwright
        playwright.wiki && git pull && code .
        $CHROME_BIN https://playwright.dev/python/docs/intro $PWD/home.md &
        ;;
    34)
        ## Playwright LAB
        playwright && git pull && code .
        $CHROME_BIN https://playwright.dev/python/docs/intro $PWD.wiki/home.md &
        ;;
    35)
        ## UV
        astral.wiki && git pull && code .
        $CHROME_BIN https://docs.astral.sh/uv/ $PWD/home.md &
        ;;
    36)
        ## UV LAB
        astral && git pull && code .
        $CHROME_BIN https://docs.astral.sh/uv/ $PWD.wiki/home.md &
        ;;
    50)
        ## Introduction to Kubernetes (LFS158)
        kubernetes.wiki && git pull && code .
        $CHROME_BIN https://trainingportal.linuxfoundation.org/learn/course/introduction-to-kubernetes $PWD/home.md &
        ;;
    51)
        ## Introduction to Kubernetes lab
        kubernetes && git pull && code .
        $CHROME_BIN https://trainingportal.linuxfoundation.org/learn/course/introduction-to-kubernetes $PWD.wiki/home.md &
        ;;
    *)
        echo "Invalid choice. Please run the script again and select a valid option."
        ;;
esac
