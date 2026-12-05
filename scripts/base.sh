DIR=`dirname $0`

GS_DATA_DIR="data_dir"
DATA_REPO="geoserver_data_dir"
DATA_REPO_URL="https://github.com/OpenTransitTools/${DATA_REPO}.git"


function check_data_dir() {
  branch=${1:-"main"}

  # download new / clean data_dir
  if [ ! -d "${GS_DATA_DIR}" ]; then
    echo "creating a new geoserver data_dir named '${PWD}/${GS_DATA_DIR}'"
    $DIR/download_clean_data_dir.sh "$branch"
  else
    echo
    echo "'${PWD}/${GS_DATA_DIR}' exists, so not cloning new data dir"
    echo "NOTE: don't know if this existing data dir was originally checked out with branch '$branch'"
    echo
  fi
}
