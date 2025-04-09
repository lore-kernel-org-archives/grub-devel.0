Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1FBEFC36002
	for <grub-devel@archiver.kernel.org>; Wed,  9 Apr 2025 16:25:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2YF7-0003Ll-M7; Wed, 09 Apr 2025 12:25:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u2YEn-0003Ka-R7
 for grub-devel@gnu.org; Wed, 09 Apr 2025 12:25:20 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u2YEm-0006VA-5L
 for grub-devel@gnu.org; Wed, 09 Apr 2025 12:25:17 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 539GMwoL022009;
 Wed, 9 Apr 2025 16:25:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=Cm9N0e2QTZcK+/aa2W
 fpNwiuewvjY3BKKD3BV9FuuRU=; b=MwBiP/kpSTrJS7qFjAN0WAPvWlq/8SoOgP
 U8fVWjVkGtVtkxWw4sC1nInLkvz5EbrGL3x8jfkzW+ZevcsB2I4/WoreYjHSpeud
 pl+kBkKFd2thrXfx0Oj4sfCUXGSmCpNwReBgHPse35jUTQgrJxmfqFN6WmPFQ5u+
 uknCfRfn5Xly4wSYWHlzh+INX/AkHmAJHyeAfRK7m1Uyv0UlQzzHaAdslNX2fnOk
 1Yb1ar0oSgSyKJRAcO5EGm56eB60d/JOOJiMx0ZxhF9FVGhXypiC27H6n76JUNZE
 QhlRjKKfXSfdBJXbTyRLGU2OXXJS5b/EW32vGaWH0dxXM+IsIIJw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45tv4symxs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 09 Apr 2025 16:25:11 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 539F2eaJ022146; Wed, 9 Apr 2025 16:25:10 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam04lp2046.outbound.protection.outlook.com [104.47.73.46])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 45ttybrtd0-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 09 Apr 2025 16:25:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kr21GkusIZV/QT0XDIq23lMxGLbCBH8prOMnUlHDs+b8ZoQpG6Tw4nfs2DCM7MHjiP604nrDKc6BxBOwIXjdoeF2aNsPYiriE5NFSj6bwdigzE0YzsU51MNWUdEZR0okU0e7EnC9KgcpfBOM+u2ZGqj351OdCAu5NG4LjRqROIEtzPLSZUXuEKKWOGdsLiVKFuaj7MTyCFWqChoXUtOgVPCyx4YfM4p67CaxSGaXfKa6Zfpycer1H5gp7IQZENnkS99/ATm43sc47QWNX1bJCrQailCQv+qIXAr395w81F+cc2Ar132bkrKBBKT/u4zMaduu/okJAbaSCONZQagQ7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cm9N0e2QTZcK+/aa2WfpNwiuewvjY3BKKD3BV9FuuRU=;
 b=M31kI7shJg/vvQZ2a5BoCWXMFuO4HPoANkJd6qy5mKF4koaw5k1yEihPoKwpNIk2zwtTgVJHuTuQDSMOMtsnZV7IKQ6BanyEM4rJfP2D3L39OF/z331th2ekSJ4+IFBbDMj92WJJh2XuhDBIUHp8aalBxbwdIlRIpXzUg2YKNDbQ9PhcJyuuZEH3toSYwviD2deUQMYE9YAHqwG3lPk2upY21JaYkc/Vy5AKQU0dZN51sbcjGXWPjTsWbDX2YHTNet4pJHch4UpnVcy3Wa+83OQbsKAZCS/dFg8KG63wbk29id60mvaztUmLjjjYIoYPV8vJtib6VJRlTbUrEHg6mQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cm9N0e2QTZcK+/aa2WfpNwiuewvjY3BKKD3BV9FuuRU=;
 b=l5uv0HYsu2g5XaTYt7ZnheQiZvlkrTCD0FL8lBkgcwjiDcTkOT6X63lxfQrrPlIlaRkUkI5vj/e5yNqk9nqUkQtOAbjxlNHjdy5crIaHMrDpdGlOssT22+RKQ3IluDyVD3p5UHL/g0Cz3DWZNYIk1Rm+tTbsMxONjyDa2RakkQg=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB5657.namprd10.prod.outlook.com (2603:10b6:510:fc::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8534.42; Wed, 9 Apr
 2025 16:25:07 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%4]) with mapi id 15.20.8632.021; Wed, 9 Apr 2025
 16:25:07 +0000
