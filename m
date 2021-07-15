Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m3ty6-0004SO-NY
	for mharc-grub-devel@gnu.org; Thu, 15 Jul 2021 01:31:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45540)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sayanta.Pattanayak@arm.com>)
 id 1m3ty4-0004Ry-MD
 for grub-devel@gnu.org; Thu, 15 Jul 2021 01:31:28 -0400
Received: from mail-he1eur04on0601.outbound.protection.outlook.com
 ([2a01:111:f400:fe0d::601]:16548
 helo=EUR04-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Sayanta.Pattanayak@arm.com>)
 id 1m3ty1-0005Z2-92
 for grub-devel@gnu.org; Thu, 15 Jul 2021 01:31:27 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=armh.onmicrosoft.com; 
 s=selector2-armh-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=51dQkURlBgi+bIeAvGZbSs0j4yzWMYe7IlWV61kWbPc=;
 b=KxWtJcNVowigtZ9fVYeSBMO7vS/q870Xpm6FeGYG/JYw1SfEd33kgT/xQJ1f6tFz6n8mN7bOXYuNIIINF+s6fbHG0EUyXTMBhGQaebE+wN7AF0Xj+LsD0fvfOs74jNzEsAo4l+O9rbPf8mCTgz/J82ZKbsrnT4FC6desMpndLj0=
Received: from AM5PR0701CA0057.eurprd07.prod.outlook.com (2603:10a6:203:2::19)
 by AM0PR08MB4132.eurprd08.prod.outlook.com (2603:10a6:208:127::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4308.25; Thu, 15 Jul
 2021 05:26:19 +0000
Received: from AM5EUR03FT028.eop-EUR03.prod.protection.outlook.com
 (2603:10a6:203:2:cafe::ad) by AM5PR0701CA0057.outlook.office365.com
 (2603:10a6:203:2::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4352.8 via Frontend
 Transport; Thu, 15 Jul 2021 05:26:19 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 63.35.35.123)
 smtp.mailfrom=arm.com; gnu.org; dkim=pass (signature was verified)
 header.d=armh.onmicrosoft.com;gnu.org; dmarc=pass action=none
 header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 63.35.35.123 as permitted sender) receiver=protection.outlook.com;
 client-ip=63.35.35.123; helo=64aa7808-outbound-1.mta.getcheckrecipient.com;
Received: from 64aa7808-outbound-1.mta.getcheckrecipient.com (63.35.35.123) by
 AM5EUR03FT028.mail.protection.outlook.com (10.152.16.118) with
 Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4331.21 via Frontend Transport; Thu, 15 Jul 2021 05:26:19 +0000
Received: ("Tessian outbound 870783c3513f:v99");
 Thu, 15 Jul 2021 05:26:18 +0000
X-CR-MTA-TID: 64aa7808
Received: from f8511433eef0.1
 by 64aa7808-outbound-1.mta.getcheckrecipient.com id
 7BFD2879-92D2-4EF0-B5D5-54181F40BFC5.1; 
 Thu, 15 Jul 2021 05:26:11 +0000
Received: from EUR05-AM6-obe.outbound.protection.outlook.com
 by 64aa7808-outbound-1.mta.getcheckrecipient.com with ESMTPS id f8511433eef0.1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384);
 Thu, 15 Jul 2021 05:26:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=JRRFe87CpSG7h9OyrulhRnTRhr8fY/PQOMMY8ImpeCD0N7V0za6PRCq/puE4H5K0m8fCEFMeIDOP/B5ps3PcflOPv8JqYWOutB3ADchT3LQOCDMdmBGyNPFPA2SFZ1H5yBcTHX7DzlUPNIIIdgW6j2SSVJc52G24dBX/rKcb8Zy8vXSEoYU7MZBwMcwR80hoZdZo6NXNJotztEoSgt7hPDUIlDLRsfeLCZip5S5+6tw3qx/87fDSAz/EdCUJZjZTkI90C3JcmLu+ss6IgwFoOWYzSo94TCIn5kLzenujHXfHPdkyTTWCE5ZWhz3hMOMYaPkDiFCvBoOJofUK0+PmcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=51dQkURlBgi+bIeAvGZbSs0j4yzWMYe7IlWV61kWbPc=;
 b=JAqgdGXOxK7ODVob87gX1jMhQ0qHsNvHhi8TZpM/3ckYNMXfZ2XNnkBlL1YoUWMFfOYjb+XA84R5cFhumaVLyB/ioyjZ3rISgtAFHyzJLHFGTPlKbJofJAj1EkmonLE+HT5YjpUzM066H1oJWX44GQDGZbrbja20J5EdpewFpjGvlxBhYc0BuBnXk/DkoBV0y+XCFUlnFFYnyVHyVdAGKsVmUTQ+G9987tW3m0EUMQPchU5sOymVBrWH3P69dOvN5DrW/BFG1X8mtLTZORyQHa/CWAMOItOuOZapi9Kd5eYBe1lffduyvQLAJoZmot34x7V/rjzv50+J7VqkR5w++g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=armh.onmicrosoft.com; 
 s=selector2-armh-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=51dQkURlBgi+bIeAvGZbSs0j4yzWMYe7IlWV61kWbPc=;
 b=KxWtJcNVowigtZ9fVYeSBMO7vS/q870Xpm6FeGYG/JYw1SfEd33kgT/xQJ1f6tFz6n8mN7bOXYuNIIINF+s6fbHG0EUyXTMBhGQaebE+wN7AF0Xj+LsD0fvfOs74jNzEsAo4l+O9rbPf8mCTgz/J82ZKbsrnT4FC6desMpndLj0=
