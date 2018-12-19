Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gZjBw-0005n3-Sa
	for mharc-grub-devel@gnu.org; Wed, 19 Dec 2018 16:15:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52827)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsun@mellanox.com>) id 1gZea1-0004ak-L8
	for grub-devel@gnu.org; Wed, 19 Dec 2018 11:20:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsun@mellanox.com>) id 1gZeZy-000304-JM
	for grub-devel@gnu.org; Wed, 19 Dec 2018 11:20:17 -0500
Received: from mail-eopbgr140075.outbound.protection.outlook.com
	([40.107.14.75]:39121
	helo=EUR01-VE1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsun@mellanox.com>) id 1gZeZw-0002sw-Lv
	for grub-devel@gnu.org; Wed, 19 Dec 2018 11:20:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Mellanox.com;
	s=selector1;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
	bh=upiRohDP8ZHqYrw3dRX039qXuhlvsJ1yEnbEVXkg/q8=;
	b=RVOjXXbKEf19HXkhoRXmemutO1IDkYfWjT4/1SnsYQV/pbczGCXI6ypOK99y85mny/rx3rWKWVOi8XQfHs+V13fOGw8hUb8Qz0I4oxUgNmMjnqBrsValhX2zf7d7KM4sPrAMhyIjOBeCmYf01mX2SX8wOMtWSTeQz9rCDeIxTkw=
Received: from DB6PR05MB3223.eurprd05.prod.outlook.com (10.175.232.149) by
	DB6PR05MB4680.eurprd05.prod.outlook.com (10.168.18.153) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.1425.22; Wed, 19 Dec 2018 16:20:07 +0000
Received: from DB6PR05MB3223.eurprd05.prod.outlook.com
	([fe80::d16b:3dcb:b890:1504]) by
	DB6PR05MB3223.eurprd05.prod.outlook.com
	([fe80::d16b:3dcb:b890:1504%2]) with mapi id 15.20.1446.018;
	Wed, 19 Dec 2018 16:20:07 +0000
From: Liming Sun <lsun@mellanox.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Question about how to submit a grub2 patch
Thread-Topic: Question about how to submit a grub2 patch
Thread-Index: AdSXtqUN4QtEBJm/S2Kv2S6eInzCPA==
Date: Wed, 19 Dec 2018 16:20:06 +0000
Message-ID: <DB6PR05MB322327F0EF4B0C1CAF447D25A1BE0@DB6PR05MB3223.eurprd05.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [216.156.69.42]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; DB6PR05MB4680;
	6:fjaMN9nLQJ7qnFdoKL1DmkyBUNrk3WluZ0TCoQfOY1PzReTPPQ01alkABVdivpEEoQGDEGweQRC/ZsBwFGOHNl4HTMGgMHIxURchHf6BnuRYlLpEtzUY5xfzoBaVBHavkecqWpEBkjYgBIgcWXw2B1FWUVxgE0SIYt1PMBt5zIf8+pJL7yP9KV3CikOTYlx9drlK8kUt41AN4tLT5fWcSpLnEt76qhG82llG3H4+n4J3+XSqepVItiZfQ+NRADkQqMotekBqdnrYDWHMmIqsRh9EBaBZM3QsmQ7m8D568G7Mq0xANs1ziQXETANV1Hjp2mo8oO47VS5ne0cTXfKq+viAcOTK0qdp46tjOWdy6tcWZW1aKc4TCpAFuaSSnvCaH+BxkqbdIoGlM2EmErsOvrr3rZ3eS7fpZGefIvr4Lkd21vcha5RVRWDy6nKBpy1a7bfYMSsiUixVCW7L3W93CQ==;
	5:wvMoB+f7uZKL2lXR/eqG0q6dqUaJps00SsEigvKukunyeGFNKi1QawZ3p/VmGnRdysHPVQQnTgl+0/sYX8hoL1IdsaInSqQJDE0UNa94bBB5G0t0np5GB/46T2inhOE5IaetpEMUEubzoz3NoFYKrp3U9zVR+TcZFKebwt6DFYk=;
	7:KPfx8gC0oAdC3JT0RgCUPs+K0v7qiwIhiMjhjUkuw8tWI+8rDlQXKeudPBUpVBI3CvnkhCKDZgMfbITIige1X1k+0Z0K7/sda75K+frk34BFLKzZtDahTcm7o3Cbazp5iSDHu1rlGPIpea2e8jj6ZQ==
