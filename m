Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5CFF9C5B552
	for <grub-devel@archiver.kernel.org>; Tue,  3 Jun 2025 19:59:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uMXn1-0002ya-BO; Tue, 03 Jun 2025 15:59:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1uMXmy-0002vS-VH
 for grub-devel@gnu.org; Tue, 03 Jun 2025 15:59:12 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1uMXmt-0000tm-SN
 for grub-devel@gnu.org; Tue, 03 Jun 2025 15:59:12 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 553HY1dK020072;
 Tue, 3 Jun 2025 19:59:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=Y0+VL5IOvIKU64LNo+tzjQmUDHqsE4DQ8JtoyQuUO1o=; b=
 bu7zybLgoFY6HDtGQw2XWnEETWv16zpw0xGfyANesjd2V6sBV4WPriMUmBKy5uU2
 0x6Ijm2XSZw6Y+9exQxdTD3wyLCyHLiRJCBtldHngYcrjT3h1zE0tMTcmTT519j8
 1Kk3anFOOmR/JZdGMrkaw1vCN2wqc1isSVRIzTw3lnl1XlwoPuqQKi7SqZL8qmjO
 N4E8cAvQ0dHiiiysvp5qL5nFLOFpqbMq854TLzKbEldAjRrj1PfK9yTY5WW047Nu
 WPvvOGlYNdstj5Vfa9159bgCrcI7Q24m2aCtgPtIR9ZP3p8w0tc9pYJ8nj+Vj2h5
 Lr/SHMWtPEWoTd7KXnSgOQ==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 471g8kapgm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Jun 2025 19:59:05 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 553IVrdS040698; Tue, 3 Jun 2025 19:59:04 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10on2052.outbound.protection.outlook.com [40.107.93.52])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 46yr7a4b0x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 03 Jun 2025 19:59:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QDAa54tdr2FHiox7Qnj0hxgf2dIKnqT+CXTG6t+egf8N1s5lQbsFL5WzWibWCKE7hAreC4xYQEfH5xOPEQg/EjtPIEF3F74o57Ny3EqvQe3PmXcZN2sCjh/rTbFIGyXSNhxK0yPFTWMDtpFYNIQbYY7l+8XVkg/NVnhTgk6gbkP1T8lN76177hzVTVmp7n8r8MCt8cqMiRoquXFrWd2MD8NxeW9UTYcnj641wxvq5kmAcrbO0n7lGNJjp6Mp/mklCA/46P9SOTKe8MsLuGl6ixrep2oHkeo+3gpERlO94X3g4Mh7AvfQ/t3H46xIGlc6y/tm643cpK1ZhB+fNfr8cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y0+VL5IOvIKU64LNo+tzjQmUDHqsE4DQ8JtoyQuUO1o=;
 b=p2m4ZusrUnwKsITCJxbIaxcjnQ6+XBM7MqdmdkNVNKDLQ6mixmiJnmOeyVIpMd7dQQdlb4M39QcmL9S2y2S1Lm/5iSwB4ZDTo2s0vCUvkv1Qi8PBjkUWr4HPEruwonfbQfnfjDSWT9Jhcgd+QYqIn46ZQi3VOe/wJUkph2//T9PPveA+R4CvgW9sqLfsr8OiOrnNgHNMHH3ayYbHcDyYAnU6PLc3F9gVP48EvF6xRmsNmk6mknpprXi/aScbPT7OPDxU8rVsdVAOv+4LGbb7f1RP3yaAh86zKc1FmdTQZifZ1EhPig8DR83Y4T8e78xvH/yHyCQ7++b8AAju+DXT8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y0+VL5IOvIKU64LNo+tzjQmUDHqsE4DQ8JtoyQuUO1o=;
 b=leYa73h+4qDjjKhazBZInqEoxwecy45pExAIvOXzCiWB6a8o2LnpsZ6kp2pyVSmQdhuqC+Y13aY09pA/h0CMUsPrk8/AVU1slrVFjALsmCyGJSNineeta8jhDQDQrrJZjIdp3TTU81X8hwBOdCA0HE7c09WHDdlrYV/UQxUTCbY=
Received: from CH3PR10MB6834.namprd10.prod.outlook.com (2603:10b6:610:14a::11)
 by DM3PPF5F5663669.namprd10.prod.outlook.com (2603:10b6:f:fc00::c2b)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8792.33; Tue, 3 Jun
 2025 19:59:01 +0000
