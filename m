Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fgHMU-0005HG-74
	for mharc-grub-devel@gnu.org; Thu, 19 Jul 2018 18:25:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40222)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bfinn@nutanix.com>) id 1fgHMR-0005Gp-94
	for grub-devel@gnu.org; Thu, 19 Jul 2018 18:25:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bfinn@nutanix.com>) id 1fgHMO-0000HR-3u
	for grub-devel@gnu.org; Thu, 19 Jul 2018 18:25:23 -0400
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12]:57844)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <bfinn@nutanix.com>) id 1fgHMN-0000GE-5J
	for grub-devel@gnu.org; Thu, 19 Jul 2018 18:25:19 -0400
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
	by mx0b-002c1b01.pphosted.com (8.16.0.22/8.16.0.22) with SMTP id
	w6JMPEAJ012013; Thu, 19 Jul 2018 15:25:14 -0700
Received: from nam04-sn1-obe.outbound.protection.outlook.com
	(mail-sn1nam04lp0082.outbound.protection.outlook.com [216.32.180.82])
	by mx0b-002c1b01.pphosted.com with ESMTP id 2kb27v84dy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NOT);
	Thu, 19 Jul 2018 15:25:14 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
	s=selector1;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=8qE1H34Jwjcm/SS4CTgUpZZGdqzL1GeujjU/5AWImbQ=;
	b=viAXVl3UbZ3LoWQpvEVpSSnZLpM9EOiBZEsOTrJZ3V/ngbshbJbT9ov8Gg2i2hSaIwFYEgnaf+rCJND1oXhVQwr6xugbQZ12o/Q3QGW08WNzXGPddcDPpXtDk+b5BqfBsaAihHGGzyzyDlEb0Ew1a3cKiT7kjJcbbklhZjJ/IvM=
Received: from BYAPR02MB4024.namprd02.prod.outlook.com (20.176.248.150) by
	BYAPR02MB5285.namprd02.prod.outlook.com (20.177.124.78) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.952.20; Thu, 19 Jul 2018 22:25:11 +0000
Received: from BYAPR02MB4024.namprd02.prod.outlook.com
	([fe80::d537:e45b:f157:5e4a]) by
	BYAPR02MB4024.namprd02.prod.outlook.com
	([fe80::d537:e45b:f157:5e4a%2]) with mapi id 15.20.0952.021;
	Thu, 19 Jul 2018 22:25:11 +0000
From: Brian Finn <bfinn@nutanix.com>
To: Christian Hesse <list@eworm.de>
CC: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Signing keys for releases on ftp.gnu.org
Thread-Topic: Signing keys for releases on ftp.gnu.org
Thread-Index: AQHUHieHBfDJLQ6M1ESQ5NrkV0n/VKSUgq+AgAKfdZY=
Date: Thu, 19 Jul 2018 22:25:11 +0000
Message-ID: <BYAPR02MB4024FEC7E60A2DD731462405A9520@BYAPR02MB4024.namprd02.prod.outlook.com>
References: <BYAPR02MB40244BDE8C64114F357AD3B3A95C0@BYAPR02MB4024.namprd02.prod.outlook.com>,
	<20180718082101.7087ce36@leda>
In-Reply-To: <20180718082101.7087ce36@leda>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [96.88.75.115]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; BYAPR02MB5285;
	7:pjXtLlXGK2BwmPLy3Owas4mV1RVks7FvrRWOkdVlid5rcFoE4vZo/eAAEsD5LrWK//kdce4bhX8bwOnJK255CMPI5ZOMCWwrcQBV6HMG8pgjqDS5buHtuTSNS6FLn258UOuFFjtojbnA5FgG484o48cXIkZzW/UGG8uocbx5jVI4KnuF7bcrVsR3C9CrQMlFLdl4tBa0YPr15L3lB9IWVPF6nElsugXEorAy3Nr1JN7Y5dX8kJYg+M5GBVQmjZ1u
