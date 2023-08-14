Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2CE51C001B0
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 23:05:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVgc7-0004Pj-3N; Mon, 14 Aug 2023 19:04:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qVgc2-0004PV-Gz
 for grub-devel@gnu.org; Mon, 14 Aug 2023 19:04:38 -0400
Received: from mail-bn1nam02on2129.outbound.protection.outlook.com
 ([40.107.212.129] helo=NAM02-BN1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmsjt@texair.net>) id 1qVgbp-0005Cr-D0
 for grub-devel@gnu.org; Mon, 14 Aug 2023 19:04:26 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=HOemoA9Om7aDYiOrMHsbpj/pjLWoGHiYfpOxSWFnFvO5uwnW4R4PXwYHBnnar5K9nozSlpPm71Z9pDsPfPAmVENzvQGnMhjNBUonBfol+4DvK12MAnaWgxZvicSy4esa1AlMdhKx4Ua4mmzlDxedyQxz3Aj2oosVjgb2DPRxm+AOMPPjblCZO1nawqM/NI8Yscsyug8tboYfoOxk3SyCEQH36k5NTbKDP6FQU2ladAz++n4RXYnTYHdeUzvf2mz8BBtfiABnWdrcTW+iijFKOoBx2ZUJmSL3lKd+sLcHJsyE+td57/Qo++eYvv0Z6ZZ0fhdMLL3YMkjNP9Vuh0vVdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PoxveopMt7Shc3VNwaQ3UfElTJOZCTemiWMTtWnSh84=;
 b=fXlEvUF8FywHNcUa1yxZYliG62ht7TGsgmlmKkIVpbnkgMEHXulwuHxjSaDWjrB9u77JnzBleNYuoUNXc2ppbC4ipUb2iLL1Egq9MX/WN+T15AMqnNFp04Xa5MH4QoS4fWuHWyuI6PMQXaeqriZMNFq7npa3icJX/FWB9D2l+IJCCSBxq6lgAwAVQ3Kto8iu8jducbRlv8tvzG/jTJ7HHpKEXInnHYth1WlC54Nq+HSJNoAZw09jLUDbde5sY5FGRRozF+MV1pBxnsYqtCIt8ubnN2pXErHtrw8Si6BrEn4eeGZDdYub9t4hXmGb/BKjm6Khf/55bPmBYScXfP+f4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=texair.net; dmarc=pass action=none header.from=texair.net;
 dkim=pass header.d=texair.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=texair.onmicrosoft.com; s=selector2-texair-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PoxveopMt7Shc3VNwaQ3UfElTJOZCTemiWMTtWnSh84=;
 b=nXMZJ+1zi+zvKmVsyNTH6gncH6HBPzd+iip5+ZRQlTeuliO8xCYJx5dwxI6x986T6SkbP/eitjGNFWE0YuYIg6E0mz96Jd8dZeesAfO/tajfIkvIQ6IWNF1b5ljaXAZLU37rVQZZ9GTd5GjFHdLryf4P1Y3jaEzyTIEZzg6Vd1o=
Received: from CO1PR13MB4870.namprd13.prod.outlook.com (2603:10b6:303:fb::20)
 by BY5PR13MB3649.namprd13.prod.outlook.com (2603:10b6:a03:218::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6678.26; Mon, 14 Aug
 2023 23:04:21 +0000
Received: from CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::83fa:73a0:1274:d83c]) by CO1PR13MB4870.namprd13.prod.outlook.com
 ([fe80::83fa:73a0:1274:d83c%4]) with mapi id 15.20.6678.025; Mon, 14 Aug 2023
 23:04:20 +0000
From: Pedro Miguel Justo <pmsjt@texair.net>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, John Paul Adrian
 Glaubitz <glaubitz@physik.fu-berlin.de>, Frank Scheiner
 <frank.scheiner@web.de>
CC: Oliver Steffen <osteffen@redhat.com>, Ard Biesheuvel <ardb@kernel.org>,
 The development of GNU GRUB <grub-devel@gnu.org>, Gerd Hoffmann
 <kraxel@redhat.com>, Laszlo Ersek <lersek@redhat.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