Received: from VI1PR08MB4477.eurprd08.prod.outlook.com (2603:10a6:803:fb::22)
 by VI1PR0801MB1821.eurprd08.prod.outlook.com (2603:10a6:800:5b::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4308.20; Thu, 15 Jul
 2021 05:26:10 +0000
Received: from VI1PR08MB4477.eurprd08.prod.outlook.com
 ([fe80::880a:c057:37d4:2774]) by VI1PR08MB4477.eurprd08.prod.outlook.com
 ([fe80::880a:c057:37d4:2774%4]) with mapi id 15.20.4308.027; Thu, 15 Jul 2021
 05:26:10 +0000
From: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>
To: Daniel Kiper <dkiper@net-space.pl>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, nd <nd@arm.com>,
 "javierm@redhat.com" <javierm@redhat.com>, "xnox@ubuntu.com"
 <xnox@ubuntu.com>, "pjones@redhat.com" <pjones@redhat.com>,
 "leif@nuviainc.com" <leif@nuviainc.com>
Subject: RE: UEFI Secureboot not succeeding with Grub 2.06 and later version
Thread-Topic: UEFI Secureboot not succeeding with Grub 2.06 and later version
Thread-Index: AddujAttcJOp6dtDRiq/nOgSjaBQgAEpgOyAACU5goAADYZeAADPCFMwAF5A1YAAIc+EYA==
Date: Thu, 15 Jul 2021 05:26:10 +0000
Message-ID: <VI1PR08MB4477BB2A083EEF9A1EE288DA98129@VI1PR08MB4477.eurprd08.prod.outlook.com>
References: <VI1PR08MB4477494D36C2590032C9BA6798009@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210707131447.os4pkb6jgyevhfd6@tomti.i.net-space.pl>
 <VI1PR08MB4477E7B4FCEB1C7B1A7DF63198199@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210708132754.pknmrmxagargolgn@tomti.i.net-space.pl>
 <VI1PR08MB4477F7CF8BFA37C5C2E143B498159@VI1PR08MB4477.eurprd08.prod.outlook.com>
 <20210714131439.ktsmyquecahencs6@tomti.i.net-space.pl>
In-Reply-To: <20210714131439.ktsmyquecahencs6@tomti.i.net-space.pl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ts-tracking-id: 03D4E3683DF8A9488E926E5B72CB1EA5.0
x-checkrecipientchecked: true
Authentication-Results-Original: net-space.pl; dkim=none (message not signed)
 header.d=none; net-space.pl;
 dmarc=none action=none header.from=arm.com; 
x-ms-publictraffictype: Email
X-MS-Office365-Filtering-Correlation-Id: b0714d73-9ab8-4dc6-0d8e-08d947511350
x-ms-traffictypediagnostic: VI1PR0801MB1821:|AM0PR08MB4132:
X-Microsoft-Antispam-PRVS: <AM0PR08MB4132889E0D9D36A6982BFDA198129@AM0PR08MB4132.eurprd08.prod.outlook.com>
x-checkrecipientrouted: true
nodisclaimer: true
x-ms-oob-tlc-oobclassifiers: OLM:10000;OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
X-Microsoft-Antispam-Message-Info-Original: WWsMoZssC3+N50rPG+7e+OfFNvrieUCS3bMKThOLIhqZV0yOI8kfxhMov9zGJkNIswIMccyS281WXmyBg3Xfdi4YPNDaaNyR+ACGOjZK7tOi5IEQuLorUXfRwuC+DdPTwE/8NvumrIDHlyGK2k5f8S75ixjvVEC/624xeXbSq+r7efXE7yDkVoKbIUTPFO0SkQ9/TuTXwHBBG6mkIvEKwsLHvJe0goy5FL2IImoKFNS/5QPrQhL/7EsdmlCVY+D6q4hHJCv+4+j2JzQ6bdt19UiUpvvVNCpYoya+X2eM0jSQbrWAV6O8a8ghulUf2aBjPz19eJFWY0k78tgGvU9tPPz3HwzdhG/q8lEd/I/Gtbda+jpIL2KQo4q9oPmue0GCWb+5MNHnvX+7pRlCm+NODQTh82d4PZNAIO/gjB381aBnQ5G+i5wj/lskZJAPwIkELn5Z7wGZMWF6FhqxjqVo3HW4djBn4AGh8La8T4Vs9FmEiyMFtkedrpAgV+gPBZfE/3tCgkDAg9UvKuJp74vIYGgKoc97fQ+N4M1SaMCCNKptpq+av7hs36qjHfJNDHoTMsiIMdrPWqrMAhWLSEtjcH/3FFwfb0bbD7kr/hEAZpsCeeJIIeXQ0LL1KZwdYogOBAsm0/L7JmSGxdqKzRoOuNdDGYKAAatPO7arBfe5tdIbMm+XL0Lhp9GJt/qL1TGzxMyxeehi5y0PAHzINlzEoQ==
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:VI1PR08MB4477.eurprd08.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(4636009)(366004)(376002)(39850400004)(346002)(136003)(396003)(186003)(86362001)(7696005)(6916009)(66446008)(66946007)(5660300002)(66556008)(54906003)(38100700002)(66476007)(55016002)(83380400001)(52536014)(4326008)(71200400001)(19627235002)(316002)(64756008)(8676002)(9686003)(33656002)(478600001)(2906002)(122000001)(8936002)(6506007)(76116006)(38070700004);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?kZvRFOesvW3KMBAX9YLV1Hz0kx3T5kwjeG+XhejMnOppCx93ocPvwwso9m7+?=
 =?us-ascii?Q?Asz6XrDjkAd3J5+6e3Jp/4bnuZ4cMBM5jz7A2SaCySzrVySyPzioROMYbS47?=
 =?us-ascii?Q?h36hhMpxEtNEouapZfjGRd+CIFPfkVR7SoX6IQ0zAvpcMPaqcrCkBqFAhOw8?=
 =?us-ascii?Q?S77KbL/0hpnqWesR2TXfj1/FE+shEVZMkUgb3rcBRuZU/XEkhVLXr//poTNI?=
 =?us-ascii?Q?JcVj26wLYmcW4iNOhvOsgUAjz5poCxMXlWIPPD8nWI2oHhlKryycY1xSozDz?=
 =?us-ascii?Q?DdL1LWXF1+cnn+Xq0YlAlac5fBkHM97TDN570n02Gps+a4c6pacGNjMVriQl?=
 =?us-ascii?Q?Q9fgKuWm50yPId7J6QBIQwFtx8PJiBJ6dtguq6hRcOwarPPrgqYnvBsNYKMw?=
 =?us-ascii?Q?GqadWZNoLYs+aDU+FMUwHBTXuxy1xqwU/1+/s67Yb0rnaQQGvMcIJd+T0r7y?=
 =?us-ascii?Q?EFwJV33Nl/RYj191auRYmiGoIUBsWxHKHHhyjgRnstL/fq4lk3tXn4zaFEkA?=
 =?us-ascii?Q?EVDusaZIaVurz6WKjWLkKl/6F/8/oycBJvOKGUKbrXW0HYfTMmP+U8jendRW?=
 =?us-ascii?Q?EX9HB3PwPH/dTLVTklACTDMHDEI2BmOm1NvhALnA94alqZsZAdvcPwaE3NER?=
 =?us-ascii?Q?W2zkcJcmBWDkLRe9sh3aZnsdRM9d1B7cpzB/xDV7jwCtaugjUg8LXVYOtulo?=
 =?us-ascii?Q?H2ZRntUu8/LR0AncluSXdHWThmr8l9VTuViaeJdC7PYvilDGGkpMvwVegVMm?=
 =?us-ascii?Q?14l9I0CdZYLBgCQGAz/Ew0mOPdHipR6bmZ8P9ZyNc/TbFAZ4f3nKFp4d6LG1?=
 =?us-ascii?Q?ZVeTVdZbtjdz1Qm1+1t5B2iGzGXL6NQYU4UfHCmpFe+rYrEUCsIIa2wIPd7M?=
 =?us-ascii?Q?Zxo4HcFnkqTUVe0p2wICbzh5xEwSCGzxqnnVsR+gGGNtlihMZbs80DBSArlb?=
 =?us-ascii?Q?yOwDJeZmvWU8Gf69K3PUsZsOFabYImUx43P/N0zLF2Aq9ZW/YMR+aXTq3/ND?=
 =?us-ascii?Q?QAb97Epp5HpUggsqr1QB92TJSaZ3OXgTylnZgPr7d4RVu+S07eohTV5dL6io?=
 =?us-ascii?Q?DWf6bvJPlMIRISZ/spx6cF/HsH+C/NBB0oHcSjFPpMIIHalOYNJ/lMBlYYQD?=
 =?us-ascii?Q?hCJi7yF3qZObEan6LQRjIPEDlLyAgNLIdEaFc/609wyGAChgajC2j9N2VS9A?=
 =?us-ascii?Q?hl/8EYoDo3VmUbspjihtRz6zBN7/uOdMciQapj/c0dRJjOiVFnWSHsQ+kRVJ?=
 =?us-ascii?Q?EZWLPp+YypLrMLAb+7SWaJt+5XNUc3257XBmt/k9iBEGFHwKMe+pvooN/zzt?=
 =?us-ascii?Q?Ixbf+KlISaanS1Gb8rvfusKgpiPaVSbshCThv19L6Mt0MdR/lmhROp30nsuE?=
 =?us-ascii?Q?vHyzg+p+ABo8+K5ArB2DpDWd6fej?=
x-ms-exchange-transport-forked: True
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR0801MB1821
Original-Authentication-Results: net-space.pl; dkim=none (message not signed)
 header.d=none; net-space.pl;
 dmarc=none action=none header.from=arm.com; 
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AM5EUR03FT028.eop-EUR03.prod.protection.outlook.com
X-MS-Office365-Filtering-Correlation-Id-Prvs: b7fe5b87-ec96-45e6-7a75-08d947510df2
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 444vY8veOOLKovh9puASWOBfcUEn0F0jFY1R7NG9FjejYfXgsRltVlx0HxzpmgtQRdOvoFuNsPAh58wN3n8iuTqavdoHnopF5pNTKZMlVamBbv3+6Hpv78pxxQrPO4ACfMOYn69+xOX5B4kZmL7gMaACRYbcQNLJRlKp177V3WVaFkerZSonO5n8Iyu1fhJv2toFgjHlI9y9jUbG2Key3gk9UPB6jDORJQ0h2P5kGIB9Xxhn8Ks6rdWPJgVoPY1fh5Cg+tAe9XcY0U3ngBlndmURGSEFRYhuxTsFarJevy8oqTkUAYlqwjwqMvqX79M9Wytu3AnCoiwBUn348rQmlk0HmifwXua47EStAzh3IxaO5iNssxJeYGwweP5JTAjxJ1Fbz+WlBd7ruK+tNv41MHUECmQlphRLVaE6j4KF5ioKDD7UZYb8Eoigt5PrU/VpKXh+dBWLSSK25+DDhzGKZ17DZeQ2W6gZ4EyUcEowPCzruJyJefOdil2UsY/dflj0o4CsQYJwGOQfowiYQbvsOHCZxAgyTofVoibjCbgWTjZ6sc8PlKMx6TzYWZmwuHG4RVC3PdMwr5x+ii71/oodK41nyzVgpURllYT0SrBf9dkZc3jzzaNwJDxmjDnx7PQ8xSpUY7FKeQ6zQfvIB+8Asn+PwrSZ7nQpZ20p8/M/Nxgh6fDDT33bzi/GzUqM8abRlfg+o+iJQsEeSbK+tAx0iA==
X-Forefront-Antispam-Report: CIP:63.35.35.123; CTRY:IE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:64aa7808-outbound-1.mta.getcheckrecipient.com;
 PTR:ec2-63-35-35-123.eu-west-1.compute.amazonaws.com; CAT:NONE;
 SFS:(4636009)(36840700001)(46966006)(26005)(52536014)(316002)(33656002)(478600001)(55016002)(6506007)(81166007)(186003)(86362001)(8936002)(54906003)(8676002)(47076005)(9686003)(356005)(5660300002)(2906002)(4326008)(82310400003)(6862004)(19627235002)(36860700001)(107886003)(70586007)(70206006)(7696005)(83380400001)(336012);
 DIR:OUT; SFP:1101; 
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Jul 2021 05:26:19.0972 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b0714d73-9ab8-4dc6-0d8e-08d947511350
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[63.35.35.123];
 Helo=[64aa7808-outbound-1.mta.getcheckrecipient.com]
X-MS-Exchange-CrossTenant-AuthSource: AM5EUR03FT028.eop-EUR03.prod.protection.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR08MB4132
Received-SPF: pass client-ip=2a01:111:f400:fe0d::601;
 envelope-from=Sayanta.Pattanayak@arm.com;
 helo=EUR04-HE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Thu, 15 Jul 2021 05:31:29 -0000



>-----Original Message-----
>From: Daniel Kiper <dkiper@net-space.pl>
>Sent: Wednesday, July 14, 2021 6:45 PM
>To: Sayanta Pattanayak <Sayanta.Pattanayak@arm.com>
>Cc: grub-devel@gnu.org; nd <nd@arm.com>; javierm@redhat.com;
>xnox@ubuntu.com; pjones@redhat.com; leif@nuviainc.com
>Subject: Re: UEFI Secureboot not succeeding with Grub 2.06 and later versi=
on
>
>On Mon, Jul 12, 2021 at 04:20:56PM +0000, Sayanta Pattanayak wrote:
>> Hi Daniel,
>>
>> Secureboot worked fine with the change(GRUB_FILE_TYPE_LINUX_KERNEL
>-> GRUB_FILE_TYPE_NONE) you suggested.
>
>Great!
>
>> disk/efi/efidisk.c:531: opening hd0 succeeded
>> partmap/gpt.c:93: Read a valid GPT header
>> partmap/gpt.c:115: GPT entry 0: start=3D2048, length=3D40959
>> partmap/gpt.c:115: GPT entry 1: start=3D43008, length=3D409599
>> kern/fs.c:56: Detecting ext2...
>> kern/verifiers.c:88: file: /Image type: 0
>> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc40 from
>> hd0
>> loader/arm64/linux.c:61: UEFI stub kernel:
>> loader/arm64/linux.c:62: PE/COFF header @ 00000040
>> loader/arm64/linux.c:316: kernel file size: 34054136
>> loader/arm64/linux.c:318: kernel numpages: 8314
>> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xcc80 from
>> hd0
>> disk/efi/efidisk.c:593: reading 0x40 sectors at the sector 0xccc0 from
>> hd0 ....
>> loader/efi/fdt.c:63: allocating 1155 bytes for fdt
>> loader/arm64/linux.c:89: Initrd @ 0xf6e20000-0xf6fffa00
>> loader/efi/fdt.c:97: Installed/updated FDT configuration table @
>> 0xf71d0000 Loading driver at 0x000F4D10000 EntryPoint=3D0x000F650EDD8
>> Loading driver at 0x000F4D10000 EntryPoint=3D0x000F650EDD8
>> loader/arm64/linux.c:144: linux command line: 'BOOT_IMAGE=3D/Image
>> acpi=3Dforce
>> console=3DttyAMA0,115200 ip=3Ddhcp
>> root=3DPARTUUID=3D9c53a91b-e182-4ff1-aeac-6ee2c432ae94 rootwait verbose
>debug'
>> loader/arm64/linux.c:159: starting image 0xfca9a798 EFI stub: Booting
>> Linux Kernel...
>> EFI stub: EFI_RNG_PROTOCOL unavailable EFI stub: UEFI Secure Boot is
>> enabled.
>> EFI stub: Using DTB from configuration table EFI stub: Exiting boot
>> services and installing virtual address map...
>>
>> We understand LoadImage() interface is used in our platform, but if
>> the error scenario is not expected with LoadImage() interface then we
>> need further investigation. We are trying to look into it.
>>
>> What can we infer from the change you suggested and that it worked? Do
>> we need to make certain changes in our platform?
>
>The change which I suggested was just a check for my theory. It is not rea=
l fix.
>We have to fix this issue in the GRUB in a different way. This is not your=
 fault.
>When we have a fix we will ask you for some tests.

Thanks for the information. Sure, will look forward for the change and furt=
her experiments to perform.

>
>Daniel

