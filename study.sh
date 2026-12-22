#!/usr/bin/env -S bash -i
# set -euox pipefail
. $(dirname $0)/.env
~/.bashrc.d/dirs.sh
YANDEX_PROFILE=~/.config/yandex-browser-beta/Default/
YANDEX_BIN="yandex-browser-beta --variations-override-country=us --lang=en-US --new-window"
CHROME_PROFILE=~/.config/google-chrome/Default/
CHROME_BIN="google-chrome --variations-override-country=us --lang=en-US --no-first-run --no-default-browser-check --hide-crash-restore-bubble" 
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

if [ -z "$1" ]; then
    echo "$MENU"
    read -p "Enter the number of your choice: " choice
else
    choice=$1
fi

case $choice in
    1)
        pkill -9 chrome
        algebra.wiki && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN $CLOUD_DIR/Алгебра/07.pdf $PWD.wiki/Home.md &
        ;;
    2)
        pkill -9 chrome
        algebra && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN $CLOUD_DIR/Алгебра/07.pdf $PWD.wiki/Home.md &
        ;;
    3)
        pkill -9 chrome
        geometry.wiki && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN $PWD.wiki/Home.md $CLOUD_DIR/Геометрия/07-09.pdf&
        ;;
    4)
        pkill -9 chrome
        geometry && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN $PWD.wiki/Home.md $CLOUD_DIR/Геометрия/07-09.pdf&
        ;;
    5)
        pkill -9 chrome
        probability.wiki && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN $CLOUD_DIR/ТерВер/07-09_1.pdf $PWD.wiki/Home.md &
        ;;
    6)
        pkill -9 chrome
        probability && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN $CLOUD_DIR/ТерВер/07-09_1.pdf $PWD.wiki/Home.md &
        ;;
    7)
        pkill -9 chrome 
        physics.wiki && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN $CLOUD_DIR/Физика/07.pdf $PWD.wiki/Home.md &
        ;;
    8)
        pkill -9 chrome 
        physics && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN $CLOUD_DIR/Физика/07.pdf $PWD.wiki/Home.md &
        ;;
    9)
        pkill -9 chrome
        biology.wiki && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN $CLOUD_DIR/Биология/06.pdf $PWD.wiki/Home.md &
        ;;
    10)
        pkill -9 chrome
        biology && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN $CLOUD_DIR/Биология/06.pdf $PWD.wiki/Home.md &
        ;;
    11)
        pkill -9 chrome 
        geography.wiki && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN $CLOUD_DIR/География/06.pdf $PWD.wiki/Home.md &
        ;;
    12)
        pkill -9 chrome 
        geography && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN $CLOUD_DIR/География/06.pdf $PWD.wiki/Home.md &
        ;;
    21)
        ## ACE (Associate Cloud Engineer)
        pkill -9 chrome
        ace.wiki && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN https://skills.google $PWD/home.md &
        ;;
    31)
        ## Browser USE
        pkill -9 chrome
        browser.wiki && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN https://docs.browser-use.com/open-source/introduction $PWD/home.md &
        ;;
    32)
        ## Browser USE LAB
        pkill -9 chrome
        browser && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN https://docs.browser-use.com/open-source/introduction $PWD.wiki/home.md &
        ;;
    33)
        ## Playwright
        pkill -9 chrome
        playwright.wiki && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN https://playwright.dev/python/docs/intro $PWD/home.md &
        ;;
    34)
        ## Playwright LAB
        pkill -9 chrome
        playwright && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN https://playwright.dev/python/docs/intro $PWD.wiki/home.md &
        ;;
    35)
        ## UV
        pkill -9 chrome
        astral.wiki && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN https://docs.astral.sh/uv/ $PWD/home.md &
        ;;
    36)
        ## UV LAB
        pkill -9 chrome
        astral && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN https://docs.astral.sh/uv/ $PWD.wiki/home.md &
        ;;
    50)
        ## Introduction to Kubernetes (LFS158)
        pkill -9 chrome
        kubernetes.wiki && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN https://trainingportal.linuxfoundation.org/learn/course/introduction-to-kubernetes $PWD/home.md &
        ;;
    51)
        ## Introduction to Kubernetes lab
        pkill -9 chrome
        kubernetes && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN https://trainingportal.linuxfoundation.org/learn/course/introduction-to-kubernetes $PWD.wiki/home.md &
        ;;
    *)
        echo "Invalid choice. Please run the script again and select a valid option."
        ;;
esac
