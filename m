Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aszFM-0003VL-4K
	for mharc-grub-devel@gnu.org; Wed, 20 Apr 2016 17:01:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42465)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sakar.arora@nxp.com>) id 1astbd-0007kK-EY
	for grub-devel@gnu.org; Wed, 20 Apr 2016 10:59:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sakar.arora@nxp.com>) id 1astbY-0000d7-7x
	for grub-devel@gnu.org; Wed, 20 Apr 2016 10:59:53 -0400
Received: from mail-db3on0070.outbound.protection.outlook.com
	([157.55.234.70]:49568
	helo=emea01-db3-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sakar.arora@nxp.com>) id 1astbX-0000cY-FS
	for grub-devel@gnu.org; Wed, 20 Apr 2016 10:59:48 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
	s=selector1-nxp-com;
	h=From:To:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=ktFrPlSXr0odfstBZSGSWVkwc/V05q1718RKqq+0o1I=;
	b=ssxyNYuXx3y/DRM9rZ4evc/mbwl2wm4r8811lIp/IT7xIq3nSUOFQXMVmbDYMamHsz7+Z6PrKBLE+vwJXV6WwsnM0GCDcfu1gMHf3xmszSNv+Xs6ZPsFnI8rlswit3TSLiZ+xeDz4Q85HBMXv0kaarnozdI/fs1EV6Eq74Tuqqs=
Received: from VI1PR04MB2173.eurprd04.prod.outlook.com (10.166.43.147) by
	VI1PR04MB2173.eurprd04.prod.outlook.com (10.166.43.147) with Microsoft
	SMTP Server (TLS) id 15.1.466.19; Wed, 20 Apr 2016 14:26:45 +0000
Received: from VI1PR04MB2173.eurprd04.prod.outlook.com ([10.166.43.147]) by
	VI1PR04MB2173.eurprd04.prod.outlook.com ([10.166.43.147]) with mapi id
	15.01.0466.022; Wed, 20 Apr 2016 14:26:45 +0000
From: Sakar Arora <sakar.arora@nxp.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
CC: Bhupesh Sharma <bhupesh.sharma@nxp.com>
Subject: How to increase block size in grub/tftp?
Thread-Topic: How to increase block size in grub/tftp?
Thread-Index: AdGbEI/T06DR/+BeQXyrzbP1zf5dVw==
Date: Wed, 20 Apr 2016 14:26:44 +0000
Message-ID: <VI1PR04MB2173D06DEDB1BA8E8CCA61FFF86D0@VI1PR04MB2173.eurprd04.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: gnu.org; dkim=none (message not signed)
	header.d=none;gnu.org; dmarc=none action=none header.from=nxp.com;
x-originating-ip: [192.88.169.1]
x-ms-office365-filtering-correlation-id: a3586216-f4f7-432d-ebac-08d36927ccd2
x-microsoft-exchange-diagnostics: 1; VI1PR04MB2173;
	5:rUfyu0+eViZPycG76sfzJAzairL3KNx7lcHEAHjN2ZwCrPHkl5OjA8R/cIVdlW+BkhDD2Y2IGh+jSOdPGmez87uktuMO7fNUWCxTgik4a7Dz60EDCn6U4JJi7mvoNGiCoCinXx9TCAjc8id4lkbH2QOxbJbJxLbnhNlKb7D0ztF6E5fWpA4QZdZlTjJL/9az;
	24:p835aM4rx4DJ3ERfGCzeVHANJPzaxoxggAKMXi/4lhLEqzwMgzaw7Cv6DWtHtucCGBu5157l4888wu0nAU1gvFiXoCwyce9TRqGoS95pwaQ=;
	7:4exxXGQQC+i0LQvVEPuQBJ3YX/D8Q77kf2iEOua+zGt2r9S6Pz3RHGVNMExLfSa4/7DJ3yp/qdpkvOSV/dXoY12KVE+joGkOJ8OZMMmXKYS97b57xixH4hCLCQ5SlytKByT1EtOS9oOZXVzkG3+++/S54haD7VbTQi1sc/lC8DL6kgYhQAhrjTfd9fw+09MmXxxGMhmr3cmgr2ceEZS1/53ZqRGYqrHZ+IwTlvhnpyI=
x-microsoft-antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:VI1PR04MB2173;
x-microsoft-antispam-prvs: <VI1PR04MB2173307062A24F0442718192F86D0@VI1PR04MB2173.eurprd04.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:;
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(9101521026)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046)(6055026);
	SRVR:VI1PR04MB2173; BCL:0; PCL:0; RULEID:; SRVR:VI1PR04MB2173; 
x-forefront-prvs: 0918748D70
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10009020)(6009001)(5008740100001)(5004730100002)(81166005)(66066001)(189998001)(77096005)(110136002)(229853001)(11100500001)(2351001)(5003600100002)(2906002)(33656002)(10400500002)(6116002)(54356999)(87936001)(92566002)(1220700001)(5640700001)(5002640100001)(122556002)(3846002)(4326007)(102836003)(50986999)(450100001)(2501003)(1096002)(9686002)(76576001)(74316001)(586003)(86362001);
	DIR:OUT; SFP:1101; SCL:1; SRVR:VI1PR04MB2173;
	H:VI1PR04MB2173.eurprd04.prod.outlook.com; FPR:; SPF:None;
	MLV:sfv; LANG:en; 
spamdiagnosticoutput: 1:23
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Apr 2016 14:26:44.8981 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB2173
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8
X-Received-From: 157.55.234.70
X-Mailman-Approved-At: Wed, 20 Apr 2016 17:01:15 -0400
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
X-List-Received-Date: Wed, 20 Apr 2016 14:59:54 -0000

SGkNCg0KSSBoYXZlIGFuIGluaXRyZCBpbWFnZSA4NiBNQiBpbiBzaXplLg0KDQpOb3QgYWJsZSB0
byB0ZnRwIGl0IHVzaW5nIGdydWIyLiBGb2xsb3dpbmcgbWVzc2FnZSBmcm9tIGF0ZnRwZCBzZXJ2
ZXIgbG9nwqDihpINCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLQ0KUmVxdWVzdGVkIGZpbGUgdG8gYmlnLCBpbmNyZWFzZSBCTEtTSVpFDQotLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0NCg0KSG93
IHRvIGRvIEkgaW5jcmVhc2UgdGhlIEJMS1NJWkU/DQoNClRoYW5rcw0KU2FrYXINCg0KDQoNCg==

