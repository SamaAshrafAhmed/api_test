@echo off

set TOKEN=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
set OWNER=SamaAshrafAhmed
set REPO=api_test
set BASE=main

echo Starting PR generation...

for /L %%i in (1,1,100) do (

echo -----------------------------
echo Creating PR %%i

git checkout %BASE%
git checkout -b feature-%%i

set /A commits=%random% %% 5 + 1

for /L %%c in (1,1,%commits%) do (
  echo change %%c for PR %%i >> file%%i.txt
  git add .
  git commit -m "commit %%c for PR %%i"
)

git push origin feature-%%i

echo Creating PR via GitHub API...

curl -s -X POST https://api.github.com/repos/%OWNER%/%REPO%/pulls ^
-H "Authorization: Bearer %TOKEN%" ^
-H "Accept: application/vnd.github+json" ^
-d "{\"title\":\"Feature %%i\",\"head\":\"feature-%%i\",\"base\":\"%BASE%\",\"body\":\"Automated PR %%i\"}"

)

echo Finished creating PRs
pause