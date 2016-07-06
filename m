Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bKmNZ-0001qQ-77
	for mharc-grub-devel@gnu.org; Wed, 06 Jul 2016 08:56:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43232)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <marcosfrm@outlook.com>) id 1bKmNW-0001nw-JY
	for grub-devel@gnu.org; Wed, 06 Jul 2016 08:56:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <marcosfrm@outlook.com>) id 1bKmNQ-0003yZ-KR
	for grub-devel@gnu.org; Wed, 06 Jul 2016 08:56:33 -0400
Received: from bay004-omc1s28.hotmail.com ([65.54.190.39]:57600)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <marcosfrm@outlook.com>) id 1bKmNQ-0003yQ-4E
	for grub-devel@gnu.org; Wed, 06 Jul 2016 08:56:28 -0400
Received: from NAM02-BL2-obe.outbound.protection.outlook.com ([65.54.190.60])
	by BAY004-OMC1S28.hotmail.com over TLS secured channel with
	Microsoft SMTPSVC(7.5.7601.23008); Wed, 6 Jul 2016 05:36:25 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
	s=selector1; h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
	bh=NKGXYSVtDAPW1nvgukEiqsJjqexS1I6jCS2IXM393uM=;
	b=AHyAgmmJ6VlZRbQFt3nKGRIjDxcZyiVvCiM3cvqo5jhEDAVfepUApHhmJUnTLIecxQ1epH2CoDX2WasF3FnafPPR68F7S51tHGda7QaG/Uuc32CTnhAkq30zC+W4VTi+lXAWFEOiUtFavFI49WY42Jcw/sXgDGYUkpMe59kdA+gLWffJGrSMvn0ktQ5iEPpOr6FA5cGk9Tlbaue6ZTRfjD4ygxvN4DYOEf5jcZhAm6sT5Z1K/F8gf8ihQOZj+tQJMpejFBmSyLua7hF2Ff7lw6bvgQnsdsA3JZ1NDrEtgb4dYcJ5L+4W+Gf55agTK5sVI14FV4/+lJbof9dnYe4Fug==
Received: from CY1NAM02FT049.eop-nam02.prod.protection.outlook.com
	(10.152.74.58) by CY1NAM02HT100.eop-nam02.prod.protection.outlook.com
	(10.152.74.97) with Microsoft SMTP Server (TLS) id 15.1.523.9;
	Wed, 6 Jul 2016 12:36:22 +0000
Received: from BY2PR19MB0165.namprd19.prod.outlook.com (10.152.74.55) by
	CY1NAM02FT049.mail.protection.outlook.com (10.152.75.83) with Microsoft
	SMTP Server (TLS) id 15.1.523.9 via Frontend Transport;
	Wed, 6 Jul 2016 12:36:22 +0000
Received: from BY2PR19MB0165.namprd19.prod.outlook.com ([10.163.73.147]) by
	BY2PR19MB0165.namprd19.prod.outlook.com ([10.163.73.147]) with mapi id
	15.01.0528.024; Wed, 6 Jul 2016 12:36:22 +0000
From: Marcos Mello <marcosfrm@outlook.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB does not work when sb_meta_uuid is set on XFSv5
Thread-Topic: GRUB does not work when sb_meta_uuid is set on XFSv5
Thread-Index: AQHR13pbwUnGIIsBkEyoB1CcaGJX7KALTYwAgAAJL9s=
Date: Wed, 6 Jul 2016 12:36:22 +0000
Message-ID: <BY2PR19MB0165E077CADCCF192AF81875A43A0@BY2PR19MB0165.namprd19.prod.outlook.com>
References: <BY2PR19MB0165BAFD20FAC56A4A0A04C9A43A0@BY2PR19MB0165.namprd19.prod.outlook.com>,
	<CAA91j0W9nUgiAY3b=to5UZic3o=8LrsjUBijZ=9cpUPRMBqxow@mail.gmail.com>
In-Reply-To: <CAA91j0W9nUgiAY3b=to5UZic3o=8LrsjUBijZ=9cpUPRMBqxow@mail.gmail.com>
Accept-Language: pt-BR, en-US
Content-Language: pt-BR
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=softfail (sender IP is 25.152.74.55)
	smtp.mailfrom=outlook.com; gnu.org; dkim=none (message not signed)
	header.d=none; gnu.org; dmarc=fail action=none header.from=outlook.com; 
received-spf: SoftFail (protection.outlook.com: domain of transitioning
	outlook.com discourages use of 25.152.74.55 as permitted sender)
x-tmn: [jUGOrYEDrzKCMV5jhiR4IrtXA++YfS8r]
x-eopattributedmessage: 0
x-forefront-antispam-report: CIP:25.152.74.55; IPV:NLI; CTRY:GB; EFV:NLI;
	SFV:NSPM; SFS:(10019020)(98900003); DIR:OUT; SFP:1102; SCL:1;
	SRVR:CY1NAM02HT100; H:BY2PR19MB0165.namprd19.prod.outlook.com;
	FPR:; SPF:None; CAT:NONE; LANG:en; CAT:NONE; 
x-ms-office365-filtering-correlation-id: 9daa6d7b-bdc0-4e7e-9e99-08d3a59a2360
x-microsoft-antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(1601124038)(5061506196)(5061507196)(1603103041)(1601125047);
	SRVR:CY1NAM02HT100; 
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0; RULEID:(432015012)(82015046);
	SRVR:CY1NAM02HT100; BCL:0; PCL:0; RULEID:; SRVR:CY1NAM02HT100; 
x-forefront-prvs: 0995196AA2
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Jul 2016 12:36:22.5202 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1NAM02HT100
X-OriginalArrivalTime: 06 Jul 2016 12:36:25.0220 (UTC)
	FILETIME=[02727C40:01D1D783]
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 65.54.190.39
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
X-List-Received-Date: Wed, 06 Jul 2016 12:56:35 -0000

Done.

https://savannah.gnu.org/bugs/index.php?48422

