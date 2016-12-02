Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cCw4f-0004F1-Bj
	for mharc-grub-devel@gnu.org; Fri, 02 Dec 2016 17:12:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54878)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <s.kelly86@hotmail.com>) id 1cCtRL-0006F2-8U
	for grub-devel@gnu.org; Fri, 02 Dec 2016 14:24:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <s.kelly86@hotmail.com>) id 1cCtRI-0002Al-1G
	for grub-devel@gnu.org; Fri, 02 Dec 2016 14:24:11 -0500
Received: from snt004-omc3s36.hotmail.com ([65.55.90.175]:52896)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <s.kelly86@hotmail.com>)
	id 1cCtRH-0002AO-O2
	for grub-devel@gnu.org; Fri, 02 Dec 2016 14:24:07 -0500
Received: from NAM02-BL2-obe.outbound.protection.outlook.com ([65.55.90.136])
	by SNT004-OMC3S36.hotmail.com over TLS secured channel with
	Microsoft SMTPSVC(7.5.7601.23008); Fri, 2 Dec 2016 11:04:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
	s=selector1; h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
	bh=pJuOD3SGljkbZQG1PyLRvGN23S+YHxh1grZyxDwdkEU=;
	b=jXm44nGLtuARqXbp1bk3RQFYPDtavoiwFuoWnJijXoMAelrBRHUI++oiudcUJpzP1t6TpGxKvEIsL/BWEvh6D0gjcCjQdWmx2Oo76xty5RMChuUsAuyKUoEjGZWf15AXrhWfmRvLCdx7Yis1ZKWP8SEnKna96xM4LHFTXYM+46O3S7J8qqgODwv5gYe7h/YaNCgNsztPs7N7iccCtyL2qNzIvWynAKFelLDhNbn6iZxP/6ToKhAMfwv2PEaCXBAFZ0WZELoGlbCp3dw96E9r5q8Ea4MvUY29Curv4Nn+iPIpY4JzNcfcvWAiKIsp1MlTRjekYHqnyCKO0YIDCR2P2g==
Received: from BL2NAM02FT038.eop-nam02.prod.protection.outlook.com
	(10.152.76.52) by BL2NAM02HT019.eop-nam02.prod.protection.outlook.com
	(10.152.76.103) with Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id 15.1.734.4;
	Fri, 2 Dec 2016 19:04:03 +0000
Received: from BLUPR12MB0610.namprd12.prod.outlook.com (10.152.76.57) by
	BL2NAM02FT038.mail.protection.outlook.com (10.152.77.25) with Microsoft
	SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id
	15.1.734.4 via Frontend Transport; Fri, 2 Dec 2016 19:04:03 +0000
Received: from BLUPR12MB0610.namprd12.prod.outlook.com ([10.163.217.16]) by
	BLUPR12MB0610.namprd12.prod.outlook.com ([10.163.217.16]) with mapi id
	15.01.0761.012; Fri, 2 Dec 2016 19:04:03 +0000
From: S Kelly <s.kelly86@hotmail.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: mailing list
Thread-Topic: mailing list
Thread-Index: AQHSTM7YSxGoo1ZorU2ahc7InT1Ikg==
Date: Fri, 2 Dec 2016 19:04:03 +0000
Message-ID: <BLUPR12MB06101FDBF8BFA9E8C5269974EB8E0@BLUPR12MB0610.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: gnu.org; dkim=none (message not signed)
	header.d=none; gnu.org; dmarc=none action=none header.from=hotmail.com; 
x-incomingtopheadermarker: OriginalChecksum:; UpperCasedChecksum:;
	SizeAsReceived:7012; Count:34
x-ms-exchange-messagesentrepresentingtype: 1
x-incomingheadercount: 34
x-eopattributedmessage: 0
x-microsoft-exchange-diagnostics: 1; BL2NAM02HT019;
	5:rjOKw/OCHRZMWh8JW1HSpyjh/ii4583pjs6pXq70cXz7+E38oEWKM1piFEAi8gRIWvsJXotjY8Q/eR9zYHBvM/tSejrVQ+nu0Ywa8U1br8q6Mry0Mrx2DgAxZ0ZzSvRiVeC+uLGnarijRj+CCI9gGQ==;
	24:OY6XcLyqeY8wFtAVDyucfKjCR1RU8Lc8dM0UrWAXsefuhUumRRqyo8oxzvoTypY+4MxEyVFXpKWOItTRvWRWxlsHcuLWg28hjdgMiT/d5r0=;
	7:ytxYcEDdSG+eXY7M4bs8BVcP32vaBclHlVTTj6nY/i96xS/7nMUyMflaQOu+/htP3fUj2h0EYQ5WcybvNKiCaF6Dvdx/qnTj2niuWMiBx8kNBafgp0gldRU4MB1ka0kPrtC6/iprjVGVd0QAiO91M7rSwblhPWktrY+CWQC1N1vTBAJJXzL9kf1h/hmcBrxVfmC+u5KGKrQEj3GLwzFEDz62AXCaVgF+6sQUDRrnRN45eHLrS4xpWxqpA+uoJTJGp8TPVVyb9aMh+yTAORcg3vD9Om0GJfFO90mGqlBspOg9xzM/+uiioziBZGXzHFCBHsRulne2wRMD9QApZsyMHZjYI4WiYNHEnDk3g/syV8M=
x-forefront-antispam-report: EFV:NLI; SFV:NSPM; SFS:(10019020)(98900003);
	DIR:OUT; SFP:1102; SCL:1; SRVR:BL2NAM02HT019;
	H:BLUPR12MB0610.namprd12.prod.outlook.com; FPR:; SPF:None;
	LANG:en; 
x-ms-office365-filtering-correlation-id: 61194fb2-253b-4c3f-cf32-08d41ae5f96f
x-microsoft-antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(22001)(1601124038)(5061506293)(5061507293)(1603103113)(1603101340)(1601125047);
	SRVR:BL2NAM02HT019; 
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0; RULEID:(432015012)(82015046);
	SRVR:BL2NAM02HT019; BCL:0; PCL:0; RULEID:; SRVR:BL2NAM02HT019; 
x-forefront-prvs: 0144B30E41
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="utf-8"
Content-ID: <FF333AF25C412A47ADADEB73657CA62B@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: hotmail.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2016 19:04:03.2077 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Internet
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL2NAM02HT019
X-OriginalArrivalTime: 02 Dec 2016 19:04:04.0409 (UTC)
	FILETIME=[D98DD290:01D24CCE]
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 65.55.90.175
X-Mailman-Approved-At: Fri, 02 Dec 2016 17:12:56 -0500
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
X-List-Received-Date: Fri, 02 Dec 2016 19:24:12 -0000

SGkuDQpJIGFtIGludGVyZXN0ZWQgaW4gbGVhcm5pbmcgbW9yZSBhYm91dCBHUlVCMi4NCg==

