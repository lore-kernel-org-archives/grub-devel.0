Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bMKZw-0004L2-Pi
	for mharc-grub-devel@gnu.org; Sun, 10 Jul 2016 15:39:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43825)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <marcosfrm@outlook.com>) id 1bMKZu-0004Ks-VO
	for grub-devel@gnu.org; Sun, 10 Jul 2016 15:39:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <marcosfrm@outlook.com>) id 1bMKZq-00023P-Q7
	for grub-devel@gnu.org; Sun, 10 Jul 2016 15:39:45 -0400
Received: from blu004-omc4s25.hotmail.com ([65.55.111.164]:51411)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <marcosfrm@outlook.com>) id 1bMKZq-00023K-IW
	for grub-devel@gnu.org; Sun, 10 Jul 2016 15:39:42 -0400
Received: from NAM01-SN1-obe.outbound.protection.outlook.com ([65.55.111.136])
	by BLU004-OMC4S25.hotmail.com over TLS secured channel with
	Microsoft SMTPSVC(7.5.7601.23008); Sun, 10 Jul 2016 12:15:43 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
	s=selector1; h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
	bh=Zsj6keDhCK8tgz2FpJ4xGPeTkfzIc/eRI69ObA25Drg=;
	b=L6Kn0rDgnzB4o79W115BejumO2DX1kYblfr9rXgVa3E2uLvFa5gOgy3R6VYhPDlUF5MQhNze/EzD0oaHA6fktKSoAGLacSNpUeLJzaim8myP/AgfsMUrjf3DwuSsL8DVn/ToUCLVk7j5TEcFQjqBvXgf/14yILCQLQteSeHcXEyZdxcw621oQt59lWrvQQ/d9dR3h3GrLTNZDDHeLIizSUabiW6cjJ8IFqQmL+4dwaK1cesvWTPd+Orn4sLzFI7PU+zZJP1zu91rAyjdnQ+vI5xxLXXw7ikDXJmLSnN82VSKw9h2bASMkAKSCRUzGfglbL63FPc3ZThzocUh2I7fEg==
Received: from BY2NAM01FT061.eop-nam01.prod.protection.outlook.com
	(10.152.68.57) by BY2NAM01HT056.eop-nam01.prod.protection.outlook.com
	(10.152.69.171) with Microsoft SMTP Server (TLS) id 15.1.523.9;
	Sun, 10 Jul 2016 19:15:42 +0000
Received: from BY2PR19MB0165.namprd19.prod.outlook.com (10.152.68.53) by
	BY2NAM01FT061.mail.protection.outlook.com (10.152.68.251) with
	Microsoft SMTP Server (TLS) id 15.1.523.9 via Frontend Transport;
	Sun, 10 Jul 2016 19:15:42 +0000
Received: from BY2PR19MB0165.namprd19.prod.outlook.com ([10.163.73.147]) by
	BY2PR19MB0165.namprd19.prod.outlook.com ([10.163.73.147]) with mapi id
	15.01.0528.026; Sun, 10 Jul 2016 19:15:42 +0000
From: Marcos Mello <marcosfrm@outlook.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>, "jack@suse.cz" <jack@suse.cz>
Subject: Re: GRUB does not work when sb_meta_uuid is set on XFSv5
Thread-Topic: GRUB does not work when sb_meta_uuid is set on XFSv5
Thread-Index: AQHR13pbwUnGIIsBkEyoB1CcaGJX7KAO+/0AgAJ0/ICAAJvkTA==
Date: Sun, 10 Jul 2016 19:15:42 +0000
Message-ID: <BY2PR19MB016513A767720F7A54E3055FA43E0@BY2PR19MB0165.namprd19.prod.outlook.com>
References: <BY2PR19MB0165BAFD20FAC56A4A0A04C9A43A0@BY2PR19MB0165.namprd19.prod.outlook.com>
	<578009E2.3040606@gmail.com>,<57821983.1070907@gmail.com>
In-Reply-To: <57821983.1070907@gmail.com>
Accept-Language: pt-BR, en-US
Content-Language: pt-BR
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=softfail (sender IP is 25.152.68.53)
	smtp.mailfrom=outlook.com; gmail.com; dkim=none (message not signed)
	header.d=none; gmail.com; dmarc=fail action=none header.from=outlook.com;
received-spf: SoftFail (protection.outlook.com: domain of transitioning
	outlook.com discourages use of 25.152.68.53 as permitted sender)
x-tmn: [mVyOgGb0gyXt0I0MXMCeDF8fLAEdLag+]
x-eopattributedmessage: 0
x-forefront-antispam-report: CIP:25.152.68.53; IPV:NLI; CTRY:GB; EFV:NLI;
	SFV:NSPM; SFS:(10019020)(98900003); DIR:OUT; SFP:1102; SCL:1;
	SRVR:BY2NAM01HT056; H:BY2PR19MB0165.namprd19.prod.outlook.com;
	FPR:; SPF:None; CAT:NONE; LANG:en; CAT:NONE; 
x-ms-office365-filtering-correlation-id: 9a037a95-4d96-4f76-0e32-08d3a8f69652
x-microsoft-antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(1601124038)(5061506196)(5061507196)(1603103041)(1601125047);
	SRVR:BY2NAM01HT056; 
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0; RULEID:(432015012)(82015046);
	SRVR:BY2NAM01HT056; BCL:0; PCL:0; RULEID:; SRVR:BY2NAM01HT056; 
x-forefront-prvs: 0999136621
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Jul 2016 19:15:42.4631 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY2NAM01HT056
X-OriginalArrivalTime: 10 Jul 2016 19:15:43.0970 (UTC)
	FILETIME=[74A09C20:01D1DADF]
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 65.55.111.164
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
X-List-Received-Date: Sun, 10 Jul 2016 19:39:48 -0000

>  @Marcos could you test this patch? Works for me.

It works here too. Thanks.

https://paste.fedoraproject.org/389736/