x-ms-exchange-antispam-srfa-diagnostics: SOS;
x-ms-office365-filtering-correlation-id: 087b223e-7197-4b43-343c-08d665cdd716
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(2390118)(7020095)(4652040)(8989299)(4534185)(4627221)(201703031133081)(201702281549075)(8990200)(5600074)(711020)(4618075)(2017052603328)(7153060)(7193020);
	SRVR:DB6PR05MB4680; 
x-ms-traffictypediagnostic: DB6PR05MB4680:
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=lsun@mellanox.com; 
x-microsoft-antispam-prvs: <DB6PR05MB4680F6496814AD47ED90623EA1BE0@DB6PR05MB4680.eurprd05.prod.outlook.com>
x-ms-exchange-senderadcheck: 1
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(8211001083)(3230021)(999002)(5005020)(6040522)(2401047)(8121501046)(3231475)(944501520)(52105112)(93006095)(93001095)(10201501046)(3002001)(6055026)(148016)(149066)(150057)(6041310)(20161123562045)(201703131423095)(201702281528075)(20161123555045)(201703061421075)(201703061406153)(20161123560045)(20161123564045)(20161123558120)(201708071742011)(7699051)(76991095);
	SRVR:DB6PR05MB4680; BCL:0; PCL:0; RULEID:; SRVR:DB6PR05MB4680; 
x-forefront-prvs: 0891BC3F3D
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10009020)(346002)(39860400002)(136003)(376002)(396003)(366004)(189003)(199004)(66066001)(14454004)(2351001)(33656002)(74316002)(256004)(2906002)(99286004)(66574012)(7736002)(316002)(86362001)(6916009)(5660300001)(478600001)(486006)(7696005)(790700001)(3846002)(5640700003)(6436002)(71200400001)(81156014)(81166006)(68736007)(476003)(8936002)(6116002)(6506007)(25786009)(53936002)(186003)(106356001)(2501003)(102836004)(26005)(105586002)(71190400001)(8676002)(9326002)(55016002)(9686003)(97736004)(54896002)(6306002);
	DIR:OUT; SFP:1101; SCL:1; SRVR:DB6PR05MB4680;
	H:DB6PR05MB3223.eurprd05.prod.outlook.com; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; MX:1; A:1; 
received-spf: None (protection.outlook.com: mellanox.com does not designate
	permitted sender hosts)
x-microsoft-antispam-message-info: oHTFY77jPRL3stdO6CxyvPpCC+Kvr1wChv/sy6zpq2EvAzo0NhTN/s0MM05xA9EBYf6VFwW2w2YiAlUvwEODX/c+pgJLDJ4eCBCoX8qxXaEiHDvnOaeyfpYPJByOCm64lz0CmDWf2Yqd6qXZFCD61TntogHrY+0qExIqLXPAabj7AUkYz9Nz9LCWpV8G8dOtIizlXHnUEhi2ulIlYrdCOuKxHYXRP3tL2jxvYo4gpypx0mTvJHbbXIxRV6WiqJs0htDoMT/JbZClTitvYQuKRX5F5c6Pv4UJ8GRh6fH89ZdrpO5n5/sgpcZk/4XClz+j
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: multipart/alternative;
	boundary="_000_DB6PR05MB322327F0EF4B0C1CAF447D25A1BE0DB6PR05MB3223eurp_"
MIME-Version: 1.0
X-OriginatorOrg: Mellanox.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 087b223e-7197-4b43-343c-08d665cdd716
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2018 16:20:06.9140 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a652971c-7d2e-4d9b-a6a4-d149256f461b
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB6PR05MB4680
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 40.107.14.75
X-Mailman-Approved-At: Wed, 19 Dec 2018 16:15:43 -0500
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
X-List-Received-Date: Wed, 19 Dec 2018 16:20:24 -0000

