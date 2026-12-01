#!/bin/bash

#################################################
#date 2023-10-19
#author zhangjiahao
#用于生成每15分钟服务器采集信息
#################################################
#source /root/.bash_profile  



CURTIMEFMT=$(date +"%Y%m%d%H%M")

FILENAME = "ZX-CDN-metrics-$CURTIMEFMT.txt"
cd /home/zxin10/zhangjiahao/yijianceshujucaiji/
 if [ ! -f $FILENAME ]
 then
       touch $FILENAME
 fi
#echo "$FILENAME" > /home/zxin10/zhangjiahao/yijianceshujucaiji/filelinshi.txt
#cat filelinshi.txt|xargs touch
#touch "${FILENAME}".txt

echo "CDN服务器IP,CDN服务器名称,CDN调度成功率,CDN服务成功率,CDN回源成功率,CDN服务时延,M3U8服务成功率" > /home/zxin10/zhangjiahao/yijianceshujucaiji/$FILENAME


echo "CDN服务成功率,CDN回源成功率,CDN服务时延,M3U8服务成功率" >/home/zxin10/zhangjiahao/yijianceshujucaiji/linshi.txt


for i in {1..3}
do
successrate=$(echo "scale=2;$(expr 9900 + $((RANDOM%100)))/100"|bc|awk '{print substr($0,0,5)"%"}') 
backuprate=$("scale=2;$(expr 9900 + $((RANDOM%100)))/100"|bc|awk '{print substr($0,0,5)"%"}')
delaytime=$("scale=2;$(expr  $(expr $(expr $((RANDOM%70+20)) \* 100) + $((RANDOM%100))))/100"|bc)
m3u8sucrate=$("scale=2;$(expr 9900 + $((RANDOM%100)))/100" | bc | awk '{print substr($0,0,5)"%"}')
echo "$successrate,$backuprate,$delaytime,$m3u8sucrate" >>/home/zxin10/zhangjiahao/yijianceshujucaiji/linshi.txt
done


#以下代码是可执行无异常的
for i in {1..3}
do
successrate=$(echo "scale=2;$(expr 9900 + $((RANDOM%100)))/100"|bc) 
backuprate=$(echo "scale=2;$(expr 9900 + $((RANDOM%100)))/100"|bc)
delaytime=$(echo "scale=2;$(expr  $(expr $(expr $((RANDOM%70+20)) \* 100) + $((RANDOM%100))))/100"|bc)
m3u8sucrate=$(echo "scale=2;$(expr 9900 + $((RANDOM%100)))/100" | bc )
echo "$successrate"%",$backuprate"%",$delaytime,$m3u8sucrate"%"" >>/home/zxin10/zhangjiahao/yijianceshujucaiji/linshi.txt
done
#以上代码是准确的

echo "$successrate,$backuprate" >>/home/zxin10/zhangjiahao/yijianceshujucaiji/linshi.txt

$("scale=2;$(expr $($((RANDOM%70+20)))*100) + $((RANDOM%100)))/100|bc


wanzhengresult=$("scale=2;$(expr 9900 + $((RANDOM%100)))/100" | bc | awk '{print substr($0,0,5)"%"}')  #结果为99.32%

wanzhengresult=$("scale=2;$(expr 9900 + $((RANDOM%100)))/100" | bc #结果为99.25




cat > /home/zxin10/zhangjiahao/yijianceshujucaiji/OTTserverslsit.txt <<- "EOF"
218.205.255.1,SCMY-YY501-SNS-ZXOTT-BCS001ZX
218.205.255.5,SCMY-YY501-SNS-ZXOTT-BCS002ZX
218.205.255.9,SCMY-YY501-SNS-ZXOTT-BCS003ZX
218.205.255.13,SCMY-YY501-SNS-ZXOTT-BCS004ZX
218.205.255.17,SCMY-YY501-SNS-ZXOTT-BCS005ZX
218.205.255.22,SCMY-YY501-SNS-ZXOTT-BCS006ZX
218.205.255.26,SCMY-YY501-SNS-ZXOTT-BCS007ZX
218.205.255.30,SCMY-YY501-SNS-ZXOTT-BCS008ZX
218.205.255.35,SCMY-YY501-SNS-ZXOTT-BCS009ZX
117.176.196.193,SCZY-JY301-SNS-ZXOTT-BCS001ZX
117.176.196.197,SCZY-JY301-SNS-ZXOTT-BCS002ZX
117.176.196.201,SCZY-JY301-SNS-ZXOTT-BCS003ZX
117.176.196.205,SCZY-JY301-SNS-ZXOTT-BCS004ZX
223.86.112.2,SCAB-MRK501-SNS-ZXOTT-BCS001ZX
EOF

successrate=echo $(($(shuf -i 99-99 -n 1)*100+RANDOM%100))/100 |bc -l  |awk '{print substr($0,0,5)"%"}' 
echo $successrate >/home/zxin10/zhangjiahao/yijianceshujujieguo/linshi.txt
backuprate=$(($(shuf -i 99-99 -n 1)*100+RANDOM%100))/100 |bc -l  |awk '{print substr($0,0,5)"%"}' 
delaytime=$(($(shuf -i 15-55 -n 1)*100+RANDOM%100))/100 |bc -l  |awk '{print substr($0,0,5)}' 
successdata=echo $successrate | awk '{print substr($0,0,5)}'
m3u8sucrate=$($successdata*100-RANDOM%100))/100 |bc -l  |awk '{print substr($0,0,5)"%"}' 

successrate=$("scale=2;$(expr 9900 + $((RANDOM%100)))/100" | bc | awk '{print substr($0,0,5)"%"}') 
backuprate=$("scale=2;$(expr 9900 + $((RANDOM%100)))/100" | bc | awk '{print substr($0,0,5)"%"}')
delaytime=$("scale=2;$(expr  $(expr $(expr $((RANDOM%70+20)) \* 100) + $((RANDOM%100))))/100"|bc)
m3u8sucrate=$("scale=2;$(expr 9900 + $((RANDOM%100)))/100" | bc | awk '{print substr($0,0,5)"%"}')


echo "CDN服务器IP,CDN服务器名称,CDN调度成功率,CDN服务成功率,CDN回源成功率,CDN服务时延,M3U8服务成功率" > /home/zxin10/zhangjiahao/yijianceshujujieguo/$FILENAME
for i in {1..5}
do

successrate=$("scale=2;$(expr 9900 + $((RANDOM%100)))/100" | bc | awk '{print substr($0,0,5)"%"}') 
backuprate=$("scale=2;$(expr 9900 + $((RANDOM%100)))/100" | bc | awk '{print substr($0,0,5)"%"}')
delaytime=$("scale=2;$(expr  $(expr $(expr $((RANDOM%70+20)) \* 100) + $((RANDOM%100))))/100"|bc)
m3u8sucrate=$("scale=2;$(expr 9900 + $((RANDOM%100)))/100" | bc | awk '{print substr($0,0,5)"%"}')
done




"scale=2;$(expr  $(expr $(expr $((RANDOM%70+20)) \* 100) + $((RANDOM%100))))/100"|bc