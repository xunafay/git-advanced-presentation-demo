#!/usr/bin/env bash

set -e

REPO_NAME="repo"
REMOTE="git@github.com:xunafay/demo-repo.git"
rm -rf $REPO_NAME
cargo init $REPO_NAME --bin
cd $REPO_NAME

git init

update() {
    rsync -av --ignore-times $1 "./"
}

# commit 1
update ../commit1/
git add .
git commit -m "init: repository"

# commit 2
update ../commit2/
git add .
git commit -m "feat: initial rust app"

# commit 3
update ../commit3/
git add .
git commit -m "feat: add compute function"

# create branch on main
git checkout -b feature/a

# commit 4
update ../commit4/
git add .
git commit -m "feat: add double function"

# commit 5
update ../commit5/
git add .
git commit -m "fixup! feat: add double function"

# create branch b on branch a, now we're stacking!
git checkout -b feature/b

# commit 6
update ../commit6/
git add .
git commit -m "feat: add square function"

# commit 7 - introducing a bug
update ../commit7/
git add .
git commit -m "feat: tweak square logic"

# create branch c on branch b
git checkout -b feature/c

# commit 8
update ../commit8/
git add .
git commit -m "feat: add extra function"

# commit 9 - messy commit
update ../commit9/
git add .
git commit -m "wip: debug logging"

git checkout main

# commit 10
update ../commit10/
git add .
git commit -m "chore: update readme"

# setup remote and push
git remote add origin $REMOTE
git push --force -u origin --all
git remote set-head origin main

if ! command -v gh &> /dev/null
then
    echo "gh could not be found, skipping stack init"
    exit
else
    if ! gh extension list | grep -q "stack"
    then
        echo "gh stack extension not found, skipping stack init"
        exit
    else
        gh stack init feature/a feature/b feature/c
    fi
fi

echo ""
echo ""

git log --oneline --graph --all
