# Usage of nextcloud-exporter:
#   -a, --addr string          Address to listen on for connections. (default ":9205")
#       --auth-token string    Authentication token. Can replace username and password when using Nextcloud 22 or newer.
#   -c, --config-file string   Path to YAML configuration file.
#       --enable-info-apps     Enable gathering of apps-related metrics.
#       --enable-info-update   Enable gathering of system update-related metrics.
#       --login                Use interactive login to create app password.
#   -p, --password string      Password for connecting to Nextcloud.
#   -s, --server string        URL to Nextcloud server.
#   -t, --timeout duration     Timeout for getting server info document. (default 5s)
#       --tls-skip-verify      Skip certificate verification of Nextcloud server.
#   -u, --username string      Username for connecting to Nextcloud.
#   -V, --version              Show version information and exit.


# # Generate random value (for example using openssl)
# TOKEN=$(openssl rand -hex 32)
# 
# # Set token (using the occ console application)
# occ config:app:set serverinfo token --value "$TOKEN"

VERSION='0.8.0'

docker run -d \
    --name nextcloud-exporter \
    -p 9205:9205 \
    -e NEXTCLOUD_AUTH_TOKEN="" \
    -e NEXTCLOUD_SERVER="http://192.168.1.109" \
    -e NEXTCLOUD_TLS_SKIP_VERIFY="true" \
    xperimental/nextcloud-exporter:$VERSION