Thread-Topic: [PATCH v9 02/11] Unify GUID types
Thread-Index: AQHZzC5ikNOV4ngCbk++vpqWn2aG36/k8HAAgABI+oCAAbz7AIAAUcwAgABLoACAAEhvgIACXzKAgAAKtYCAABxMOIAADHQA
Date: Mon, 14 Aug 2023 23:04:20 +0000
Message-ID: <58AB327A-28A4-4D3A-9312-BDD661FD450B@texair.net>
References: <20230526113552.555635-1-osteffen@redhat.com>
 <20230526113552.555635-3-osteffen@redhat.com>
 <85b914645481aaa4f2aa7a57a1d62468ee53d667.camel@physik.fu-berlin.de>
 <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
 <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
 <289a65b30aa855ab3131d186149063391248ed0a.camel@physik.fu-berlin.de>
 <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
 <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
 <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <D33683D4-8B4B-4072-BB01-E6E2F12F6D3B@texair.net>
In-Reply-To: <D33683D4-8B4B-4072-BB01-E6E2F12F6D3B@texair.net>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3731.700.6)
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=texair.net;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR13MB4870:EE_|BY5PR13MB3649:EE_
x-ms-office365-filtering-correlation-id: 9a787fd9-7f3c-4807-a6ad-08db9d1acb5a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: nGurzT1/skefdxnHNPHhmmQKbxALf134uVkW6hxCdoMiBjC79O6IZp+RHBxTGhw8sHYWYqHb4u8nRDFAKHLVUtklETId1Iqc1ku5om6XQ9DPs9aFWfc5/7FwejWIPHbT/HB+xpv0eq8taA57AYHlRY9op7SPeiTX7NOSLpVHNCZwOhcD++A8IHFFpIEpJDoeEGLMQQWQJtKXekG1vwraLQ1vNJ1fxcOvf6EmZ78JbgkdLXlbvVVll2dxlNfvNt65WCiXRl0cnKpPHl0oSw3hB02brwtz2WtCZX8Y0oWvmTTjkbe/nyUhyUv3wEF8ICyE5oRCmbgJUYJ7roSgElug83+0bsaI2XVeYx5eYWsUJougVp47Q1i4QF1/g/XhE/f+cuqzDb7ekXLEli/YpSL9Phk53XwY5KarN1oSSqM1QuvJDvvwu6TCXtH9N2g9I6xolAbU47+SHzX5VIB61tUYgd4R0mAA/uzih0lBf7RTAsiFhLPzoZSc4sNspin8QzO2EyYBf6UBMyeBDZRvH8+qHFQkelHpweHBzFrOpBrTO0DwDb8469q2cMqqfR0btodKlwt1mQ3BcCG0FSrNooywy6oBntcYKHuLmxnU8a/ptQZ2eM3A+OennPhjNksxzTmPj93BjFerDhGwpvoP8LRtnBvo+Q7aWiiu8NyPjPlYyCl8gjAY5CtjdycTVxiUbFLd
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR13MB4870.namprd13.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(39830400003)(136003)(396003)(346002)(366004)(376002)(451199021)(1800799006)(186006)(2906002)(41300700001)(5660300002)(91956017)(4326008)(76116006)(316002)(66946007)(66556008)(66476007)(66446008)(64756008)(8936002)(8676002)(36756003)(83380400001)(6506007)(53546011)(2616005)(33656002)(86362001)(122000001)(38100700002)(166002)(38070700005)(71200400001)(54906003)(110136005)(478600001)(966005)(6512007)(6486002)(45980500001);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?3eWcytjKRXFX3WrvSIY/yHmEx9Qz/boqpHOG9YlXu3s5d6VSFVRbXHakpEtb?=
 =?us-ascii?Q?arlDfJQATaXGZPNeMaJhtx+88rJr+xOsNq9o86TsDGRm22hkCjYEoztT9vI+?=
 =?us-ascii?Q?4Si0CFWIPiKFltvFpqnQQQmo2B2xH3Txk15fAhKFzrp61KELLxCAYj+NOHpo?=
 =?us-ascii?Q?Ct9Y33vQ9+YTDucvKTZby+YhMizMiht+OxsN42Ju35rmA+8fJAiuHqtj8+lF?=
 =?us-ascii?Q?iYyZAeZ+QQsHYMHRsM+pTV0wv9pBLmXiOennCNPnHU2wRIGDl9wA/h95sauK?=
 =?us-ascii?Q?kjzJZzZulLYg6/YIUQBivg3VWjJdxt746zCZ/BN7Th9QCiuoqZLnEAqQSCvp?=
 =?us-ascii?Q?6loRQzVr2sJQsxuYrDQaRwq9+Ea+OulzwqkADcuOvD/avJXBefjnveoqQOkT?=
 =?us-ascii?Q?S8Y6EBlGCYtaa6MwveKbrhR5Jt+QrpLysfFBvryiOdFxJEynPr/8WhFOSr9P?=
 =?us-ascii?Q?SJC7uPMg5xdYLtLKOd+OgBTShqPFMSoxv5Szz+HHV3vMxM4wG1yf4tdJpcX4?=
 =?us-ascii?Q?YHvCZtolr+donuirsa/RDE+K2pg2YV20jMBa0oj5wU2Fy1EShiXfO9fflSxE?=
 =?us-ascii?Q?3On0Jj6Dyg3+nA8JEollyo8PyxD9TOYRRf6GE22jIU93b/EJEyXZUfKb40ff?=
 =?us-ascii?Q?sl/byHnWWDr3c4Tog+Z3Koq5KNjwWVR+j3/LqwErE4sxU1oCOpG1KeLFh9UU?=
 =?us-ascii?Q?rsyBq/cBvSzT3nvLw2ca0Ujey+4rWAmVyFlq5nmOUxY8xRN0VG+oOxpVNHJv?=
 =?us-ascii?Q?tnPUA+Tfh99n+SwNZTpm/PgVToAdkPwtt55rGeprn1ZrSKvPZpAqgu1rGjd6?=
 =?us-ascii?Q?AIktDmXS2ux1sOVlIFUVBoVDVt2vyrfYod1mF+HAtVLLlMiOtnNqTA4keBUu?=
 =?us-ascii?Q?6v4r+3CTwutuGuBHsUczjgyxEhNOUn99egDFGDWULPkTnKj6eMY8pg7T2ufJ?=
 =?us-ascii?Q?ZFe+p9U1qN11xTk5ElCtB95f+QDNjmveM3koeN+WJAaj5x8BiqetIM74rQtS?=
 =?us-ascii?Q?t1ZryUycocl49DRYhcu+Bl8La/Q7dxXlGDxGq0bsZTZcdMZXt0JvCwJIsziV?=
 =?us-ascii?Q?Aq2DdwuIFQX5ta6N4PKReqaRG7kinLsaXI/ru2u8lIdawqMDNkrvOhvCkgvM?=
 =?us-ascii?Q?FkUwgoraRmPCuzKzcpUGB2eVcHu0K1BSkzHtEsBHMxjBZ+0qtvEry24iZwmn?=
 =?us-ascii?Q?ZvLl3ctj8G0qvjMLGiWDIJ1SIfdzn/nnCG/O6J0LN2NWd8jtBB/XrTvrA9wh?=
 =?us-ascii?Q?hTfngvjM2beHj8o5Svby/wsYJLnWCc1yKYJ0sDmxpYD40qzR7YuY4hSC2uae?=
 =?us-ascii?Q?mz3XpyEeKpvVhbhJEYAi8yAeQESrEqr1FhkbLRxxewy7G4EXsRsAr1Azub1n?=
 =?us-ascii?Q?laqbnGMeXhsbRWBn5xNDL1inhb+ESpME5N5p5G4gR+15sG2lL5dN+r+xAlnq?=
 =?us-ascii?Q?dVZNV83omrbdB6Vr8FBvt0y0R/U9FEEZI3QrB6zoZgiVIrg3OcX1WX6PkRIz?=
 =?us-ascii?Q?ivIE5UYBX3f9btAKeoa33vDVdBnxyxUwBOlerHUYPyvd4/CUsntqISABxPlA?=
 =?us-ascii?Q?bFKf8w+2Z2dD5wwg4Gov9yAmQc2Q4xtZh6wkQEPFZ55NkbWttvroeu52HekQ?=
 =?us-ascii?Q?f6BYsBH43o2txx42I8UEeH/q0UxyiyqGkKLeA+iem8ne?=
