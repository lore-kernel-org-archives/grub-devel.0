Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m42as-0007j3-6C
	for mharc-grub-devel@gnu.org; Thu, 15 Jul 2021 10:44:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57398)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sayanta.Pattanayak@arm.com>)
 id 1m42aq-0007iu-PR
 for grub-devel@gnu.org; Thu, 15 Jul 2021 10:44:04 -0400
Received: from mail-am6eur05on2057.outbound.protection.outlook.com
 ([40.107.22.57]:53952 helo=EUR05-AM6-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sayanta.Pattanayak@arm.com>)
 id 1m42an-0006cN-7E
 for grub-devel@gnu.org; Thu, 15 Jul 2021 10:44:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=armh.onmicrosoft.com; 
 s=selector2-armh-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9RkoVPFHftSRpNzK5/vFULxJU5YVZJ8PH0U3acuOuVU=;
 b=qzIV69Y5KEF6X698/EbIV2vATtvRAe9BkzQTzus1r3sJqrIxuoK+zFOqtLRte23P6RUPI2M+WsNbI/8a+AvSvxSYKpqn7VPihO2yJSuCVA7xSzDugN9qKO37KbRjL1vB6U0UADrHE7/ToekoDrX8tEsWw6vWdnM9z7ZfmHxp0ec=
Received: from AM6PR04CA0058.eurprd04.prod.outlook.com (2603:10a6:20b:f0::35)
 by PR3PR08MB5689.eurprd08.prod.outlook.com (2603:10a6:102:90::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4331.21; Thu, 15 Jul
 2021 14:43:57 +0000
Received: from VE1EUR03FT057.eop-EUR03.prod.protection.outlook.com
 (2603:10a6:20b:f0:cafe::76) by AM6PR04CA0058.outlook.office365.com
 (2603:10a6:20b:f0::35) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4331.21 via Frontend
 Transport; Thu, 15 Jul 2021 14:43:57 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 63.35.35.123)
 smtp.mailfrom=arm.com; gnu.org; dkim=pass (signature was verified)
 header.d=armh.onmicrosoft.com;gnu.org; dmarc=pass action=none
 header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 63.35.35.123 as permitted sender) receiver=protection.outlook.com;
 client-ip=63.35.35.123; helo=64aa7808-outbound-1.mta.getcheckrecipient.com;
Received: from 64aa7808-outbound-1.mta.getcheckrecipient.com (63.35.35.123) by
 VE1EUR03FT057.mail.protection.outlook.com (10.152.19.123) with
 Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4331.21 via Frontend Transport; Thu, 15 Jul 2021 14:43:57 +0000
Received: ("Tessian outbound 870783c3513f:v99");
 Thu, 15 Jul 2021 14:43:56 +0000
X-CR-MTA-TID: 64aa7808
Received: from c1265017b055.1
 by 64aa7808-outbound-1.mta.getcheckrecipient.com id
 AC16EDAE-5E82-4914-A24D-892448AA3167.1; 
 Thu, 15 Jul 2021 14:43:51 +0000
Received: from EUR05-VI1-obe.outbound.protection.outlook.com
 by 64aa7808-outbound-1.mta.getcheckrecipient.com with ESMTPS id c1265017b055.1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384);
 Thu, 15 Jul 2021 14:43:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=HAMwCrNQb3MdSUmAsvbFOG3WUDCjXW+sQZRcMk0DDsGYh0ZUppdRYMvs/sROhb+1tKgWLZvrSyt/oiAMHpdjrWjlSKeeG1aP/I9mjUs/RyDvkmJ4wzCyAhixftHiMaI4QWFNXACgm+tmknK0k1tQG4oTmMNsYWotWsOERfsDs2e//a+jEpsOnip5JeATx6OyQPYeFI8eyHkvt7LvxWYMSwpq4tEkAVVo+ls0xgJ5e36tMYDPW0wUZGjhjTwSdHB1cZONEj09yxM1GLvjMf/VDqtT5N5tffzQryZ584rGf9jamNCYg8XqnL0PpNNJcIfwRDHnlRyHc2pJg0OlnWRk4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9RkoVPFHftSRpNzK5/vFULxJU5YVZJ8PH0U3acuOuVU=;
 b=TLxIHly/NQjFBdmJskv24s+qYvtvzvKcjCmxuDHUw4RHYZZt8lWMAfV1tfovposAmr8RsTsbUsq2IA4GR0OHdog8r32uyvlfmYpfd+eZhz36zhe1uuHZau62k3Ulek6gFrKEIjePqgAgXxebq3mrqzoWW029Yia72RVh1lr4CnHVX3no8bOAb2pbQxkg9XS+zYIfnsChcbK1raYieAd968pRcaMVltqABSudpIG3ydl4GfbG1yt7uLQ2JqWuRdf+c8m2whGU9rMhG9/g4eSJWAgQYhTM+aUxYZyubpT2nsGpxGt7mIuyuN+qXtQGmzBumTXVIum7E2J0T/n4V0Uj6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=armh.onmicrosoft.com; 
 s=selector2-armh-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9RkoVPFHftSRpNzK5/vFULxJU5YVZJ8PH0U3acuOuVU=;
 b=qzIV69Y5KEF6X698/EbIV2vATtvRAe9BkzQTzus1r3sJqrIxuoK+zFOqtLRte23P6RUPI2M+WsNbI/8a+AvSvxSYKpqn7VPihO2yJSuCVA7xSzDugN9qKO37KbRjL1vB6U0UADrHE7/ToekoDrX8tEsWw6vWdnM9z7ZfmHxp0ec=
