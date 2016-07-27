Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bSRds-00070Z-4a
	for mharc-grub-devel@gnu.org; Wed, 27 Jul 2016 12:25:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53347)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <marcosfrm@outlook.com>) id 1bSRdk-0006qq-TF
	for grub-devel@gnu.org; Wed, 27 Jul 2016 12:25:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <marcosfrm@outlook.com>) id 1bSRdf-0003nK-Hk
	for grub-devel@gnu.org; Wed, 27 Jul 2016 12:25:00 -0400
Received: from blu004-omc4s10.hotmail.com ([65.55.111.149]:49261)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <marcosfrm@outlook.com>) id 1bSRdf-0003ml-7l
	for grub-devel@gnu.org; Wed, 27 Jul 2016 12:24:55 -0400
Received: from NAM02-CY1-obe.outbound.protection.outlook.com ([65.55.111.135])
	by BLU004-OMC4S10.hotmail.com over TLS secured channel with
	Microsoft SMTPSVC(7.5.7601.23008); Wed, 27 Jul 2016 09:24:54 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
	s=selector1; h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
	bh=RNV5ta7D0GrGNYAko5vVdl654N+bKm4AoJ6JM1fmzec=;
	b=EfQPiYmEDImjUYMZ265ETiZgJpvFtOdGfvpELNyOizrP20/g+mXf0NMvt4zx2FUN+plH8ahIoEyaWLx86XsbaXKyxxZvKWFzA8zx4WSJcnvVGs843aGN4DMi1MsjVh4w6N8I6Pfw+bc0pIOqV/o3jIA7FiJJ6uKa5W6PT7zEoHUkqBPUeG78qphJTW5nuWC53Fq/uSmSrt3dct2Z1eSdQjf5ygD1cTmsGw4XCUgrsIuKhPEMPS5FXanJUm4JOvq+Z4D/CJb1Zx+y7Jn2AJLS3fZSR7z1R4n2Cko//P3k9FYkzXWZXLO2Q63SdCV3dKJNiytm7z8wGY6xFk5BJoSJqA==
Received: from CY1NAM02FT059.eop-nam02.prod.protection.outlook.com
	(10.152.74.56) by CY1NAM02HT099.eop-nam02.prod.protection.outlook.com
	(10.152.74.208) with Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id 15.1.549.5;
	Wed, 27 Jul 2016 16:24:53 +0000
Received: from BY2PR19MB0165.namprd19.prod.outlook.com (10.152.74.58) by
	CY1NAM02FT059.mail.protection.outlook.com (10.152.74.211) with
	Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id
	15.1.549.5 via Frontend Transport; Wed, 27 Jul 2016 16:24:50 +0000
Received: from BY2PR19MB0165.namprd19.prod.outlook.com ([10.163.73.147]) by
	BY2PR19MB0165.namprd19.prod.outlook.com ([10.163.73.147]) with mapi id
	15.01.0549.016; Wed, 27 Jul 2016 16:24:45 +0000
From: Marcos Mello <marcosfrm@outlook.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: XFSv5 with sparse inode chunks is not supported
Thread-Topic: XFSv5 with sparse inode chunks is not supported
Thread-Index: AQHR6CMTyvse5KfNSkag7XC05KA+rA==
Date: Wed, 27 Jul 2016 16:24:45 +0000
Message-ID: <BY2PR19MB0165FC23E5F7769C208C1EBCA40F0@BY2PR19MB0165.namprd19.prod.outlook.com>
Accept-Language: pt-BR, en-US
Content-Language: pt-BR
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=softfail (sender IP is 10.152.74.58)
	smtp.mailfrom=outlook.com; gnu.org; dkim=none (message not signed)
	header.d=none; gnu.org; dmarc=fail action=none header.from=outlook.com; 
received-spf: SoftFail (protection.outlook.com: domain of transitioning
	outlook.com discourages use of 10.152.74.58 as permitted sender)
x-tmn: [K7dqtQxVbudjopMcjYBGcxetEGolGLaC]
x-eopattributedmessage: 0
x-forefront-antispam-report: CIP:10.152.74.58; IPV:NLI; CTRY:; EFV:NLI;
	SFV:NSPM; SFS:(10019020)(98900003); DIR:OUT; SFP:1102; SCL:1;
	SRVR:CY1NAM02HT099; H:BY2PR19MB0165.namprd19.prod.outlook.com;
	FPR:; SPF:None; LANG:en; 
