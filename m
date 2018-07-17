Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ffZcS-0003L7-0K
	for mharc-grub-devel@gnu.org; Tue, 17 Jul 2018 19:43:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60899)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bfinn@nutanix.com>) id 1ffZcP-0003Kv-WA
	for grub-devel@gnu.org; Tue, 17 Jul 2018 19:42:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bfinn@nutanix.com>) id 1ffZcM-0006CK-T1
	for grub-devel@gnu.org; Tue, 17 Jul 2018 19:42:58 -0400
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12]:45922)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <bfinn@nutanix.com>) id 1ffZcM-0006BK-II
	for grub-devel@gnu.org; Tue, 17 Jul 2018 19:42:54 -0400
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
	by mx0b-002c1b01.pphosted.com (8.16.0.22/8.16.0.22) with SMTP id
	w6HNeLqZ009080
	for <grub-devel@gnu.org>; Tue, 17 Jul 2018 16:42:51 -0700
Received: from nam04-co1-obe.outbound.protection.outlook.com
	(mail-co1nam04lp0055.outbound.protection.outlook.com [216.32.181.55])
	by mx0b-002c1b01.pphosted.com with ESMTP id 2k9r41g81p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Tue, 17 Jul 2018 16:42:51 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
	s=selector1;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=/JMYe9dolz2lPXQt3SpkSlR2F5xrKYjEkf8DvSIEzR8=;
	b=q9PPRZyAznpH8VW09vnRAy5Xg51hm2UbHd2QQ8TH6QoZQbsMoQkWRQOqDDm53mly/wpdzxgeqcOwt4lGKwFOWTx+b5GLveeh1zkcrE1Nds8UQeR6wknL/XY7HGwdPTxLB8C+wDONrDsmuOcEYp12NOsXkhi5SyToNZ3NDUpq0+U=
Received: from BYAPR02MB4024.namprd02.prod.outlook.com (20.176.248.150) by
	BYAPR02MB5349.namprd02.prod.outlook.com (20.177.124.94) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.952.21; Tue, 17 Jul 2018 23:42:49 +0000
Received: from BYAPR02MB4024.namprd02.prod.outlook.com
	([fe80::d537:e45b:f157:5e4a]) by
	BYAPR02MB4024.namprd02.prod.outlook.com
	([fe80::d537:e45b:f157:5e4a%2]) with mapi id 15.20.0952.021;
	Tue, 17 Jul 2018 23:42:49 +0000
From: Brian Finn <bfinn@nutanix.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Signing keys for releases on ftp.gnu.org
Thread-Topic: Signing keys for releases on ftp.gnu.org
Thread-Index: AQHUHieHBfDJLQ6M1ESQ5NrkV0n/VA==
Date: Tue, 17 Jul 2018 23:42:49 +0000
Message-ID: <BYAPR02MB40244BDE8C64114F357AD3B3A95C0@BYAPR02MB4024.namprd02.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [173.165.135.246]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; BYAPR02MB5349;
	7:fJVGsbPFswyfLYpVB1Zpsj6xN9ELvtWePVToQ0oFffdBpZb2Wze7qSnM9RgoK5Rr0c0b9WKtWWmQfcLHwWR56JG3gve31xpifdv2qjzdtSCgpBzr8WqYjBuZZisLXSXstDOJKYAw+ZSbVSR5O7YKwmvrimTn4OHe++cx2zExOIhF5Qw+ieYtKbMa/KmiLcX4w2I+v8wpBP2WyDxstQoUObvphbrTL1Ea9VTV7NSdvcflarIsHJA2kGKmL+oRTdij
x-ms-exchange-antispam-srfa-diagnostics: SOS;
x-ms-office365-filtering-correlation-id: 130f3479-aa27-4097-015c-08d5ec3f01c0
x-microsoft-antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(7020095)(4652040)(8989117)(5600053)(711020)(4534165)(4627221)(201703031133081)(201702281549075)(8990107)(2017052603328)(7153060)(7193020);
	SRVR:BYAPR02MB5349; 
x-ms-traffictypediagnostic: BYAPR02MB5349:
x-microsoft-antispam-prvs: <BYAPR02MB5349AE8C2D2F0C51FB4DAA4FA95C0@BYAPR02MB5349.namprd02.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:(22074186197030);
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(6040522)(2401047)(8121501046)(5005006)(10201501046)(93006095)(93001095)(3231311)(944501410)(52105095)(3002001)(149027)(150027)(6041310)(20161123558120)(20161123562045)(20161123560045)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(20161123564045)(6072148)(201708071742011)(7699016);
	SRVR:BYAPR02MB5349; BCL:0; PCL:0; RULEID:; SRVR:BYAPR02MB5349; 
