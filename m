Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0AB4FC48297
	for <grub-devel@archiver.kernel.org>; Mon, 12 Feb 2024 15:39:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rZYOp-0003VT-3D; Mon, 12 Feb 2024 10:39:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simon.rowe@nutanix.com>)
 id 1rZYOn-0003VK-Q4
 for grub-devel@gnu.org; Mon, 12 Feb 2024 10:39:13 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simon.rowe@nutanix.com>)
 id 1rZYOl-0003DT-PD
 for grub-devel@gnu.org; Mon, 12 Feb 2024 10:39:13 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.17.1.24/8.17.1.24) with ESMTP id
 41CCxMHq029368; Mon, 12 Feb 2024 07:39:09 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 from:to:cc:subject:date:message-id:references:in-reply-to
 :content-type:mime-version; s=proofpoint20171006; bh=bXN/5/mRv4f
 jC+K80bFtJE56iMkzBA3d2PptdTBBuaw=; b=i9R2jXcc2YKQG4Y/33OsU9fOOy4
 gvJD/fFSu9exKEhNybq4w34V9BAQcikxj+jKWwvMM3olwqflXrcOFeI1AQRF/Ffg
 YoI7is1KYmudYjA4wiJK29KheXrnTPCPVjm+vUk2eXj9b3Ou+TQNjwLf/s/4cu+t
 eqvJfE3IbpLYgyC9G+OYPhs9goPNgmQf+/HAKrXe+vGoOr9RlrL3H59j9L5Q+kJ1
 nSe11zfA7pzRZ7961MRUeoty9PzLQq5X38ZYd2aEpL3AQDPXhFtJkqq0j96LSL8q
 Zxi/fA4kmGIzNH8qBpOq/J+4XD0IKdEX9GhHsAFgEixGNZ+2QEm11wjdSzw==
Received: from nam11-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam11lp2168.outbound.protection.outlook.com [104.47.58.168])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 3w69bfu8vq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 12 Feb 2024 07:39:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Qj8QoXN+ssYEGk9P6A+3e35xusQ6jF4BqiT9ubHsVTUkJkoRRZIBr37eQLzOqaEgiLx9YBzRs10oUv9IrlE2Van1j3tQMbsdK74205SBcBHfThUduoci4+MkWFMyBPa4Ii3fmpyisz8V58rK/CB48XO0P+gj8LRSOl0QKeI5bp4dqNOOMUXSm3lVGBIXS6Dls6loX/RNQ4/lDuLTjWHrIDc5uj4rQuoPmMn1Eb70KtwhDjVBW+ie+mI/5n3e91KFIyaueVr3dfLsa0WGo9Mzwtk8mlXub6s3oGnIqKJU1DCnWQ/wsgp9fBkhL5wnoQvk+uzQvbi9RJguNU19/MYvug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bXN/5/mRv4fjC+K80bFtJE56iMkzBA3d2PptdTBBuaw=;
 b=CosSXLIaQNmPi1Pe/L7U+qoyBN2Sz2aDbIyUu5V9e9mvgfWTymLNtXmFXrApOC+Aic+whwzRCduVxmOKRYOIzxBExrb1MSTccfJjNTo9PuppLsgSlavztMRpGAJYQj0yLoDnOWFKyfFN0IV7k2oTidFdW/KY3v07pCLVa2Bd39QpZ9ObDTQwQzIhpg/cFDa0xH8xh55mR3rM19DZtD9HghZZTUwj1g8cBEIsbSQBfCqafgRKywF4+PS5zUkjVR9uUulaXg/7F/lHWuydl1DgGbW+lZdHo0n4dbdV1yKtvw/C4pKeDIsx0wl5HeuWbcWYs6JvbNqcziZsRopl763X+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bXN/5/mRv4fjC+K80bFtJE56iMkzBA3d2PptdTBBuaw=;
 b=kP0PMmqtQ9re9Gv7RcCj8h5kaxfdycslBgArPm7drunjx9SLETdjXo42noSLraxBPD1nRYsMmrnqsI8iPjucWZ/DdAW49RY3CYu2JlY5ggsTELNJycj0YQcmZduVzoVY/batwXCoJy/G2UkqTNVYZ7rWtdSvgkNMjOHxqWnWYf3COHprmcekv6R3+5chdlxeqls95O+8XcAaxxjO6Pu2bUUD6p486Qtn9ixa41bIzG85JbCA79HH1xREnEJZH12hp5KZBszFCtURlqnFVqYsYTSNYeWaa3aa4LdVnLdXVKa7p+NeyVyqPkro4xQoaKMxw7mQMUT+X4R9PDHY0n+yWg==
