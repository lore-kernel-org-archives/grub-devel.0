Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1i9iR9-0005WC-7X
	for mharc-grub-devel@gnu.org; Mon, 16 Sep 2019 00:16:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60951)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <wangziheng@outlook.com>) id 1i9iR6-0005US-4T
 for grub-devel@gnu.org; Mon, 16 Sep 2019 00:16:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <wangziheng@outlook.com>) id 1i9iR4-0002sY-CS
 for grub-devel@gnu.org; Mon, 16 Sep 2019 00:16:23 -0400
Received: from mail-oln040092004080.outbound.protection.outlook.com
 ([40.92.4.80]:40965 helo=NAM02-CY1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <wangziheng@outlook.com>)
 id 1i9iR2-0002rj-2t; Mon, 16 Sep 2019 00:16:20 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=d257MTsm45RCbBgjdxqeDlDsPXQqbAX/cwmGaEWVmKCf6ZniRMU2qAC0hgcDqgSnCgkwQIg0AKT4RNp4OjmiE1NMvWrb2CQiqTiu7obOxDOgCFkX3wRKvPVOngnDa90wcm4MYaepPlmmeEvB+bP5XlOIikTy2M44hkLJdbkil8kZhY9ruIPoNJBWLkZ6BZbMP0l/qmjvg24SLtRbg/RvZjR6MJb+irnwmMoYyzAFEYO86mQzRY0YV5VhGaRJA12M9+/eIL5PRtg/+xDKz3qPjKq6OLxHOtG8gZd3cH95zCZQmFj+yrXl08LQMQZ2W4+k2D8xjynzooeVILp7WkemWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U2AhOnVGSMozuYawZlz/UfXo0vdpwbKYTez/wyuQEC4=;
 b=myuZUwecCH4C9luIV4arKIh14ZW0yviz45Q/p6j3dymj9hZayKOZDaJatr77HOcu71q6uKZxmqZlLIZd5V6+zutzaLsUf3f6vSAQwRpNwNthW7FAxhtlkNG3XuTKCvWhXcDKccZfA0YeOMhaj9G75irNpIg7FEXg20xng+UWXgt7pOaJiTeN16VLNt9QKqX1NwYUzOPSWis27XW5zc8DEW2UBMq4TIF3uj/vqiuqP+VhKMb6bhGChOwfXx2KSacn9/8Le9dbbqLD+cEsYA0vXAkpReh2VNsIO6UMEIiI/U2rkQjj7FuR1JXjLHkAJsQl1BuiN+4p1GnNQdanL7TpBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U2AhOnVGSMozuYawZlz/UfXo0vdpwbKYTez/wyuQEC4=;
 b=iDfeao1HB80WR82YgLHEVMEhVOP7rKZe+w+Pj9T7qijDPtoqJcYXZ0bJsMRlVz8HPELp0sMIZ35rRY2oZoO9LnQfocUGiF6Fbu0/zJ9AvOi9EMOnJ0Lyte1Gngao4RTJ/0l2aj1oignnJs75Gz14RcsiZ5KUHq737jt8S2Ww258twhpvp43EkF9YIFyqRMqTfMei4f1eFJtDbWSSsphmgvWEi1JNT6w8p2JGXpzRUwxuQK3kxlIS7iLWtf3KEJahlD9V0YRArbBlhoWKvvxRM141KYs8DE9ZZDvxKEIA56pYu8/xancSF6JAnRxkywN689qKQGBB087YR34Ri7WbyA==
Received: from BL2NAM02FT033.eop-nam02.prod.protection.outlook.com
 (10.152.76.55) by BL2NAM02HT060.eop-nam02.prod.protection.outlook.com
 (10.152.76.207) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384) id 15.20.2263.17; Mon, 16 Sep
 2019 04:16:17 +0000
Received: from MWHPR0201MB3514.namprd02.prod.outlook.com (10.152.76.58) by
 BL2NAM02FT033.mail.protection.outlook.com (10.152.77.163) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384) id
 15.20.2263.17 via Frontend Transport; Mon, 16 Sep 2019 04:16:17 +0000