x-ms-exchange-antispam-srfa-diagnostics: SOS;
x-ms-office365-filtering-correlation-id: 50be55f4-6ba4-4089-6e28-08d5edc67e07
x-microsoft-antispam: UriScan:(228109839391802); BCL:0; PCL:0;
	RULEID:(7020095)(4652040)(8989117)(5600053)(711020)(4534165)(4627221)(201703031133081)(201702281549075)(8990107)(2017052603328)(7153060)(7193020);
	SRVR:BYAPR02MB5285; 
x-ms-traffictypediagnostic: BYAPR02MB5285:
x-microsoft-antispam-prvs: <BYAPR02MB52859F8A1E07330C623DDCE4A9520@BYAPR02MB5285.namprd02.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:(22074186197030)(52384705835673)(228109839391802)(85827821059158)(90689063036676)(240460790083961);
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(6040522)(2401047)(5005006)(8121501046)(93006095)(93001095)(3231311)(944501410)(52105095)(3002001)(10201501046)(149027)(150027)(6041310)(20161123564045)(20161123560045)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(20161123558120)(20161123562045)(6072148)(201708071742011)(7699016);
	SRVR:BYAPR02MB5285; BCL:0; PCL:0; RULEID:; SRVR:BYAPR02MB5285; 
x-forefront-prvs: 0738AF4208
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(396003)(346002)(366004)(376002)(39860400002)(136003)(189003)(199004)(8676002)(53936002)(14454004)(7696005)(53546011)(6506007)(26005)(2900100001)(6606003)(5250100002)(186003)(6306002)(6916009)(68736007)(76176011)(86362001)(229853002)(106356001)(99286004)(54896002)(6246003)(97736004)(105586002)(256004)(102836004)(81166006)(81156014)(4326008)(74316002)(6436002)(606006)(33656002)(316002)(66066001)(9686003)(486006)(19627405001)(478600001)(2906002)(7736002)(25786009)(55016002)(5660300001)(236005)(476003)(966005)(11346002)(8936002)(446003)(3846002)(6116002)(64030200001);
	DIR:OUT; SFP:1102; SCL:1; SRVR:BYAPR02MB5285;
	H:BYAPR02MB4024.namprd02.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; MX:1; A:1; 
received-spf: None (protection.outlook.com: nutanix.com does not designate
	permitted sender hosts)
x-microsoft-antispam-message-info: Je+kkxNsKt0Qi7XIzh4Y4k2sN3b/TqE1zFfYMyBDdWdXv1S3KCpW3dt7Iw2zBjy+OvhZarnPHFs36AT369SeXe5qHoF9mdSgzaTYzGQxzKgvYqlzIlJRQApR0Cz0ZXsmhDRwhIAxW1eS0BK98NgrgZN/uqOHAkOV33PqVbUfsI/y4zsk1UTGOpcbIr15EiBmEE8jh7XZCN9/Xv3iI0OW/GGJW1FXjdMhywTI8Vg2QQBRRYi/z2JvDvDnVFXhqkgZLFJE+bbYLYg8dq9AwU9W6s7IpMfXlN9d99Eb6BX8lmXeoSQGCwvob4s4gEuBkNHjrIUoPNX4WRzrSEBOyon0IQna4BCwSFfKAAh7g1P+hfg=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: multipart/alternative;
	boundary="_000_BYAPR02MB4024FEC7E60A2DD731462405A9520BYAPR02MB4024namp_"
MIME-Version: 1.0
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 50be55f4-6ba4-4089-6e28-08d5edc67e07
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Jul 2018 22:25:11.4995 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR02MB5285
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:, ,
	definitions=2018-07-19_08:, , signatures=0
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
	priorityscore=1501
	malwarescore=0 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0
	clxscore=1011 lowpriorityscore=0 mlxscore=0 impostorscore=0
	mlxlogscore=999 adultscore=0 classifier=spam adjust=0 reason=mlx
	scancount=1 engine=8.0.1-1806210000 definitions=main-1807190233
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 148.163.155.12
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
X-List-Received-Date: Thu, 19 Jul 2018 22:25:24 -0000

--_000_BYAPR02MB4024FEC7E60A2DD731462405A9520BYAPR02MB4024namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

That's done it! Thanks, Christian.

