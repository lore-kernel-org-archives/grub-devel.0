Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D63B0C54E41
	for <grub-devel@archiver.kernel.org>; Mon,  4 Mar 2024 09:04:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rh4F4-0004yR-VA; Mon, 04 Mar 2024 04:04:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simon.rowe@nutanix.com>)
 id 1rh4F2-0004wd-FJ
 for grub-devel@gnu.org; Mon, 04 Mar 2024 04:04:12 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simon.rowe@nutanix.com>)
 id 1rh4F0-0001nM-Hj
 for grub-devel@gnu.org; Mon, 04 Mar 2024 04:04:12 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.17.1.24/8.17.1.24) with ESMTP id
 423C4x8X011836; Mon, 4 Mar 2024 01:04:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 from:to:cc:subject:date:message-id:references:in-reply-to
 :content-type:mime-version; s=proofpoint20171006; bh=2V/0Hyj7lir
 A5QLWzOiEZ1/5xWuWIgk8e7JmU4ks+HM=; b=YZcZgiaBpcqBeoGmWG8cJn4sJbT
 mQF3etZnC+teni97BSbxQqZPJZ2e/9lV+yLTL7/hNnqQTi+184GYxQAIk5whaIOA
 44D9LnAqzkyuUn4F0lMuQUxfIEi60wjV0D7zTIsOOr96oDpibpoNdMbtHJ+QbI9e
 8cHKWsvKmqsfSrg2QET864kgAFan43hYBOoSNCkskAs9byd2sYbpgkPt5wbTguu6
 2/emcK2G0xHLsVciIg4dbYpF6u4BgMYza7gIyI4yuVJgrHmOaXX9s+z33lDcVT4A
 Wdc0fUAtAQAFRiJ205HAbcJFBfP1NbBI3ba1fuLip4pf4u2hKcxlkRwnfzQ==
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam04lp2040.outbound.protection.outlook.com [104.47.74.40])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 3wm4ag2j34-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 04 Mar 2024 01:04:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=FEyGDAp6izkOeaHSrlQhoUa7LuZ1k9xxJkgY/Erj9rnzHi7rMi3hADKr+9GsKiuEjkOxVkmJyXpmyuubRNLdouVQfkQYam7dF52TztWHV9o6DetHP/25JCOscje/B6bum20YY+ztQiEKzdS/QTMMMnheKVNT6TBJRJeYTV3WFXGK/ykek7Xa1z6IwXO/xolXV1l5vWtul3uqPx8aL8sya26LuFvBijtAsAxl4yUseAdlHHcLbm/Qqy09ng1niUu1j/UNbCFVGC11exHO86V9KqRn/ZgEsKZX1wpFaXftZKUXa3nyPNaPp6LtDLIJdwOfBC8UNrQujoJ8EAzDs65BuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2V/0Hyj7lirA5QLWzOiEZ1/5xWuWIgk8e7JmU4ks+HM=;
 b=Z3IH3aLOAhtpu92yxZ5ZlKoQ2hiUAK0DOelfel52y9HzNWEBhS2m3Dj0dxMYdsQ0fJpr0QVfopAcjNB/lpp2M+LhsId98PyEwhNIyhaBWEZD2rtJzeDcuL531J4l5z5e72ZFhKZCZwa4wMbr1mzKn+MQfY5tAQ2mH96PoopmJLfXgJvej0mFOf0dUdzf3XV2txnDH3Oz9IZgniRuUt/m0s+1ddvS0Xu5RuOxR9KsUGLnWWnI9ioMmKjzlFxuGvb/OsxBI+OGGwt7wtRs3GKZZC/LCB6nsDqzU9halfl5/qU3zsEbYCAceI50pA4dmufwNMS+JvHyuDB0gOEqi+9A4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2V/0Hyj7lirA5QLWzOiEZ1/5xWuWIgk8e7JmU4ks+HM=;
 b=WVtwHStJgZfOEeu6u4pLK+cOTmrKSgSCADPY+RaqaoG5Jd+Vg5iNyHXCWiop0zKAsy7e14jXksOI97qy61Ak1O3L20xqDN8j/d/6+WL1LCMpMDlwafRHVSwqfBoQxXFrtECxaJrrTMtTx7XHejV1exat2nS+1zIAbJwjnVeQtYUMJ8ym78cXJuSb1hXKHjeHFkC3OhvGquxKHJ87/TOMewCw8lJYygirsGIDnKhZN5O47EfGvCGXDMV8JKsoGJz06G/X8y8uDcMYWLZGXqZclSP6gz24QpJ1+UvgMcsSaxIR8CNS5xfXYuQUctfH//oYgvhZcl1aiyvbPixJBrtfHA==