Date: Wed, 9 Apr 2025 18:25:00 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v5 13/13] docs: Document the long options of
 tpm2_key_protect_init
Message-ID: <Z/afXDY7oGi3ioXS@tomti.i.net-space.pl>
References: <20250407082927.13697-1-glin@suse.com>
 <20250407082927.13697-14-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20250407082927.13697-14-glin@suse.com>
X-ClientProxiedBy: WA1P291CA0023.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::7) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB5657:EE_
X-MS-Office365-Filtering-Correlation-Id: 752c1429-3e1c-4c39-42ef-08dd7783175b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?AdOXcdcSfVOfXk+4n8h0NPzssU7Q9Rpj+J8Jh5uEvpHY4J7obLDLfuzJ3iqf?=
 =?us-ascii?Q?j7hHx6ok+PuSwZW5oNriUcsvec4A5CuJ2nmdJR78BCZ6o7ZS0L75q+yI+lvT?=
 =?us-ascii?Q?GIfMz+jWhI9hrreRNmoe1p4elpPQ8XONcogmsJjDcjO7katGdgU5hwdqgQn0?=
 =?us-ascii?Q?u0SDA6U0wkYAqpuCPJz+p4oFdf7Bpr0g8LRLlIDvJ+iSVxQwWmRhvNTkpZid?=
 =?us-ascii?Q?v0syokwAAqImgb2W//H+o0Liwosa3L0hkZy4wfNx4TpQg8WoZHqfvs2T1why?=
 =?us-ascii?Q?6MLZjuPl5kA20pQ0qSz+fk9C/TQvyczpL2qDg8HO8sENcznNTlxM5mnNn/I3?=
 =?us-ascii?Q?BJ2yArltYlE3B7CvjxKv8X0KFsJYuzSFuEm/U2H/srtswsWrssNwqEmRfGiQ?=
 =?us-ascii?Q?nOMVjvjEQksNhF2Pa/b5w1rD4pxSZU/Q4TAnmUKp7s5cffUwauiCBbf2M5E9?=
 =?us-ascii?Q?9PNT/wU0CDQhbPN2hgWvy743E2G9gKqp9ZEdM0l9mtu+1A21ZNZLXmYpZgIN?=
 =?us-ascii?Q?fjLP/IRtKg4fNSJuMa1/hDQWUMcIpF591kz2ZNxRqHZWYYRcYXnDDp4hpOYW?=
 =?us-ascii?Q?suiLLAWlGFIfEmHoV6jGQtCKGahJL2TTXU1GO3ykmZpXm3q4blutSFUK/JgF?=
 =?us-ascii?Q?M2gZ7s0hsHk+f/YDN14rbJWmcJ+PFRze0bWsPJp0BYFsAj33QYgNpPingtSu?=
 =?us-ascii?Q?sgrfhcllcMW3vIqxibZEXkczaHtN1JI8JddnEcZyv8E0AqXTYNdcSgcBrjko?=
 =?us-ascii?Q?30o3r0GkjllejqanYrzaqSYx3BVSkOEjT5D6z9eZW2/lgFwR7kg3XmOq6QWe?=
 =?us-ascii?Q?gYCP6a9wBPU1wZA6FqBuPPN/nLd9ykD7pyVIv+dr491v+rtNZQhHqqBrtT4x?=
 =?us-ascii?Q?4OgKqisvB3Beik2mTtqThMirFqUwbbqgVkxqnsz/z6vd3M4zq1bhxLY1w6Bc?=
 =?us-ascii?Q?pgpjjzQ6UcE7PmCsTL90qHuT9Lhply7qlQXNWSmGHjRHWcqhbg4RWLbNgQKu?=
 =?us-ascii?Q?rLQVZGrFfYmq+wKyf4FTkYM3GbsoL+Bkg5lq1LCOqvdAqDGOO2G6b2AbhaxY?=
 =?us-ascii?Q?85cj3och/A+pVwKt1sswCcN44dSRUIfeHsSKmZ5Eibf549nWF8iMThyWIPrh?=
 =?us-ascii?Q?w3jRUGppApjVTinUIxeYuYs/id/8BD/p4ZI7xNW5C5RHK6irQp7jwOgZr7SR?=
 =?us-ascii?Q?D6oQ051epx8acW8cR6ULm+bjmIAqd220WgqBbbQnfp7lNVJDlykFcDAVG4/r?=
 =?us-ascii?Q?YLwEri4UML76juIZY6CIJnjwYqm6wCjOucGDL1weWjea4Lm76QWSMdnRtAES?=
 =?us-ascii?Q?BTLQgdP2eGbwQxeKRjJ+diYQaqr4rlw4jEYdDyjWuj4WnZyWe+C2yGO70g6J?=
 =?us-ascii?Q?KEHXxDVB3eNQaN6K16Oco86DvHUOz7iiWG+W2aezAoh3zICNoF8yy0t0CNG2?=
 =?us-ascii?Q?y8DvW2S1OyA=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?G3pEpKbzpkiYDpt8BY1lr9fXlRM+oKR7uQiIZbL6fSB8GOgKWz4XnK4i3yuV?=
 =?us-ascii?Q?InBumtl/oRrk8XkCUTHZmMARmT8tFu9RvVmzRr1XJEg+YAHonyuNTmfCqiDU?=
 =?us-ascii?Q?K9Vmo3oW5EkFOuuJTA/ZIRuRgmN/Vtcd2RRdw94fXgT+Gj9R0RZmHbNHVApj?=
 =?us-ascii?Q?qVowN23Qmhl0/8z6SXiITnOI+sE6YM/2dO20Z1c/YV+LXkbbUFThYtxDIcgg?=
 =?us-ascii?Q?MnQwnDwtAl2MS/W3MSI/yHQCPbfI3ShhFtKZ3hB7cNvPIkSl94FWhlKM1Fsl?=
 =?us-ascii?Q?5RZF6BbmgHrkPWj9/sLXFdAPMeVPb2Genh3sAI6plpIW4nPITLEBVfs0yxGW?=
 =?us-ascii?Q?WNPxL5U9IUUNlRU9MpT9H7cnHDTfuepnfUvWJAPAV9LeqiXQzFs3zc1DObtg?=
 =?us-ascii?Q?kgMC89F+QdUggMEPl9LMVgMddKaLPBANqyU8GhH0NUGNkOfwr3cQvPmz4JW0?=
 =?us-ascii?Q?/+Mpvd6paWL5Jf464iLFOfq9t5CiHJ8pa1lOgOAd+9NEAzUAvPVGBS2lfIqB?=
 =?us-ascii?Q?43GTJlY5kTOYX+V8tJnsyXPzm6W2h7E3tEapucQYsOixOnYRuV0gSJV4QEPf?=
 =?us-ascii?Q?g0i0CXqqCzKmosZSNS7M5K+UuuIjybdvUwVaEm6NNZTdTEoihkgBNo5OMYJS?=
 =?us-ascii?Q?OncfwlBtlqRPsr5+eoXYU5IrJDRKtbwPOLMUdkPvdZUOd/0SEgT7RqYeML4K?=
 =?us-ascii?Q?Js5iJOo4b+LATgcdNqDl6qRXcx7cSDuS+UTsy8knU/0qW8Psc+zQBYgtPpT6?=
 =?us-ascii?Q?k0VPlids2or2I0zmVOgTfFKzeeGwaCwrJ0MfOq9PXRxCc1nfhQU9TsZOjsyk?=
 =?us-ascii?Q?oM4AJmMcilnUxdZCAMYgBvHedhJdWDRD4mCrELO04b5K0sdPemmmO7PycZxg?=
 =?us-ascii?Q?ka+X1z+YUm0R05tLgv3rIlpNVQwEDqkRXQ0lXCmzndyWQs+Vf3YXXn8RCATJ?=
 =?us-ascii?Q?X3cEz4utrtsodUa8IjSeJvrRbMzRCOuOczxTPoIhg/sRz2OAXJQzThkgcasf?=
 =?us-ascii?Q?xDbXPtVgY5FqBNu7fIZH6Bqh+l5hoAcZB4RHfbSYHoZTaGDlUmf8KMWb5Iic?=
 =?us-ascii?Q?qoH1mXccgqQbTm0FrcPqTbTPP4xqfWjUUM/NmJzM/qVYLP1xDlXgASXk4m5o?=
 =?us-ascii?Q?QVkQ9TB/Yt3MSN74lUZO+wsynopWEhlE0VlGjrjjC8SZEh+iYezW+uGjTavb?=
 =?us-ascii?Q?f+sHkJMs17dm6pC2NYOgJCsY9xHO1fjdl8iTvStrGCcxZ6LHIadXkGRG8KUJ?=
 =?us-ascii?Q?9dKQAslbtBRwK5wf8H2WcsS5FFZ5upMGMxGyV0mVZgulWAElUHNomm/8aKuW?=
 =?us-ascii?Q?uLCK4s/tz5FUQonZI8zAmSEOkFU9MkRIymO+d7svXgb2IXNGdUUgfoNFnTOL?=
 =?us-ascii?Q?I3y8eyGU0GZTcR7E62WSosGonRlCKrnZguOEu4hZgxiyG/3Xp3MP9OvvpMtb?=
 =?us-ascii?Q?bOFP9J0f8NVXC2TinSlKFn+FBPakXmmmC3N6MAMpoT/pVfsI81YXPrzULsJS?=
 =?us-ascii?Q?US8W1w26TUDIKjXX9Z4kOH5XqkhbKnpGUUt9uF+HghiGNz8XtLJ9Q2GbJb49?=
 =?us-ascii?Q?PBaQCDzZflVlrse1KtMMGzTaOLT7Cnf/vx6sUNpD?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Te3kDueJDSFmTSDOI48wIWvHDCy+wIk+o8ZTnyzNXyGtY/5PPha21wKzQivjqKdfeRBsXdCH5plu6wFu3ttSl6F8FBW+H3qKcl4C2UJMvX3tpoOjROodT/YUCxla0dU1y9tIbayiKIUsIH7M/miqyzBr18GNxp92Uc5mG0Nz1W6K0YgsgTN7N9FizGJBRcKQeiotgR8fUN22HaTqA9SSzs5BTaDuZOCW3fVA4irGvksisou6QKi/RequEukKc6aw26jOs6jrPRCSvgw2AS7vATMtpInXBvRfOTMnlkgSx9WTmu2rWejcEinTEYx/nLXIk6sUsJi0rXOoXEmAkusBFnWYXAerPIfx2AM2Hd5kl282AD2LOtw88UNxPWFrya9PZZDUoNz1l4PN1lUXtoIZDm83N1Bs/P1pAX/k53M8wBILIt2nTDC1PUuBouQX2tzaXiWC9lwUP1uzVoNepQ+T60oxpSgBgimRhETI3Ap1Gp8L8na9z6qRpVBKtFaSrWTc7V8zwu4RSAWXlhqx2h2nBfbuk72hSMuLlelhpzjK9M0FW+q9MlY9jHQsnTbHvSGPaFEYvau8TqOLaNnXUoZ+UrnPmaQhOh2SrLYqxHpPoA4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 752c1429-3e1c-4c39-42ef-08dd7783175b
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Apr 2025 16:25:07.8693 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +5s+qooQiUdamuFdZ4l4RaeVxGQu0Hi6IrPT3xf0Yc1gbp65JONXsAOr06l6SfuMtoRNb+LM425676d0H2oWfw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5657
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-04-09_05,2025-04-08_04,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 spamscore=0
 adultscore=0 phishscore=0 malwarescore=0 suspectscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2504090105
X-Proofpoint-ORIG-GUID: SrQMb4Nbn5-pPtsNKaSApBeUAhSZb-Nr
X-Proofpoint-GUID: SrQMb4Nbn5-pPtsNKaSApBeUAhSZb-Nr
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 jejb@linux.ibm.com, Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBBcHIgMDcsIDIwMjUgYXQgMDQ6Mjk6MjdQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gQWRkIHRoZSBsb25nIG9wdGlvbnMgb2YgdHBtMl9rZXlfcHJvdGVjdF9pbml0IGFsb25nIHdp
dGggdGhlIHNob3J0Cj4gb3B0aW9ucy4KPgo+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGlu
QHN1c2UuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNs
ZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