Received: from CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672]) by CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672%3]) with mapi id 15.20.8813.018; Tue, 3 Jun 2025
 19:59:00 +0000
To: Avnish Chouhan <avnish@linux.ibm.com>
Subject: [External] : Re: [PATCH v4 4/4] blsuki: Add uki command to load
 Unified Kernel Image entries
Thread-Topic: [External] : Re: [PATCH v4 4/4] blsuki: Add uki command to load
 Unified Kernel Image entries
Thread-Index: AQHb0S7B8WQqiXdNGkWT08IxTE2SVrPx3rhA
Date: Tue, 3 Jun 2025 19:59:00 +0000
Message-ID: <CH3PR10MB68349D8E69396D2FB752345CBC6DA@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <mailman.2987.1747831921.3741.grub-devel@gnu.org>
 <66db7b0a6a30af80ec3b36f5b3339aac@linux.ibm.com>
In-Reply-To: <66db7b0a6a30af80ec3b36f5b3339aac@linux.ibm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6834:EE_|DM3PPF5F5663669:EE_
x-ms-office365-filtering-correlation-id: 3e41f461-56ab-4041-2eb0-08dda2d9157c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0; ARA:13230040|1800799024|376014|366016|38070700018;
x-microsoft-antispam-message-info: =?us-ascii?Q?A2GBO/5kllEwdazh7JZTyzrpt62iV5xA2y7bB3oGA+umSZ82UVPf1uMolsP1?=
 =?us-ascii?Q?S+L4+p2cEMhKuWpgXlxjcCN2FqGg1KCsrPHjd7Bh8VmWH6l2HKioCrJ/pFXG?=
 =?us-ascii?Q?+b+/5i3AU/o9HEGC6Y8bfuq+Rau75ZshutJkevMvmeusHOUirzuiAkmCpI4F?=
 =?us-ascii?Q?/yZzU4jQ/grALwq59qILhKY26g8CmLLfkcS6fXqYlut7DVApsUwbrRZgSyEK?=
 =?us-ascii?Q?FsPHVFbt3hNV6UOowfBrRLfFGxa77DV5lHUiORSJbBddZFOF+smWpIjzgdLI?=
 =?us-ascii?Q?ko6G1JSMcjdl+z0zI37MEUQangvxXDxW/bP52epu++/qBZZQTUA7++zh2rwI?=
 =?us-ascii?Q?iP5aSDZQNZBw+Zx37O4JezGp5I/9E1Nbb0ATRCduBMr2Y7j/rYHR18J/lUcj?=
 =?us-ascii?Q?+ERs6LBh1K2ZN2jQ6vlEw5qG/lh0zBGNmt1cxvugH+xA5G8DBOyy9saWDajJ?=
 =?us-ascii?Q?xeqytz2plhks0OB0v8zxNyaA56jIHqyUMU46S5c142haO3a6DbKbY50Sm1gy?=
 =?us-ascii?Q?PfsGoBaf60bGHd3kxA1i6SSI1weXafCniwNoAbR6fusAm/dnzGy1YAoWibBn?=
 =?us-ascii?Q?wz3u5ikLxBJ2mb0l/SFTcIJQvwOmqQVDMtBpXDxHy2d7YaPSYy3iG02qwUOo?=
 =?us-ascii?Q?CNhhPZA1utgqWlY58k07a0CZw+RpGt9jHbswhtBVMS0o6Woi0sdPd8TlR8Jc?=
 =?us-ascii?Q?W7I7eYUcGAMAIDPr1ppUm9wKDim5IwIwuZ+SHtRBI8jmZ18JWCb7gQ4N12D2?=
 =?us-ascii?Q?HUq6m9y3IZnX1f38wOBJ65ESfbh1VBpMSoC362uXvwlXee2a7YhEFiEKoRBz?=
 =?us-ascii?Q?348t/g4GE9kXJr1DP59Zl17W7GRS434h+mOkAYMrjp0VmwJoUj9Tt8EnkAhS?=
 =?us-ascii?Q?yEEquec+v8H3nuCAUdsFTNtPgZhWM0kIjjyOJ+rbEzwN7Iksqrzffvkhm9Va?=
 =?us-ascii?Q?sSUsu5zzRnyzLaYoghohjoRjqag3KHkJ92ifXEQAFtTtC7LuglAT2FJGzsow?=
 =?us-ascii?Q?6jXH+WBJU0lZG1qCauo40SshyA0pNzHUgE3GEqmEEiH39J/5hECaFdrfov4+?=
 =?us-ascii?Q?r54ATHRD29yU24AXk4jLCDf7mrd31IgvT60znFhbsTY1HTkJz1xD7DmKvm6q?=
 =?us-ascii?Q?tqxJq6ddvb3RMNtq8ogZn2ctZhtS9Vb07aVRmWegVhPzoxlzfBqv6qdrBldp?=
 =?us-ascii?Q?eSYjWkG3pt/XIPABgYfG28q0E4hP/WPAxWXwQ1DxL02UUonCvr4l4A+kdVf0?=
 =?us-ascii?Q?1Q/5lXrJJRF4rmk71Eb1zoyqulsB5oGTZhxpNeqqMdcifYtMZkGhu0e075PC?=
 =?us-ascii?Q?zohjenos6wsffDvfoiXE5zhEuncMHMvzLPUeR5vRbvH/d834EUcc6TBtqu3j?=
 =?us-ascii?Q?BEDfMbUA30XPBFpQmOEhrIRDUY0M+e4X6tXAZDv+SdYXhFZ6gDhFOY0x7L4W?=
 =?us-ascii?Q?VTTKKYcNxis=3D?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6834.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(38070700018); DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?mXdWvJSejivJ4IHCCS6Bq3FevtCZXXbv17GsMwXi/kRh5NOLnVDo7G067o1/?=
 =?us-ascii?Q?A03Xb/FVnrFQbJweKKE06/HIaGTD+pg9n7G4ya51JP4DjLOORrjgFNMShlbb?=
 =?us-ascii?Q?9PPwXcReGOHkLDiPyzULyx6MUwdK41kP7fxnEkM5ebh1XRKE1ffpt32LV8OO?=
 =?us-ascii?Q?oWMJeJfNLjr27C4rVush0XaUNOTk4mQHc805Z64dBB6Hg5HKw7G4xYfV48jC?=
 =?us-ascii?Q?lXr/vyxA7+i0WOXuLqQdoUYkd9ck6V018sRCcytzrDCB3+aBXazO3kyuHlrt?=
 =?us-ascii?Q?JccCxo7VVnjaKFF4zuFcbT91l80yyM9kRw/f0ifyPopFF+F6AkqW1nAYVpYz?=
 =?us-ascii?Q?d+0SdNKZSM6m6Q45fDbzkIyOE9ZSwp5P1NRsQ5oPcAv6dTxGAu8ytjIJPzyi?=
 =?us-ascii?Q?wQg+5L92N9po0/Yz4aSURg3g1QlLZpnkAwlQxNZUP5xxey/XR5qILHW51SbN?=
 =?us-ascii?Q?Z835/j4ipO9vxGI3vZjyhPc+Ai7oFWrOZR2MY90xF7xDaSqWvNHefl+2lDZB?=
 =?us-ascii?Q?KMHZoycujsr1D098NfBGKGFJIR/5NY+aO5Z3P1lrR2+BMD8gq8ifNmTuBcEg?=
 =?us-ascii?Q?NT3QwjDOXcr9by5BCbWGLns2+w2riFOt91TQ/RPOiOM8jhpzwbLIOWWVCOtB?=
 =?us-ascii?Q?ldTG5cSWS9yxGnAguMUCaWPpIaF7mq/UxkMlwrMxUcPPqG5Pxm3XuVlR4Z+y?=
 =?us-ascii?Q?uJId4J52f2L8g35jEcUS11vTp6CD/V0bQ99TApUty16aX2oIJCiH52l5Iu8n?=
 =?us-ascii?Q?v0JTc6rqOpncLEAgzLnroIm92hEyiKsVKih8Ki2tdxLUWwMCUDkYRacoSpdr?=
 =?us-ascii?Q?7i5fAqtPiGZdYzl1qMlbS300S6iBaaDNMc4mvAz18X9HGGT2W3pAeRyzBMgO?=
 =?us-ascii?Q?2/lkrK1PG/MNY6KUs5wgLlOQ2b+oaOohHtPx15z2HVZhkYMJN+CK//UhHsXD?=
 =?us-ascii?Q?kTUR66MfCMCqti0MgG8Cj5N8U1PIMEra//+2FI5z3Afi16ZECpLkwimSe6yz?=
 =?us-ascii?Q?d8S6WEt9IuUqeaceMqdGEZRQKPwF7xQyhGeWFB8VqGPG7gfSZ9bOJUdvgc+/?=
 =?us-ascii?Q?Rah1AeZjZonW99Okdv4EIcsfteA9DTRLKsft2SFvO+qXafSj+CT/T4g41tsJ?=
 =?us-ascii?Q?Bk6HHn/+2MBd2mgG+DW/dIf4X9ZXdNEyDH9Pr+GnBOIefZ2haOKICG2VyP2p?=
 =?us-ascii?Q?drhgSobNUc6p6lZXuqCOCuYEssXMlm5junPze2uoI2iuVVGAGMqbSajjfmjU?=
 =?us-ascii?Q?kX3HsK2yCC2wwn/LUfkm1UYJ3oqTx3ZYNCIrRY/cIHdhPJlAcaT8pvOxZago?=
 =?us-ascii?Q?gxLoUo1d+DuvhMeqnyxmLXB/5VQGuehspkuUJEN3mkkXHxXosysYiVGJbJrO?=
 =?us-ascii?Q?V3jeIOZMB5+7d9IYd3WnS9ahuQTAZoDUc36wjSVMmd7vXkw+/6aO/vAJbJ4w?=
 =?us-ascii?Q?b+0zKBBSlo5XM+ekDJD4gsHj1J2NtB1lreyC2L2aG/SapmQEBMcSQQGW8ZKY?=
 =?us-ascii?Q?cc4sIy3FDOiKxbHvgBVl2HspHpx1/i/LZIicol9oHkJb34rH82u+1a7Q2e11?=
 =?us-ascii?Q?glooEHayTOz8yI7KOs+jWcqzzbczv18C65ZzdwwC?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: lND38/tNPM8G8uR7bb73i7xWxW0E00GpjYE2HsfWPEaURVFohFmf8boarlDdVtT/obPjdUb2F4uTF9uVS/xfbtMIzZjf0OZzkQyE9f1YjhFBQko8FQgSHBI6aFqbg8JU+vRNLK9YvLxjBSvze9RV+PL5E6dNDqhAttmtBw/6Fjl3cL5qCBgQcwJeNI44PqAUi8/HuatDN4ALJF+1dcqN8aIuThFAEF3Y+TGJerLjVXWr93IWwN+M4S6Jq14gO1mfrnYgBqDUQCyvs9aPkJ0slyTGsrWkNtu3KIVT4mLLLwqDnbZARvMqrP1fyEIPGztIBzmkfglBeJnnz0iTtnmz3L4ItvQAQPHkh8ZNDqm3Y+y3NkxX2VhyTM+LHCn/QQDu+U6PS6FlxxgKjmdMlIhCSdFRhai5SHso/Hy9JqA934OAiRgEF9xc93lnKrb4y+JsdkwVKmP5rzmOoNwq/Fnlt2KQ/oy6v01OqYeGx05b0MkbB5HI0biT4b0KZVXl3RAOhlYdKh74qkHaMYWn1q3bkrYc3cesE1YPxOAin92ZF++55qkSO28IrH/84SgLNV4TVrKi9j1UDVD1xkiDe5uJK/Jx8TNemySBEgWOH9kOW5M=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e41f461-56ab-4041-2eb0-08dda2d9157c
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Jun 2025 19:59:00.7929 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uCHUssHl88iecNjdSO3pj8Y+WpstI5YgN2oKkwoJQthjbp1OBmax2qW7eoix0UZuYDFpCIi/Biwmgt9mPJpwRw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF5F5663669
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-03_03,2025-06-02_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 adultscore=0 malwarescore=0
 phishscore=0 mlxscore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506030174
