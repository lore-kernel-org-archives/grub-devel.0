Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6EEE7EE4993
	for <grub-devel@archiver.kernel.org>; Sun, 20 Aug 2023 12:34:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qXhd9-0004T3-Eb; Sun, 20 Aug 2023 08:34:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qXhd8-0004Sq-7I
 for grub-devel@gnu.org; Sun, 20 Aug 2023 08:34:06 -0400
Received: from mail-vi1eur05on20718.outbound.protection.outlook.com
 ([2a01:111:f400:7d00::718]
 helo=EUR05-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vitaly.kuzmichev@rtsoft.de>)
 id 1qXhd5-0001EG-Jl
 for grub-devel@gnu.org; Sun, 20 Aug 2023 08:34:05 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=MK24TS8tP9kGG5AJRj4Y3/IXnFLBuseCgYqe4RIe1uDTpiksLrqxP96drc0mk8ExhylPqg6mIDW5JqC6nj8BpWMZ7R5yWABvFMyJtgDiA9z/RhFQi5I2XtNEcsdWBR3kUYggFM9UXUkrLtyfJffuDZSBrtTEMBKpUABKTEEYU+/Mxaw/EEueq/BqAFoII+tNNC3iruGdYo6Iot56d9LROLrZBw0/kVgLqehSCpTQdoKswD4/m2kZ1u6Qi6Uz255IQu/aKqyl7K2XkCJ7hXESdzfTww3Q0BFZslAvqzv0RiDfHxw9vz2fJZCYRBb96ONTVp6wKPh0AEimAcSJ5qRIYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yIYz9cwadx93mzh0sgL1DaS1aWo+QmqfR8LB8N6U5/4=;
 b=HdvP+hlSWYCuUGFiROsRAQ6Pnn8FZ9E2thCcVz+XsjRNEkUeN/Lbsn/2puQocVFBbQJo+1211gqHabcVTaYlygP6iShr2XSofWF0cZ2rTMPGtwrEWkMMrN2TWcihXCTNuX7gARz+ANiD6XpV2fTZNNOMXMBwjD47vaUC5aMaPG+XuLziSPFe1so+/PgBpPQIQKX3KeeCoooWn6Wbom+NcSVa3JBKIwpnt8AfRaUuE/T9LrLwXYgYlT60xRl2ZxAwm7L58fqhizWMKT6l9Q1MZ8Ok4wECH5JwG85o/Pb1rlCFcuF3BAhnlK3GIf7eu5Zqu/GjBIdMQ/g8xF/d7pv2QA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rtsoft.de; dmarc=pass action=none header.from=rtsoft.de;
 dkim=pass header.d=rtsoft.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=5031003890.onmicrosoft.com; s=selector2-5031003890-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yIYz9cwadx93mzh0sgL1DaS1aWo+QmqfR8LB8N6U5/4=;
 b=tLjM9hTA/dwpgFsHnx97u6+UL/ll0LcHSYj4XB0Q6tDwIUReoAB24QqdDXCx7I7ypI7NqHiskYUtwfuwMOC3wveihs9PtdOEn4Xszd96ZsGGU54hphDtmJnJ/lJ5Ou2deck5ZDWDk1k5we5XcxA0FrUnqyx/A5wTXi222ARYJBU=
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::15)
 by DB4PR10MB6311.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:381::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6699.20; Sun, 20 Aug
 2023 12:28:57 +0000
Received: from DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b]) by DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e4c:d43e:9d68:3b5b%3]) with mapi id 15.20.6699.020; Sun, 20 Aug 2023
 12:28:57 +0000
From: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
CC: Daniel Kiper <dkiper@net-space.pl>, Glenn Washburn
 <development@efficientek.com>
