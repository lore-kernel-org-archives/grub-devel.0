Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bMXuE-0002rc-RA
	for mharc-grub-devel@gnu.org; Mon, 11 Jul 2016 05:53:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56472)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <marcosfrm@outlook.com>) id 1bMXuC-0002qd-DX
	for grub-devel@gnu.org; Mon, 11 Jul 2016 05:53:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <marcosfrm@outlook.com>) id 1bMXu7-0001wX-Dh
	for grub-devel@gnu.org; Mon, 11 Jul 2016 05:53:35 -0400
Received: from bay004-omc1s13.hotmail.com ([65.54.190.24]:61352)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <marcosfrm@outlook.com>) id 1bMXu7-0001va-0L
	for grub-devel@gnu.org; Mon, 11 Jul 2016 05:53:31 -0400
Received: from NAM01-SN1-obe.outbound.protection.outlook.com ([65.54.190.61])
	by BAY004-OMC1S13.hotmail.com over TLS secured channel with
	Microsoft SMTPSVC(7.5.7601.23008); Mon, 11 Jul 2016 02:53:30 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
	s=selector1; h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
	bh=KHlbiR7gWwtgoxof40Wxbm6UM40z9X8fz7T40c3P77g=;
	b=XazOYqsxCrbGFxbYlBF8lDS+ZS3HRHbRbfMjmDuL5G7L+LCp1D4ESSi3yjof+QXLE7tElTwN+teqwX+onI9+jHrreqj9x0PeB2E988ftbMhYS5TBgKepH61Oyg/9b1qNkPqexWDpcZbqUnY2xdPraHalT7qGtlfp+gqQZb2Xxk10/AC9NsZ5YI0mMM5HMYGuOJJoNd4W3/3VXpUAxQJ/bI1QfGa7LqUQLZ4oKb835bH/ys4z60SFMpDkK1mHSVtoA03t4mCnx6AsBnihu/7MO1DOogl6rDqrUAWCLo/byBjyRE2i3vYLoH6bF6jXErZyNmzCw41rin3iT5t/30JCGA==
Received: from BN3NAM01FT034.eop-nam01.prod.protection.outlook.com
	(10.152.66.57) by BN3NAM01HT204.eop-nam01.prod.protection.outlook.com
	(10.152.67.18) with Microsoft SMTP Server (TLS) id 15.1.523.9;
	Mon, 11 Jul 2016 09:53:29 +0000
Received: from BY2PR19MB0165.namprd19.prod.outlook.com (10.152.66.58) by
	BN3NAM01FT034.mail.protection.outlook.com (10.152.67.188) with
	Microsoft SMTP Server (TLS) id 15.1.523.9 via Frontend Transport;
	Mon, 11 Jul 2016 09:53:28 +0000
Received: from BY2PR19MB0165.namprd19.prod.outlook.com ([10.163.73.147]) by
	BY2PR19MB0165.namprd19.prod.outlook.com ([10.163.73.147]) with mapi id
	15.01.0528.026; Mon, 11 Jul 2016 09:53:28 +0000
From: Marcos Mello <marcosfrm@outlook.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>, "jack@suse.cz" <jack@suse.cz>
Subject: Re: GRUB does not work when sb_meta_uuid is set on XFSv5
Thread-Topic: GRUB does not work when sb_meta_uuid is set on XFSv5
Thread-Index: AQHR13pbwUnGIIsBkEyoB1CcaGJX7KAO+/0AgAJ0/ICAAJvkTIAAnr+AgABWvMw=
Date: Mon, 11 Jul 2016 09:53:27 +0000
Message-ID: <BY2PR19MB0165B61F010A6A869409ECA8A43F0@BY2PR19MB0165.namprd19.prod.outlook.com>
References: <BY2PR19MB0165BAFD20FAC56A4A0A04C9A43A0@BY2PR19MB0165.namprd19.prod.outlook.com>
	<578009E2.3040606@gmail.com> <57821983.1070907@gmail.com>
	<BY2PR19MB016513A767720F7A54E3055FA43E0@BY2PR19MB0165.namprd19.prod.outlook.com>,
	<57832173.2040800@gmail.com>
In-Reply-To: <57832173.2040800@gmail.com>
Accept-Language: pt-BR, en-US
Content-Language: pt-BR
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=softfail (sender IP is 25.152.66.58)
	smtp.mailfrom=outlook.com; gmail.com; dkim=none (message not signed)
	header.d=none; gmail.com; dmarc=fail action=none header.from=outlook.com;
received-spf: SoftFail (protection.outlook.com: domain of transitioning
	outlook.com discourages use of 25.152.66.58 as permitted sender)
x-tmn: [sNpVU+BkHxT+CUS0uldvqr80DCQ0M3GU]
x-eopattributedmessage: 0
x-forefront-antispam-report: CIP:25.152.66.58; IPV:NLI; CTRY:GB; EFV:NLI;
	SFV:NSPM; SFS:(10019020)(98900003); DIR:OUT; SFP:1102; SCL:1;
	SRVR:BN3NAM01HT204; H:BY2PR19MB0165.namprd19.prod.outlook.com;
	FPR:; SPF:None; CAT:NONE; LANG:en; CAT:NONE; 
x-ms-office365-filtering-correlation-id: 7b69f750-0835-4279-d4b6-08d3a971355f
x-microsoft-antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(1601124038)(5061506196)(5061507196)(1603103041)(1601125047);
	SRVR:BN3NAM01HT204; 
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0; RULEID:(432015012)(82015046);
	SRVR:BN3NAM01HT204; BCL:0; PCL:0; RULEID:; SRVR:BN3NAM01HT204; 
x-forefront-prvs: 00003DBFE7
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Jul 2016 09:53:27.9751 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN3NAM01HT204
X-OriginalArrivalTime: 11 Jul 2016 09:53:30.0168 (UTC)
	FILETIME=[1420AB80:01D1DB5A]
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 65.54.190.24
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
X-List-Received-Date: Mon, 11 Jul 2016 09:53:37 -0000

> Does it also works at boot time (i.e. any issues in accessing this
> filesystem)?

System boots normally. With and without meta_uuid.

