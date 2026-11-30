#!/bin/bash
## YUCEL - 10.07.2025 ##
## 10 YIL = 3653 GUN ##
## PATH = "/nfs/nfsdata/intprod/intprod-enverify-enverify-api-new-pvc-7085cba5-b04d-486a-bfc8-8c5933a3a68e/Video/Resized" ##

path=$1 ; [[ -z "$path" ]] && echo "Path bilgisi bos" && exit
dday=$2 ; [[ -z "$dday" ]] && echo "Gun bilgisi bos" && exit
tmpfile=/tmp/delete_resized_files_PROD.LIST
#dosya listeleme
echo "------------------" >> $tmpfile
date >> $tmpfile
find $path -mindepth 1 -type f -mtime "+${dday}" -ls >> $tmpfile
echo "------------------" >> $tmpfile
echo "" >>$tmpfile

#dosya silme
find $path -mindepth 1 -type f -mtime "+${dday}" -delete