MIME-Version: 1.0
X-OriginatorOrg: texair.net
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR13MB4870.namprd13.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a787fd9-7f3c-4807-a6ad-08db9d1acb5a
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Aug 2023 23:04:20.9468 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0b6628c1-b69a-4bbc-a568-13d205085e0d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: T567Z3+aPfb9jnlwhd9UiN8hn0XqehA/WVXUXnyqC4CMtC+4z87/twxUoHInAO3UvZmwKWSwl1jwQZ8oqIY+RQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR13MB3649
Received-SPF: pass client-ip=40.107.212.129; envelope-from=pmsjt@texair.net;
 helo=NAM02-BN1-obe.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
Content-Type: multipart/mixed; boundary="===============1343014177880036369=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1343014177880036369==
Content-Language: en-US
Content-Type: multipart/alternative;
	boundary="_000_58AB327A28A44D3A9312BDD661FD450Btexairnet_"

--_000_58AB327A28A44D3A9312BDD661FD450Btexairnet_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable


Quoting Vladimir 'phcoder' Serbinenko (2023-08-14 13:56:31)
I uploaded the entire branch (patches) to my GitHub copy:
[1]https://github.com<https://github.com/>/phcoder/GRUB/tree/rb1


Vladimir, I can confirm that, with the code presently in this branch, my It=
anium system boots fine. The regression is resolved.