Received: from VI1PR08MB4477.eurprd08.prod.outlook.com (2603:10a6:803:fb::22)
 by VE1PR08MB4687.eurprd08.prod.outlook.com (2603:10a6:802:a5::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4308.23; Thu, 15 Jul
 2021 14:43:42 +0000
Received: from VI1PR08MB4477.eurprd08.prod.outlook.com
 ([fe80::880a:c057:37d4:2774]) by VI1PR08MB4477.eurprd08.prod.outlook.com
 ([fe80::880a:c057:37d4:2774%4]) with mapi id 15.20.4308.027; Thu, 15 Jul 2021
 14:43:42 +0000
From: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>
To: Javier Martinez Canillas <javierm@redhat.com>, Daniel Kiper
 <dkiper@net-space.pl>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, nd <nd@arm.com>,
 "xnox@ubuntu.com" <xnox@ubuntu.com>, "pjones@redhat.com" <pjones@redhat.com>, 
 "leif@nuviainc.com" <leif@nuviainc.com>
Subject: RE: UEFI Secureboot not succeeding with Grub 2.06 and later version
Thread-Topic: UEFI Secureboot not succeeding with Grub 2.06 and later version
Thread-Index: AddujAttcJOp6dtDRiq/nOgSjaBQgAEpgOyAACU5goAADYZeAADPCFMwAF5A1YAAIc+EYAAMvkkAAAZppNA=
Date: Thu, 15 Jul 2021 14:43:41 +0000
Message-ID: <VI1PR08MB4477DA99C613EC40D5BE46B998129@VI1PR08MB4477.eurprd08.prod.outlook.com>
References: <VI1PR08MB4477494D36C2590032C9BA6798009@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210707131447.os4pkb6jgyevhfd6@tomti.i.net-space.pl>
 <VI1PR08MB4477E7B4FCEB1C7B1A7DF63198199@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210708132754.pknmrmxagargolgn@tomti.i.net-space.pl>
 <VI1PR08MB4477F7CF8BFA37C5C2E143B498159@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210714131439.ktsmyquecahencs6@tomti.i.net-space.pl>
 <VI1PR08MB4477BB2A083EEF9A1EE288DA98129@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <023eb9b2-ac39-46e2-ea98-8daf103a1fcc@redhat.com>
In-Reply-To: <023eb9b2-ac39-46e2-ea98-8daf103a1fcc@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ts-tracking-id: 2F1658396E1D0B44987E00289774227F.0
x-checkrecipientchecked: true
Authentication-Results-Original: redhat.com; dkim=none (message not signed)
 header.d=none;redhat.com; dmarc=none action=none header.from=arm.com;
x-ms-publictraffictype: Email
X-MS-Office365-Filtering-Correlation-Id: 2a250470-f535-4d32-c3aa-08d9479ef9e5
x-ms-traffictypediagnostic: VE1PR08MB4687:|PR3PR08MB5689:
X-Microsoft-Antispam-PRVS: <PR3PR08MB5689BD44438A98E5A11F77BD98129@PR3PR08MB5689.eurprd08.prod.outlook.com>
x-checkrecipientrouted: true
nodisclaimer: true
x-ms-oob-tlc-oobclassifiers: OLM:10000;OLM:10000;
X-MS-Exchange-SenderADCheck: 1
x-ms-exchange-antispam-relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
X-Microsoft-Antispam-Message-Info-Original: cHcR8/VG1bZcFxXcGDJ/An/T7mJwELde12OKzH/QBqtWg+hiqtAKgJSBcxvuE7ketU0Gxr2QE1rzO1Lbctl2nUDxhsVZOQd66tx0Ej4brbhf15dcD3WIP8qWJXWYQAS9eJBZ9PWAfbatwEULQI4ytHxNIh88eE1JwPearfCf/Xfth6akvc10jK/9nZhcBHK6LHTutcdxbyQWUZT0ITYX1ZoJ/sbatkfKBgeAL346Cnn3PXEjJ/SMdLF/FY18GeLQssAScjrbbbCTEUGoSf6/9Cou9Bb14kw+25soNSHwDmFOG1bwCoMvhCrgHifRpL0dyuduUiG+X+KrvSSx1IzgVte4XPmWm4F/est3LlJtTwnfAJov9lishaXYpSZSW1HgM/Q45Zk9UU13CwMXf/GqJqoi6pEJoSS2DnnTv1dDWw/l1bRQnZD567oVi1Wjs7lh+PwN02zGYACrT7ZXt6d2hYTFEx+O+2UIrMH1ZumCV4pQlDHfVZpi/C2ymXDOV9w6g+VmxVh+EIgMVbgOcEOk0Jv6+v/kVgvt2y0s5xmoWurIrMNHPsc0/UZikI4BzgDFOXbkGuNvXr92Aj7BoeLHoYCj1zk65wy9RssenD9UXwXF7AQ9uT4f+cSrSUX+k/9VxhwsHeXerqfqss141n5jYLoJ5T26pwUegcI8PZvWn8CMRXuApAosrgVThGMEX+nDcYkvdXysOp3QH24MWkPLNA==
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:VI1PR08MB4477.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(4636009)(346002)(376002)(396003)(366004)(136003)(39850400004)(52536014)(76116006)(478600001)(55016002)(66946007)(5660300002)(4326008)(64756008)(66476007)(66446008)(186003)(86362001)(110136005)(2906002)(33656002)(38100700002)(66556008)(7696005)(316002)(9686003)(71200400001)(83380400001)(6506007)(8936002)(54906003)(122000001)(8676002)(38070700004);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?R3FEMHZobW4yZkdjL0xkWTNXRVFxa3FPWDkvTFZuWjZPRjJlemw5eUdBNWJL?=
 =?utf-8?B?N0hoMWhPSzMwajhKWVFYLzl3TkZuTTYxd1F5aEVpQitmM3lEYW5tMVBMVHV1?=
 =?utf-8?B?N253QjVVQVhXSCtxV3BsN3FQTko2Q0FkR1IxL3BaR2ZOLzh0SlM3Mms1SVY1?=
 =?utf-8?B?N1hjZlhJemtmSjVieVVMRmpsVGdXRU9xR3oyL2JrWWJjeTArcDYwcHhNdVR2?=
 =?utf-8?B?Z2xWVmxld3B1czJweXZ2NDFSVkZVWXVLZ0dQSHFrczVsZm5paGN0SnNoa3Uw?=
 =?utf-8?B?Z1I2WGdWM0dyTGwrR3UwOUhFWEo4N2ZUcThNRjhsbUl2ZzVWOEpCVm9hZklh?=
 =?utf-8?B?RUNnL1RVNkRVWEE0MkpzazJFbGo0bDhwY0kveDRSZjJnVi9mV0o0cWFMNjJC?=
 =?utf-8?B?N0M4bjRIZC9GT0pzV1k4Wm1KNWttdzZXQi9kM0w4Nm1iQktpVjZ5bGdxYkNK?=
 =?utf-8?B?bk1TMmtOQzltYmFtejhNZmtEZW5yUWhjUGxiaVE3SVNNajI0R0V1TUxKSDlL?=
 =?utf-8?B?bkY2eVYvS2tTcnhOMlpDYnlGQjdmUUlwTjYxWHZ2Zyt6dmQ5ZlNtU0tYVnI3?=
 =?utf-8?B?cFZUeVF4MXQ4VXZ2VlNOQXpPT1NrZG9OZHNZRHNmTnpaRmFMRXorU3A2VE5C?=
 =?utf-8?B?Q2tNV0MyM3cvY2k5d3M4bXdha2R2alFsMXRqaGNWR3JnZmlOZUZyYnFFNytX?=
 =?utf-8?B?YnlZZi9BTTNJUjFHNUkyVWhYdEhyZUYyWkswMTdoUDZjTEIvSFZNbFNHUE8y?=
 =?utf-8?B?MHB3Y3ZXMk1tV3lHVG9DZTR6N0szcithdExlVkFUS0lmNmVJYU1LbnVHcVU5?=
 =?utf-8?B?ZUo0eHdsR0UxRGNFSFQ5TGMzUWpoTWxyR1BiY21DeWxKdW0vTUFTUGYzaDdX?=
 =?utf-8?B?U094aFhtY05OMllGa29OZ25zaXFuZHcvWGdEOUhSaWt2b1FYWEJvY29vYjhk?=
 =?utf-8?B?YWtsenBSdVF6QURZLytTTU5jK1g3OHVKKy9qZVNqQTdCSW5PcEhrMmJkcUVw?=
 =?utf-8?B?SWF2dlRRbTVBYVBBQ29qWmU5NGtUUG5YejVwWmVGQm5WcVV0enFIZVhaWGdO?=
 =?utf-8?B?WmczVTBNbDMvR3pqR0NsSDZNOHNJRkdUckpZQlVwWldJQkQybnBlYmVERTBN?=
 =?utf-8?B?NEZqMEFEaVNSdFFuVndDYlhtMXlhcUpvR21FTjVPK2xycnpVamFrYk0yTTlS?=
 =?utf-8?B?dGljK2pWcG9nd01uV3E2a1NJK3h2bm8vUCt5UXJQcndMQ2t4WnFYd1FhT1BY?=
 =?utf-8?B?WjlzbWE5NUhOSWdta0d3NW9mZzVkWTBMWTRjQnlwZTRtT2twbGRyWnJiSjE0?=
 =?utf-8?B?NndTbXRmamJEUTJwNC9qWUVyWFRVQXBVRFBIVXFiTDQ5Q2MxTHppUTM0TGc2?=
 =?utf-8?B?cWpNbURPNmw5WWY3SmE3ZmNXZVZjZzRLbWZCNFJTbUlPZDVxdm1QVWVpaHJr?=
 =?utf-8?B?NWpybXlrMzc4dytBYmZkZmxPTXdyV00rTTZQMFhFajZRaSsxU3p2czZuOFlZ?=
 =?utf-8?B?eVIvL1dITyt4dGFKMk1KRnBxUDcydXFqS1NMOGhGOUpmRXg0WlA5TzRDWFg5?=
 =?utf-8?B?akR0RWUyelUrazlmVUkzRlQzK1pLLzVyNitpVkpuR0hNMzd6aU5uOG9BU1dP?=
 =?utf-8?B?bTl5WldwRThUekVKWHVDdXR3RmpldG1mYk5WSTh0RFZmWSs1Qmo0aVdOUUtU?=
 =?utf-8?B?dDcwZlhtdTJ2NXZNNllUM3pEYmVSY3NDOHYvK0JNSFU4MldZRmUveVIyRXJv?=
 =?utf-8?B?ZTBVOXRVNk0zeFIvTFl4WTNaVHd1Z01yRTMxUGRxRGIyV2lCQnBDZUVTRCs4?=
 =?utf-8?B?ME1oQndMekRkUWNqakNoZzBGbng4RS8zUDdjcnVpYnh0cU5MdkVrbFdhWk9h?=
 =?utf-8?Q?4/pwrSJ6clcyx?=
x-ms-exchange-transport-forked: True
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR08MB4687
Original-Authentication-Results: redhat.com; dkim=none (message not signed)
 header.d=none;redhat.com; dmarc=none action=none header.from=arm.com;
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: VE1EUR03FT057.eop-EUR03.prod.protection.outlook.com
X-MS-Office365-Filtering-Correlation-Id-Prvs: dc605b70-4462-48c5-286d-08d9479ef0cf
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: wSqKrGRe+thiTx6Sbtvb1zTYDjUzFVvtzWBE9ORq/Vhm4iYzFV/NLxUYf9Vs3ogtGW4tVH5Nt/+Hv6K1fa/Ajxyf/FZjPKkJNYMd4Dr5fIuTFWPAh1eZvnIIjR97q3bfpcPdP0CS2PmQ8BS9lnzZyYb/boQX2msTPFRSNTXmoxDV/brw9ox5BaMYvKm9FNxUtodk09ehZIk8zaNFBiRDsg9LTXfCxJeSzYPKQJHCEwhN1egGlcyzmI8wfHPIQtoAFG7KITmWnWGxa4hnArcwrx3XCkslQgL7fxaFotvBH8Ci6PF5CFSHxGoSY0DTkX3wmYI/np30+Y3HSNiD1p2yKlQ6Efmyr6VdOeP+8J0k4vjJf/53y/74g7Z4ALPva6GQgo2oFpJmdxyL17q+72mxrUBv7qmqin8z9fT04/IHllxZw1w0DBsDJ8v28So7HblEF2dcBa4g8R6bXSPAcgTR8C4zDay5PsmM/3xKuLHEzAY13bn16OEREHLXeM9wHNmFzXe3rqIELOZsiOn2IXSduXNW044LcovMUwr2q4AyjqKrKvBR9yinbeN8x9GZaLZBWcLo5MzOTPf01iochIiAzTrVhWxUBiBcJJXI9UxYnkH826nTYTmZjNh4OrIdHVtrkMzgwUHXZDYU7g4VfKHbL62vx3KUxfyZOniHBsfXrOg/GjFJQIZy4UzJZnfU5Kb1Qx/lPxRnSJJFS/1jUGsXVA==
X-Forefront-Antispam-Report: CIP:63.35.35.123; CTRY:IE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:64aa7808-outbound-1.mta.getcheckrecipient.com;
 PTR:ec2-63-35-35-123.eu-west-1.compute.amazonaws.com; CAT:NONE;
 SFS:(4636009)(346002)(136003)(39850400004)(396003)(376002)(36840700001)(46966006)(9686003)(55016002)(356005)(36860700001)(478600001)(81166007)(52536014)(86362001)(82310400003)(33656002)(83380400001)(2906002)(47076005)(8936002)(316002)(82740400003)(6506007)(186003)(107886003)(4326008)(26005)(5660300002)(336012)(8676002)(70206006)(70586007)(110136005)(54906003)(7696005);
 DIR:OUT; SFP:1101; 
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Jul 2021 14:43:57.1465 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a250470-f535-4d32-c3aa-08d9479ef9e5
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[63.35.35.123];
 Helo=[64aa7808-outbound-1.mta.getcheckrecipient.com]
X-MS-Exchange-CrossTenant-AuthSource: VE1EUR03FT057.eop-EUR03.prod.protection.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR08MB5689
Received-SPF: pass client-ip=40.107.22.57;
 envelope-from=Sayanta.Pattanayak@arm.com;
 helo=EUR05-AM6-obe.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Thu, 15 Jul 2021 14:44:05 -0000

SGkgSmF2aWVyLA0KDQpJIHRyaWVkIHdpdGggeW91ciBzdWdnZXN0ZWQgY2hhbmdlLCBidXQgb2Jz
ZXJ2aW5nIEV4Y2VwdGlvbiBhcyBmb2xsb3dpbmcgLSANCg0KZGlzay9lZmkvZWZpZGlzay5jOjUz
MTogb3BlbmluZyBoZDAgc3VjY2VlZGVkDQpwYXJ0bWFwL2dwdC5jOjkzOiBSZWFkIGEgdmFsaWQg
R1BUIGhlYWRlcg0KcGFydG1hcC9ncHQuYzoxMTU6IEdQVCBlbnRyeSAwOiBzdGFydD0yMDQ4LCBs
ZW5ndGg9NDA5NTkNCnBhcnRtYXAvZ3B0LmM6MTE1OiBHUFQgZW50cnkgMTogc3RhcnQ9NDMwMDgs
IGxlbmd0aD00MDk1OTkNCmtlcm4vZnMuYzo1NjogRGV0ZWN0aW5nIGV4dDIuLi4NCmtlcm4vdmVy
aWZpZXJzLmM6ODg6IGZpbGU6IC9JbWFnZSB0eXBlOiAzDQpkaXNrL2VmaS9lZmlkaXNrLmM6NTkz
OiByZWFkaW5nIDB4NDAgc2VjdG9ycyBhdCB0aGUgc2VjdG9yIDB4Y2M0MCBmcm9tIGhkMA0KZGlz
ay9lZmkvZWZpZGlzay5jOjU5MzogcmVhZGluZyAweDQwIHNlY3RvcnMgYXQgdGhlIHNlY3RvciAw
eGNjODAgZnJvbSBoZDANCmRpc2svZWZpL2VmaWRpc2suYzo1OTM6IHJlYWRpbmcgMHg0MCBzZWN0
b3JzIGF0IHRoZSBzZWN0b3IgMHhjY2MwIGZyb20gaGQwDQpkaXNrL2VmaS9lZmlkaXNrLmM6NTkz
OiByZWFkaW5nIDB4NDAgc2VjdG9ycyBhdCB0aGUgc2VjdG9yIDB4Y2QwMCBmcm9tIGhkMA0KDQou
Li4uLg0KDQpkaXNrL2VmaS9lZmlkaXNrLmM6NTkzOiByZWFkaW5nIDB4NDAgc2VjdG9ycyBhdCB0
aGUgc2VjdG9yIDB4MWRjMDAgZnJvbSBoZDANCmRpc2svZWZpL2VmaWRpc2suYzo1OTM6IHJlYWRp
bmcgMHg0MCBzZWN0b3JzIGF0IHRoZSBzZWN0b3IgMHgxZGM0MCBmcm9tIGhkMA0KZGlzay9lZmkv
ZWZpZGlzay5jOjU5MzogcmVhZGluZyAweDQwIHNlY3RvcnMgYXQgdGhlIHNlY3RvciAweDFkYzgw
IGZyb20gaGQwDQpkaXNrL2VmaS9lZmlkaXNrLmM6NTkzOiByZWFkaW5nIDB4NDAgc2VjdG9ycyBh
dCB0aGUgc2VjdG9yIDB4MWRjYzAgZnJvbSBoZDANCmRpc2svZWZpL2VmaWRpc2suYzo1OTM6IHJl
YWRpbmcgMHg0MCBzZWN0b3JzIGF0IHRoZSBzZWN0b3IgMHgxZGQwMCBmcm9tIGhkMA0KDQpTeW5j
aHJvbm91cyBFeGNlcHRpb24gYXQgMHgwMDAwMDAwMEY5MjY5OURDDQpTeW5jaHJvbm91cyBFeGNl
cHRpb24gYXQgMHgwMDAwMDAwMEY5MjY5OURDDQpQQyAweDAwMDBGOTI2OTlEQw0KUEMgMHgwMDAw
RjkyNjk5QTgNClBDIDB4MDAwMEY5MjcwOUI4DQpQQyAweDAwMDBGOTI2RDJCQw0KUEMgMHgwMDgx
RkZGNjQ2NDQNClBDIDB4MDA4MUZGRjg3Qjg0DQpQQyAweDAwODFGRkY4Njc4OA0KUEMgMHgwMDgx
RkZGODc2MTQNClBDIDB4MDA4MUZGRjg2Nzg4DQpQQyAweDAwODFGRkY4N0QwMA0KUEMgMHgwMDgx
RkZGODdENTgNClBDIDB4MDA4MUZGRjdFMzM0DQpQQyAweDAwODFGRkY3RTA0Qw0KUEMgMHgwMDgx
RkZGN0EzOTgNClBDIDB4MDA4MUZGRjdBN0I0DQpQQyAweDAwODFGRkY3QTg5MA0KUEMgMHgwMDAw
RjkyNkRFODQNClBDIDB4MDAwMEZFOTU1QTc4ICgweDAwMDBGRTk0RTAwMCsweDAwMDA3QTc4KSBb
IDFdIER4ZUNvcmUuZGxsDQpQQyAweDAwMDBGRTc0RUY1OCAoMHgwMDAwRkU3NDcwMDArMHgwMDAw
N0Y1OCkgWyAyXSBCZHNEeGUuZGxsDQpQQyAweDAwMDBGRTc1MTRBOCAoMHgwMDAwRkU3NDcwMDAr
MHgwMDAwQTRBOCkgWyAyXSBCZHNEeGUuZGxsDQpQQyAweDAwMDBGRTk1OTIyQyAoMHgwMDAwRkU5
NEUwMDArMHgwMDAwQjIyQykgWyAzXSBEeGVDb3JlLmRsbA0KDQpBbm90aGVyIGRvdWJ0LCBzaG91
bGQgdGhlIEltYWdlIGJlIGRldGVjdGVkIGFzICJVRUZJIHN0dWIga2VybmVsIiwgYXMgaGFwcGVu
ZWQgd2l0aCBleHBlcmltZW50YWwgc3VnZ2VzdGlvbiBieSBEYW5pZWw/DQoNCk9uZSBtaW5vciBh
ZGRpdGlvbiBpbiB5b3VyIHBhdGNoLCBhZGRlZCBiZWxvdy4NCiAgDQpUaGFua3MNCj4tLS0tLU9y
aWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPkZyb206IEphdmllciBNYXJ0aW5leiBDYW5pbGxhcyA8amF2
aWVybUByZWRoYXQuY29tPg0KPlNlbnQ6IFRodXJzZGF5LCBKdWx5IDE1LCAyMDIxIDQ6NTggUE0N
Cj5UbzogU2F5YW50YSBQYXR0YW5heWFrIDxTYXlhbnRhLlBhdHRhbmF5YWtAYXJtLmNvbT47IERh
bmllbCBLaXBlcg0KPjxka2lwZXJAbmV0LXNwYWNlLnBsPg0KPkNjOiBncnViLWRldmVsQGdudS5v
cmc7IG5kIDxuZEBhcm0uY29tPjsgeG5veEB1YnVudHUuY29tOw0KPnBqb25lc0ByZWRoYXQuY29t
OyBsZWlmQG51dmlhaW5jLmNvbQ0KPlN1YmplY3Q6IFJlOiBVRUZJIFNlY3VyZWJvb3Qgbm90IHN1
Y2NlZWRpbmcgd2l0aCBHcnViIDIuMDYgYW5kIGxhdGVyIHZlcnNpb24NCj4NCj5IZWxsbyBTYXlh
bnRhLA0KPg0KPk9uIDcvMTUvMjEgNzoyNiBBTSwgU2F5YW50YSBQYXR0YW5heWFrIHdyb3RlOg0K
Pg0KPltzbmlwXQ0KPg0KPj4+PiBXZSB1bmRlcnN0YW5kIExvYWRJbWFnZSgpIGludGVyZmFjZSBp
cyB1c2VkIGluIG91ciBwbGF0Zm9ybSwgYnV0IGlmDQo+Pj4+IHRoZSBlcnJvciBzY2VuYXJpbyBp
cyBub3QgZXhwZWN0ZWQgd2l0aCBMb2FkSW1hZ2UoKSBpbnRlcmZhY2UgdGhlbg0KPj4+PiB3ZSBu
ZWVkIGZ1cnRoZXIgaW52ZXN0aWdhdGlvbi4gV2UgYXJlIHRyeWluZyB0byBsb29rIGludG8gaXQu
DQo+Pj4+DQo+DQo+SSBhZ3JlZSB3aXRoIHRoZSBhc3Nlc3NtZW50IG1hZGUgYnkgb3RoZXJzIHRo
YXQgdmFsaWRhdGluZyB1c2luZyB0aGUgVUVGSQ0KPmZpcm13YXJlIHNob3VsZCBiZSBhIHN1cHBv
cnRlZCBjb25maWd1cmF0aW9uIGlmIHRoZSBpbWFnZSBpcyBidWlsdCB3aXRoIHRoZSAtLQ0KPmRp
c2FibGUtc2hpbS1sb2NrIG9wdGlvbi4NCj4NCj4+Pj4gV2hhdCBjYW4gd2UgaW5mZXIgZnJvbSB0
aGUgY2hhbmdlIHlvdSBzdWdnZXN0ZWQgYW5kIHRoYXQgaXQgd29ya2VkPw0KPj4+PiBEbyB3ZSBu
ZWVkIHRvIG1ha2UgY2VydGFpbiBjaGFuZ2VzIGluIG91ciBwbGF0Zm9ybT8NCj4+Pg0KPj4+IFRo
ZSBjaGFuZ2Ugd2hpY2ggSSBzdWdnZXN0ZWQgd2FzIGp1c3QgYSBjaGVjayBmb3IgbXkgdGhlb3J5
LiBJdCBpcyBub3QgcmVhbA0KPmZpeC4NCj4+PiBXZSBoYXZlIHRvIGZpeCB0aGlzIGlzc3VlIGlu
IHRoZSBHUlVCIGluIGEgZGlmZmVyZW50IHdheS4gVGhpcyBpcyBub3QgeW91cg0KPmZhdWx0Lg0K
Pj4+IFdoZW4gd2UgaGF2ZSBhIGZpeCB3ZSB3aWxsIGFzayB5b3UgZm9yIHNvbWUgdGVzdHMuDQo+
Pg0KPj4gVGhhbmtzIGZvciB0aGUgaW5mb3JtYXRpb24uIFN1cmUsIHdpbGwgbG9vayBmb3J3YXJk
IGZvciB0aGUgY2hhbmdlIGFuZA0KPmZ1cnRoZXIgZXhwZXJpbWVudHMgdG8gcGVyZm9ybS4NCj4+
DQo+DQo+Q291bGQgeW91IHBsZWFzZSB0cnkgdGhlIGZvbGxvd2luZyBwYXRjaD8gSSd2ZSBub3Qg
dGVzdGVkIGl0IHlldCBidXQgSSB0aGluayB0aGF0DQo+c2hvdWxkIG1ha2UgR1JVQiB0byBzdXBw
b3J0IHlvdXIgdXNlIGNhc2UuDQo+DQo+RnJvbSAzNzE1NzExOGUyMzdmMjE2ODY2ZTE4NWU1M2Y4
ZjdkNmM5MjMzNDA3IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQ0KPkZyb206IEphdmllciBNYXJ0
aW5leiBDYW5pbGxhcyA8amF2aWVybUByZWRoYXQuY29tPg0KPkRhdGU6IFRodSwgMTUgSnVsIDIw
MjEgMTM6MDg6MTEgKzAyMDANCj5TdWJqZWN0OiBbUkZDIFBBVENIXSBrZXJuL2VmaS9zYjogQWxs
b3cgdmFsaWRhdGlvbiB0byBiZSBkb25lIGJ5IHRoZSBVRUZJDQo+ZmlybXdhcmUNCj4NCj5UaGUg
c2hpbV9sb2NrIHByb3RvY29sIGlzIHVzZWQgdG8gZGVsZWdhdGUgdGhhdCBQRTMyKyBiaW5hcmll
cyBoYXZlIGJlZW4NCj5zaWduZWQgd2l0aCBhIHRydXN0ZWQga2V5LiBUaGlzIGlzIGRvbmUgYmVj
YXVzZSBHUlVCIGN1cnJlbnRseSBsYWNrcyB0aGUNCj5hYmlsaXR5IHRvIGRvIHRoZSB2YWxpZGF0
aW9uIGl0c2VsZi4NCj4NCj5CdXQgaW4gY2VydGFpbiBjb25maWd1cmF0aW9ucyBhIHVzZXIgbWF5
IG5vdCB3YW50IHRvIHVzZSBzaGltIGZvciB0aGlzLCBhbmQNCj5laXRoZXIgZGVsZWdhdGUgb24g
YSBkaWZmZXJlbnQgdmVyaWZpZXIgKGkuZTogcGdwKSBvciBqdXN0IGxlYXZlIGl0IHRvIHRoZSBV
RUZJDQo+ZmlybXdhcmUuIFRoZSBsYXR0ZXIgY2FuIGJlIGRvbmUgaWYgYm90aCBHUlVCIGFuZCB0
aGUgTGludXgga2VybmVsIGhhdmUNCj5iZWVuIHNpZ25lZCBieSBhIGtleSB0cnVzdGVkIGJ5IHRo
ZSBVRUZJIGZpcm13YXJlLg0KPg0KPlRoZXJlJ3MgYW4gZ3J1Yi1ta2ltYWdlIC0tZGlzYWJsZS1z
aGltLWxvY2sgb3B0aW9uIHRoYXQgY291bGQgYmUgdXNlZCB0bw0KPmF2b2lkIHVzaW5nIGhlIHNo
aW1fbG9jayBwcm90b2NvbCBhbmQgcmVseSBvbiBhbm90aGVyIHZlcmlmaWVyLCBidXQgdGhhdCB3
aWxsDQo+bm90IHdvcmsgZm9yIHRoZSBsYXR0ZXIgY2FzZS4gU2luY2UgdGhlIGxvY2tkb3duIHZl
cmlmaWVyIGRlZmVycyBpdCB0byBhbm90aGVyDQo+dmVyaWZpZXIgYnV0IG5vIHZlcmlmaWVyIHZh
bGlkYXRlcyB0aGUgTGludXgga2VybmVsIGltYWdlcy4NCj4NCj5UbyB3b3JrYXJvdW5kIHRoYXQs
IGxldCdzIG1ha2UgdGhlIHNoaW1fbG9jayB2ZXJpZmllciBhbHdheXMgdmFsaWRhdGUgYSBrZXJu
ZWwNCj5maWxlIHR5cGUgaWYgdGhlIC0tZGlzYWJsZS1zaGltLWxvY2sgb3B0aW9uIGhhcyBiZWVu
IGVuYWJsZWQuDQo+DQo+UmVwb3J0ZWQtYnk6IFNheWFudGEgUGF0dGFuYXlhayA8U2F5YW50YS5Q
YXR0YW5heWFrQGFybS5jb20+DQo+U2lnbmVkLW9mZi1ieTogSmF2aWVyIE1hcnRpbmV6IENhbmls
bGFzIDxqYXZpZXJtQHJlZGhhdC5jb20+DQo+LS0tDQo+IGdydWItY29yZS9rZXJuL2VmaS9zYi5j
IHwgMjEgKysrKysrKysrKy0tLS0tLS0tLS0tDQo+IDEgZmlsZSBjaGFuZ2VkLCAxMCBpbnNlcnRp
b25zKCspLCAxMSBkZWxldGlvbnMoLSkNCj4NCj5kaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4v
ZWZpL3NiLmMgYi9ncnViLWNvcmUva2Vybi9lZmkvc2IuYyBpbmRleA0KPmM1MmVjNjIyNmE2Li41
MWFmMWEyMTU0NiAxMDA2NDQNCj4tLS0gYS9ncnViLWNvcmUva2Vybi9lZmkvc2IuYw0KPisrKyBi
L2dydWItY29yZS9rZXJuL2VmaS9zYi5jDQo+QEAgLTE0Myw4ICsxNDMsMTcgQEAgc2hpbV9sb2Nr
X3ZlcmlmaWVyX3dyaXRlICh2b2lkICpjb250ZXh0DQo+X19hdHRyaWJ1dGVfXyAoKHVudXNlZCkp
LCB2b2lkICpidWYsIGdydSAgew0KDQorIHN0cnVjdCBncnViX21vZHVsZV9oZWFkZXIgKmhlYWRl
cjsNCg0KPiAgIGdydWJfZWZpX3NoaW1fbG9ja19wcm90b2NvbF90ICpzbCA9IGdydWJfZWZpX2xv
Y2F0ZV9wcm90b2NvbA0KPigmc2hpbV9sb2NrX2d1aWQsIDApOw0KPg0KPisgIC8qIHNoaW1fbG9j
ayBpcyBtaXNzaW5nLCBjaGVjayBpZiBHUlVCIGltYWdlIGlzIGJ1aWx0IHdpdGgNCj4rIC0tZGlz
YWJsZS1zaGltLWxvY2suICovDQo+ICAgaWYgKCFzbCkNCj4tICAgIHJldHVybiBncnViX2Vycm9y
IChHUlVCX0VSUl9BQ0NFU1NfREVOSUVELCBOXygic2hpbV9sb2NrIHByb3RvY29sDQo+bm90IGZv
dW5kIikpOw0KPisgICAgew0KPisgICAgICBGT1JfTU9EVUxFUyAoaGVhZGVyKQ0KPisgICAgICAg
IHsNCj4rICAgICAgICAgIGlmIChoZWFkZXItPnR5cGUgPT0gT0JKX1RZUEVfRElTQUJMRV9TSElN
X0xPQ0spDQo+KyAgICAgICAgICAgIHJldHVybiBHUlVCX0VSUl9OT05FOw0KPisNCj4rICAgICAg
ICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9BQ0NFU1NfREVOSUVELCBOXygic2hpbV9s
b2NrDQo+cHJvdG9jb2wgbm90IGZvdW5kIikpOw0KPisgICAgICAgIH0NCj4rICAgIH0NCj4NCj4g
ICBpZiAoc2wtPnZlcmlmeSAoYnVmLCBzaXplKSAhPSBHUlVCX0VGSV9TVUNDRVNTKQ0KPiAgICAg
cmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9TSUdOQVRVUkUsIE5fKCJiYWQgc2hpbQ0K
PnNpZ25hdHVyZSIpKTsgQEAgLTE2NiwxNiArMTc1LDYgQEAgZ3J1Yl9zaGltX2xvY2tfdmVyaWZp
ZXJfc2V0dXAgKHZvaWQpDQo+ICAgZ3J1Yl9lZmlfc2hpbV9sb2NrX3Byb3RvY29sX3QgKnNsID0N
Cj4gICAgIGdydWJfZWZpX2xvY2F0ZV9wcm90b2NvbCAoJnNoaW1fbG9ja19ndWlkLCAwKTsNCj4N
Cj4tICAvKiBzaGltX2xvY2sgaXMgbWlzc2luZywgY2hlY2sgaWYgR1JVQiBpbWFnZSBpcyBidWls
dCB3aXRoIC0tZGlzYWJsZS1zaGltLWxvY2suDQo+Ki8NCj4tICBpZiAoIXNsKQ0KPi0gICAgew0K
Pi0gICAgICBGT1JfTU9EVUxFUyAoaGVhZGVyKQ0KPi0Jew0KPi0JICBpZiAoaGVhZGVyLT50eXBl
ID09IE9CSl9UWVBFX0RJU0FCTEVfU0hJTV9MT0NLKQ0KPi0JICAgIHJldHVybjsNCj4tCX0NCj4t
ICAgIH0NCj4tDQo+ICAgLyogU2VjdXJlIEJvb3QgaXMgb2ZmLiBEbyBub3QgbG9hZCBzaGltX2xv
Y2suICovDQo+ICAgaWYgKGdydWJfZWZpX2dldF9zZWN1cmVib290ICgpICE9DQo+R1JVQl9FRklf
U0VDVVJFQk9PVF9NT0RFX0VOQUJMRUQpDQo+ICAgICByZXR1cm47DQo+LS0NCj4yLjMxLjENCg0K

