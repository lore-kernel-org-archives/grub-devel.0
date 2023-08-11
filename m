Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3B58CC001B0
	for <grub-devel@archiver.kernel.org>; Fri, 11 Aug 2023 00:17:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUFpt-0003yL-FS; Thu, 10 Aug 2023 20:17:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qUFpo-0003y7-Gw
 for grub-devel@gnu.org; Thu, 10 Aug 2023 20:16:57 -0400
Received: from mail-bn7nam10on2072d.outbound.protection.outlook.com
 ([2a01:111:f400:7e8a::72d]
 helo=NAM10-BN7-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qUFpm-00013Y-8c
 for grub-devel@gnu.org; Thu, 10 Aug 2023 20:16:56 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gGhB0ZjEpMxSj4rJTXm015snlw/oSJU99iwadkEf6S3r95+04N0glR/Y+4z9YpTJcALzUGlfcXmxcx+nBuhhSwiulszEVmEdVhnxYn5tY7AEwbA/jIatEPmT0gsNlgXqoJ8ukwOazYxJJHMJysCkpAU7n1B7uB7zbW1hts68oeGIs0AkLbag2LQB3+av5+UzVN4l+GygXql3TFDy7TEAl7gxnw4dbfe/L6y38ta3XUitpS2QsQ0/Cpu0wKV+CJjYJ1tgWAVdAeoYKeCgLYZqbFkGddpYL9Y2GEP5rEEbxar33vlHlRlMNklzYOGCUrAQVjvedHY/YraM7DESYMdRxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fOkJWr0MxHiZ+aa0eWS17kVogSUGeNr2ZG3qo5a6D0g=;
 b=gIBvxpe33uXqPV8HeFuerBxKVIIDXZBmPpExTa7nW9GaOPuiOdTmUjKO3BHHvbPc6pvpeoEjYi+MWGHeTAI6kiaLnx/a4SwGidVLaozdFdIAZAN7Fw+O+Af5StmpFfeQFHPJSLNICUW280q2NqYrX3X5hOwwWutJXs5ArY838ot6dL9enwcwtTRpko89WO0+k9sLUTpZLSsTy6nqB4WbYwf3k8p+C4FeSRgOCHaP26t2mTLy8GAmcmCX0C7VRrykA3sdHpmJd1k0OPWjeYLxTPsDEUjJ14rI1SeeUDeZtiSkCVwFUz41ZDqttLTGKjncsYY4LOhinB4XFHL3tOqNxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=texair.net; dmarc=pass action=none header.from=texair.net;
 dkim=pass header.d=texair.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=texair.onmicrosoft.com; s=selector2-texair-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fOkJWr0MxHiZ+aa0eWS17kVogSUGeNr2ZG3qo5a6D0g=;
 b=SZFMcxfq3dD9nSZ/P9La+n0lMWV0OPun/5faKvL8xrNp4tosI0TBOMWdTdrxMExyGcOMqm4OQ3iFynnwa+PuZTzehUEGr54vYCn+SmeHoNEpTgYg1lImARtGKlYyuiuiGR0BP7gYyCxQCnfikMdNsg8PkZ+wDHC+pNN0mwHJhzI=
Received: from CO1PR13MB4870.namprd13.prod.outlook.com (2603:10b6:303:fb::20)
 by PH0PR13MB4778.namprd13.prod.outlook.com (2603:10b6:510:76::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6652.30; Fri, 11 Aug
 2023 00:11:48 +0000
Received: from CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::83fa:73a0:1274:d83c]) by CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::83fa:73a0:1274:d83c%4]) with mapi id 15.20.6652.029; Fri, 11 Aug 2023
 00:11:48 +0000
From: Pedro Miguel Justo <pmsjt@texair.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
CC: debian-ia64 <debian-ia64@lists.debian.org>, Frank Scheiner
 <frank.scheiner@web.de>, John Paul Adrian Glaubitz
 <glaubitz@physik.fu-berlin.de>