X-Proofpoint-GUID: ZqIhIcQ0Vih5dkIVAM5EkNARfSXvYpQO
X-Proofpoint-ORIG-GUID: ZqIhIcQ0Vih5dkIVAM5EkNARfSXvYpQO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjAzMDE3NCBTYWx0ZWRfX8bpUQJAhsIe5
 5GqEXJDVFJI47p87R22S78VpSITEYg1jwcnCkSFhmjTVtwTwewgZ9B8iEK5ahcZ3X5j8yq7x7eu
 w0njXe8a/8fx9aUxwPgmd8r1S0XeW9h1BM20FVoOPP2NrIzuwTSyHU60hwHPB9BLBC4ZW90n5Gl
 2VV/BVC1JVPUK6B9SO7TtR70Mw8WPmSIh+uEO1ytk64xKe7H2b9vEz4b4r2p08VUmHXeHZ+Gnx5
 3jB+p0vC4XTHleMyBoBxptj/fcxCRWJADC2srwQJ6G4E8XYDb8MVHjFTHyGM3VUON0xht2TeV9L
 B47/Ca7AVq4MJp8yy5ESpn8bBbXo2nI/ywqMlx4jXIw3V2AnGnlnIP62Y/HKNZVK/BCTTmSP/ou
 PYPtpMiHBVU+eJqdORQl4r0qwwjfLjNLra/yLjsywBFNeVoRU2Q9C55kDV2Al882L/53gN1a
