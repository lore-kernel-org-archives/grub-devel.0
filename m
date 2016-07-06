Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bKl8c-0003IT-Ru
	for mharc-grub-devel@gnu.org; Wed, 06 Jul 2016 07:37:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52972)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <marcosfrm@outlook.com>) id 1bKl8a-0003GO-HL
	for grub-devel@gnu.org; Wed, 06 Jul 2016 07:37:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <marcosfrm@outlook.com>) id 1bKl8W-0003G8-8x
	for grub-devel@gnu.org; Wed, 06 Jul 2016 07:37:03 -0400
Received: from col004-omc4s14.hotmail.com ([65.55.34.216]:56057)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <marcosfrm@outlook.com>) id 1bKl8V-0003G4-PE
	for grub-devel@gnu.org; Wed, 06 Jul 2016 07:37:00 -0400
Received: from NAM01-BY2-obe.outbound.protection.outlook.com ([65.55.34.199])
	by COL004-OMC4S14.hotmail.com over TLS secured channel with
	Microsoft SMTPSVC(7.5.7601.23008); Wed, 6 Jul 2016 04:36:57 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
	s=selector1; h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
	bh=PUcXKVD2SlGq+gM45znYHckETIeDLMpgTvLeyHijDhg=;
	b=JRNzj9dT5Xzd7llpxs1RiNL3icgT0kJm3ef90svIFt0hjls7XxfBSvAHe/YJg4trJ8YBpelLN2j4qN1g7sgZmpYb0nxh0ptt9/fWR7+Vjf8qj+mz2fvXYTtTzbHdGOLpqdy+jjxJyAsEIjrc9CvHZTKzUKZkb0lpEqI47Ci70qGySeOJzrB+w1fCRA+cq9nmXY6lPVRxuvdiKZ+WRxPTNyjlEvN51v+QM0DdIP1oTw44ti1dKAUGbESkcWqYJOEFgKU3gxcsNJbwdUTUi2Vb6S1dTbZnr9hNrPdsSu5Bui3XXV8dTmHssL2u5eVH31vT6WbMCmKoKXp4vSCuNjor1Q==
Received: from BY2NAM01FT013.eop-nam01.prod.protection.outlook.com
	(10.152.68.56) by BY2NAM01HT243.eop-nam01.prod.protection.outlook.com
	(10.152.68.200) with Microsoft SMTP Server (TLS) id 15.1.523.9;
	Wed, 6 Jul 2016 11:36:56 +0000
Received: from BY2PR19MB0165.namprd19.prod.outlook.com (10.152.68.52) by
	BY2NAM01FT013.mail.protection.outlook.com (10.152.69.199) with
	Microsoft SMTP Server (TLS) id 15.1.523.9 via Frontend Transport;
	Wed, 6 Jul 2016 11:36:56 +0000
Received: from BY2PR19MB0165.namprd19.prod.outlook.com ([10.163.73.147]) by
	BY2PR19MB0165.namprd19.prod.outlook.com ([10.163.73.147]) with mapi id
	15.01.0528.024; Wed, 6 Jul 2016 11:36:56 +0000
From: Marcos Mello <marcosfrm@outlook.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: GRUB does not work when sb_meta_uuid is set on XFSv5
Thread-Topic: GRUB does not work when sb_meta_uuid is set on XFSv5
Thread-Index: AQHR13pbwUnGIIsBkEyoB1CcaGJX7A==
Date: Wed, 6 Jul 2016 11:36:56 +0000
Message-ID: <BY2PR19MB0165BAFD20FAC56A4A0A04C9A43A0@BY2PR19MB0165.namprd19.prod.outlook.com>
Accept-Language: pt-BR, en-US
Content-Language: pt-BR
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=softfail (sender IP is 25.152.68.52)
	smtp.mailfrom=outlook.com; gnu.org; dkim=none (message not signed)
	header.d=none; gnu.org; dmarc=fail action=none header.from=outlook.com; 
received-spf: SoftFail (protection.outlook.com: domain of transitioning
	outlook.com discourages use of 25.152.68.52 as permitted sender)
x-tmn: [/X3OwOzRbZejMche5XFoZrL7LIVlvPtE]
x-eopattributedmessage: 0
x-forefront-antispam-report: CIP:25.152.68.52; IPV:NLI; CTRY:GB; EFV:NLI;
	SFV:NSPM; SFS:(10019020)(98900003); DIR:OUT; SFP:1102; SCL:1;
	SRVR:BY2NAM01HT243; H:BY2PR19MB0165.namprd19.prod.outlook.com;
	FPR:; SPF:None; CAT:NONE; LANG:en; CAT:NONE; 
x-ms-office365-filtering-correlation-id: 9258c636-e6c3-4789-4958-08d3a591d5c7
x-microsoft-antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(1601124038)(5061506196)(5061507196)(1603103041)(1601125047);
	SRVR:BY2NAM01HT243; 
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0; RULEID:(432015012)(82015046);
	SRVR:BY2NAM01HT243; BCL:0; PCL:0; RULEID:; SRVR:BY2NAM01HT243; 
x-forefront-prvs: 0995196AA2
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Jul 2016 11:36:56.2888 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY2NAM01HT243
X-OriginalArrivalTime: 06 Jul 2016 11:36:57.0473 (UTC)
	FILETIME=[B3E77F10:01D1D77A]
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 65.55.34.216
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
X-List-Received-Date: Wed, 06 Jul 2016 11:37:05 -0000

Background:

Kernel 4.3
http://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/commit/?id=
=3Dce748eaa65f2e9392ba82726503c8d994ffd6393

xfsprogs 4.2.0
http://oss.sgi.com/cgi-bin/gitweb.cgi?p=3Dxfs/cmds/xfsprogs.git;a=3Dcommit;=
h=3D9c4e12fb60c15dc9c5e54041c9679454b42cb23e

I am using Xubuntu 16.04, which has 2.02-beta2 plus XFSv5 patches (1570140,
a139188, d3ffeb9, b6e80c7, ff3c200, 049dcfa) backported.

grub-install verbose output before "xfs_admin -U generate <dev>":

https://paste.fedoraproject.org/388290/

And after:

https://paste.fedoraproject.org/388291/

("-U restore" undoes the change)