Subject: GRUB unexpected trap in Itanium
Thread-Topic: GRUB unexpected trap in Itanium
Thread-Index: AQHZy+hrpt6hIVUMPkmDKwaoWH70mA==
Date: Fri, 11 Aug 2023 00:11:47 +0000
Message-ID: <EF2F8A39-3376-4E14-BBEF-08ACBD437659@texair.net>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3731.700.6)
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=texair.net;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR13MB4870:EE_|PH0PR13MB4778:EE_
x-ms-office365-filtering-correlation-id: f116c02d-e127-4c87-a6e1-08db99ff8dfa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: r+wfQdScyGoN8e6YwfGoIJoch5UdnA+w4Jon7npa83W2YFfS2QVfuCu+u0ycPAke5B7kYBpA1j+SEYxkxYKnc4FdOyBLL1DJUHtK8gGsBweiac0haxM3wMVkOv0H1i/x60Jt/NbSq9ZOx8WTqIvN/+pl/VZMpUnVkHBKAb7/BabYAzoS5t9YNkEdGOVf8WwltLOPlbKT8D0LJP9Z1HuNz9jJPLj1tXbyhKgdaejw4z6859t1MRnToQxYQGCWDYx11EADjOIP3dn9tbVWt2C8SuLQPsC5g4vFIwRwm+XyGacuG7ibJlqCIYMyFq32r4Yd1NfdX51tUXHe1qgILnkXkYhVFlVy93PTmU7vC+yu5PRm4xitlQ/MjVQhGOb5U7l+wALL4YKucRvn4BmBzTkrdERIWhpOQeTzkh27+6WC17MJm5bNMBzR7dAK3IEdwKCv8+o1s5rDmrUY7p2R7HoQ4Fvo17HnGZGT80ipta2F5Bv9BeIfPifkyRWK/0fPub5Uf4nQIW1eHIMtKh6ramjlZEXB4KOHogal5Cy7lzBzPNsWdqWZWcz/7t4Oc4LKgoY2dnFwiOLVtkcfNptMPR0/68jJ6l2QzJ0gI6E+7NdRWovCk8UTV6ojARlNM4dEiySuJWQsz6Dex+gmASoZHy31I2v8g8AY0Dy/vaFEBF9Qwgsttg8dzaQ1wf+Nfn7rFpGEWNgMmz6jWS6GMst60voJzA==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR13MB4870.namprd13.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(136003)(396003)(376002)(346002)(366004)(39830400003)(451199021)(1800799006)(186006)(122000001)(76116006)(91956017)(6486002)(71200400001)(6512007)(66946007)(5660300002)(4326008)(66556008)(64756008)(66446008)(66476007)(6916009)(66899021)(54906003)(316002)(478600001)(6506007)(41300700001)(8676002)(8936002)(86362001)(38070700005)(33656002)(38100700002)(2616005)(36756003)(83380400001)(2906002)(45980500001);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?l8ZjSVfcJyFtzF98tfMM4bJAypYAgTQL0zOmH4wBcJJm+qd9OlijxbUqnDkS?=
 =?us-ascii?Q?wxLZ0GVpH/89/M8WXiB99tQc6MtoAhc47P5OWiN/vvbUtH9pz3mmS3Eu13Ce?=
 =?us-ascii?Q?S6Eb+3m9slAoQedQKcRG3k60yD/FceN7Hdl8+iLIgzwyekstarT5UhxSiefq?=
 =?us-ascii?Q?VcW1RjNXnsFSwsfrXI17+O12rsyZVzK+gKkmMayq3xd0Bx+J4cu4wcXbJ4q3?=
 =?us-ascii?Q?PYqY4FoJitCXZ329uB7Qsxivh69UOtzeWjqI8moz5HE0s4poYtqG/CTemJmi?=
 =?us-ascii?Q?wET3eggRBPBnA08kC6TRpA/M8UyDN8J8TgRnJD/me7X+EIKPH9Vwqic9ZUC+?=
 =?us-ascii?Q?SwFt0UX4wm77EBC5d9Z+7y1O98T3N5cX2aCDg8oWZnxEJVn+arxHM7B/V0lY?=
 =?us-ascii?Q?Zee4Qav/61ELNqLM+u1Y8HxHtDFAcvqEpCjTb3iaoHeEcnzTUzK6I287d39P?=
 =?us-ascii?Q?YnEPUO6XxR5SO2dMuALASIapVxi+ILUmfCTiprEP5PlP6DFgz0kA775OWdgH?=
 =?us-ascii?Q?/4ateRCizdF7YTDbZWa49097w3Enrv3vH0pKTtdMm230Tm5OfKZ1Kzfuy/Wz?=
 =?us-ascii?Q?RrbvBZPXCh17ZsukbpG3geOrUmh5NtFF82RFQTtlHvYr+EVomeqvfiTE8wqB?=
 =?us-ascii?Q?cYwWVUey/cSWMTfZ2NFqszufDIRIbgo58x5Tf25Vxl67SNtdnoQgF8jDUDdA?=
 =?us-ascii?Q?mydi2GNEQ1pJf7nlPSndK1topizDyA+pU1wMkhmf5nAri7RG4r9aSpAOdH4z?=
 =?us-ascii?Q?Sc2uS9+SBIJK2yr0cb91ZY03r6Tns5mYEFe7h/9rrbh80slpZlE92vzthHOv?=
 =?us-ascii?Q?OLIhvfJDd/dSFJ6NWZ7uCt3W+WCZ67fp6kEH2vtAE++R5UFTnMhRRiWfCvMK?=
 =?us-ascii?Q?9262PwTVSwPgPmw5JBAXEWF0w9DztdIfZKL2tNK/soUpcU1+iI7M60XEIHZB?=
 =?us-ascii?Q?73KtfqF8YZoqg3lco55C2tWIGWV9o4OTeFTtFCRxeU87Ka4wcAxoOwf0JQ6a?=
 =?us-ascii?Q?9N6B5OyAhK9hv/ElvHlhcVyUHGetygiW5Hz/MtGaF4w3AGILojh+BFWdsTnx?=
 =?us-ascii?Q?zPi17TluudGbHsORToHZ2OBduO50ZhuYAKhh9f1PTxjIhLz8MKazDto4kYAK?=
 =?us-ascii?Q?J/MVGqeNWy3bIYsSL74XOOERckeP1J8dzjlV0byNqVvFHapnQq67jfVol1b+?=
 =?us-ascii?Q?v7vRKHCfKQsdolHxCA0FTzvrRplAqPwfSv2kpgVh4YvN+WQpXhjZAmuXdgxY?=
 =?us-ascii?Q?GDuUBMZdls/ArYt5SmgstRtSve9QuIQmn2+mcTXm1r+fPtlfZgYW/yOBUxm8?=
 =?us-ascii?Q?iBnXFrIWx8mznZ5tsKjpunEIf37AhIinzfrtRb9toB0On1SzVpTPTtHelJMO?=
 =?us-ascii?Q?ixmMFwgNuuM/oBrjAPkZy936UlJVQu44YHXXFeDYrTfEZZa05/tii7h6KjCz?=
 =?us-ascii?Q?RY9QqLfmOHomo3/aLlVmQefrZWfrBo2tJNdJhMH259Bl5aN5XYSb374isssC?=
 =?us-ascii?Q?+rT9onKsjgrJZ74clJl9pf/rV0b5SH3KWpdSEchTaqW/ndNAMUtiI7NOOLQw?=
 =?us-ascii?Q?lbOTuJRUOIE4f24fd8T3P+xiAesFqgd8zil7Tx7L9UW+lfCrp/Ttd7Xak3gj?=
 =?us-ascii?Q?eV5RplXFR2g2cAT7pF3CIle6H+grkV3qNvnknDeJNrii?=
