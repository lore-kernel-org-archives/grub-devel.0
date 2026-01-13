Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D120D0C850
	for <grub-devel@archiver.kernel.org>; Tue, 13 Jan 2026 11:15:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vfcLm-0003Lb-2T; Tue, 13 Jan 2026 06:14:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vfcLj-0003JO-LQ
 for grub-devel@gnu.org; Tue, 13 Jan 2026 06:14:11 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vfcLg-0008TB-3X
 for grub-devel@gnu.org; Tue, 13 Jan 2026 06:14:11 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 60D1hEMF2677475; Tue, 13 Jan 2026 11:14:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=z2Ia0tnpZNYkBiRM+A
 NbpE9e1zcyHZFXbCbKh9F2LdI=; b=pBXkcKuEF7E9/5FO9JL1jJRsQbxop8y2su
 dEW87ojIwqy2XUUJ2Uz//gxAjDMKJJNk9s3uJ4c99EoCE/Pz+GVNbuptUaizviLX
 zOq53TtTxdzzZU7K74YzjsngxoMUX5sNTxAbJXxlkNewRUN5VaBEex9OsCSvFNzD
 ojV435AxqvyC6HixYBjfgpiVo5kn/DR1fQ7s21HPEihiHWoxpvBrIYlQlY6U1XCM
 DPrdL+/U5ax/VTh8dR8S5bPChmBKSp+fogaic7+0SiLbSP13CkuOdQlAoGKXVf+z
 KaXfa9abS7kGLNpm2sYL277zk4wDvrw+TmMRGtIqm55wP0MDnqXQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4bkrgnu85x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 13 Jan 2026 11:14:05 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 60DANULr000463; Tue, 13 Jan 2026 11:14:03 GMT
Received: from sa9pr02cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11013019.outbound.protection.outlook.com
 [40.93.196.19])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4bkd7cc4q8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 13 Jan 2026 11:14:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ViJkCCZXej5u386gClE6QO6zFc3UUFjJ6rE3jVJ1pL9G3nvf7kzxgaLFAAlo+ilQ0wRsQa5XDBove+F9MIn1ypg+wcnMlk1NvbA00PnGsrvkvCY2u1ikYan9C9MF+yYhk6yF3dGUR9SsxWNAO7dnkYaLNV/rQ0hS/EJgwcD5T7Nw6o/Iwl/OXy0w8IpXVj7YQKg+WwDls8Gw8yuMg8jZqhXL06yQsdDo4AtvFOHFwu4yeYdep5O5qjaObcsjNvnB6Gv3b2m9RqvGDJbwRPMYXEf0yLLuuWTiEO5IdJKuEijBpC+OIr967/Zg1xoIvu1Ou6GxNvz23qrgp2bEH0AEJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z2Ia0tnpZNYkBiRM+ANbpE9e1zcyHZFXbCbKh9F2LdI=;
 b=kk00D+G5FBNwYKTxrljNcSeoKDbd/e+jVYSYWk2pDJcsJ6jmjDm59i4wYQxxBDEmZarqk9N6pd/ucwYL3s21m1zwR+jl3s9ZwrzLkIw6nAjoqFYpB0mTuDvh6QnL319+dxad3JQrcDXZU3BsSN7MpDLwPIIkugH8r7/b1nJ0H/4emiN6oNSaFuP4wigJEEQIbmvNjT9VTMttvRwW0p8QuqX+DKL391mYS3oKFA9l85juN3mwDdnd2ChSRRfdwM5PLPLLqBSbIipeolSpeJ+i06fSNcSGk7PQlg/7ZgGc7/BUp8hJhe1v1Ut2hCtQsChSlAHbqCBhXzce6MkwKZHNIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z2Ia0tnpZNYkBiRM+ANbpE9e1zcyHZFXbCbKh9F2LdI=;
 b=FtcbAzLwbsGFd8dK98/fxNryh4nEXiv9UBAwcU5xd/M5MYVIMRxFaceA0lgoqmfqbdvK/eyCRGGPdzF3jAFxGxCwSLq/KoW/29/EhRoAfcl17KNr+CrH5CJvb9eOgAxicChxdwi8uRgWJxS5P6t1lrpE9AwPS5cvkHiQAyJyzQE=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by PH7PR10MB6481.namprd10.prod.outlook.com (2603:10b6:510:1ec::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9520.4; Tue, 13 Jan
 2026 11:14:01 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::fed3:ab31:a424:cf83]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::fed3:ab31:a424:cf83%4]) with mapi id 15.20.9520.003; Tue, 13 Jan 2026
 11:14:01 +0000
