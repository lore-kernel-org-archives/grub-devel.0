Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eexKq-0007a4-MS
	for mharc-grub-devel@gnu.org; Fri, 26 Jan 2018 01:18:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42392)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wangziheng@outlook.com>) id 1eeuSH-0006x9-R2
	for grub-devel@gnu.org; Thu, 25 Jan 2018 22:13:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wangziheng@outlook.com>) id 1eeuSD-0001R5-PF
	for grub-devel@gnu.org; Thu, 25 Jan 2018 22:13:29 -0500
Received: from mail-oln040092010059.outbound.protection.outlook.com
	([40.92.10.59]:38435
	helo=NAM04-CO1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <wangziheng@outlook.com>)
	id 1eeuSD-0001QY-Dn
	for grub-devel@gnu.org; Thu, 25 Jan 2018 22:13:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
	s=selector1; h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
	bh=zWgI+nCfEXgzt5N1gxmVooVHoYliJsocF/E3zflQJiY=;
	b=s+Qwfkc9P/tTdYhr7yMxtu/+SnzTqG41RAFju71jt7Wuh6B0JwensBbcMKJ93JFpvNrcuNryus5UMQ8nznixuAR3clKLJEodmV1tzqapf0/AYM77b7miRqZrfv6dYlMZRHytMzd9AkYU/zWTxsKsAZBxf1uc+pR4EQyhGLzdaQzo9sioITh8MznGR6ewx9Qp84+lIwTa+y1tpd9SUIHh4tHX2gVPjD2l2Ffq7m7c7KY41VZ/KwtrM7gGCs4V0qi8NH+dcdKiKBFMB85JEa25Os9FOjthSTXjVlpVLusbOWEGy4zoYrIr9q4l8Y3tGFCCU7BbbR0AWCdiMM5ZAynDBg==
Received: from SN1NAM04FT021.eop-NAM04.prod.protection.outlook.com
	(10.152.88.52) by SN1NAM04HT213.eop-NAM04.prod.protection.outlook.com
	(10.152.88.226) with Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id 15.20.428.12;
	Fri, 26 Jan 2018 03:13:23 +0000
Received: from MWHPR02MB2463.namprd02.prod.outlook.com (10.152.88.52) by
	SN1NAM04FT021.mail.protection.outlook.com (10.152.88.149) with
	Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
	15.20.444.13 via Frontend Transport; Fri, 26 Jan 2018 03:13:23 +0000
Received: from MWHPR02MB2463.namprd02.prod.outlook.com ([10.168.204.145]) by
	MWHPR02MB2463.namprd02.prod.outlook.com ([10.168.204.145]) with mapi id
	15.20.0444.016; Fri, 26 Jan 2018 03:13:23 +0000
From: microsoft gaofei <wangziheng@outlook.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: GRUB countdown in VirtualBox
Thread-Topic: GRUB countdown in VirtualBox
Thread-Index: AQHTllNI8TKvOY9aAECYLBhZ7q+jqg==
Date: Fri, 26 Jan 2018 03:13:23 +0000
Message-ID: <MWHPR02MB24631DC8570D8220EC03A621D4E00@MWHPR02MB2463.namprd02.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-incomingtopheadermarker: OriginalChecksum:FE3C4213CD75BC12A435EB1B882309DDF3DB2AC2585F6807A65B8F612D3EF07D;
	UpperCasedChecksum:BBC5119D6D1CD101A51513F633710BCC4896A94A432A150A4DCB4CF87D61A738;
	SizeAsReceived:6795; Count:43
x-tmn: [B4MwzE4oMBD2t5BhUYHDPsq+dZle3gPZ]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; SN1NAM04HT213;
	6:8OChJ9gzFh6ZJIVcEv5wIjk8AJ8QVnMQrzycgbuZd9qnEkZ76jpoUaC/n4A5PMuaXoTCgL8MumKxFxZ5pk7VIg1rqGlLVAl/+y9ZtXWCI+SqVge0pWrwJeQeDUddtZwBx+eEpuFHbRpYV6qTHHsQdbg7rZ0NK6v3hyJi8FCa64ymOVKSfXc3Q90i9l8WnopOmQKZLINi59V4oYv/cUy/yjgfjFUeiFhwoi3uKc67S6A4jptzhVdcZa9RFUkPfgs/FkZSSrqa66wd0U/umM0Xfm8EB1heHHuE4b4MJUeOrUpuJOqn8eGU7ACgqBs9nYxWudKHXVnRroEOyjhxFpiuj9bFVRWssgLSrQr+RP/TSgk=;
	5:xTxXB8hcDWFQMdxY2c0T7DCuAm+XLTDzNvQG+R5e4wnxW6PVaOlkXYC9IPdxj0aROUGBFVXCa2QlyrExWyAal/LHOXPZhyuj2klIneuujneMWeCh2IoUECKETCpOIQBDU1WcIZ5TOpQF/2vtcQktLVhk+gATR7zdg+1a94qop9U=;
	24:wPckvSCWeO/NQNOm5X8DAgtpOGVJB/bdyYliguYwHqxZBj+UQDZXrV9dpwlXjICyQWNIr1vkjNOzb1Hoh4lWF5AJzWEm3nmaZ5+yllXDn5Y=;
	7:OQREQUZ1shaGWdFDHlk/WWdmuCComL1qkNrN+v2dzZi8kref7HaNumdaDqAtf9s49d0G/uocX64A2eapJ0VnYmmKQRkd1d2oXUkKpkZz5oU6sRukyG5mjnWM+zCsE/dXcuk/cRWU+KPXOhYWLitiWdfrrY+GByC0elD/AvxoAkOV5FBVKHoJsZmyJoJILjBKrw523OY8VOYumjZ2TZuF67m30VdmhiLhwiN0MFSpDZU+FrmTrGp9M/N12ifJxL9r