Received: from DM8PR02MB8121.namprd02.prod.outlook.com (2603:10b6:8:1a::12) by
 SJ0PR02MB7166.namprd02.prod.outlook.com (2603:10b6:a03:296::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.7270.35; Mon, 12 Feb 2024 15:39:07 +0000
Received: from DM8PR02MB8121.namprd02.prod.outlook.com
 ([fe80::2a41:7c5e:a9c8:4f97]) by DM8PR02MB8121.namprd02.prod.outlook.com
 ([fe80::2a41:7c5e:a9c8:4f97%4]) with mapi id 15.20.7270.036; Mon, 12 Feb 2024
 15:39:06 +0000
From: Simon Rowe <simon.rowe@nutanix.com>
To: Daniel Kiper <dkiper@net-space.pl>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: Proposal: disaggregated kernel parameters for Linux
Thread-Topic: Proposal: disaggregated kernel parameters for Linux
Thread-Index: AQHaVb3nC6bMgDp1sE6uEzD42Am9ELEA0rmAgAYTDlk=
Date: Mon, 12 Feb 2024 15:39:06 +0000
Message-ID: <DM8PR02MB8121C3B6B4D8244A3AE45D2893482@DM8PR02MB8121.namprd02.prod.outlook.com>
References: <DM8PR02MB81213099379C2829D48782AB93422@DM8PR02MB8121.namprd02.prod.outlook.com>
 <20240208184619.fdxykz5wy4jlxbtj@tomti.i.net-space.pl>
In-Reply-To: <20240208184619.fdxykz5wy4jlxbtj@tomti.i.net-space.pl>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM8PR02MB8121:EE_|SJ0PR02MB7166:EE_
x-ms-office365-filtering-correlation-id: f794bf8b-d902-46c7-445c-08dc2be0bfc1
x-proofpoint-crosstenant: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: ND8g+FRSOIAC8jqgpoiSM4cqTCWvx4Rx0XXiFVAoJ2nWs3C0D2DODwY1RScWkRmxNY8OJqegfpHnZ07afV3XCFU4RM2rq8f/GQ6KbAdUmPdQkjOl1L1jbS5fYwFUkxInPCxhuQ4VHUlfVsdk3D4muVSzFqKYbsrPO7j6JRVCVsCDYEIPwInJVF5SGAALWbwxES671dJGV0ITAz5o5umu+TmVTIqOVARsrHZTpSINJsVeDwhI/oAkh7D3PFYPBOGT1hmqjqWG3baOexDuzZpEkUYtci3m0Dxc30lEGIv+8QuweKy3USnK68FRcoxEpURvv/ZP2iGJF8noAVRkGOzRz8etgBMPOPBgYtBVJGRXUblxDKk+Gv/4YOmfqGUEEcydYAPXF8QsFYJZ8c7h/Dlq5t127JpOQ24B8i2CkkGAaX1WQ4qSSUYJDjT/Zzp3u8mAJHEaV+DwuSw0czTT8pYuwTfJIMa6kiiB8PlS+h809XhWwnr3S3rbegzjWQ5Cb732RqJSWjRXdkCsp9uraBP6Yy04EqcrIU/KBb7XtHVsJ8s6IC4zDkGJNk87x+mRYRwjw9jdk5liLHnIyFXpW9/0YYFfmdSBTn5GL087edMlGwN1aK1cjOACr5ilHjzlSNcgPp9hW43ErfA853VOe1O4fQ==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM8PR02MB8121.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(376002)(136003)(396003)(39860400002)(346002)(230922051799003)(64100799003)(1800799012)(451199024)(186009)(55016003)(3613699003)(38070700009)(6506007)(9686003)(7696005)(33656002)(44832011)(2906002)(4744005)(5660300002)(66946007)(86362001)(76116006)(122000001)(38100700002)(478600001)(53546011)(71200400001)(316002)(6916009)(52536014)(4326008)(64756008)(66446008)(66476007)(66556008)(8676002)(8936002)(41300700001)(26005);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?9w8nszgE/kEdbJUXc+Wkz/zVKnXANG+dBWMoarpU1w9yB0hOEiV2XZ2hk41g?=
 =?us-ascii?Q?S8OXjcz2qlUwEyOf500DvSEk6bAoxMEstHJhuKHGW/P5XsmMhDYKOxkxSL67?=
 =?us-ascii?Q?yAjbR6CLI60647sL8OTK+xftx7P3MViyrHulWVPhrALMy+EsfrVkwOvwYeYW?=
 =?us-ascii?Q?jtrw1aRcbp0QBSy+3BGvV/i5MRGSJ1pyKutYfhm1ft0/IgNou50IUaK6i+PD?=
 =?us-ascii?Q?gzj4WDrbyLEpNEriGfkplD8MZB4zO+7jX45JtTraWh4ZIcPrOwmgFqC2nazv?=
 =?us-ascii?Q?/Qoe0YKvG1TnJOky5TDmNcN7BI8y12ajxrFVO1D9DDt1OuW+JsbbTm+yA6XE?=
 =?us-ascii?Q?omc93TyxwbkLDQdWElKBqYTbpFCoqZTTCC0tjWldHYBJqILfeWtZfBDNQOtI?=
 =?us-ascii?Q?yXFdzPXsKQEuWCEDAOha5mgadjx1hX0eAYTIjHJGlw5MUjO5TByx93dO3rrU?=
 =?us-ascii?Q?l7ODPI/Y6k1KcElAvZ+F9DBRIjX2HT7ZScgjAeQKItlgxhoVAEBPU1i6bjAJ?=
 =?us-ascii?Q?tnUs2PZ7/VzLR3bj3QCJU3uJLiVYES/4ybGmmtMbex0m0yD5pFd3Lz1sxrfY?=
 =?us-ascii?Q?uZCzUSh7+TQU5TQJSVPxJGcaBjjKmDQPrzkBkSuV22ibBjVIFK44I3yrkqME?=
 =?us-ascii?Q?XqH7hT/QY6R4/VIkwWYUYZYuHR/yJcmkSbIIb5beOsxIHjjh1Ol5HH2NNcpE?=
 =?us-ascii?Q?yHXixZoNZs+I1qNZgv4hnc5E4whZp3sB9EGG8zxkNllSAEGpgk19UqNfdJMh?=
 =?us-ascii?Q?1LvpDp2nALorVBt7K+jnqX5gWbMMwg2T2ewACZGcgrXfaxWXcyMm+11yG0YU?=
 =?us-ascii?Q?cf196miDUjImua4nxL/h01VJCYIyKwJ2O6w3eae6Ke/nHBYkvkbesSnCgsZs?=
 =?us-ascii?Q?IcV+fSZOG7LPX6LXOF7Q6dvVkbpuuNuFgGTGFxAyEtUhhbx1Z86no7wmUll0?=
 =?us-ascii?Q?EjN+hb9r0rwkWQ1dONvRXIT04zRGgBqsUoBswW3N8uf/I9gLl+wXznoFVShk?=
 =?us-ascii?Q?bWfLGVT0+3O3K0mfZE/RDaJTlpOQF625heuyAsETGAmhkBZylJDrQt8+uZF5?=
 =?us-ascii?Q?NCuo1JUkhGSlaVrIoRLIuIyiObmAp6FRnzqWdZYqmp8pBUzepVuMuaP3ZjK7?=
 =?us-ascii?Q?9ORwypdoP12gUsFQiYXnuqJT7DxYKKsX94OKPB8G1HaGVtIDZZhd5hEuAFau?=
 =?us-ascii?Q?QHkCnEdhOZPXoNUvAXw9SFHApesqgwruSho90/o4R74ZDZlqIncT139pW5TM?=
 =?us-ascii?Q?tVl9hSBxOqihHj5L8IE1I+yqjWNw5X5oLugksonfOYGglldKl7SeZVDRplQ3?=
 =?us-ascii?Q?4X/ten9+tLPetlADZ8HvrCo1ssBuq9Qr6t2tb+2ZtIxLkipSdk7ZYDnXrrd6?=
 =?us-ascii?Q?iqs2dduZVq4evAeZglp/Sz8xXP3k7b48IZ04EVclqrnkmM3xAwDdqpVN+IKU?=
 =?us-ascii?Q?KQeSwlCn/j2Fe9Il+xx9O4nD0Dlag7Rh0fI/52r/sPmEJDdMeFYzqAqMIoqg?=
 =?us-ascii?Q?7v6cdent70WEFr2dJsIuVUDlg5tmPdCRLC2keW+Ow81ZnfGubPXk2+uA2Xu8?=
 =?us-ascii?Q?yV0MVaAugec5EupXKiqJWEGKaM+RAkAwJvv96SaCRdBHeiJ28TrOqtZY1W+R?=
 =?us-ascii?Q?lw=3D=3D?=
MIME-Version: 1.0
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM8PR02MB8121.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f794bf8b-d902-46c7-445c-08dc2be0bfc1
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Feb 2024 15:39:06.9135 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DLYUfcQcaq5PvLcdfIuSnltMywljUQ1oHQmn6noB0cDmEaNooEPF4PfU8rw/bZ2jbNL5xdRV8lbsUramoOXOTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB7166
X-Proofpoint-GUID: Ku_ys7f27sobV6YvHiYcXH8PLnjG4799
X-Proofpoint-ORIG-GUID: Ku_ys7f27sobV6YvHiYcXH8PLnjG4799
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-02-12_12,2024-02-12_03,2023-05-22_02
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=simon.rowe@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.774,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============6177460851572267699=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6177460851572267699==
Content-Language: en-GB
Content-Type: multipart/alternative;
	boundary="_000_DM8PR02MB8121C3B6B4D8244A3AE45D2893482DM8PR02MB8121namp_"

--_000_DM8PR02MB8121C3B6B4D8244A3AE45D2893482DM8PR02MB8121namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

On 08/02/2024, 18:46, "Daniel Kiper" <dkiper@net-space.pl> wrote:
>
> Looks interesting. Though I think this could also be applied to other
> kernels/Xen/... Did you think how this could interact with the Boot
> Loader Specification (BLS) [1] too? It is not yet implemented in the
> GRUB but I hope we will get it in the following months...

I've very little knowledge of BLS (I've only come across it while trying to=
 navigate through the 10_linux script). As far as I can see the only differ=