Subject: Re: GRUB 2.12~rc1 released
Thread-Topic: GRUB 2.12~rc1 released
Thread-Index: AQHZ02E5GnAnQM6ZkU2w4UruR2z0Pw==
Date: Sun, 20 Aug 2023 12:28:57 +0000
Message-ID: <DB8PR10MB3308F1E85B743EAF04914F5D9419A@DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM>
References: <ZKwzVDESj5DM63Ba@tomti.i.net-space.pl>
In-Reply-To: <ZKwzVDESj5DM63Ba@tomti.i.net-space.pl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rtsoft.de;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB8PR10MB3308:EE_|DB4PR10MB6311:EE_
x-ms-office365-filtering-correlation-id: 2f87f89c-96ff-4f23-22e2-08dba1790652
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: inEkx5rzvbWxlpDF5Er62KUhPyVe/S9K8+SWOvPjdfUyg5nhuXL3IsQfDrWYmUckOydej6W1nC5CiXKwRVe/UiDLx0ZQeOCxDhCUX4VEC0DhwQLw1LKbDqh+altwVmUO6VtkLL25UnrQO7b3FgV+0GKaWZzjIVtcV5WtH0yqs/0J0U3E5WfSQXig4+u0lE4aWsAEQr4Ff3r4ViI/+J+d6wiP0veiSD5I5Lix5Hjsa1CXQ1RIer1s+XdMQ+/dYfh/OrZxsL5olXc9TVqNEGlYZmPbE2/aPcPpXHfXcD9NvylJPxFgC7Ky8vbwVI9btdpeH6G6j9ptBPzTgkUDSVhr/Uurj++EPi2iLXjvA7/xZYFR7Bf/AFXRfhx+740RaG1RZEZyqS2f85IuEy01lt1b0t5wWEM7yiblyNLC6GFwaBQG4pZNvHC3RAb320qgCl6MPOnqZVWIslmZXOpadeTNfnz9nJ+awPazWTqaYX94hT3I96RYUsppuTOyxAhsqdqRsXeKI7df8QwI5l1HQV8q5s5ok3Gy9BwTU/kfDM/YkfkLZhc/Ih+WZs+hwhCDRoEIBxQ5B0SJnLxI68d9l1YKAVAOluKHtzf+ap9MKiNTY8O5eLxhEXl3UloLvgB1CM4N
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230031)(396003)(136003)(376002)(39830400003)(346002)(366004)(186009)(1800799009)(451199024)(66446008)(66476007)(64756008)(6916009)(54906003)(76116006)(66556008)(66946007)(316002)(9686003)(91956017)(8676002)(8936002)(4326008)(41300700001)(122000001)(478600001)(966005)(71200400001)(55016003)(38070700005)(7696005)(38100700002)(6506007)(4744005)(2906002)(86362001)(19627405001)(44832011)(5660300002)(33656002)(26005)(52536014)(81973001);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?7t4yxadS21S7Ds1vj7ndg5gbcl/BOCpbRj+AUvwsrxbKAooktFSbwcAWFb?=
 =?iso-8859-1?Q?DHzRZ14m9FA3eWjvSY0gcA2dgx1Lwmlz1X/UYE4rmH2O0243HwciJjwQ5N?=
 =?iso-8859-1?Q?sxglOhRLbC9qGj4XVYq59FisjwxIfAW1s6JIFnkAanWTMAPHify1+oKfQN?=
 =?iso-8859-1?Q?Wch4rU9CjpjgNow1PEyKnmRqG0loDtAdq/kpnchqkT0/SiwloVRBey7I/l?=
 =?iso-8859-1?Q?5oonEl+pggLtvwA2KefBNNpnImdC87rQE60FNCf0NCUppWztX/KlxGN3CD?=
 =?iso-8859-1?Q?xRrl8pWNk2N6Y4GujGkwFhV9g7qOO/F8UrmBrJ4DsFlrLP6g7Qw/Kr8Zcw?=
 =?iso-8859-1?Q?P9OJ7qyr2QJaXEYINwF1ff/c/sjp4fEUPzoMRMmq2SCf+9jNzNOm2xWTwU?=
 =?iso-8859-1?Q?uTnIQQnuVxf91J17QaY5N4FfdR3QF7Dfe2kxtjR/XNB19Fs4YblKkF+U1P?=
 =?iso-8859-1?Q?Vs1B79M5+KXYOCbiZZkH7gG3CCyYjYqrSt7pc/lHn4gldLC5gIQlqkYdoo?=
 =?iso-8859-1?Q?U57AWA3dIOoOfOrxj0AXFBpBUTNoJ0I9lKC0fFpWIgRBa7FB4E3Q+otYQX?=
 =?iso-8859-1?Q?/WYgfwvvytcy8WIbslUjHYATmal0nYdgY1tgHGsktUDp5FvXUDl6NrQHyF?=
 =?iso-8859-1?Q?KeMzchtWN+Q3SxzNAPgfFgalpgvyBYiKf46ecUOgTAE+mz5zIX6x3yul2Y?=
 =?iso-8859-1?Q?hYfVFv8do/YVbHw1hIB2A2Ff35T7nSOKLdn2xdeTzF0l8GflHBrAR8uY3W?=
 =?iso-8859-1?Q?LqFBQ/pI2KvNXgmXwEP8bRLNBzRfmhZ7Vf0g70QOPaUgA9/Rap7h4RJpbX?=
 =?iso-8859-1?Q?I9SRi10FrgUFpBUzq6jy+jXhOgrVTet/yAsa8klPVRsinGN/ldQ3Xq4ObM?=
 =?iso-8859-1?Q?Dn4zNvNcKPk0EVnQC42jHPfpU6EMqLErfVxCswreC5POj8MTlDyXLX5qvf?=
 =?iso-8859-1?Q?r0gfV4XikyrLmmjUSC0C0gSR+33sNocBXupuMYauuYcFAnBMOD+m3Ad6gO?=
 =?iso-8859-1?Q?gyWwXt7zUm+y2rUAaXPPiBOLMV5IE6/l+oGlNoljnyeFlOU+a5g20Ec2H4?=
 =?iso-8859-1?Q?TxApdLimlPDMTVeXo9pT3EBlktAwrB+U2RywnmdUkBAJo4bVKYmKH21n0F?=
 =?iso-8859-1?Q?wB2vS930zeiSSTw7dZrGMy0vFhfbNmLMhcrpZz4PBceSRE1aOAiNdAuLKW?=
 =?iso-8859-1?Q?XbrpGlHTXlRcPZ6v+shXuIFhLyoR4b94x1hAdHK8MytEdldSp+6jpEDEjw?=
 =?iso-8859-1?Q?77wV4NQ4RHdEFvhnVohQ6q8RYumgkFybvhPech3vlCiBNJluDspQeAzK7v?=
 =?iso-8859-1?Q?giO5WNMJF/hITJ0GmSSpaY7Yp76H9CO61aBV4207QfHdvM+4hF+gl+5cuL?=
 =?iso-8859-1?Q?ebRyNghyrMRnHhJaF7545LI8INKXQGu3dwFDHwxTB8tTnWWuG/9fB6Drab?=
 =?iso-8859-1?Q?x10CYMNYQ0vRFb6Iyi8lAEqSyiz85Q8+8Lmh+2qfqw1FvMh/Y8XwfDA8Ex?=
 =?iso-8859-1?Q?FbR9PsEtahcUZJjU7tmGdVvVcJwsXF+Q9l383QiLHe6aRLaRYq4TRIW1YU?=
 =?iso-8859-1?Q?pjnVfjP2XC5KWoxV6CKmB2gtp4GKiTB8mWBzoTXsaSQJT2y8i2IsV89RTs?=
 =?iso-8859-1?Q?1+MzXexgAD6ri5rVniawpIz5QQMG3AQBtyybbSp2k0eQh9EKLe+R8wog?=
 =?iso-8859-1?Q?=3D=3D?=
