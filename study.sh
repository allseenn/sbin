#!/usr/bin/env -S bash -i
# set -euox pipefail
. $(dirname $0)/.env
~/.bashrc.d/dirs.sh
YANDEX_PROFILE=~/.config/yandex-browser-beta/Default/
YANDEX_BIN=yandex-browser-beta
CHROME_PROFILE=~/.config/google-chrome/Default/
CHROME_BIN=google-chrome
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
        xdg-open $CLOUD_DIR/Алгебра/07.pdf
        algebra.wiki && code .
        ;;
    2)
        xdg-open $CLOUD_DIR/Алгебра/07.pdf
        algebra && code .
        rm -f $YANDEX_PROFILE/Sessions/*
        $YANDEX_BIN --variations-override-country=us --lang=en-US --new-window https://gemini.google.com $PWD.wiki/Home.md &
        ;;
    3)
        xdg-open $CLOUD_DIR/Геометрия/07-09.pdf
        geometry.wiki && code .
        ;;
    4)
        xdg-open $CLOUD_DIR/Геометрия/07-09.pdf
        geometry && code .
        rm -f $YANDEX_PROFILE/Sessions/*
        $YANDEX_BIN --variations-override-country=us --lang=en-US --new-window https://gemini.google.com $PWD.wiki/Home.md &
        ;;
    5)
        xdg-open $CLOUD_DIR/ТерВер/07-09_1.pdf
        probability.wiki && code .
        ;;
    6)
        xdg-open $CLOUD_DIR/ТерВер/07-09_1.pdf
        probability && code .
        rm -f $YANDEX_PROFILE/Sessions/*
        $YANDEX_BIN --variations-override-country=us --lang=en-US --new-window https://gemini.google.com $PWD.wiki/Home.md &
        ;;
    7)
        xdg-open $CLOUD_DIR/Физика/07.pdf
        physics.wiki && code .
        ;;
    8)
        xdg-open $CLOUD_DIR/Физика/07.pdf
        physics && code .
        rm -f $YANDEX_PROFILE/Sessions/*
        $YANDEX_BIN --variations-override-country=us --lang=en-US --new-window https://gemini.google.com $PWD.wiki/Home.md &
        ;;
    9)
        xdg-open $CLOUD_DIR/Биология/06.pdf
        biology.wiki && code .
        ;;
    10)
        xdg-open $CLOUD_DIR/Биология/06.pdf
        biology && code .
        rm -f $YANDEX_PROFILE/Sessions/*
        $YANDEX_BIN --variations-override-country=us --lang=en-US --new-window https://gemini.google.com $PWD.wiki/Home.md &
        ;;
    11)
        xdg-open $CLOUD_DIR/География/06.pdf
        geography.wiki && code .
        ;;
    12)
        xdg-open $CLOUD_DIR/География/06.pdf
        geography && code .
        rm -f $YANDEX_PROFILE/Sessions/*
        $YANDEX_BIN --variations-override-country=us --lang=en-US --new-window https://gemini.google.com $PWD.wiki/Home.md &
        ;;
    21)
        ## ACE (Associate Cloud Engineer)
        ace.wiki && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN --variations-override-country=us --lang=en-US --new-window https://skills.google $PWD/home.md &
        ;;
    31)
        ## Browser USE
        browser.wiki && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN --variations-override-country=us --lang=en-US --new-window https://docs.browser-use.com/open-source/introduction $PWD/home.md &
        ;;
    32)
        ## Browser USE LAB
        browser && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN --variations-override-country=us --lang=en-US --new-window https://docs.browser-use.com/open-source/introduction $PWD.wiki/home.md &
        ;;
    33)
        ## Playwright
        playwright.wiki && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN --variations-override-country=us --lang=en-US --new-window https://playwright.dev/python/docs/intro $PWD/home.md &
        ;;
    34)
        ## Playwright LAB
        playwright && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN --variations-override-country=us --lang=en-US --new-window https://playwright.dev/python/docs/intro $PWD.wiki/home.md &
        ;;
    35)
        ## UV
        astral.wiki && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN --variations-override-country=us --lang=en-US --new-window https://docs.astral.sh/uv/ $PWD/home.md &
        ;;
    36)
        ## UV LAB
        astral && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN --variations-override-country=us --lang=en-US --new-window https://docs.astral.sh/uv/ $PWD.wiki/home.md &
        ;;
    50)
        ## Introduction to Kubernetes (LFS158)
        kubernetes.wiki && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN --variations-override-country=us --lang=en-US --new-window https://trainingportal.linuxfoundation.org/learn/course/introduction-to-kubernetes $PWD/home.md &
        ;;
    51)
        ## Introduction to Kubernetes lab
        kubernetes && git pull && code .
        rm -f $CHROME_PROFILE/Sessions/*
        $CHROME_BIN --variations-override-country=us --lang=en-US --new-window https://trainingportal.linuxfoundation.org/learn/course/introduction-to-kubernetes $PWD.wiki/home.md &
        ;;
    *)
        echo "Invalid choice. Please run the script again and select a valid option."
        ;;
esac