--_000_DB6PR05MB322327F0EF4B0C1CAF447D25A1BE0DB6PR05MB3223eurp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi,

When using grub2 from some Linux distribution, we found that it doesn't see=
m to support EFI_VLAN_PATH (device path passed from EFI with VLAN informati=
on).
I have a small patch, part of which like below. There seems to be multiple =
versions and git repos on the internet. What's the right way to submit it f=
or code review?

diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
index fbd1c4b..15da55c 100644
--- a/include/grub/efi/api.h
+++ b/include/grub/efi/api.h
@@ -871,6 +871,15 @@ struct grub_efi_sata_device_path
} GRUB_PACKED;
typedef struct grub_efi_sata_device_path grub_efi_sata_device_path_t;

+#define GRUB_EFI_VLAN_PATH_SUBTYPE                     20
+
+struct grub_efi_vlan_device_path
+{
+  grub_efi_device_path_t header;
+  grub_efi_uint16_t vlan_id;
+} GRUB_PACKED;
+typedef struct grub_efi_vlan_device_path grub_efi_vlan_device_path_t;
+
#define GRUB_EFI_URI_DEVICE_PATH_SUBTYPE               24

Thanks!
Liming

--_000_DB6PR05MB322327F0EF4B0C1CAF447D25A1BE0DB6PR05MB3223eurp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	margin-bottom:.0001pt;
	font-size:11.0pt;
	font-family:"Calibri",sans-serif;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:#0563C1;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{mso-style-priority:99;
	color:#954F72;
	text-decoration:underline;}
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:"Calibri",sans-serif;
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-family:"Calibri",sans-serif;}
@page WordSection1
	{size:8.5in 11.0in;
	margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
	{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"#0563C1" vlink=3D"#954F72">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">Hi,<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">When using grub2 from some Linux distribution, we fo=
und that it doesn&#8217;t seem to support EFI_VLAN_PATH (device path passed=
 from EFI with VLAN information).<o:p></o:p></p>
<p class=3D"MsoNormal">I have a small patch, part of which like below. Ther=
e seems to be multiple versions and git repos on the internet. What&#8217;s=
 the right way to submit it for code review?<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">diff --git a/include/grub/efi/api.h b/include/grub/e=
fi/api.h<o:p></o:p></p>
<p class=3D"MsoNormal">index fbd1c4b..15da55c 100644<o:p></o:p></p>
<p class=3D"MsoNormal">--- a/include/grub/efi/api.h<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&#43;&#43; b/include/grub/efi/api.h<o:p></o:p><=
/p>
<p class=3D"MsoNormal">@@ -871,6 &#43;871,15 @@ struct grub_efi_sata_device=
_path<o:p></o:p></p>
<p class=3D"MsoNormal">} GRUB_PACKED;<o:p></o:p></p>
<p class=3D"MsoNormal">typedef struct grub_efi_sata_device_path grub_efi_sa=
ta_device_path_t;<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">&#43;#define GRUB_EFI_VLAN_PATH_SUBTYPE&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 20<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;struct grub_efi_vlan_device_path<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;{<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_efi_device_path_t header;<o:p></o:p=
></p>
<p class=3D"MsoNormal">&#43;&nbsp; grub_efi_uint16_t vlan_id;<o:p></o:p></p=
>
<p class=3D"MsoNormal">&#43;} GRUB_PACKED;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;typedef struct grub_efi_vlan_device_path grub_e=
fi_vlan_device_path_t;<o:p></o:p></p>
<p class=3D"MsoNormal">&#43;<o:p></o:p></p>
<p class=3D"MsoNormal">#define GRUB_EFI_URI_DEVICE_PATH_SUBTYPE&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 24=
<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Thanks!<o:p></o:p></p>
<p class=3D"MsoNormal">Liming<o:p></o:p></p>
</div>
</body>
</html>

--_000_DB6PR05MB322327F0EF4B0C1CAF447D25A1BE0DB6PR05MB3223eurp_--