Date: Tue, 13 Jan 2026 12:13:56 +0100
To: Avnish Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH v4] ieee1275 : Add a check for invalid partition number
Message-ID: <aWYo9OB+QysLnclX@tomti.i.net-space.pl>
References: <20260112175014.89194-1-avnish@linux.ibm.com>
Content-Disposition: inline
In-Reply-To: <20260112175014.89194-1-avnish@linux.ibm.com>
X-ClientProxiedBy: BE1P281CA0273.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:84::17) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|PH7PR10MB6481:EE_
X-MS-Office365-Filtering-Correlation-Id: 38bfeff0-7b64-4bdd-8c11-08de5294da76
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?1tsAEEuwHrJy+7MzyGVBc+0I//IQgBhlrbZBNn6lrIoqTHwpaKJPO9T+RFve?=
 =?us-ascii?Q?X9AyObrwqr8V75VginTP/6oIjdm1gsFGT0wRuTQHr3GwZWt8hQ85x24nh0/M?=
 =?us-ascii?Q?eL3AX3Fa1sLqd/dEoOC1JobcxaAnKBJIJDNp303i0kfktHv00+rUVfyJH/mX?=
 =?us-ascii?Q?x0FVQz9cUvEbBT2GlV3aa/Qp78DOfGWVNefyBA0jMUuhliFfmzNv9cvm+X+l?=
 =?us-ascii?Q?sKXQ2A+/q97gcsGAqMM1vN5r3H3zaftaJRU2SZLZdOxzF7e97Zo/1Q2Td378?=
 =?us-ascii?Q?bYdlMAfo1P04s3fxdqj8kPvOYjUCMJcSzRuFNsYzOmJ3TbuHyO/2ahcMF9pN?=
 =?us-ascii?Q?ktAQX9zsVFEie7fRiFVFUGta9rp+6NSPwBbwWLrvHKmeKFtm8v1d7GRLAiR2?=
 =?us-ascii?Q?uXcCAYmXtGVslL9srYw7oq812KPtchb3iMe1xQasC0hQOIBhey9af7ngfatA?=
 =?us-ascii?Q?TlQ4qrtMXY54fTqxYsCeSlbtxhSkb/jVu4DOs95EYjsBv5d/NpIuFZbCyo7M?=
 =?us-ascii?Q?kyQnKgKpE48kHFOTvDXoqo48wNFuWbP/jA91jeKZOgWwyqD7qDmq7LOW2jtb?=
 =?us-ascii?Q?71L5k0LYLvGA6JPJC/TqGsKSYCTIWoUKiA0OSJzAFjKiLuOkL2RpX42Hn9WE?=
 =?us-ascii?Q?cwiVZGA6NUhz5zCuCOr2VsOfFuHFTlT6qL7SGGahsAlG6gGjV33oMMwAtkKL?=
 =?us-ascii?Q?qNLVpYE4seL1ffWwg+FLEUg4K2ne3iRgKEqFgBRCL40trNPUWZFnaDgv7V6T?=
 =?us-ascii?Q?xrqA+C0zlArdBZRPhqI+MViBbUnc+BvyAklvsGgpWto92G6nYkDLzwEIdpVK?=
 =?us-ascii?Q?nOeijLC7/WgqgCZUmL0tgBysQNrKeUTBhAdWVnZo+MSZ2QDkqjYJ65mukU9T?=
 =?us-ascii?Q?9r/TNhl9jSePwtAozcxr6eEwBahEG8wLNOufqy7kkrAhDFwtAz47onDvTsTO?=
 =?us-ascii?Q?Md7LYu8mILqPVNbOVZBnJFehujt2Gt6+LbQVXaUnN9uvpE3oUK+gAxx6SvOL?=
 =?us-ascii?Q?QsmuhpCj0fSjdlF1VkvrK13l1hVCTibzcsT78E5dqA6JvTI73oZZVQ5DX5df?=
 =?us-ascii?Q?XWl9tWEL8I+0gJhsnY1r/S07EAbP/EYkhkYphtO1k4FS/I9mAtraqw7iLnTS?=
 =?us-ascii?Q?uINUE01u+jArAoUxfWEMIBPQi/lABMgnasVPQsoWNx4un79kStXQHDyxstfq?=
 =?us-ascii?Q?vl0lRlTUaSY6OoFIiIhET+ZHL71bk61Cf9SR7E7okcFfAZ8GB8LYjoUhZJ15?=
 =?us-ascii?Q?j1HfKcPCO8+ISiohOk1L2aBr1SULfZzxlGzJ/E6EdXIoCvR+iVSsIk2XkfRG?=
 =?us-ascii?Q?+TqHeQ1L2z2Wjz3+MthCMEFrBDS6dIqPNt1uUAnhALZeDact7pGO2YiIlasU?=
 =?us-ascii?Q?XAwDcCkJCASD4pMlhLk6Ce7ys9XyHNUzq+fveguzR2fPL/1mM4Jfmiof70Zq?=
 =?us-ascii?Q?JTUf4VBikVyZA4uaGj+JUUYcKIT4OvsA?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?83xihLd71gp0YJttb0CxxvMzCIGsGo7ugUl9CUSvS2ZKMu1yeHaXFzDqbHMf?=
 =?us-ascii?Q?DtDnB479GZC81Led0RL9aaK1K+IJu1lHpqt2h0tHWPKX3j3PjI7OUH/yrrEQ?=
 =?us-ascii?Q?bMtr8rZrLeb7KtP/OWgEKAJh7gx6rCQwSqrF/zPKKPQUCWSLac2Te2sqXGkC?=
 =?us-ascii?Q?F1ZJxZlpva18qSjZ63D7uA16Y4qL78E4zE4NdVTVoKBcK03sXxdCz/dt6y/a?=
 =?us-ascii?Q?8v4q8sfogJSy5tIJhsLA0Qm3YL35opEUr0DB5fxy2ujNzZxPYIHhrOv6DDzF?=
 =?us-ascii?Q?awlMMdo/hRBmFXJRFIBN7JcBRlAGazhI2E9PBvb5TnicBQ7opRaFjtyY9Mts?=
 =?us-ascii?Q?AR7DnrAWJ4W2j6q2KJ6NPNWaZcjEAeoWCxOkDLLdf9bimMkaqxE/N+4caueK?=
 =?us-ascii?Q?rLoNMl5hevnXceYBUu6WmmqBwMpcSIGAqGzqQd0OSN0F5v2pBDERXWN9brIF?=
 =?us-ascii?Q?aPN9ZWWv7msgHlE7kZy50bXVdXSroVCMm04oeIXV9tONuwsukMh2nmGRcrtD?=
 =?us-ascii?Q?hM6QVdhcLnQCt4BeT8QrlySyZkI1rlVu+pAEaW1SAx67qZyCp5CxGa6zpeRZ?=
 =?us-ascii?Q?CXvuVu5dSOGmX1bpKIVaLqC9FbbdEVwGeMDF++7ETYSCbFcLdBvvjSunaDOt?=
 =?us-ascii?Q?Lvf7pJfTbF37jhgH1In65XxTOe0ApPc9qnjqfvxS9wm6Knxv/GLbHG4QWNks?=
 =?us-ascii?Q?WBll4dJ50gNGeAbv0s1TmnvKP198Bz25zRNiLVd+rZTghKICoDh9jM90/aUY?=
 =?us-ascii?Q?gPb0YiCPEkLRLsuL3BGF6Be6517u8xNA+cV8gjoaFUbQbgITh3MRbQW97JLe?=
 =?us-ascii?Q?couPz8ZBM5OHF5CAFOP69lYhSgR9VlhSZ4vZvRZ/vvznvzXYwzePSXxKDD1s?=
 =?us-ascii?Q?finyYZ30iz9pYwU/J5cuSzpVUFP0Fh4ZcupdRMlCTUhvrKaaq09o9WlbJGLD?=
 =?us-ascii?Q?DPXy3AklU7TxNjZJvvqOCGEotOj/gvEJUZ89/ZYadKJF11r+oT4eqF8oEDox?=
 =?us-ascii?Q?GhMsMw8ZKt4vLciXYL1poptVdtjT5gBmRPgYFnHWsWJc+QfKwXl3081TLNdi?=
 =?us-ascii?Q?ApSYeM8ShQGKV22U0n/7hxK7yBHyprmYpaOaP4K7EhBnjMTg1IP4TgFePkFu?=
 =?us-ascii?Q?4Gcg3bC0L7Sp0Zu57sGRL3hC4buxg4hXz/jzWgBTZUzc/F20e5L/ywoCqvnY?=
 =?us-ascii?Q?gLfWlMmGczthKy0s2sWCMCUFh2U7cUBQUjM3GTv23ZqOGHoPM4CcaNFwU8wf?=
 =?us-ascii?Q?1SPGjNGPqPE+QpMKqNPZw6VYad49JrX4UJCxboKN4mddiscWQwgcF2gn4EbY?=
 =?us-ascii?Q?ZOP5+PpdB/zNPrf+HtVUMpldiRqOABvlgm/Eo6gWJabVg0NqG8k3bxOsBEAJ?=
 =?us-ascii?Q?Yxjjo4eRngq9jdi+61omhDbT2Y2w5FtWrhsWy+heOahteXnueMU17UQhazhf?=
 =?us-ascii?Q?voPUID81i1afYYA4zL1YxgU6R//+nh3mRhwOFd+x4cQMB9+nIOV1n9V4i368?=
 =?us-ascii?Q?urU7p12TVsZ/KhCw3KDF4lwoABP89MwvDLMEyLdWChxDVsrfZ6Tj02yfkgoj?=
 =?us-ascii?Q?3V1JKxY1MrPEudWGs8Z0YdiNwmQlP/lJ29ZhT4ajluWnxPVQ2tUEEOOPXAG4?=
 =?us-ascii?Q?cd+cIjOQnopwV4C9shp6xsGOzulX0BJHN0U+GGqS3eLdtA1IN9MFGzvReGu1?=
 =?us-ascii?Q?Mcn35qwSyzn6L6QjNtnNsdezpsfMXfJVi5aEYIDOGVi9Lwq97lzqX3DDlsUP?=
 =?us-ascii?Q?eOgNlNb/Lg=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 4do+oL7nR6e6c+/uCi84cQf4KZxfDBp7avqUoXEUSs1CuxydpxyjFyRN/zWKFZWKwNRhII/sVGelXwdYgE1BP4VZ+TGYiS8H15YZta8oRdvR38rmu5XXiPw3iCRVS7clxSNQ6PjAsPKofRIqKR7vXXoTQraKFXezfHf7qsKwnczWkrN8CyJF1RpsQ8YPJSuSbyXDufcFB580WU7oAc9WYPcSYljkJHl9ZuZbVq+ZrSOqcM9CIV4IqmRIIIiDaiPwCDwZqAHR6b9tF8Lf3nMSr4w4NOfORGjBu9dxtonGBeeTg/f+U+nrfVbUnv/4zRyGNiGBVh8aHv2sbC+8oJWRaPOpJ3C0f0KAZu1BRfaNBQOFo1E0OIJpBaJXWFdUxvkKkpLfktEtsZJeZBljocD0iutmYhugAMm5EXakPvOwO2+XY+fjB13aWUP4Cz4elgditzWW5pQlPV3FWvHK9wgtVCEbsk4yW2FAapfU/IXMMAL4X348Wt7Z5/wtbUv/jIjou9dN82B4u/dX5RZbCV4MetjUd0b5/pg1Dz/gnx91hLcDpFFIOCqxWiILBXFEl07wdmAgOPEewC1Bo9SZCS/CMWbMxIqLo8CGID4PoKSwfB8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38bfeff0-7b64-4bdd-8c11-08de5294da76
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Jan 2026 11:14:00.9040 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cun9+oiqDttJGl0hV4287NPH+E5FLQDyORJcTEmy3Fls3/x1fBC9fu9P7sKpM4cKXC1UQQeEeqlaYAj+cbY6Bg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6481
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2026-01-13_02,2026-01-09_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 phishscore=0 bulkscore=0
 suspectscore=0 spamscore=0 mlxlogscore=999 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2512120000
 definitions=main-2601130095