Received: from MWHPR0201MB3514.namprd02.prod.outlook.com
 ([fe80::7c90:d6d9:6827:fa18]) by MWHPR0201MB3514.namprd02.prod.outlook.com
 ([fe80::7c90:d6d9:6827:fa18%5]) with mapi id 15.20.2263.023; Mon, 16 Sep 2019
 04:16:17 +0000
From: microsoft gaofei <wangziheng@outlook.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
CC: "IFRFSX@protonmail.com" <IFRFSX@protonmail.com>, "rms@gnu.org"
 <rms@gnu.org>
Subject: need 3 more features
Thread-Topic: need 3 more features
Thread-Index: AQHVbENgbIiXI6ccyEuUx+AJkfYrZg==
Date: Mon, 16 Sep 2019 04:16:17 +0000
Message-ID: <MWHPR0201MB3514CB7888C76E068697B23CD48C0@MWHPR0201MB3514.namprd02.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-incomingtopheadermarker: OriginalChecksum:C46A2FFF1468C408D6489ECE5FA38249B43AADB5FD9F8DFBDF1376F8D98DAECC;
 UpperCasedChecksum:E046420D54366245E025C1E9A7E4D59B7BC7EC5AED8085EF5107639C248F2741;
 SizeAsReceived:6614; Count:41
x-tmn: [8aWhN7C4fc9bgkKUXfkpfmmNCt5EpGBB]
x-ms-publictraffictype: Email
x-incomingheadercount: 41
x-eopattributedmessage: 0
x-microsoft-antispam: BCL:0; PCL:0;
 RULEID:(2390118)(5050001)(7020095)(20181119110)(201702061078)(5061506573)(5061507331)(1603103135)(2017031320274)(2017031322404)(2017031323274)(2017031324274)(1601125500)(1603101475)(1701031045);
 SRVR:BL2NAM02HT060; 
x-ms-traffictypediagnostic: BL2NAM02HT060:
x-microsoft-antispam-message-info: +qhVYN46AU7RoVELYh/E4PE3CO9sdcSjYpWsEooG5HOzjIEr1T+5Q58QgBMsNNOxrmMDgMEFBmBbtANLiPPrLcB99uF6BItrX+tVHJ5cmueSjqiutCWC61YQCAv51sDrhMCamxoSxU5Gd6EfxlbmZ18jBVPIJMsVJLB9KaoGUk6wzwnsiOLfh1CktaVm7Kyk
x-ms-exchange-transport-forked: True
Content-Type: multipart/alternative;
 boundary="_000_MWHPR0201MB3514CB7888C76E068697B23CD48C0MWHPR0201MB3514_"
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 32bb3a40-8dae-4fd8-146e-08d73a5c9ed1
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Sep 2019 04:16:17.0839 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL2NAM02HT060
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 40.92.4.80
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 16 Sep 2019 04:16:25 -0000

--_000_MWHPR0201MB3514CB7888C76E068697B23CD48C0MWHPR0201MB3514_
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64

otkgVG8gdXBkYXRlIENQVSBtaWNyb2NvZGUgYmVmb3JlIGRlY3J5cHRpbmcgL2Jvb3QgcGFydGl0
aW9uLiBJZiB1cGRhdGUgZmFpbGVkLCByZXBvcnQgdGhlIGZhaWx1cmUgdG8gdGhlIHVzZXIuDQqi
2iBUbyBkZWNyeXB0IExVS1MyIHBhcnRpdGlvbnMuDQqi2yBUbyBsb2FkIGtleWZpbGUgZnJvbSBh
biBleHRlcm5hbCBVU0IgdG8gZGVjcnlwdCBwYXJ0aXRpb25zLg0K

--_000_MWHPR0201MB3514CB7888C76E068697B23CD48C0MWHPR0201MB3514_
Content-Type: text/html; charset="gb2312"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dgb2312">
</head>
<body>
=A2=D9 To update CPU microcode before decrypting /boot partition. If update=
 failed, report the failure to the user.<br>
=A2=DA To decrypt LUKS2 partitions.<br>
=A2=DB To load keyfile from an external USB to decrypt partitions.
</body>
</html>

--_000_MWHPR0201MB3514CB7888C76E068697B23CD48C0MWHPR0201MB3514_--

