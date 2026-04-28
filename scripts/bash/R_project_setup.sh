# This script can be run before starting a new R project, in order to create a suitable folder structure
# usage: bash R_project_setup.sh "$1" "$2"
# -> "$1" lets the user specify the name of the project folder and the .Rproj file
# -> "$2" lets the user specify the dirctory where the folder structure should be built (use absolute path)

cd "$2"

mkdir "$1" 
cd "$1"

for subfolder in data output scripts 
do 
mkdir $subfolder
done

# Create the .Rproj file with required content
cat > "$1".Rproj <<EOF
Version: 1.0

RestoreWorkspace: No
SaveWorkspace: No
AlwaysSaveHistory: Default
EOF

# Create an empty README
touch README.md


cd data
for subdata in processed raw
do
mkdir $subdata
done

cd ../
#mkdir -p output/figures output/reports/html output/reports/pdf

cd scripts
for subscripts in bash qmd
do
mkdir $subscripts
done