X-Authority-Analysis: v=2.4 cv=B/G0EetM c=1 sm=1 tr=0 ts=696628fd b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117
 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=vUbySO9Y5rIA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=ONSDuZaA9NOXv3LJ2RAA:9 a=CjuIK1q_8ugA:10
 cc=ntf awl=host:13654
X-Proofpoint-GUID: bJCx3hDlb0hq6F2AG8iuTAIOsTPRFH4e
X-Proofpoint-ORIG-GUID: bJCx3hDlb0hq6F2AG8iuTAIOsTPRFH4e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMTEzMDA5NSBTYWx0ZWRfX1+DRwwfRcfmI
 Dn7aQYRr04hr2x+p//WJ+UQzTsI1T9JemuSMwmpmftZ8whJM+WwIRxJeprxUt7sFerOBl9wJOIp
 ngwxMn3rODqUGtUR+ErpFfwyyk8KHIkmLdsMEr3Hy9BKDNMsKIxx1H0nh3D4oTVv2iLGkm4TrN8
 skMdH62y4OOLLhUfuB3dwBtDJEf+kWh2y8uBmKWwUwt7xFCVcJH2kxHoxhOidJDmI9p/+vkzwm5
 eWZnxGrhzDYd7+ZiT1SV2n6huh3QuxlKuwpxyxV2su3eTOF+t32HLwuLIeg3b6jnwxeCTSKUmlH
 eocsHLzI0nfS3jWTJoeVuX00DWrwLzsGidBZy5TuvXdizDtc+5Ma1FMLAC7IFPSgVarYCVC7v8u
 Kf7SEuqxalBgJIkuTGcVRMOGIlM7kmLm4lZ6Wgat2nJz3D7Bv0LQU0bzqH9ldMdfg/0/eMDPeDE
 q0UUpHcgUQrmTx/uwmYS+jv1IOcor5qRdk1uo4KQ=
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBKYW4gMTIsIDIwMjYgYXQgMTE6MjA6MTRQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gQWRkIGEgY2hlY2sgZm9yIGludmFsaWQgcGFydGl0aW9uIG51bWJlci4gZ3J1Yl9z
dHJ0b3VsKCkgbWF5IGZhaWwKPiBpbiBzZXZlcmFsIHNjZW5hcmlvcyBsaWtlIGludmFsaWQgaW5w
dXQsIG92ZXJmbG93LCBldGMuIExhY2sgb2YKPiBwcm9wZXIgY2hlY2sgbWF5IGxlYWQgdG8gdW5l
eHBlY3RlZCBmYWlsdXJlcyBpbiB0aGUgY29kZSBmdXJ0aGVyLgo+Cj4gU2lnbmVkLW9mZi1ieTog
QXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgoKUmV2aWV3ZWQtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cgo+IC0tLQo+ICBncnViLWNvcmUva2Vy
bi9pZWVlMTI3NS9vcGVuZncuYyB8IDE3ICsrKysrKysrKysrKysrKy0tCj4gIDEgZmlsZSBjaGFu
Z2VkLCAxNSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
b3BlbmZ3LmMKPiBpbmRleCAzYjQ5MmRkLi5mOGFlNTE1IDEwMDY0NAo+IC0tLSBhL2dydWItY29y
ZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jCj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
b3BlbmZ3LmMKPiBAQCAtNTEyLDcgKzUxMiwyMCBAQCBncnViX2llZWUxMjc1X2VuY29kZV9kZXZu
YW1lIChjb25zdCBjaGFyICpwYXRoKQo+ICAgICAgfQo+ICAgIGlmIChwYXJ0aXRpb24gJiYgcGFy
dGl0aW9uWzBdKQo+ICAgICAgewo+IC0gICAgICB1bnNpZ25lZCBpbnQgcGFydG5vID0gZ3J1Yl9z
dHJ0b3VsIChwYXJ0aXRpb24sIDAsIDApOwo+ICsgICAgICB1bnNpZ25lZCBsb25nIHBhcnRubzsK
PiArICAgICAgY2hhciAqZW5kcHRyOwo+ICsKPiArICAgICAgcGFydG5vID0gZ3J1Yl9zdHJ0b3Vs
IChwYXJ0aXRpb24sICZlbmRwdHIsIDApOwo+ICsgICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJf
Tk9ORTsKPiArICAgICAgaWYgKCplbmRwdHIgIT0gJ1wwJyB8fCBwYXJ0bm8gPiA2NTUzNSB8fAo+
ICsgICAgICAgICAgKHBhcnRubyA9PSAwICYmICEgZ3J1Yl9pZWVlMTI3NV90ZXN0X2ZsYWcgKEdS
VUJfSUVFRTEyNzVfRkxBR18wX0JBU0VEX1BBUlRJVElPTlMpKSkKPiArICAgICAgICB7Cj4gKyAg
ICAgICAgICBncnViX2ZyZWUgKHBhcnRpdGlvbik7Cj4gKyAgICAgICAgICBncnViX2ZyZWUgKGRl
dmljZSk7Cj4gKyAgICAgICAgICBncnViX2ZyZWUgKGVuY29kaW5nKTsKPiArICAgICAgICAgIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgTl8oImludmFsaWQgcGFydGl0aW9uIG51
bWJlciIpKTsKPiArICAgICAgICAgIHJldHVybiBOVUxMOwo+ICsgICAgICAgIH0KPgo+ICAgICAg
ICAqb3B0cisrID0gJywnOwo+Cj4gQEAgLTUyMCw3ICs1MzMsNyBAQCBncnViX2llZWUxMjc1X2Vu
Y29kZV9kZXZuYW1lIChjb25zdCBjaGFyICpwYXRoKQo+ICAJLyogR1JVQiBwYXJ0aXRpb24gMSBp
cyBPRiBwYXJ0aXRpb24gMC4gICovCj4gIAlwYXJ0bm8rKzsKPgo+IC0gICAgICBncnViX3NucHJp
bnRmIChvcHRyLCBzaXplb2YgKCJYWFhYWFhYWFhYWFgiKSwgIiVkIiwgcGFydG5vKTsKPiArICAg
ICAgZ3J1Yl9zbnByaW50ZiAob3B0ciwgc2l6ZW9mICgiWFhYWFhYWFhYWFhYIiksICIlenUiLCBw
YXJ0bm8pOwoKSHVoISBJIGhhdmUganVzdCByZWFsaXplZCB0aGF0IEkgbWlzcmVhZCB0aGUgY29k
ZSBhbmQgbWFkZSB3cm9uZwpzdWdnZXN0aW9uLiBPZiBjb3Vyc2UgIiV6dSIgc2hvdWxkIGJlICIl
bHUiLiBJIHdpbGwgZml4IHRoaXMgZm9yIHlvdS4KU29ycnkgZm9yIHRoZSBub2lzZS4uLgoKRGFu
aWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