MIME-Version: 1.0
X-OriginatorOrg: rtsoft.de
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f87f89c-96ff-4f23-22e2-08dba1790652
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Aug 2023 12:28:57.1917 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 05869769-982a-4c95-959d-003059749bea
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hov7tQEJIG8zQ+hWQxP2SSZB7/9JebOUw+TgQ5jj4mnUDzrQ/tO3Dsh4s1hILAfWbskttRFl2oRJaY7gtRaae2ivRB+ye30r9oG5njIm03k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR10MB6311
Received-SPF: pass client-ip=2a01:111:f400:7d00::718;
 envelope-from=vitaly.kuzmichev@rtsoft.de;
 helo=EUR05-VI1-obe.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============7607160191771190187=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7607160191771190187==
Content-Language: en-US
Content-Type: multipart/alternative;
	boundary="_000_DB8PR10MB3308F1E85B743EAF04914F5D9419ADB8PR10MB3308EURP_"

--_000_DB8PR10MB3308F1E85B743EAF04914F5D9419ADB8PR10MB3308EURP_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hello Daniel, Hello Glenn,

I'm now finally completing my patch for search command to add support
to search partition devices by PARTUUID, which I submitted in Apr 2021 [1].
I also integrated support to search by partition label submitted by Daniel
Wagenknecht in Sep 2022 [2].
I (hopefully) addressed all the review points raised for both patches.
I split all the changes into a set of 16 patches to ease your review.

My question is whould you like to review them now and include in upcoming
Grub 2.12 release, or should I submit the patchset after release?

There were some other few attempts to add this functionality to Grub from
different people since 2021, I think this is worth to be added in 2.12.

[1] https://lists.gnu.org/archive/html/grub-devel/2021-04/msg00055.html
[2] https://lists.gnu.org/archive/html/grub-devel/2022-09/msg00064.html