x-incomingheadercount: 43
x-eopattributedmessage: 0
x-microsoft-antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(7020095)(201702061074)(5061506573)(5061507331)(1603103135)(2017031320274)(2017031324274)(2017031323274)(2017031322404)(1603101448)(1601125374)(1701031045);
	SRVR:SN1NAM04HT213; 
x-ms-traffictypediagnostic: SN1NAM04HT213:
x-ms-office365-filtering-correlation-id: 0207f3be-c48b-449b-31aa-08d5646ac2b9
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0; RULEID:(444000031);
	SRVR:SN1NAM04HT213; BCL:0; PCL:0; RULEID:; SRVR:SN1NAM04HT213; 
x-forefront-prvs: 05641FD966
x-forefront-antispam-report: SFV:NSPM; SFS:(7070007)(98901004); DIR:OUT;
	SFP:1901; SCL:1; SRVR:SN1NAM04HT213;
	H:MWHPR02MB2463.namprd02.prod.outlook.com; FPR:; SPF:None; LANG:;
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: multipart/alternative;
	boundary="_000_MWHPR02MB24631DC8570D8220EC03A621D4E00MWHPR02MB2463namp_"
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0207f3be-c48b-449b-31aa-08d5646ac2b9
X-MS-Exchange-CrossTenant-originalarrivaltime: 26 Jan 2018 03:13:23.7927 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN1NAM04HT213
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 40.92.10.59
X-Mailman-Approved-At: Fri, 26 Jan 2018 01:17:59 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 26 Jan 2018 03:13:30 -0000

--_000_MWHPR02MB24631DC8570D8220EC03A621D4E00MWHPR02MB2463namp_
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64

aHR0cHM6Ly93d3cudmlydHVhbGJveC5vcmcvdGlja2V0LzE3NDczICAgICAuIERvZXMgR1JVQiBo
YXZlIHN1Y2ggYSBidWcgd2hpY2ggY2F1c2VzIHNvbWUgc2VudGVuY2VzIG1pc3Npbmcgb3IgaW52
aXNpYmxlID8gSWYgeW91IGFuc3dlciBtZSB5ZXMgLHRoZW4gdGhlIGJ1ZyB0aWNrZXQgaXMgaW52
YWxpZCAuIElmIHlvdSBhbnN3ZXIgbWUgbm8gLHRoZW4gVmlydHVhbEJveCBkZXZlbG9wZXJzIHNo
b3VsZCBmaXggdGhlIGJ1ZyAuDQo=

--_000_MWHPR02MB24631DC8570D8220EC03A621D4E00MWHPR02MB2463namp_
Content-Type: text/html; charset="gb2312"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dgb2312">
<style type=3D"text/css" style=3D"display:none;"><!-- P {margin-top:0;margi=
n-bottom:0;} --></style>
</head>
<body dir=3D"ltr">
<div id=3D"divtagdefaultwrapper" style=3D"font-size:12pt;color:#000000;font=
-family:Calibri,Helvetica,sans-serif;" dir=3D"ltr">
<p style=3D"margin-top:0;margin-bottom:0"><a href=3D"https://www.virtualbox=
.org/ticket/17473" class=3D"OWAAutoLink" id=3D"LPlnk936686" previewremoved=
=3D"true">https://www.virtualbox.org/ticket/17473</a>&nbsp;&nbsp;&nbsp;&nbs=
p; . Does GRUB have such a bug which causes some sentences missing
 or invisible ? If you answer me yes ,then the bug ticket is invalid . If y=
ou answer me no ,then VirtualBox developers should fix the bug .<br>
</p>
</div>
</body>
</html>

--_000_MWHPR02MB24631DC8570D8220EC03A621D4E00MWHPR02MB2463namp_--

