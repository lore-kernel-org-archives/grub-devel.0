Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98A7BC021AF
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:06:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxQ-0007zg-8d; Tue, 18 Feb 2025 13:04:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRx3-0006Vw-LS
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:09 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRx0-0005Hz-W1
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:09 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMWC0021250
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=fK96kyH9oDAb2zyM/H
 ybSIvvISaXGHbKlo9RIroPgfc=; b=e04FWPIyhW541HNNzFhkejLNfFhSNAuTes
 1uUY1XzkuR/coa1i+iMnwIvcN4+fUolIVc7n+h8HaLbre13c2FQylyNYO2I0JP+b
 14QTXrsY0hlQ8SOUuSeXyrplfXtdhpxkR6wm0r46HLdHkZJX0phuifrO6ETcRNQO
 Jd1FEHuHTob0/wTDYfSc8NQSmhHTtXA3BzozIipB1Axv3IsMUym+TwP6XmvaxATP
 f33m6iSBL7Gp16GoAAlUEsCFDpQZsdHflTKwTrsrscxX7ETDMbR2x1gmrrHDVG9f
 qKUtMYgXbSnTX5apW9lAOMvIYNtVFHOTpK2QeI0LAvyl6p/1o46w==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44vw5agbv7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:05 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGbj0s038698
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:05 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2045.outbound.protection.outlook.com [104.47.66.45])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcank5n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cxzTH2INXrHSHTtYfmgDolrbSiE/ycM5RlhiczvRmsZOT9ZJExF3Bws6Ctl7zhPW1HXCkpBjAf/9Q4YKMpIZiYeWBNUG/Iiaxd+V3MAHWaWnrVKi0X17QicwJzzv/kO0PeHqHB+FQoeXb2xECjFoiDK8NRCv3YwlDXL6K3Ga3y6RZkNpi4bDCx+MqaGUIplwfrccBOoFeXRVX2RO1oupGLkWkXm0lPaajlUnTZdYYCKrSK9ypBkdPwmTSy6ia3jDFUfSQNnlIPJHaE18M2ioYgJhBpKHOIDNwnU8/SrDFGxddUk4lAUoEDw4aOJPIRiLxP8htFs5QKQxcbimTD15Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fK96kyH9oDAb2zyM/HybSIvvISaXGHbKlo9RIroPgfc=;
 b=uwz09d3t2z7+K2uWNHQjeoNOsJcsE56vvKl6fROpMxNqV1V9zRFzcM2VN5MPLkJckpQgj+oAX8Ft1Nc8Khk7RSLgxLUo61cjfrFrv5dkA99acWvw79GfAu6jXlPRyS+2EzQsamaNSNAt5LrsJaD6qZEb/IvkXTKxga86Ci/kE8Z5aXT/quVt06/RMMx+7IEnBHwUgFvJhkMFrl5T3inSuu5AmUcUHp2MdYjCnSadz3o4QuyKj/c1Yw+O1+9GYhNpu5Lj9lw/1WQ+tGuQT1TEGDTDq+ynYUl9whcXeitiY69cvFZHZ9sx87po/9PwahYBYWAPuiNqO+NnUHJEjHXvuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fK96kyH9oDAb2zyM/HybSIvvISaXGHbKlo9RIroPgfc=;
 b=mKOGZeW60iUT1HZOIZddemk3GYei2sOyZraxRZpnhNxpecrBk+mm/mMZANna4SEVN59osaXROjALQYXHUEUO71d6AaNbhvOuneKag9pDaOGA/TZYFFki4godmqNhdGicN7t7LhwQ+I/CzDn59y1tXWI+Lzl6yd0rbEh1D/PmFBM=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB5845.namprd10.prod.outlook.com (2603:10b6:510:14b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:04:02 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:04:02 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 48/73] fs/bfs: Disable under lockdown