Content-ID: <E7C1A40FC596274E9589477DE395D10C@namprd13.prod.outlook.com>
MIME-Version: 1.0
X-OriginatorOrg: texair.net
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR13MB4870.namprd13.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f116c02d-e127-4c87-a6e1-08db99ff8dfa
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Aug 2023 00:11:48.0426 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0b6628c1-b69a-4bbc-a568-13d205085e0d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tQJ+QQWQ5M3YIMfcsWoMpg6j9Yts6B4DW0hbIe0IYRIks+MKdO0MnJJx1JBld/3KtLSbCx3H4DMEw9bg6t18pg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR13MB4778
Received-SPF: pass client-ip=2a01:111:f400:7e8a::72d;
 envelope-from=pmsjt@texair.net;
 helo=NAM10-BN7-obe.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGVsbG8hCgpJdCBzZWVtcyBhcyBhIHJlY2VudCBjaGFuZ2UgaGFzIGNhdXNlZCBhIHJlZ3Jlc3Np
b24gb24gSXRhbml1bSAoaWE2NCksIHJlbmRlcmluZyB0aGUgcGxhdGZvcm0gdW5ib290YWJsZS4g
R1JVQiB3aWxsIGNyYXNoIHZlcnkgZWFybHkgd2l0aDoKCgpgYGAKV2VsY29tZSB0byBHUlVCIQoK
NyAwIDB4MDAwMDZCIDB4MDAwMDAwMDAwMDAwMDAxRSB1bmV4cGVjdGVkIHRyYXAKNyAwIDB4MDAw
MDY2IDB4MDAwMDAwMDAwMDAwMDAxRSB0cmFwIHRha2VuLCBudW1iZXIgaW4gZXh0IFBFCjcgMCAw
eDAwMDAzQyAweDAwMDAwMDAwMDAwMDVBMDAgdHJhcCB0YWtlbiwgb2Zmc2V0IGluIGV4dCBQRQpg
YGAKCkkgaGF2ZSBiaXNlY3RlZCB0aGUgaXNzdWUgYW5kIGl0IHJlc3VsdGVkIGludG8gdGhlIGZv
bGxvd2luZyBjaGFuZ2U6CgpgYGAKMDZlZGQ0MGRiNzZiYjc4NDU3YWMyNjE1NmVkNWY3YjYyMzgx
YmJlOCBpcyB0aGUgZmlyc3QgYmFkIGNvbW1pdApjb21taXQgMDZlZGQ0MGRiNzZiYjc4NDU3YWMy
NjE1NmVkNWY3YjYyMzgxYmJlOApBdXRob3I6IE9saXZlciBTdGVmZmVuIDxvc3RlZmZlbkByZWRo
YXQuY29tPgpEYXRlOiAgIEZyaSBNYXkgMjYgMTM6MzU6NDMgMjAyMyArMDIwMAoKICAgIGd1aWQ6
IFVuaWZ5IEdVSUQgdHlwZXMKICAgIAogICAgVGhlcmUgYXJlIDMgaW1wbGVtZW50YXRpb25zIG9m
IGEgR1VJRCBpbiBHUlVCLiBSZXBsYWNlIHRoZW0gd2l0aAogICAgYSBjb21tb24gb25lLCBwbGFj
ZWQgaW4gdHlwZXMuaC4KICAgIAogICAgSXQgdXNlcyB0aGUgInBhY2tlZCIgZmxhdm9yIG9mIHRo
ZSBHVUlEIHN0cnVjdHMsIHRoZSBhbGlnbm1lbnQgYXR0cmlidXRlCiAgICBpcyBkcm9wcGVkLCBz
aW5jZSBpdCBpcyBub3QgcmVxdWlyZWQuCiAgICAKICAgIFNpZ25lZC1vZmYtYnk6IE9saXZlciBT
dGVmZmVuIDxvc3RlZmZlbkByZWRoYXQuY29tPgogICAgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBl
ciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CmBgYAoKVGhlIGlzc3VlIGlzIG1vc3QgbGlrZWx5
IHJlbGF0ZWQgd2l0aCBhbiB1bmFsaWduZWQgbWVtb3J5IGFjY2VzcyBleGNlcHRpb24gcmVzdWx0
aW5nIGZyb20gbWF5IGdsb2JhbCBHVUlEIHZhcmlhYmxlcyBiZWluZyBjaGFuZ2VkIGZyb20gYGdy
dWJfZWZpX2d1aWRfdGAgKHdoaWNoIGFyZSBkZWNvcmF0ZWQgd2l0aCBgX19hdHRyaWJ1dGVfXyAo
KGFsaWduZWQoOCkpKWApIHRvIHRoZSBuZXcgYW5kIHVuaWZpZWQgYGdydWJfZ3VpZF90YCB0eXBl
IChub3cgZGVjb3JhdGVkIHdpdGggYF9fYXR0cmlidXRlX18gKChwYWNrZWQpKWApLgoKRG8geW91
IGNvbmN1cj8KClBlZHJvCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