Received: from BL3PR02MB8114.namprd02.prod.outlook.com (2603:10b6:208:35d::9)
 by IA1PR02MB9229.namprd02.prod.outlook.com (2603:10b6:208:427::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7339.38; Mon, 4 Mar
 2024 09:04:04 +0000
Received: from BL3PR02MB8114.namprd02.prod.outlook.com
 ([fe80::ee6a:2d6c:bc78:32fc]) by BL3PR02MB8114.namprd02.prod.outlook.com
 ([fe80::ee6a:2d6c:bc78:32fc%3]) with mapi id 15.20.7339.035; Mon, 4 Mar 2024
 09:04:04 +0000
From: Simon Rowe <simon.rowe@nutanix.com>
To: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [PATCH] Support dropin files for Linux kernel parameters
Thread-Topic: [PATCH] Support dropin files for Linux kernel parameters
Thread-Index: AQHaa+9EFzijWET9zk2zsKy8JCS3xbEjyYaAgAOB0Z8=
Date: Mon, 4 Mar 2024 09:04:04 +0000
Message-ID: <BL3PR02MB81144FAACFC18FC9DD8F903F93232@BL3PR02MB8114.namprd02.prod.outlook.com>
References: <20240301154350.149056-1-simon.rowe@nutanix.com>
 <ZeKbMdN0RDlKp8Ad@dj3ntoo>
In-Reply-To: <ZeKbMdN0RDlKp8Ad@dj3ntoo>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL3PR02MB8114:EE_|IA1PR02MB9229:EE_
x-ms-office365-filtering-correlation-id: 6516ee55-d2e3-4e92-e6fc-08dc3c2a0acc
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: ogqYfSqxSq6G9CTR1ubQDcZCIOtXEIgvsJqbARPFSCYYJ99GL0n+HXwo0S4T56FOY6NDNx3im68ZnZ6gGruFklcqWd7ySyRbQv6BhKTDGs+QVePzD5yZBm83wATPxDFVDEr0bzRYcLllSf0NLVOyVLfsyAAcS3qAdTNnOK0iQz1vu0x3877xMm6xDmhm4snswvGwmx1x6cjG/W/PRMEsTlm9fMjhWGCWYJl2gYypIHF2hJMrZN3efRx7Q5/fvH0um8OqtpZ5snqz9IZWclL64EtWJwRtSSrEJ6Kf11E3F61XTbGKvrJ5vK0JS7Hy2mQE92UuSaj6os1svE6M4jXduEeoS2uT3zgcTYWVcykpC521NDsR/rm25IkeNv+840SADXBcgBVx6ryswNWksM67lKbWi9wh1xLkcHiQFv0Ve9MV+pR2dS496lWC0SFyHwPR4kjg/VJ7A24NZ7ReU//yha6EZteQndPzp/VwHTLjFNZo/VgmOkG/l0c7OR/nFlVyka6h/PRUvsqwZeeD7zKG9mlY9CLrklzc5Qa3ovr99aWAfKgyhT2g7JEvZa9it8/ilVk6DXU5bAvdkwKNATySLpstPSdY8UQ0t93K6xv4BdHIF5FSnpL87SyJf7e77dWbCa48dCh7RCBKyYQp7t68UfpOx/OKZoAJl/hCBPzqSIlu3YhWqXIaZN6pPCZ4O5Nz5/MzdwjDr9KeUlXOkEZZeWPYzWRN5mW8WKeiqpt9cbU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL3PR02MB8114.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(376005)(38070700009); DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Oy3U2e2+/WREL1pPHbJIWhTq2R4u0WQSzRmRg9vjWq+zr1WRQO+rtHE+GsSh?=
 =?us-ascii?Q?0wWwL37PhFiMGCUcHHZ/8IkAzvlgUZF4VgbRKWgA0MzswYO+o7H41mIoHBUr?=
 =?us-ascii?Q?EuDbdAsvdsJEcGeFpY3VoyPHV7TF9B7MgTyuPeB1Pkpogl5kB78A9KRA8P+8?=
 =?us-ascii?Q?qTWti99lR4/pXh2AuX26vGr63dLTvQZHaKIkpMAt5Zjafia67Qt4a5VyS2ce?=
 =?us-ascii?Q?C78sqBHM8WMKxJua2IZXX719Ji89zGRCytd3/LDdDlYJzHU3UWORWH1ZTd8N?=
 =?us-ascii?Q?P+14dc/DZwdyLCNGCT95a94bzwKZu0FGcg+y/ax5S3ElrKyHs9QgCLeqd+zN?=
 =?us-ascii?Q?8PW2hKfmd3NsLYrqQnwy8Ei5m6pjmt6q0PvZwvV2usrRTEAU81gxSSH2udhJ?=
 =?us-ascii?Q?upy+uSNpNRczdpep6D+gRyGJ201qGdr180vZh6qdLv/AAEIr0UI0DlBdEbGa?=
 =?us-ascii?Q?CeXVDyhfxb7swPOiahNP3AiRh68azgn3L/gLAGarS2z+FwHN5urF0XwMt1FS?=
 =?us-ascii?Q?YPwuQRxoBwtQIOVftQyspWAhgtnCkaqYk3OGXXMGoZiJI9ndTXvOnMKfe5ox?=
 =?us-ascii?Q?Z4v4RqnEyb/yOnbUA/OlPtCc3g1ZL2OzLTOJzlyK8nYjgB4WYiQFJygf5K7X?=
 =?us-ascii?Q?FkHU7N1SissqMMPwja8ODOWQoqrS8xYhcyb0jGUuapcpfCdNLSSjkPTlEHGf?=
 =?us-ascii?Q?9x1727d3KJQ+fOwRvfPYCjTPbbe4LCS26yacdfCdGhG65LgbA2oLeW6e6G99?=
 =?us-ascii?Q?fcMAH3ggyunE4lDanYJfMlrOIY1Fn8nzbtpd5KWjbJBKBc325F23fdK3FUF5?=
 =?us-ascii?Q?rRV9Lj/SfKCX6mNFfzx82Iq2yEp9pYc9uK030KvweP3shICMB40P9/iYATQa?=
 =?us-ascii?Q?NZeB5ckgTR7mKPHAgbGgshw/Vb6kUG6TEjis/1uPfT+E+Xxt8AQUuUYaVwaD?=
 =?us-ascii?Q?YpaahmMMPMywNlIepk3ZTjMkVzEQ6l5kbRqGHzEVDTfFTebi2e2Zq1qLmILC?=
 =?us-ascii?Q?zYAmBTcTlQv08xQBNEQRtluVzyHW2JbsQrDlxzOG3Gzeoxnnb0ORoC9HjOVB?=
 =?us-ascii?Q?1T1BoMQYrZ2pbZu0CAGX3dFhciU3TYbTc+IiUPgn/X7jdTu/jdDtjvUxRdcT?=
 =?us-ascii?Q?ilweSwWuJt9QTVx0qRwvpCr6vfzOA4sOMrkIm/DL166LtZzxK5WyxNtQrNeu?=
 =?us-ascii?Q?WGQTcW/6DjNEB30nWI3Y8qJhc4HqH4NTWj5xu6FBdZMbZeD4R7r6FmJqUFxR?=
 =?us-ascii?Q?oBh4SVayqnoJVB+VTTtUx8BVrafmE3OeeJtfzuOFI8iQ8ALpoqWxdaAkZKRp?=
 =?us-ascii?Q?TOOvLHXH5JIbRT8cOvujRSzhDWUE/kNyDohVxQ+oEhe7Zmt92mxghYfDLnU2?=
 =?us-ascii?Q?wTpLbXbFfil4z5Z7NBpFmB4QXKmaxjnrgw+qIzHTjfw8VdJYAkD+h2lMfdNY?=
 =?us-ascii?Q?37t8JO1CbIh8NTzQmLESYCSIc0+IRb7iyjzhivoS0KsaB+c+y4SIa7YTYLGB?=
 =?us-ascii?Q?WQcuqbhwLtAb7fj8Mkb1kczoDRm+50y1+H8VRjlem9fleAcD1M3ccvEBMiWE?=
 =?us-ascii?Q?WcY/koHbE4YnOg9jFcW2JfExOGsRIHctkCIh9qYJGMV6yRepTWJ2J9/0+hhx?=
 =?us-ascii?Q?Xg=3D=3D?=
MIME-Version: 1.0
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL3PR02MB8114.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6516ee55-d2e3-4e92-e6fc-08dc3c2a0acc
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Mar 2024 09:04:04.6905 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e4A4eG69ztrScTJe7qA4cS75nMrfh13zwszcB0uD22dzSmolbAmBqvJea4yZyUARcmLDrm0IL6FCzY1PaUudHg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR02MB9229
X-Proofpoint-ORIG-GUID: CldxiyoUqaH35VEhdTKhd9D1uYx4Yf7S
X-Proofpoint-GUID: CldxiyoUqaH35VEhdTKhd9D1uYx4Yf7S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-03-04_04,2024-03-01_03,2023-05-22_02
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=simon.rowe@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.589,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============5770885019474333042=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5770885019474333042==
Content-Language: en-GB
Content-Type: multipart/alternative;
	boundary="_000_BL3PR02MB81144FAACFC18FC9DD8F903F93232BL3PR02MB8114namp_"

--_000_BL3PR02MB81144FAACFC18FC9DD8F903F93232BL3PR02MB8114namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

On 02/03/2024, 03:21, "Oskari Pirhonen" <xxc3ncoredxx@gmail.com> wrote:

> Would it be better to have the kernel command line args in GRUB config ov=
erride the ones in
> any drop-ins? At least for me it would be surprising behavior if my distr=
o set something in
> /usr/lib/kernel.d/ and changing that value in my GRUB config didn't have =
an effect.

That then makes it impossible for an admin to override any parameter presen=
t in GRUB_CMDLINE_LINUX as that takes priority over files in either /etc/ke=
rnel.d/ or /usr/lib/kernel.d/

In my hubris I imagine that distros would move all static or install-time c=
onfig to /usr/lib/kernel.d/ and GRUB_CMDLINE_LINUX would be left just for b=
ackward compatibility.

If a distro carries this change then the docs telling users how to set thei=
r own parameters would need updating to mention /etc/kernel.d/ instead of G=
RUB_CMDLINE_LINUX.

I can switch the order if that's the preferred behaviour, but I feel it dim=
inishes the usefulness of the feature.

Regards
Simon

--_000_BL3PR02MB81144FAACFC18FC9DD8F903F93232BL3PR02MB8114namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:o=3D"urn:schemas-microsoft-com:office:office" xmlns:w=3D"urn:sc=
hemas-microsoft-com:office:word" xmlns:m=3D"http://schemas.microsoft.com/of=
fice/2004/12/omml" xmlns=3D"http://www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Aptos;
	panose-1:2 11 0 4 2 2 2 2 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	font-size:12.0pt;
	font-family:"Aptos",sans-serif;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-size:10.0pt;
	mso-ligatures:none;}