Date: Tue, 18 Feb 2025 19:00:54 +0100
Message-Id: <20250218180119.16617-48-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA0P291CA0015.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::20) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB5845:EE_
X-MS-Office365-Filtering-Correlation-Id: 13e64a55-17ea-473c-5be3-08dd5046a055
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?Bfh5epk47ux9LeOiip86WTI2l7H6yHv+Kd4nVzVE8PLmjdy2nP+bq1diM0zz?=
 =?us-ascii?Q?QYmPUU7WrlRMPupQL6Q8Q2uQWitRgCUQ7GrmwVbNGifDHrAmUZmPx4tNBSyO?=
 =?us-ascii?Q?iIdWDSDxvYgks3oytoYajqP6C5kgXGtWhPEhbs8LRYS7VnfhGdaMmvLAmtHA?=
 =?us-ascii?Q?X58gTPvsu4pZmkX5cPHpkAqmkdBz7/p6924uS5xfzHc+vXZ20VXrNigu2w7h?=
 =?us-ascii?Q?oU3KHvEVZUB/04iKMWQ2xf0+HNY9c3Ih7UE/OolvmX4Kr+wQjgX1vwiovJ6r?=
 =?us-ascii?Q?vWbDAF5Dzn21bQi+WIf/cv3l33hLgMM12nEOgUfrVnkC5tjT0p7DhVQsxCOX?=
 =?us-ascii?Q?oufNvX0i4m14yM+dEa2Tw6iISWy7IxmCeeOlJOnvnmEl+Bq8VOkJxT8MCtEj?=
 =?us-ascii?Q?a47Y/irR9GmwmmqMuNEWczWHgXODa/tJtnv2P2KJucT5P69w+ss7yP+Qr7XI?=
 =?us-ascii?Q?dxLtnGgQ0IDRtBMbYcGMG1jgX7B2dN7ITuwA1MasoWOoaCKJI03x0YpKweyM?=
 =?us-ascii?Q?K+uouH6CfrZIy3cEDXgsCDGUamXl4WKWjTTTlVngzHqnPAV5KgSSsMNTdu2r?=
 =?us-ascii?Q?UdWFPk97ldqaHbA2nzVwPp7XGNGlIqZ3c+tQD0mmv8ubH3u/BOL/RDm75H8G?=
 =?us-ascii?Q?/Cyc3inAeK8SAvt7ZhSGI0OIWrjCaPAbPoIQ7vvK/qkC/EEJ6AYtj0vj91mL?=
 =?us-ascii?Q?WF1u8d/BtUVhOqMCMzT+FQO/UjN0WlHUxl9rXR+6HO57fOLJmFNu00VnYOL7?=
 =?us-ascii?Q?fHu5c0j+vSiO1FUcSAR2OM3u8RE45ylIIoIZNv4o7hD7fvQyCfg4KSBdoM7H?=
 =?us-ascii?Q?NuXAaiApKV10X10NdO6ZT5SjlwNpQxOebnRopOL5LM5VSmQxYKqa5dHdiQmj?=
 =?us-ascii?Q?Onu37B9w5PWR0votyINteLcLW2DcDnXCqDJeDiFKUfQsS3+WphrANCsds4I6?=
 =?us-ascii?Q?we9j/D6oRnWGRu9IdzkmbTjN6skizICJ5NOAD4p2z4ZNzUv58xS7BYWQjhiN?=
 =?us-ascii?Q?b4riQVwn4pIrJk+2sJ1zfR09S7sQYVuFvxmyaYHBeanMNxiPxwH7S6HwEwUH?=
 =?us-ascii?Q?+y2iZpuzG/JkuDoLJKvVEqAEjcDwWk6RTCDHy3a2PNZzYgLLsGmS+rs5VZnZ?=
 =?us-ascii?Q?eeuaNUl7wZVJHpJ5OpqeylTiU015Vr2r1JkuXiTYl790Lar3yCF9yGMrnM9Z?=
 =?us-ascii?Q?nbgiQHkhUliPxIY1vjG4QtSirtjnBOtKwtO9gY/95+6EttmgQBKO1j7Xq+1o?=
 =?us-ascii?Q?rOx9e+B9yOocR8jAPgqaLtJC78KyishHUi1v1g3vyR0ZFouuVGkprtgZK1M6?=
 =?us-ascii?Q?1CifB+zhyEmdmDpzjBa2Sjmz3JV16lIAKh7b5Aoi8iSpEB1bwXpNkRlwCs23?=
 =?us-ascii?Q?omLSDU/xfUUyVe0SC/8IoP+dgcC4?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wLqpQRTiOkKrg/Pm+IHDBLCWV0WDLuPmxV3KaAfI2sWPohPanMSv1u6/JJsp?=
 =?us-ascii?Q?tpYCwJUPbW35dAGKrgUiBBdTgihmuO8pfF0mehjnKi6PGpafXEDXtTeVk7fJ?=
 =?us-ascii?Q?x/6RXYqggZoc0GyV+xvJm/qOrQX7GWF18UGalJ7+nmUvUSZXbqxTVDGB0eiE?=
 =?us-ascii?Q?3V0jUjC98D+WWkcuqrTnhVb8YSjwidMG951fgHzRcIsa9+gAUE98OWSO5PYN?=
 =?us-ascii?Q?/WJ3Hq3HhdAZd094iVB/DIouceN4F0PsLataLFsVaDIsRpIbQgpEEQQMKdhj?=
 =?us-ascii?Q?EC7N1Z+Y3fSCtn+4v6IoTLfQm0JVXlDbdDQOD0nI5cix00IGNPDkiGnfMyRs?=
 =?us-ascii?Q?NpTkEd4Fo+cIqG7FnBVaRTRhbhsrPIa3Jpidb+Z9edlP9foQzt6xX0/63y6V?=
 =?us-ascii?Q?B9qkauNMw4nEv++FGY7S9sBRbpDwNHSD1aFMXz5aEfrIR5S8QPi7h2aM7gU3?=
 =?us-ascii?Q?4bJHDdF85FlTmwXFpngipnXC3drdVDWUUz0VoCntHSfTURpQwaGa6rfCR46e?=
 =?us-ascii?Q?LzUVOTt6tFfNVwdg5/62CoWADTp3tM71KxvLPO9jd0JdtYijZxnTbAzZ/K7+?=
 =?us-ascii?Q?oOJh5k0oGznQH15a6eTCPB8Je1IbGR188HHcIG6hJUGCVvsgFy8M3vXv36KK?=
 =?us-ascii?Q?Oq79MIm8QtAbGsULKcph4igN7WBrisDZ4VhlYxi7ocXbA/hqRb0WMfRLlyx1?=
 =?us-ascii?Q?S0CLiq1LRCsTZudwJPbZdj9prme/s0O3ctalAXmx9LoQi1QGfUjxVCe3RJvX?=
 =?us-ascii?Q?PdrDyCZ/TLJ3Ka3Aej54PM/7jaRulvoxZgoi9QHdq75/nZ7wQBI9sJKrlK/M?=
 =?us-ascii?Q?VFqJFQQlC68n/X+EoSCcBj7yXBJ+VHuOVNLnnuOBQ22gssosGp6WCQPlrbeb?=
 =?us-ascii?Q?NRlo+XWUlKN3rdMEzMVY41WUL2yQOrDdtpf2ph1JoA3UZX5TMslOjIy+dn6K?=
 =?us-ascii?Q?wxZM7ayFClHyaN+sBlzU4pUvXZbm6L8FZCHMAAIGFnm8Uev8IaSDcAviQxDN?=
 =?us-ascii?Q?iUpOVeELO/4VDBJoHTHT71q1QseC9V5LfPGj4x9zRyNkjMTeFA1AYbsd9gqz?=
 =?us-ascii?Q?o2N6kcGnm5BM73ZvcfAYphkTPsuBkEyQJTqbxTmt7yjXq/Twk470k60z1YEn?=
 =?us-ascii?Q?l8EGoi8WXhrCrNfdbeURKZnkGeoxMynVBpLIxEasBEioPtonbGQ9NYErjsOj?=
 =?us-ascii?Q?kcXobkdZHeJXHxtnKRrcbCTwnWdv84EDxPlgguQg9HrbQ1TQcb4ZdgB2/OZS?=
 =?us-ascii?Q?3zF2v/gjamfFbj032YCcLhKovmWmDnpqHtcJMl1bJxfQaxd7/6ipkXjIcLM4?=
 =?us-ascii?Q?VB2fXaVZI++zX8NJtUip2QR6t5EvNNsEBEjShtttGrXydedjivl7XLdF/VWx?=
 =?us-ascii?Q?2priUPFsjky00E+hv0rOX8BOIcgk/Mt9rSfxQ6VKqDebVotXmR7Uabaz+k8n?=
 =?us-ascii?Q?NJ8fsZODQu712plWdqDsi/KRUWK/SQedIo5g0NxlMlOLo9OfmumhXyB4a71H?=
 =?us-ascii?Q?dPbp8P3B3sg1HLEWf0d/WJ5bg0nxEUcFCL9/qjoDrubumJkLIoItVgM1G/w9?=
 =?us-ascii?Q?avNHQxGsYTX8Lqv8nxNPsanI34/yEH+QCWOlYow4L51XZb3QhS+LtT3fpc10?=
 =?us-ascii?Q?yg=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: OItkvr+ZTS0NlH4EITMTermhyF1fxKghu4szrhIexy/7VQ0NQlK52ALFPHxIp4rI5/C46R2Lem38/ICUiCdnYX/u+EB7bt+tahPkJCkfP5cHSSC0MxV0SIUysmHoZ7H4hRG4PEmv+Xh2A/5eUIV+XYFcgY11RUkreEBxdL2Dvngy+mmMPLYDzSoGP5IHyV/kWJDkzt4G+vL0yzyxicoajTYmJQV8iZaieoZGpi+zMm2EW5izEWvKmXr27qRZ3RTk7SuXWgQLud6Lyrm+/9K7PI57hx8X9Qc80Sw5VT9981zPrAY703iOM18URvOQhS0idp45Cowzzf37l4pkiswkjh32/Bb1stiEGmG0q1DEvURiZFPEE/hbYXF9DGk5oNSGrPnnmWt2vnvzhx8vrsr8RgrtUl/Dkdocl+ksWphkr82elQA7yguLnDVFXsSYENrhruFHW05sxOK64DUxXhntJK7YDWp+dJVD9ubdN6tZ2a7gTuk9jIytWP5JdVdxTwD1QAJfnbIXPdV6WI/heoxGkJHCTPzoOrgyBsxtJqq+eVnUx4b9X75zBsRr3VPLHxQuqvr5vMyKTh9ddbhQaZbXCWCO/uaVJqSqMb6d7tZ3YRo=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13e64a55-17ea-473c-5be3-08dd5046a055
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:04:02.5152 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g3einsHZu8HwfNKd1AkGjvHIX+Sw5Z/k5/Q90MzNjY6J6UKMfZC90Z3g1BsTCrHCPum9BS9Yxh/gGbx5NeDYkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: -yN_MGtyllhGiBZvgUKl66mevSf3wDzS
X-Proofpoint-GUID: -yN_MGtyllhGiBZvgUKl66mevSf3wDzS
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpUaGUgQkZTIGlzIG5vdCBmdXp6
LWNsZWFuLiBEb24ndCBhbGxvdyBpdCB0byBiZSBsb2FkZWQgdW5kZXIgbG9ja2Rvd24uClRoaXMg
d2lsbCBhbHNvIGRpc2FibGUgdGhlIEFGUy4KCkZpeGVzOiBDVkUtMjAyNC00NTc3OApGaXhlczog
Q1ZFLTIwMjQtNDU3NzkKClJlcG9ydGVkLWJ5OiBOaWxzIExhbmdpdXMgPG5pbHNAbGFuZ2l1cy5k
ZT4KU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClJldmlld2Vk
LWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29y
ZS9mcy9iZnMuYyB8IDExICsrKysrKysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgOCBpbnNlcnRpb25z
KCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9iZnMuYyBiL2dy
dWItY29yZS9mcy9iZnMuYwppbmRleCAwMjJmNjlmZTIuLjc4YWViMDUxZiAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2ZzL2Jmcy5jCisrKyBiL2dydWItY29yZS9mcy9iZnMuYwpAQCAtMzAsNiArMzAs
NyBAQAogI2luY2x1ZGUgPGdydWIvdHlwZXMuaD4KICNpbmNsdWRlIDxncnViL2kxOG4uaD4KICNp
bmNsdWRlIDxncnViL2ZzaGVscC5oPgorI2luY2x1ZGUgPGdydWIvbG9ja2Rvd24uaD4KIAogR1JV
Ql9NT0RfTElDRU5TRSAoIkdQTHYzKyIpOwogCkBAIC0xMTA2LDggKzExMDcsMTEgQEAgR1JVQl9N
T0RfSU5JVCAoYmZzKQogewogICBDT01QSUxFX1RJTUVfQVNTRVJUICgxIDw8IExPR19FWFRFTlRf
U0laRSA9PQogCQkgICAgICAgc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9iZnNfZXh0ZW50KSk7Ci0gIGdy
dWJfYmZzX2ZzLm1vZCA9IG1vZDsKLSAgZ3J1Yl9mc19yZWdpc3RlciAoJmdydWJfYmZzX2ZzKTsK
KyAgaWYgKCFncnViX2lzX2xvY2tkb3duICgpKQorICAgIHsKKyAgICAgIGdydWJfYmZzX2ZzLm1v
ZCA9IG1vZDsKKyAgICAgIGdydWJfZnNfcmVnaXN0ZXIgKCZncnViX2Jmc19mcyk7CisgICAgfQog
fQogCiAjaWZkZWYgTU9ERV9BRlMKQEAgLTExMTYsNSArMTEyMCw2IEBAIEdSVUJfTU9EX0ZJTkkg
KGFmcykKIEdSVUJfTU9EX0ZJTkkgKGJmcykKICNlbmRpZgogewotICBncnViX2ZzX3VucmVnaXN0
ZXIgKCZncnViX2Jmc19mcyk7CisgIGlmICghZ3J1Yl9pc19sb2NrZG93biAoKSkKKyAgICBncnVi
X2ZzX3VucmVnaXN0ZXIgKCZncnViX2Jmc19mcyk7CiB9Ci0tIAoyLjExLjAKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