ence would be that the generated kernel parameters would need to be written=
 to an `options` line rather than appended to the `linux` line.

Regards
Simon

--_000_DM8PR02MB8121C3B6B4D8244A3AE45D2893482DM8PR02MB8121namp_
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
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	font-size:10.0pt;
	font-family:"Calibri",sans-serif;}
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
<body lang=3D"EN-GB" link=3D"blue" vlink=3D"purple" style=3D"word-wrap:brea=
k-word">
<div class=3D"WordSection1">
<div id=3D"mail-editor-reference-message-container">
<div>
<div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">On 08/02/2024, 18:4=
6, &quot;Daniel Kiper&quot; &lt;dkiper@net-space.pl&gt; wrote:<o:p></o:p></=
span></p>
</div>
<div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">&gt;<br>
&gt; Looks interesting. Though I think this could also be applied to other<=
br>
&gt; kernels/Xen/... Did you think how this could interact with the Boot<br=
>
&gt; Loader Specification (BLS) [1] too? It is not yet implemented in the<b=
r>
&gt; GRUB but I hope we will get it in the following months...<br>
<br>
<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">I've very little kn=
owledge of BLS (I've only come across it while trying to navigate through t=
he 10_linux script). As far as I can see the only difference would be that =
the generated kernel parameters would
 need to be written to an `options` line rather than appended to the `linux=
` line.
<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt"><o:p>&nbsp;</o:p></=
span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Regards<br>
Simon<o:p></o:p></span></p>
</div>
</div>
</div>
</div>
</body>
</html>

--_000_DM8PR02MB8121C3B6B4D8244A3AE45D2893482DM8PR02MB8121namp_--


--===============6177460851572267699==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6177460851572267699==--