x-microsoft-exchange-diagnostics: 1; CY1NAM02HT099;
	6:GmNyfJa5wVpekBf7xIHAVi3jQmafoYDFn4dA2C28H7BirQmtnZjeTAT4GJO2Ezn2ahiA4d/TH1vYqpiRc9tZfbdJsBYhJdGpgM5McMD8/wS/gQZbB1AFGWH57PVYO/H/CC31Hc0l4bgZ/zB3vjWVJyz8BbRyc66FWwkU2wk4XLDvZC64BWZGTmDi52isH7mYp5HmZUZA4qTBGr2jrRVZ64Viriu+cVX9ypcqROEV4LEWdMW4848pOtgo0ZWgR0PL5zm/xtPCO3cz57TPlzA7gDHPLx45tgNIh4WdKfl9c0s29YeGi7ChTEWQk4SuIevx;
	5:+4XSLYwyBeJc55JEYrYjF9lYXlzf9H3WRxzyGRAsEdwiQtQilS9q93FmHakNULDTYEB3cLUyS64ftzPUSiAKvztycW8qj6Ix3ntIajpn8uoaB5lsPCcYX2YVevNVQHqbKDOYyyh8ZG15a6a3MeVkSQ==;
	24:VKI0Nci+S3IWyFzWTPygpuNzaGmFmZFw17I2SZzER6PHiRWSsbjVq0C2wSkDjsLAj2sm9hom6erJ1s8kF9IKXMKco86paW1iunUhdkQqUY4=;
	7:7zvHRzJEfXMZvG7cd4dUkjbX4A9iaIZtfFmSdpqefcIzq3zF9qIHHc7yEJZf3igXt5aFjB8b2Aa/bYy2oBzcPQthw/RbdDoBHI2X9Q6MqQ+W2ih1UPk6xEFoK7iwInOBKrNZYBlv1mnL6r1P5ojf8o/pz7YvbFdgbp3Md9ibnmIUlpmf9dd6jIStGanTEChxXxRbIOBACVAyoKjM5e38lcrPY+C2cHUeI6YLYh8trZ1jpJCzRNvV44aM366yg3SH
x-ms-office365-filtering-correlation-id: 9f431a0f-d5e8-4106-112f-08d3b63a8595
x-microsoft-antispam: UriScan:; BCL:0; PCL:0; RULEID:(1601124038)(1601125047);
	SRVR:CY1NAM02HT099; 
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0; RULEID:(432015012)(82015046);
	SRVR:CY1NAM02HT099; BCL:0; PCL:0; RULEID:; SRVR:CY1NAM02HT099; 
x-forefront-prvs: 0016DEFF96
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Jul 2016 16:24:45.3217 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1NAM02HT099
X-OriginalArrivalTime: 27 Jul 2016 16:24:54.0655 (UTC)
	FILETIME=[689500F0:01D1E823]
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 65.55.111.149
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
X-List-Received-Date: Wed, 27 Jul 2016 16:25:06 -0000

Another XFSv5 feature missing from GRUB, introduced by kernel 4.2 [1] and
mkfs.xfs 4.2.0 (-i sparse=3D0|1) [2]. It is disabled by default in mkfs.xfs=
 up to
current xfsprogs 4.7.0-rc and kernel code is experimental, thus not widely =
used.
But in kernel 4.8 will be marked as stable [3] and I guess mkfs.xfs will no=
t
take long to enable it by default.

GRUB does not work with volumes created with "-i sparse=3D1":
(Xubuntu 16.04, 2.02-beta2 plus 1570140, a139188, d3ffeb9, b6e80c7, ff3c200=
,
049dcfa)

https://paste.fedoraproject.org/396243/

Savannah bug: http://savannah.gnu.org/bugs/?48645

[1] https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/commit/=
?id=3De5376fc15acdd6b03b6d5223391842717148f0d7
[2] http://oss.sgi.com/cgi-bin/gitweb.cgi?p=3Dxfs/cmds/xfsprogs.git;a=3Dcom=
mitdiff;h=3D6003fd816c2e0c4ec2b6352571e14765cca62d07
[3] http://oss.sgi.com/archives/xfs/2016-07/msg00445.html=