X-Authority-Analysis: v=2.4 cv=FM4bx/os c=1 sm=1 tr=0 ts=683f5409 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=6IFa9wvqVegA:10 a=GoEa3M9JfhUA:10
 a=uherdBYGAAAA:8 a=nv23E9fyAAAA:8 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=mDV3o1hIAAAA:8 a=KKAkSRfTAAAA:8 a=DfNHnWVPAAAA:8 a=20KFwNOVAAAA:8
 a=xNf9USuDAAAA:8 a=pGLkceISAAAA:8
 a=61vocsxq_ybBZRbwd04A:9 a=CjuIK1q_8ugA:10 a=ehkDpipTsgk7cDPTKqUC:22
 a=cvBusfyB2V15izCimMoJ:22 a=rjTVMONInIDnV1a_A2c_:22 cc=ntf awl=host:13206
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>,
 "grub-devel@gnu.org" <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBNYXkgMzAsIDIwMjUgYXQgMjo0NyBBTSwgQXZuaXNoIENob3VoYW4gPGF2bmlzaEBs
aW51eC5pYm0uY29tPiB3cm90ZToKPiA+IE1lc3NhZ2U6IDEKPiA+IERhdGU6IFdlZCwgMjEgTWF5
IDIwMjUgMTI6NTE6MjYgKzAwMDAKPiA+IEZyb206IEFsZWMgQnJvd24gPGFsZWMuci5icm93bkBv
cmFjbGUuY29tPgo+ID4gVG86IGdydWItZGV2ZWxAZ251Lm9yZwo+ID4gQ2M6IGNocmlzdG9waGVy
Lm9iYmFyZEBsaW5hcm8ub3JnLCBkYW5pZWwua2lwZXJAb3JhY2xlLmNvbSwKPiA+IAlqYW4uc2V0
amVlaWxlcnNAb3JhY2xlLmNvbSwgYWxlYy5yLmJyb3duQG9yYWNsZS5jb20sCj4gPiAJbWF0ZS5r
dWtyaUBjYW5vbmljYWwuY29tLCBwam9uZXNAcmVkaGF0LmNvbSwKPiA+IAlyb3NzLnBoaWxpcHNv
bkBvcmFjbGUuY29tLCA5M3NhbUBkZWJpYW4ub3JnLCBwaGNvZGVyQGdtYWlsLmNvbQo+ID4gU3Vi
amVjdDogW1BBVENIIHY0IDQvNF0gYmxzdWtpOiBBZGQgdWtpIGNvbW1hbmQgdG8gbG9hZCBVbmlm
aWVkIEtlcm5lbAo+ID4gCUltYWdlIGVudHJpZXMKPiA+IE1lc3NhZ2UtSUQ6IDwyMDI1MDUyMTEy
NTEyNi4zOTI4MzUwLTUtYWxlYy5yLmJyb3duQG9yYWNsZS5jb20+Cj4gPgo+ID4gQSBVbmlmaWVk
IEtlcm5lbCBJbWFnZSBpcyBhIHNpbmdsZSBVRUZJIFBFIGZpbGUgdGhhdCBjb21iaW5lcyBhIFVF
RkkKPiA+IGJvb3Qgc3R1YiwgYSBMaW51eCBrZXJuZWwgaW1hZ2UsIGFuIGluaXRyZCwgYW5kIGZ1
cnRoZXIgcmVzb3VyY2VzLiBUaGUKPiA+IHVraSBjb21tYW5kIHdpbGwgbG9jYXRlIHdoZXJlIHRo
ZSBVS0kgZmlsZSBpcyBhbmQgY3JlYXRlIGEgR1JVQiBtZW51Cj4gPiBlbnRyeSB0byBsb2FkIGl0
Lgo+ID4KPiA+IFRoZSBVbmlmaWVkIEtlcm5lbCBJbWFnZSBTcGVjaWZpY2F0aW9uOgo+ID4gaHR0
cHM6Ly91cmxkZWZlbnNlLmNvbS92My9fX2h0dHBzOi8vdWFwaS1ncm91cC5vcmcvc3BlY2lmaWNh
dGlvbnMvc3BlYwo+ID4gcy91bmlmaWVkX2tlcm5lbF9pbWFnZS9fXzshIUFDV1Y1TjlNMlJWOTlo
USFNTGNDUXlraUZOZW5wMTZTWDAyM2dldld2UAo+ID4gNHBFVENWcUFPcTk2RjkwajdpNkhUVFhv
ZVVaQVZTR09HYzJyY0xYUVdFRXdYWm1GMDJNLVcxeG1vWCQKPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5
OiBBbGVjIEJyb3duIDxhbGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4KPiA+IC0tLQo+ID4gIGRvY3Mv
Z3J1Yi50ZXhpICAgICAgICAgICAgICB8ICAzMyArKysKPiA+ICBncnViLWNvcmUvY29tbWFuZHMv
YmxzdWtpLmMgfCA0NjMgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tCj4gPiAg
aW5jbHVkZS9ncnViL21lbnUuaCAgICAgICAgIHwgICAyICsKPiA+ICAzIGZpbGVzIGNoYW5nZWQs
IDQ2MyBpbnNlcnRpb25zKCspLCAzNSBkZWxldGlvbnMoLSkKPiA+Cj4gLgo+IC4KPiAuCj4gPgo+
ID4gKy8qCj4gPiArICogVGhpcyBmdW5jdGlvbiBzZWFyY2hlcyBmb3IgdGhlIC5jbWRsaW5lLCAu
b3NyZWwsIGFuZCAubGludXgKPiA+IHNlY3Rpb25zIG9mIGEKPiA+ICsgKiBVS0kuIFdlIG9ubHkg
bmVlZCB0byBzdG9yZSB0aGUgZGF0YSBmb3IgdGhlIC5jbWRsaW5lIGFuZCAub3NyZWwKPiA+IHNl
Y3Rpb25zLAo+ID4gKyAqIGJ1dCB3ZSBhbHNvIG5lZWQgdG8gdmVyaWZ5IHRoYXQgdGhlIC5saW51
eCBzZWN0aW9uIGV4aXN0cy4KPiA+ICsgKi8KPiA+ICsjaWZkZWYgR1JVQl9NQUNISU5FX0VGSQo+
ID4gK3N0YXRpYyBncnViX2Vycl90Cj4gPiArdWtpX3BhcnNlX2tleXZhbHMgKGdydWJfZmlsZV90
IGYsIGdydWJfYmxzdWtpX2VudHJ5X3QgKmVudHJ5KSB7Cj4gLgo+IC4KPiAuCj4gPiArCj4gPiAr
ICBmb3IgKGludCBpID0gMDsgaSA8IGNvZmZfaGVhZGVyLT5udW1fc2VjdGlvbnM7IGkrKykKPiA+
ICsgICAgewo+ID4gKyAgICAgIGtleSA9IE5VTEw7Cj4gPiArICAgICAgdmFsID0gTlVMTDsKPiA+
ICsgICAgICBzZWN0aW9uID0gZ3J1Yl96YWxsb2MgKHNpemVvZiAoKnNlY3Rpb24pKTsKPiA+ICsg
ICAgICBpZiAoc2VjdGlvbiA9PSBOVUxMKQo+ID4gKwl7Cj4gPiArCSAgZXJyID0gZ3J1Yl9lcnJu
bzsKPiA+ICsJICBnb3RvIGZpbmlzaDsKPiA+ICsJfQo+ID4gKwo+ID4gKyAgICAgIGlmIChncnVi
X2ZpbGVfc2VlayAoZiwgc2VjdGlvbl9vZmZzZXQpID09IChncnViX29mZl90KSAtMSB8fAo+ID4g
KyAgICAgICAgICBncnViX2ZpbGVfcmVhZCAoZiwgc2VjdGlvbiwgc2l6ZW9mICgqc2VjdGlvbikp
ICE9IHNpemVvZgo+ID4gKCpzZWN0aW9uKSkKPiA+ICsJewo+ID4gKwkgIGVyciA9IGdydWJfZXJy
b3IgKEdSVUJfRVJSX0ZJTEVfUkVBRF9FUlJPUiwgImZhaWxlZCB0byByZWFkCj4gPiBzZWN0aW9u
IGhlYWRlciIpOwo+ID4gKwkgIGdvdG8gZmluaXNoOwo+ID4gKwl9Cj4gPiArCj4gPiArICAgICAg
a2V5ID0gZ3J1Yl9zdHJuZHVwIChzZWN0aW9uLT5uYW1lLCA4KTsKPiA+ICsgICAgICBpZiAoa2V5
ID09IE5VTEwpCj4gPiArCXsKPiA+ICsJICBlcnIgPSBncnViX2Vycm5vOwo+ID4gKwkgIGdvdG8g
ZmluaXNoOwo+ID4gKwl9Cj4gPiArCj4gPiArICAgICAgZm9yIChpbnQgaiA9IDA7IHRhcmdldFtq
XSAhPSBOVUxMOyBqKyspCj4gPiArCXsKPiA+ICsJICBpZiAoZ3J1Yl9zdHJjbXAgKGtleSwgdGFy
Z2V0W2pdKSA9PSAwKQo+ID4gKwkgICAgewo+ID4gKwkgICAgICAvKgo+ID4gKwkgICAgICAgKiBX
ZSBkb24ndCBuZWVkIHRvIHJlYWQgdGhlIGNvbnRlbnRzIG9mIHRoZSAubGludXggUEUKPiA+ICtz
ZWN0aW9uLAo+ID4gYnV0IHdlCj4gPiArCSAgICAgICAqIHNob3VsZCB2ZXJpZnkgdGhhdCB0aGUg
c2VjdGlvbiBleGlzdHMuCj4gPiArCSAgICAgICAqLwo+ID4gKwkgICAgICBpZiAoZ3J1Yl9zdHJj
bXAgKGtleSwgIi5saW51eCIpID09IDApCj4gPiArCQl7Cj4gPiArCQkgIGhhc19saW51eCA9IHRy
dWU7Cj4gPiArCQkgIGJyZWFrOwo+ID4gKwkJfQo+ID4gKwo+ID4gKwkgICAgICB2YWwgPSBncnVi
X3phbGxvYyAoc2VjdGlvbi0+cmF3X2RhdGFfc2l6ZSk7Cj4gPiArCSAgICAgIGlmICh2YWwgPT0g
TlVMTCkKPiA+ICsJCXsKPiA+ICsJCSAgZXJyID0gZ3J1Yl9lcnJubzsKPiA+ICsJCSAgZ290byBm
aW5pc2g7Cj4gPiArCQl9Cj4gPiArCj4gPiArCSAgICAgIGlmIChncnViX2ZpbGVfc2VlayAoZiwg
c2VjdGlvbi0+cmF3X2RhdGFfb2Zmc2V0KSA9PQo+ID4gKGdydWJfb2ZmX3QpIC0xIHx8Cj4gPiAr
CQkgIGdydWJfZmlsZV9yZWFkIChmLCB2YWwsIHNlY3Rpb24tPnJhd19kYXRhX3NpemUpICE9IChn
cnViX3NzaXplX3QpCj4gPiBzZWN0aW9uLT5yYXdfZGF0YV9zaXplKQo+ID4gKwkJewo+ID4gKwkJ
ICBlcnIgPSBncnViX2Vycm9yIChHUlVCX0VSUl9GSUxFX1JFQURfRVJST1IsICJmYWlsZWQgdG8g
cmVhZAo+ID4gc2VjdGlvbiIpOwo+ID4gKwkJICBnb3RvIGZpbmlzaDsKPiA+ICsJCX0KPiA+ICsK
PiA+ICsJICAgICAgZXJyID0gYmxzdWtpX2FkZF9rZXl2YWwgKGVudHJ5LCBrZXksIHZhbCk7Cj4g
PiArCSAgICAgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKPiA+ICsJCWdvdG8gZmluaXNoOwo+
ID4gKwo+ID4gKwkgICAgICBicmVhazsKPiA+ICsJICAgIH0KPiA+ICsJfQo+ID4gKwo+ID4gKyAg
ICAgIHNlY3Rpb25fb2Zmc2V0ICs9IHNpemVvZiAoKnNlY3Rpb24pOwo+ID4gKyAgICAgIGdydWJf
ZnJlZSAoc2VjdGlvbik7Cj4gPiArICAgICAgZ3J1Yl9mcmVlICh2YWwpOwo+ID4gKyAgICAgIGdy
dWJfZnJlZSAoa2V5KTsKPiA+ICsgICAgICBzZWN0aW9uID0gTlVMTDsKPiA+ICsgICAgICB2YWwg
PSBOVUxMOwo+ID4gKyAgICAgIGtleSA9IE5VTEw7Cj4gCj4gSGkgQWxlYywKPiAKPiBUaGVzZSBj
b3VwbGUgb2YgTlVMTCBzdGF0ZW1lbnRzIGFib3ZlIHNlZW1zIHJlZHVuZGFudCBhcyB5b3UgYXJl
IGRvaW5nIHRoZSBzYW1lIGluIHRoZSBzdGFydGluZyBvZgo+IHRoZSBsb29wIQo+IAoKSGkgQXZu
aXNoLAoKSSBtb3ZlZCB0aGVtIHRvIHRoZSBlbmQgb2YgdGhlIGxvb3Agc28gdGhhdCB3ZSB3b24n
dCBoYXZlIHRvIHdvcnJ5IGFib3V0IGEKZG91YmxlIGZyZWUgb25jZSB0aGUgbG9vcCBmaW5pc2hl
cyBidXQgaXQgbG9va3MgbGlrZSBJIGZvcmdvdCB0byByZW1vdmUgdGhlCk5VTEwgc3RhdGVtZW50
cyBhdCB0aGUgc3RhcnQuIEknbGwgZml4IHRoYXQuCgo+IEFuZCBpdCBzZWVtcyB0aGVyZSBhcmUg
c29tZSBpbmRlbnRhdGlvbiBpc3N1ZXMgaW4gImlmIiBjb25kaXRpb25zIGFuZCAibG9vcHMiIGlu
IG11bHRpcGxlIHBsYWNlcwo+IHdoaWNoIHByb2JhYmx5IG5lZWRzIHRvIGJlIGNoZWNrZWQvZml4
ZWQuCgpTYW1lIHRoaW5nIHdpdGggdGhlIG90aGVyIHBhdGNoZXMsIHRoZSBpbmRlbnRhdGlvbiBs
b29rcyBzdHJhbmdlIGJlY2F1c2UgdGFicwphcmUgYmVpbmcgdXNlZCBpbiBwbGFjZSBvZiA4IHNw
YWNlcyBhbmQgdGhlIGZvcm1hdHRpbmcgb2YgdGhlIHBhdGNoIGxvb2tzCnN0cmFuZ2UgYmVjYXVz
ZSBvZiBpdC4KCj4gCj4gU3VnZ2VzdGlvbiA6IEFkZGluZyBhIG5ldyBsaW5lIGFmdGVyIHRoZSBs
b29wIG9yIGEgY29uZGl0aW9uIHdvdWxkIGJlIGdvb2QhIEkgc2VlIHNvbWUgc3RhdGVtZW50cwo+
IGhhcywgc29tZSBkb2Vzbid0LgoKU3VyZSB0aGluZyEKCj4gCj4gVGhhbmsgeW91LAo+IAo+IFJl
Z2FyZHMsCj4gQXZuaXNoIENob3VoYW4KPiAKClRoYW5rcyBmb3IgbG9va2luZyBvdmVyIHRoZXNl
IHBhdGNoZXMhCgpBbGVjIEJyb3duCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