@page WordSection1
	{size:612.0pt 792.0pt;
	margin:72.0pt 72.0pt 72.0pt 72.0pt;}
div.WordSection1
	{page:WordSection1;}
--></style>
</head>
<body lang=3D"EN-GB" link=3D"#467886" vlink=3D"#96607D" style=3D"word-wrap:=
break-word">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">On 02/03/2024, 03:21, &quot;Oskari Pirhonen&quot; &l=
t;xxc3ncoredxx@gmail.com&gt; wrote:<span style=3D"font-size:11.0pt;mso-fare=
ast-language:EN-US"><o:p></o:p></span></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">&gt; Would it be better to have the kernel command l=
ine args in GRUB config override the ones in
<br>
&gt; any drop-ins? At least for me it would be surprising behavior if my di=
stro set something in
<br>
&gt; /usr/lib/kernel.d/ and changing that value in my GRUB config didn't ha=
ve an effect.<span style=3D"font-size:11.0pt"><o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt"><o:p>&nbsp;</o:p></=
span></p>
<div id=3D"mail-editor-reference-message-container">
<p class=3D"MsoNormal">That then makes it impossible for an admin to overri=
de any parameter present in
<span style=3D"color:#212121">GRUB_CMDLINE_LINUX as that takes priority ove=
r files in either /etc/kernel.d/ or /usr/lib/kernel.d/<o:p></o:p></span></p=
>
<p class=3D"MsoNormal"><span style=3D"color:#212121"><o:p>&nbsp;</o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"color:#212121">In my hubris I imagine=
 that distros would move all static or install-time config to /usr/lib/kern=
el.d/ and GRUB_CMDLINE_LINUX would be left just for backward compatibility.=
<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"color:#212121"><o:p>&nbsp;</o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"color:#212121">If a distro carries th=
is change then the docs telling users how to set their own parameters would=
 need updating to mention /etc/kernel.d/ instead of GRUB_CMDLINE_LINUX.<o:p=
></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"color:#212121"><o:p>&nbsp;</o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"color:#212121">I can switch the order=
 if that's the preferred behaviour, but I feel it diminishes the usefulness=
 of the feature.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"color:#212121"><o:p>&nbsp;</o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"color:#212121">Regards<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"color:#212121">Simon<o:p></o:p></span=
></p>
</div>
</div>
</body>
</html>

--_000_BL3PR02MB81144FAACFC18FC9DD8F903F93232BL3PR02MB8114namp_--


--===============5770885019474333042==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5770885019474333042==--

