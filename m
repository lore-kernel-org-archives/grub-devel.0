Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dT0eB-0000yl-S0
	for mharc-grub-devel@gnu.org; Thu, 06 Jul 2017 02:52:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43979)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <keng-yu.lin@hpe.com>) id 1dT0e9-0000yc-Qx
	for grub-devel@gnu.org; Thu, 06 Jul 2017 02:52:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <keng-yu.lin@hpe.com>) id 1dT0e5-00081o-UJ
	for grub-devel@gnu.org; Thu, 06 Jul 2017 02:52:17 -0400
Received: from g9t5009.houston.hpe.com ([15.241.48.73]:46575)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <keng-yu.lin@hpe.com>) id 1dT0e5-0007yZ-K8
	for grub-devel@gnu.org; Thu, 06 Jul 2017 02:52:13 -0400
Received: from G2W6310.americas.hpqcorp.net (g2w6310.austin.hp.com
	[16.197.64.52])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-SHA384 (256/256 bits))
	(No client certificate requested)
	by g9t5009.houston.hpe.com (Postfix) with ESMTPS id 3794843;
	Thu,  6 Jul 2017 06:52:05 +0000 (UTC)
Received: from G4W9121.americas.hpqcorp.net (2002:10d2:1510::10d2:1510) by
	G2W6310.americas.hpqcorp.net (2002:10c5:4034::10c5:4034) with Microsoft
	SMTP Server (TLS) id 15.0.1178.4; Thu, 6 Jul 2017 06:52:04 +0000
Received: from NAM02-BL2-obe.outbound.protection.outlook.com (15.241.52.12) by
	G4W9121.americas.hpqcorp.net (16.210.21.16) with Microsoft SMTP
	Server (TLS)
	id 15.0.1178.4 via Frontend Transport; Thu, 6 Jul 2017 06:52:04 +0000
Received: from DF4PR84MB0106.NAMPRD84.PROD.OUTLOOK.COM (10.162.192.16) by
	DF4PR84MB0044.NAMPRD84.PROD.OUTLOOK.COM (10.162.192.146) with Microsoft
	SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
	15.1.1240.13; Thu, 6 Jul 2017 06:52:03 +0000
Received: from DF4PR84MB0106.NAMPRD84.PROD.OUTLOOK.COM ([10.162.192.16]) by
	DF4PR84MB0106.NAMPRD84.PROD.OUTLOOK.COM ([10.162.192.16]) with mapi id
	15.01.1220.018; Thu, 6 Jul 2017 06:52:02 +0000
From: "Lin, Keng-Yu" <keng-yu.lin@hpe.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
CC: "Knippers, Linda" <linda.knippers@hpe.com>, "arvidjaar@gmail.com"
	<arvidjaar@gmail.com>, "phcoder@gmail.com" <phcoder@gmail.com>, "Chang,
	Clay
	(HPS OE-Linux TDC)" <clayc@hpe.com>, "Ruan, Michael (HPS OE-Linux/VMware
	TDC)" <michael.ruan@hpe.com>, "mchang@suse.com" <mchang@suse.com>
Subject: RE: [PATCH v2 0/9] Add UEFI HTTP Boot support for IPv4 and IPv6
Thread-Topic: [PATCH v2 0/9] Add UEFI HTTP Boot support for IPv4 and IPv6
Thread-Index: AQHSXPo1yqL0JOJdi0qAsCD/4Vu29KE69FEQgAATxICBDIR1sA==
Date: Thu, 6 Jul 2017 06:52:02 +0000
Message-ID: <DF4PR84MB010625ECFDF493D2B8AD4559ABD50@DF4PR84MB0106.NAMPRD84.PROD.OUTLOOK.COM>
References: <1482483252-8710-1-git-send-email-kengyu@hpe.com>
	<TU4PR84MB0254541DEC7F767D9244282BAB7D0@TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM>
	<20170116101219.GO23864@olila.local.net-space.pl>
In-Reply-To: <20170116101219.GO23864@olila.local.net-space.pl>
Accept-Language: en-US, zh-TW
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: gnu.org; dkim=none (message not signed)
	header.d=none;gnu.org; dmarc=none action=none header.from=hpe.com;
