# 命令行参数
# 第一个参数：使用什么语言环境
# 第二个参数：使用那个 DNS 的 API
# 第三个参数：add or clean
#python or php
#aly, txy, hwy, godaddy
#add or clean
param([string]$plang, [string]$pdns, [string]$paction)

#ywdblog@gmail.com 欢迎关注我的书《深入浅出HTTPS：从原理到实战》

#填写阿里云的AccessKey ID及AccessKey Secret
#如何申请见https://help.aliyun.com/knowledge_detail/38738.html
$key = ""
$token = ""
################ END ##############

if ("$paction" -ne "clean") {
	$paction="add"
}

$plangs = @("php", "python")
$pdnss = @("aly", "txy", "hwy", "godaddy")

if (($plangs -notcontains $plang) -or ($pdnss -notcontains $pdns)) {
	Write-Error "Not support this language or dns services"
	exit 
}

$suffix = "php"
if ($plang -eq "python") {
	$suffix = "py"
}

$PATH = Split-Path -Path $MyInvocation.MyCommand.Path -Parent
$dnsapi = "$PATH/${plang}-version/${pdns}dns.${suffix}"

"$plang $dnsapi $paction $env:CERTBOT_DOMAIN _acme-challenge $env:CERTBOT_VALIDATION $key $token" | Invoke-Expression

if ("$paction" -eq "add" ) {
	# DNS TXT 记录刷新时间
	Start-Sleep -Seconds 20
}