With Best Regards,
Vitaly.


--_000_DB8PR10MB3308F1E85B743EAF04914F5D9419ADB8PR10MB3308EURP_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<span style=3D"font-family: &quot;Segoe UI&quot;, &quot;Segoe UI Web (West =
European)&quot;, &quot;Helvetica Neue&quot;, sans-serif;">Hello Daniel, Hel=
lo Glenn,</span>
<div><br>
</div>
<div><span style=3D"font-family: &quot;Segoe UI&quot;, &quot;Segoe UI Web (=
West European)&quot;, &quot;Helvetica Neue&quot;, sans-serif;">I'm now fina=
lly completing my patch for search command to add support</span></div>
<div><span style=3D"font-family: &quot;Segoe UI&quot;, &quot;Segoe UI Web (=
West European)&quot;, &quot;Helvetica Neue&quot;, sans-serif;">to search pa=
rtition devices by PARTUUID, which I submitted in Apr 2021 [1].</span></div=
>
<div><span style=3D"font-family: &quot;Segoe UI&quot;, &quot;Segoe UI Web (=
West European)&quot;, &quot;Helvetica Neue&quot;, sans-serif;">I also integ=
rated support to search by partition label submitted by Daniel</span></div>
<div><span style=3D"font-family: &quot;Segoe UI&quot;, &quot;Segoe UI Web (=
West European)&quot;, &quot;Helvetica Neue&quot;, sans-serif;">Wagenknecht =
in Sep 2022 [2].</span></div>
<div><span style=3D"font-family: &quot;Segoe UI&quot;, &quot;Segoe UI Web (=
West European)&quot;, &quot;Helvetica Neue&quot;, sans-serif;">I (hopefully=
) addressed all the review points raised for both patches.</span></div>
<div><span style=3D"font-family: &quot;Segoe UI&quot;, &quot;Segoe UI Web (=
West European)&quot;, &quot;Helvetica Neue&quot;, sans-serif;">I split all =
the changes into a set of 16 patches to ease your review.</span></div>
<div><br>
</div>
<div><span style=3D"font-family: &quot;Segoe UI&quot;, &quot;Segoe UI Web (=
West European)&quot;, &quot;Helvetica Neue&quot;, sans-serif;">My question =
is whould you like to review them now and include in upcoming</span></div>
<div><span style=3D"font-family: &quot;Segoe UI&quot;, &quot;Segoe UI Web (=
West European)&quot;, &quot;Helvetica Neue&quot;, sans-serif;">Grub 2.12 re=
lease, or should I submit the patchset after release?</span></div>
<div><br>
</div>
<div><span style=3D"font-family: &quot;Segoe UI&quot;, &quot;Segoe UI Web (=
West European)&quot;, &quot;Helvetica Neue&quot;, sans-serif;">There were s=
ome other few attempts to add this functionality to Grub from</span></div>
<div><span style=3D"font-family: &quot;Segoe UI&quot;, &quot;Segoe UI Web (=
West European)&quot;, &quot;Helvetica Neue&quot;, sans-serif;">different pe=
ople since 2021, I think this is worth to be added in 2.12.</span></div>
<div><br>
</div>
<div><span style=3D"font-family: &quot;Segoe UI&quot;, &quot;Segoe UI Web (=
West European)&quot;, &quot;Helvetica Neue&quot;, sans-serif;">[1] https://=
lists.gnu.org/archive/html/grub-devel/2021-04/msg00055.html</span></div>
<div class=3D"elementToProof"><span style=3D"font-family: &quot;Segoe UI&qu=
ot;, &quot;Segoe UI Web (West European)&quot;, &quot;Helvetica Neue&quot;, =
sans-serif;">[2] https://lists.gnu.org/archive/html/grub-devel/2022-09/msg0=
0064.html</span></div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<span style=3D"font-family: &quot;Segoe UI&quot;, &quot;Segoe UI Web (West =
European)&quot;, &quot;Helvetica Neue&quot;, sans-serif;">With Best Regards=
,</span></div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<span style=3D"font-family: &quot;Segoe UI&quot;, &quot;Segoe UI Web (West =
European)&quot;, &quot;Helvetica Neue&quot;, sans-serif;">Vitaly.</span><br=
>
</div>
<br>
</body>
</html>

--_000_DB8PR10MB3308F1E85B743EAF04914F5D9419ADB8PR10MB3308EURP_--


--===============7607160191771190187==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7607160191771190187==--