x-originating-ip: [16.242.247.131]
x-ms-publictraffictype: Email
x-microsoft-exchange-diagnostics: 1; DF4PR84MB0044;
	7:ydH1X5NezbIOsflrd+6uhgd7GWt5X02E1/SpUeETfxBg/RS5Czw46DdMMKSnfHTWHhxZ67ORmUUpriT8gTCBJVuoLdQGBku1vK/c2TS1QYK8gK4fM88lQ6J/VcUK24L9NihGi/qzXsiB9kOfSHixtPHyfznN8K7k5wfYm/nKH+SX55yf13n/ODjZIR7OFV5sBssaiRK/nd3KSDnujZ19WQycpURTh2ctezj4lWVwPJ2wMx3NGXdCALmH8KCxQ/xwgKakt394a1HIvIDX+1tHFz+yC+hluQfSUILiNPVTSCnCWZYE8W1d1ntdPThHPvN4uIkUis3xAyBEEDYUbcPTcxrKQkSA9Ala+YZUKJf5w0xrD4FCj3ppcjWtqgyfmmGBh8J5LCU/R+K5qGf/C9PQU0+MHMBFXiGCJeyp4FcqMZACQtfwVBR935H6YeX4QSYWn8vbYX1nv4f1V0Fsy4wSiXag57yh4NjrxwiFK1Z4p+hOix34ZgorwzeGk8CrSVmmuZNUIPkkL9IwX782l+FGN0EtAD3zjweinA5YRveAAB8qNc5g34IvafysxItZI7ieTx23KBsTDFMRCoyprpeW5lpFJMmAYanE909WfSK3dSJNtauT/Yf6NerUJdLNbN8iIVHUsZhGwtGG13gGcvDuCV1sBq4tiTQ9mhjrQTfQ9X2UUgIgxi+Gc54ay7FgjcazmtRVAlLWpp9afrCRw+EWnBqQt5JPO3w5SwKxfRP2kj21jsQDVOgbNnMzAv7Jbm9gNAVjy6S1ZEobjFw49iPuSLJvYJW1M/tOTjLpohIntE4=
x-forefront-antispam-report: SFV:SKI; SCL:-1SFV:NSPM;
	SFS:(10019020)(6009001)(39400400002)(39850400002)(39860400002)(39410400002)(39450400003)(39840400002)(33656002)(345774005)(3660700001)(189998001)(25786009)(3280700002)(7696004)(2906002)(5660300001)(2900100001)(53936002)(81166006)(8676002)(7736002)(38730400002)(39060400002)(6246003)(8936002)(110136004)(102836003)(6116002)(3846002)(4326008)(74316002)(6436002)(6506006)(9686003)(54906002)(55016002)(305945005)(14454004)(66066001)(77096006)(478600001)(86362001)(229853002)(6916009)(54356999)(76176999)(50986999)(2950100002)(217873001);
	DIR:OUT; SFP:1102; SCL:1; SRVR:DF4PR84MB0044;
	H:DF4PR84MB0106.NAMPRD84.PROD.OUTLOOK.COM; FPR:; SPF:None;
	MLV:ovrnspm; PTR:InfoNoRecords; LANG:en; 
x-ms-office365-filtering-correlation-id: 2cec5014-cdca-4cbe-9e13-08d4c43b81c6
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: UriScan:; BCL:0; PCL:0;
	RULEID:(300000500095)(300135000095)(300000501095)(300135300095)(22001)(300000502095)(300135100095)(2017030254075)(48565401081)(300000503095)(300135400095)(2017052603031)(201703131423075)(201703031133081)(201702281549075)(300000504095)(300135200095)(300000505095)(300135600095)(300000506095)(300135500095);
	SRVR:DF4PR84MB0044; 
x-ms-traffictypediagnostic: DF4PR84MB0044:
x-microsoft-antispam-prvs: <DF4PR84MB0044B4DCCDA68578EEC6A90AABD50@DF4PR84MB0044.NAMPRD84.PROD.OUTLOOK.COM>
x-exchange-antispam-report-test: UriScan:(133145235818549)(236129657087228)(209349559609743); 
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(100000700101)(100105000095)(100000701101)(100105300095)(100000702101)(100105100095)(6040450)(601004)(2401047)(5005006)(8121501046)(3002001)(10201501046)(100000703101)(100105400095)(93006095)(93001095)(6055026)(6041248)(201703131423075)(201702281528075)(201703061421075)(201703061406153)(20161123558100)(20161123562025)(20161123560025)(20161123555025)(20161123564025)(6072148)(100000704101)(100105200095)(100000705101)(100105500095);
	SRVR:DF4PR84MB0044; BCL:0; PCL:0;
	RULEID:(100000800101)(100110000095)(100000801101)(100110300095)(100000802101)(100110100095)(100000803101)(100110400095)(100000804101)(100110200095)(100000805101)(100110500095);
	SRVR:DF4PR84MB0044; 
x-forefront-prvs: 03607C04F0
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Jul 2017 06:52:02.3755 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DF4PR84MB0044
X-OriginatorOrg: hpe.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 15.241.48.73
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
X-List-Received-Date: Thu, 06 Jul 2017 06:52:18 -0000

> Hi Keng-Yu,
>
> Sorry for late reply but I clearing my backlog after long vacation.
>
>
> Thank you for doing the work. Unfortunately it is too late to put it into=
 2.02 release (I hope it will happen at the end of February or at beginning=
 of March). I am adding this patch set to review > after release.
> Please be patient.
>
> Daniel

Hi Daniel:
  Wonder if there is any chance to get this patchset moving on.
  This patchset was well tested on both Qemu/EDK2 and some real HPE ProLian=
t Gen10 machines.
  (check the cover letter for more details.)

  Let me know if there is anything further I can help. :-)

  Thanks,
-kengyu

