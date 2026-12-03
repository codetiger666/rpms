#!/bin/bash
# 应用名称
APP_NAME=moontvplus
# 应用运行目录
PROGRAM_PATH=$(dirname "$(realpath "$0")")
NODE_PATH=/usr/local/nodejs/20

source $PROGRAM_PATH/config

export NODE_ENV=production
export PORT=${WORK_PORT}
export HOSTNAME=${WORK_HOST}
export SQLITE_DB_PATH=${WORK_DATA}/moontv.db
export OFFLINE_DOWNLOAD_DIR=${WORK_DATA}

case "$1" in
start)
    if [ -f "$PROGRAM_PATH/$APP_NAME.pid" ]; then
        if  ps -ef | grep $(cat $PROGRAM_PATH/$APP_NAME.pid) | grep -v grep > /dev/null ; then
            echo "${APP_NAME} is runing..."
            exit 0
        fi
    fi
    cd ${PROGRAM_PATH}/app
    export PATH=${NODE_PATH}/bin:$PATH
    ${NODE_PATH}/bin/pnpm start > $PROGRAM_PATH/$APP_NAME.log 2>&1 &
    echo $! > $PROGRAM_PATH/$APP_NAME.pid
    ;;
stop)
    if [ -f "$PROGRAM_PATH/$APP_NAME.pid" ]; then
        if  ps -ef | grep $(cat $PROGRAM_PATH/$APP_NAME.pid) | grep -v grep > /dev/null ; then
            ps -ef | grep $(cat $PROGRAM_PATH/$APP_NAME.pid) | grep -v grep | awk '{print $2}' | xargs -I {} kill {}
            rm $PROGRAM_PATH/$APP_NAME.pid
        fi
    fi
    ;;
status)
    if [ -f "$PROGRAM_PATH/$APP_NAME.pid" ]; then
        if ps -ef | grep $(cat $PROGRAM_PATH/$APP_NAME.pid) | grep -v grep > /dev/null ; then
            echo "$APP_NAME is runing..."
        else
            echo "$APP_NAME is not runing..."
        fi
    else
        echo "$APP_NAME is not runing..."
    fi
    ;;
restart)
    $0 stop
    sleep 5
    $0 start
    ;;
*)
  echo "Usage: $0 {start|stop|status|restart}"
esac
# 正常退出程序
exit 0