x-forefront-prvs: 073631BD3D
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(39860400002)(366004)(136003)(396003)(346002)(376002)(189003)(199004)(7736002)(5640700003)(8676002)(256004)(102836004)(2351001)(6436002)(6116002)(3846002)(81156014)(81166006)(7696005)(26005)(186003)(2906002)(66066001)(6506007)(86362001)(68736007)(478600001)(14454004)(53936002)(105586002)(558084003)(33656002)(6606003)(316002)(5660300001)(99286004)(2501003)(97736004)(6916009)(25786009)(54896002)(476003)(9686003)(8936002)(55016002)(486006)(236005)(2900100001)(5250100002)(106356001)(19627405001)(74316002)(64030200001);
	DIR:OUT; SFP:1102; SCL:1; SRVR:BYAPR02MB5349;
	H:BYAPR02MB4024.namprd02.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; MX:1; A:1; 
received-spf: None (protection.outlook.com: nutanix.com does not designate
	permitted sender hosts)
x-microsoft-antispam-message-info: GejBcKV5Q7g6BAGr38OJK2729QDw48FY1ppy+zfEESTvBuW6ZMqmjAKOzVa0G4wkvtKNzpnZo/bdxN5nFTlKsSI8SJ5jEvst+FWLxnA0vareSQ0GrDNg8e9reA6ipJT1PSepQSqrk9O+JV+uiCyDL6WOsbom/D/ZI7m44zT44KFalfKHyG/W4ZKG0MuqjKIWZC0lSLTJ5YdlTp1EwDwj25a6zVCJEAYCqO6HqD5iLaJNSSKJabzj6eOvYre1TiNOzZhG3/xdk+9ms0NiSWf13gygDLlBO7+ZV43dzejy1miVKbzeD1YWBK3D18UZrPpfWOIj9QgYwHmaYR/qJcAQCzJpz8wmJh1NzqW9AnPjjbs=
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: multipart/alternative;
	boundary="_000_BYAPR02MB40244BDE8C64114F357AD3B3A95C0BYAPR02MB4024namp_"
MIME-Version: 1.0
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 130f3479-aa27-4097-015c-08d5ec3f01c0
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Jul 2018 23:42:49.7176 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR02MB5349
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:, ,
	definitions=2018-07-17_07:, , signatures=0
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
	priorityscore=1501
	malwarescore=0 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0
	clxscore=1011 lowpriorityscore=0 mlxscore=0 impostorscore=0
	mlxlogscore=999 adultscore=0 classifier=spam adjust=0 reason=mlx
	scancount=1 engine=8.0.1-1806210000 definitions=main-1807170246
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
X-List-Received-Date: Tue, 17 Jul 2018 23:42:58 -0000

--_000_BYAPR02MB40244BDE8C64114F357AD3B3A95C0BYAPR02MB4024namp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hey grub-devel,


I see that grub2 releases on ftp://ftp.gnu.org/gnu/grub/ have detached sign=
atures, but I can't find the corresponding public key anywhere. gpg tells m=
e I should be looking for key ID E82E4209. Can any of you point me in the r=
ight direction?<ftp://ftp.gnu.org>


Thanks very much,

Brian Finn

--_000_BYAPR02MB40244BDE8C64114F357AD3B3A95C0BYAPR02MB4024namp_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"><!-- P {margin-top:0;margi=
n-bottom:0;} --></style>
</head>
<body dir=3D"ltr">
<div id=3D"divtagdefaultwrapper" dir=3D"ltr" style=3D"font-size: 12pt; colo=
r: rgb(0, 0, 0); font-family: Calibri, Helvetica, sans-serif, Helvetica, Em=
ojiFont, &quot;Apple Color Emoji&quot;, &quot;Segoe UI Emoji&quot;, NotoCol=
orEmoji, &quot;Segoe UI Symbol&quot;, &quot;Android Emoji&quot;, EmojiSymbo=
ls;">
<p style=3D"margin-top:0; margin-bottom:0">Hey grub-devel,</p>
<p style=3D"margin-top:0; margin-bottom:0"><br>
</p>
<p style=3D"margin-top:0; margin-bottom:0">I see that grub2 releases on&nbs=
p;<a href=3D"ftp://ftp.gnu.org/gnu/grub/" class=3D"OWAAutoLink" id=3D"LPlnk=
32902" previewremoved=3D"true">ftp://ftp.gnu.org/gnu/grub/</a>&nbsp;have de=
tached signatures, but I can't find the corresponding
 public key anywhere. gpg tells me I should be looking for&nbsp;<span>key I=
D E82E4209. Can any of you point me in the right direction?</span><a href=
=3D"ftp://ftp.gnu.org" class=3D"OWAAutoLink" id=3D"LPlnk155052" previewremo=
ved=3D"true"></a></p>
<p style=3D"margin-top:0; margin-bottom:0"><span><br>
</span></p>
<p style=3D"margin-top:0; margin-bottom:0"><span>Thanks very&nbsp;much,</sp=
an></p>
<p style=3D"margin-top:0; margin-bottom:0"><span>Brian Finn</span></p>
</div>
</body>
</html>

--_000_BYAPR02MB40244BDE8C64114F357AD3B3A95C0BYAPR02MB4024namp_--