This statement is valid for Itanium aline. I have not tried any other archi=
tecture.


On Aug 14, 2023, at 07:36, John Paul Adrian Glaubitz <glaubitz@physik.fu-be=
rlin.de> wrote:

Hi Pedro!

This is a known generic problem with GRUB. You must install gawk instead of=
 mawk.

Thank you Adrian, that worked.

On Aug 14, 2023, at 21:38, Frank Scheiner <frank.scheiner@web.de> wrote:

Ard thinks that a 64 bit alignment for EFI GUIDs is a mistake - see [1]
and [2]. Hence Linux uses `__aligned(__alignof__(u32))` for "efi_guid_t"
since 2019.

[1]:
https://github.com/torvalds/linux/blob/master/include/linux/efi.h#L60-L78

[2]:
https://github.com/torvalds/linux/commit/494c704f9af0a0cddf593b381ea4432088=
8733e6

I know I mentioned [1] earlier, but it sounds like it might have slipped
through and it might be a good idea to have both GRUB and Linux in sync
in this regard.


So what is GRUB's current allocation granule, if it is not the same as Linu=
x?


--_000_58AB327A28A44D3A9312BDD661FD450Btexairnet_
Content-Type: text/html; charset="us-ascii"
Content-ID: <27B0063505CCD94682D8AF1E567AEF66@namprd13.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
</head>
<body style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; line-br=
eak: after-white-space;">
<div><br>
</div>
<div>
<blockquote type=3D"cite">Quoting Vladimir 'phcoder' Serbinenko (2023-08-14=
 13:56:31)<br>
<div>I uploaded the entire branch (patches) to my GitHub copy:</div>
</blockquote>
<blockquote type=3D"cite">
<div>[1]<a href=3D"https://github.com/">https://github.com</a>/phcoder/GRUB=
/tree/rb1</div>
</blockquote>
<br>
</div>
<div><br>
</div>
<div>Vladimir, I can confirm that, with the code presently in this branch, =
my Itanium system boots fine. The regression is resolved.</div>
<div><br>
</div>
<div>This statement is valid for Itanium aline. I have not tried any other =
architecture.</div>
<br>
<div><br>
</div>
<div>
<div>
<blockquote type=3D"cite">
<div>On Aug 14, 2023, at 07:36, John Paul Adrian Glaubitz &lt;glaubitz@phys=
ik.fu-berlin.de&gt; wrote:</div>
<br class=3D"Apple-interchange-newline">
<div>Hi Pedro!<br>
<br>
This is a known generic problem with GRUB. You must install gawk instead of=
 mawk.<br>
</div>
</blockquote>
<div><br>
Thank you Adrian, that worked.</div>
</div>
<div><br>
</div>
<div>
<div>
<blockquote type=3D"cite">On Aug 14, 2023, at 21:38, Frank Scheiner &lt;fra=
nk.scheiner@web.de&gt; wrote:<br>
<br>
Ard thinks that a 64 bit alignment for EFI GUIDs is a mistake - see [1]<br>
and [2]. Hence Linux uses `__aligned(__alignof__(u32))` for &quot;efi_guid_=
t&quot;<br>
since 2019.<br>
<br>
[1]:<br>
https://github.com/torvalds/linux/blob/master/include/linux/efi.h#L60-L78<b=
r>
<br>
[2]:<br>
https://github.com/torvalds/linux/commit/494c704f9af0a0cddf593b381ea4432088=
8733e6<br>
<br>
I know I mentioned [1] earlier, but it sounds like it might have slipped<br=
>
through and it might be a good idea to have both GRUB and Linux in sync<br>
in this regard.<br>
<br>
</blockquote>
<br>
So what is GRUB's current allocation granule, if it is not the same as Linu=
x?<br>
</div>
</div>
<div><br>
</div>
</div>
</body>
</html>

--_000_58AB327A28A44D3A9312BDD661FD450Btexairnet_--


--===============1343014177880036369==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1343014177880036369==--