________________________________
From: Christian Hesse <list@eworm.de>
Sent: Tuesday, July 17, 2018 11:21:01 PM
To: Brian Finn
Cc: The development of GNU GRUB
Subject: Re: Signing keys for releases on ftp.gnu.org

Brian Finn <bfinn@nutanix.com> on Tue, 2018/07/17 23:42:
> Hey grub-devel,
>
>
> I see that grub2 releases on ftp://ftp.gnu.org/gnu/grub/ have detached
> signatures, but I can't find the corresponding public key anywhere. gpg
> tells me I should be looking for key ID E82E4209. Can any of you point me
> in the right direction?<ftp://ftp.gnu.org>

It's a key by Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:

https://pgp.mit.edu/pks/lookup?op=3Dget&search=3D0xE53D497F3FA42AD8C9B4D1E8=
35A93B74E82E4209
--
main(a){char*c=3D/*    Schoene Gruesse                         */"B?IJj;MEH=
"
"CX:;",b;for(a/*    Best regards             my address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*    Chris            cc -ox -xc - && ./x    */b/42*2-3)*42);=
}

--_000_BYAPR02MB4024FEC7E60A2DD731462405A9520BYAPR02MB4024namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<style type=3D"text/css" style=3D"display:none;"><!-- P {margin-top:0;margi=
n-bottom:0;} --></style>
</head>
<body dir=3D"ltr">
<div id=3D"divtagdefaultwrapper" style=3D"font-size:12pt;color:#000000;font=
-family:Calibri,Helvetica,sans-serif;" dir=3D"ltr">
<p style=3D"margin-top:0;margin-bottom:0">That's done it! Thanks, Christian=
.</p>
</div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Christian Hesse &lt;l=
ist@eworm.de&gt;<br>
<b>Sent:</b> Tuesday, July 17, 2018 11:21:01 PM<br>
<b>To:</b> Brian Finn<br>
<b>Cc:</b> The development of GNU GRUB<br>
<b>Subject:</b> Re: Signing keys for releases on ftp.gnu.org</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">Brian Finn &lt;bfinn@nutanix.com&gt; on Tue, 2018/=
07/17 23:42:<br>
&gt; Hey grub-devel,<br>
&gt; <br>
&gt; <br>
&gt; I see that grub2 releases on <a href=3D"ftp://ftp.gnu.org/gnu/grub/">f=
tp://ftp.gnu.org/gnu/grub/</a> have detached<br>
&gt; signatures, but I can't find the corresponding public key anywhere. gp=
g<br>
&gt; tells me I should be looking for key ID E82E4209. Can any of you point=
 me<br>
&gt; in the right direction?&lt;<a href=3D"ftp://ftp.gnu.org">ftp://ftp.gnu=
.org</a>&gt;<br>
<br>
It's a key by Vladimir 'phcoder' Serbinenko &lt;phcoder@gmail.com&gt;:<br>
<br>
<a href=3D"https://pgp.mit.edu/pks/lookup?op=3Dget&amp;search=3D0xE53D497F3=
FA42AD8C9B4D1E835A93B74E82E4209">https://pgp.mit.edu/pks/lookup?op=3Dget&am=
p;search=3D0xE53D497F3FA42AD8C9B4D1E835A93B74E82E4209</a><br>
-- <br>
main(a){char*c=3D/*&nbsp;&nbsp;&nbsp; Schoene Gruesse&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; */&quot;B?IJj;MEH&quot;<br>
&quot;CX:;&quot;,b;for(a/*&nbsp;&nbsp;&nbsp; Best regards&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; my address:&nbsp;&nb=
sp;&nbsp; */=3D0;b=3Dc[a&#43;&#43;];)<br>
putchar(b-1/(/*&nbsp;&nbsp;&nbsp; Chris&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; cc -ox -xc - &amp;&amp; ./x&nbsp;&nbsp;&nbsp=
; */b/42*2-3)*42);}<br>
</div>
</span></font></div>
</body>
</html>

--_000_BYAPR02MB4024FEC7E60A2DD731462405A9520BYAPR02MB4024namp_--

