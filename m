Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 90ADBC021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:06:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRy9-00037U-TD; Tue, 18 Feb 2025 13:05:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxx-0002fv-M7
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:06 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxv-0005ZO-SZ
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:05 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMYaa010336
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=xYbhiZxUcalP60WxzV
 0yShbnOpERWuwRiTHMFilF0Js=; b=NDPFEwNl7kHvmhXvrYdHC4ptANMnApP4Xh
 hQyR8kfsOB8QWdAdTRPb/j0kvAOo6RvIghpUTD+3NJ1afVXTVj9WlQzhkJEvCYbb
 taYWzARKnQKBuPW7m75v9w98Gg97Ca68fGpSlezTNCXMOwQvMmkBz5idTkBEed6x
 HoU+BX79jD1/1hU0aeKaXlevaT3Wr0SsU1dtPscvu6uu65xUUQEtZDcXy1gflPQD
 rmAQ9zdL/TLbMRSX+ENDAH71puDm2P4yCRm9jqCiaBfQXKefVfJbHK1vet8j+P0v
 4MQ6dC+st8E9IUhkt6glUknrWzpGFQR/E0shsGDlbfhWWnEyvV7A==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjhsf7ku-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:02 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IH2AiV039389
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:57 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2043.outbound.protection.outlook.com [104.47.70.43])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9cdhs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dq7W2nT11fhgC4OOvOJdFeXD9iLTmFJCfDI7QkA7sADtL7SXMZ+JAwNBO55KILeOjlGwSrC5Qa/bPbQTqsm+c7XmQYsGLKFLvvsSs4tO/jQohB9gOxarMYxszI3AisKEX+lKOYlhaHfBf79X1dE/GRCILeB9plNrqGLg0P2bAB5QrLGx38UZMWZA7bNXbiqTyG+hTtwJzFz+8EjStG4gFaX2Lr+spC+1oqbVm/fIVK6xuWKZE28CLlaNr0uHDouwh5zw4WfH42ATb3rL6NejtMH/9TV+euQqe1PVFDwxHnK+SGDrgjBkmba8FuJ7oVqD0gLXp2rOFIkCaCFlzGIYVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xYbhiZxUcalP60WxzV0yShbnOpERWuwRiTHMFilF0Js=;
 b=T7C0Q0PMp8FVPbz0AOiKOeP0rTTytwQqDNcAyHKufK+I4RNJWX1hg5P1OKVksvSD9/oCqZbW5SNfZxyViUfyqygJFoQXtxHU2klHYln6IbGmrCpz89rUGoxi2Pad/QPX4WqY9PbciBzCRhcPPeSEPH1/7b7vIZFWyWBBIgduEWVc5FgpwPdb3J0tMA8KhBKrsnjvXiNKeHHvMYQitKYqbtJ95WGr68u0v/iYgtUp/J7YaSnXShYS6RLzonQnp4zHyN/614M3fqFhXUQtGqhavTbTgJG3i00Re3twbv1GbCj6kyQgWG/3unYp3PTDFl5J+v3DjERUqNw+5RrvTcFxZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xYbhiZxUcalP60WxzV0yShbnOpERWuwRiTHMFilF0Js=;
 b=No1RiW/VV7snd1beQoUJSzYc+D+AX9ehyEzNbzIxvgJ9c0IbNDSi04v2l23U7bNQaPIBBX+BbJn7/VH4ISGp8oG+knKv7+izLTHvbffBPKJc1OXmAD63pCoiI5gDaaOdFhzGopmY6HLsNaP4phs9+ulcEhN3F42T4g09uL6s/nA=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CY5PR10MB6094.namprd10.prod.outlook.com (2603:10b6:930:39::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.18; Tue, 18 Feb
 2025 18:04:54 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:04:54 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 64/73] fs/sfs: Check if allocated memory is NULL
Date: Tue, 18 Feb 2025 19:01:10 +0100
Message-Id: <20250218180119.16617-64-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0041.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::27) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CY5PR10MB6094:EE_
X-MS-Office365-Filtering-Correlation-Id: b442cf70-af22-45fd-275d-08dd5046bf02
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?0sjdHq9ohgGM8hduslMslT3Vs56UjSoNLK51wz5EtjK7MCEvdxw+ceab9CNG?=
 =?us-ascii?Q?1TvvaiwRIZUfuWa6GNPkgvD5CxomI8Jdykgpyl6idNEpgPGWJLDjISLiNGcx?=
 =?us-ascii?Q?9UL83P+jzc/Dh8dS6nf0U8QBbcgIcYW3XSSl7A/IPNWGxDqD3wmf+xAh26q5?=
 =?us-ascii?Q?yjHoQkevOZirYIeCQlt82NdwR/IxKa10Tzo2KDnZG3S0LunpkZeE3OmhAw2B?=
 =?us-ascii?Q?J9Ps79brLxdeWQQWl4wOufZixlU8+Z6pPOcA+rNibT13clNxGHx1d1misaIU?=
 =?us-ascii?Q?9qV4wdfvmnaY1aKYsLuFAwkNn28itIDFQQWttbqecn3SMCW+wNYKAwcqwiNS?=
 =?us-ascii?Q?gN7qWUJgSbn4IZHtthGRzA1gs1ntveCN9mWthvK7cpgrXph9KdcWPooVDq9H?=
 =?us-ascii?Q?52jnjwCkAj7fpMQr4xZo/Atf9WS9JqjS9LgNYQaPUZbYQWC+alnymEQDhIMz?=
 =?us-ascii?Q?saqA5u1rY9jmi/2dtcJSftOo+tf3RpebuMQ7Dh8AYlRXvhVtdPs02I4dWEix?=
 =?us-ascii?Q?EgW4j3p2BP9Ge4RlOmT5/7m49j2RUPQW9Vc4PkH1oAvNb44/+Q73cnXMbi+L?=
 =?us-ascii?Q?xBQ4n/eyF7YylymF3xRQlgXmw/CpuMQ0aPaSB7glars4AEB8UBFoCN85WVHl?=
 =?us-ascii?Q?zQL0/KLL/An5BxwNHNqhXgBCfOTL80cvCfq/SbO3sOz/YH7AFawHYPW9Xh/l?=
 =?us-ascii?Q?9ZH3h63UDrsztsiTSKh6bwR/KsSe9/+Y91Mn746Chov95bQYk61EW0roM6YI?=
 =?us-ascii?Q?vNd/E7mG0hbOPRnzjHaxLC3bCabCOeOfxPW9sRNjUKxIlUlJqiJ4XTbdG2zB?=
 =?us-ascii?Q?J3g7VLQWpFm9A7ofkl3qJvKs9mhw2aFuSXNCMJ2M+fLw/ajjzBsaD+DnTKxO?=
 =?us-ascii?Q?plhoAxobrRfegA0ztVhNfHKYF4Qod31ThE6ffKv9EGr+rHyvMj3Ryj4pBMGj?=
 =?us-ascii?Q?ryRRLcL2mJIAOoSf9VzHFZqQISAweItm/AjyWj2bZbKPJza48tU7tcuZd+f6?=
 =?us-ascii?Q?XIBS0oOKpgbvNY/u5FnMWnQIyvvUp3N92XuOIjoQ/PMcRz6St/wXOuCmIp1v?=
 =?us-ascii?Q?5dp+Wckg0aHecOzlcgyUPs7Rkc+ImpNJcx8BqvuC8TBCgPlMWMTNr9dmWYId?=
 =?us-ascii?Q?Jd7D2ZZWY9lFiMHlnM/d6rY82Z4QggQ3zv5sE0GBjMxxN/HhI8Ai2aV7Od0s?=
 =?us-ascii?Q?sA92H0zLTIjdu7G+jXN4ga7ECfD6pLCghQCk8y9qen846z2vf2UMDUL0jpMw?=
 =?us-ascii?Q?J7v1rUXJpeFCcYLhmbZ84wU0rouab9yQsgVK0NSUaMko76D5mqeRj0ExPcsF?=
 =?us-ascii?Q?PiZE9SCkkZyLlPeubWv2KgaToVicO3T8c9Q/I+sKZCVHYxcuKUnhCfrkYyQy?=
 =?us-ascii?Q?WgwYpMigGMlNcHBxEevGMrnNgbKl?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4qAW8Ozi0ngqDONb18YoFrjK+KwJHNeXL6srA3JpJIbKghD6AGdmBt38sqAK?=
 =?us-ascii?Q?9T1iGM4GlRo750yKlCBhbQazP+f0VSoAWnTrqdfKoYIPiVaFfbzEnzrnX1UJ?=
 =?us-ascii?Q?007eLfnigwHoaX0Hrk59An5MYwLhcclL7jnrfDTnz6RYEQwZHOyCC2ApFgUx?=
 =?us-ascii?Q?j3pwsdH1+Kz7c3tBCRVzW23nwMJX0dCsgUTxi//Pqvh2EEVjlrPsmVQkImXK?=
 =?us-ascii?Q?wGA81dCtHjtx/reTJ5TPiTNu2uddebt90xhW2fAqn9+9DYkzXppbWcY44+VM?=
 =?us-ascii?Q?7LYS4aAoGXto6FO2/0+sFPskAXobrKJodYbbpE9qcLyVJym3X/p7YQCQQ+33?=
 =?us-ascii?Q?hCJYVhmmDHk/Hv00z6jaCRk5UsD/4sZItBsr+XnUGtfUmq3hmK6SlTP0OTFH?=
 =?us-ascii?Q?aY3hWAL/myC8qUTyM9qymlMTif7urJsb+WeOw4H86372n4UH14rrlOtICX16?=
 =?us-ascii?Q?XBY0Hp6fdvTL/OgQo6eehKPW/ptaxSK9AZ3inWm9s7som7nPR6GwGSyKJI2I?=
 =?us-ascii?Q?rcYxHxb+3L0gpK6jdBz4zk24ALuXmScoIRS6V9eX0bAKUC+y0jXkr2hgeJZU?=
 =?us-ascii?Q?BsKT8oRY92uKp7MMIbXvulx+uMQ22No/78oWixnDtpZEOF8W20rxPrIH0c01?=
 =?us-ascii?Q?0AjH4XDOjPc8hz8uMvb4wM7asVo3vY57/9yFJpCQtOLRF8MUdF6zCl07ebTw?=
 =?us-ascii?Q?kYp6wtiNpjZlkosWUdcAl1QMwVygRiuUbOQC1uh8fJoCU/Wx6qIEWFcHJ1CV?=
 =?us-ascii?Q?WDPCRBqiD8RCuZdql5Cl6Z5hWQXm98jIm0C86qJr0vmpBV7ObUp+WD8N0WHx?=
 =?us-ascii?Q?AVakzPfdUjf5TO6P1z8RaAq5YqOwM67wGbb0Cu8xZdAr1OxYMs4X2+FSc/Up?=
 =?us-ascii?Q?l7uyuspE4cDk+6jQrCT/8gncQIKk6QNjAuUKuos/U+QHi8HmivLHMMukhKVt?=
 =?us-ascii?Q?A7QGzS73549aNeXk+KoJmYF+maNGLf0TlBGgokh86UqAuSDCiHJz3+9GBWbq?=
 =?us-ascii?Q?QWUoz3GeOcdSLq2Sxv71Pa3hm6e4scK0WXVltee33HuvwQkl6fxuxWILVtYi?=
 =?us-ascii?Q?XPCbMiXyZRqHRm78kJs6X78CfYZ8NG9tDITi0EKuNIVyzS2DYeIGjab9z7v/?=
 =?us-ascii?Q?KCyhvhzEDXrRT1SirGix/V4+6umi09br5op4pk7kwNvnjP0DNO/PHVGIn6gl?=
 =?us-ascii?Q?FRuVWT4NUrkyJGTK93nqQ1YuB9lFtLpNhjUe1Cye8oHbGRlG6495TbILELws?=
 =?us-ascii?Q?B7BqksFf68SUxDKUUd1YQHKrZyXJBNBC7TAIcuU3FPoLntuvx7kAmv15CVrc?=
 =?us-ascii?Q?DGm5hF59T6G106z2VXs+VKXMeAMcnTv9KBWFbkN5jgdgVuJRBHhMdnmKYfge?=
 =?us-ascii?Q?XhcxcWF3xvpXAsKja+lLD88zyALHPvLpZO8IzqZcn2cFdT9scvgI79aLitkl?=
 =?us-ascii?Q?hTEYO0MSoLJQ0Qiu0kbf4wKBjV+4TlpJv4NnMQxnUTVXxjUuhZTW5059upoh?=
 =?us-ascii?Q?3RGYxCiY/TMphTVKFOcD7qqR8jE7yJLQpiie4HK6l9CmlMyP4WAoNFur3HMQ?=
 =?us-ascii?Q?gpYZNS3uJ2dywW+X6vS0r9BXV+RxQKzHpHlILOCvTj3VTA6xAyt+uvcMPfcE?=
 =?us-ascii?Q?WA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: OyKqImWcmi24ewahmfGrFum0lJx84oX5/mHmlxj5b4AVrZ3/gc1eV/q9Y1Wwj5zkcWzAZWxz7oR68BXPWkN+Ldg1bwIJ27GFuc14FpNjfb4njtLn5KJRCVmIsxFYfXixWA9G9vufxGwz/J0rt4K+8GfycJER1JOnBVVMbirVAxmzrO+IPRk7Eh5G6R/Jk/nXr8019lSgDkT++vOVx4B6ZTAfaXq/0NBxolwnXQaJwQHvF2qykY6lnrQFhq1VQ4t0e5j40p3IKr0n82XRh/9B2myF+e88DrfFpYutolIy9/iCBkBTCktMk0FxXZtqi7zQqYlH7F7QWK2g1XPnc4R6Kzuwv+lBoJG/VRGxEJ89QezlgUByzdJxAlTXJNXlHqfoXYO6S44NDGVJp7VH0eM4ZRa+2sRV5KwehJ6LDcfV9KPUjXbO3vydUw2l7myclLycUu7jMw0W5zYoTLEXRrzm1a+Ss1n+kILqX8+vHXdoqOBxXHZpc2sEUnfbBtWh3s2R8T3YWmRD3oKMbjBZN3EOlITX/N1Utb23Mg8yKM1oapRSCyckWfc9Phcq/sulJ3JjvSuOgaLsty729JVc9Qk7z1hY72UGj+oTxLwkjbS9PNg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b442cf70-af22-45fd-275d-08dd5046bf02
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:04:53.9780 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IaFfSGin/kcuNEByvORTVOnv82VOcIxJ3C5MkChhjx1gcJYP16OApgGZF1E3PizBZW8gZbVs3gqCHMbQ5A7GLg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6094
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 adultscore=0
 spamscore=0 mlxlogscore=999 phishscore=0 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-GUID: 4_KroWN-6G13aU5dV3d4zfS2IRJa7E-P
X-Proofpoint-ORIG-GUID: 4_KroWN-6G13aU5dV3d4zfS2IRJa7E-P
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

RnJvbTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+CgpXaGVuIHVzaW5nIGdy
dWJfemFsbG9jKCksIGlmIHdlIGFyZSBvdXQgb2YgbWVtb3J5LCB0aGlzIGZ1bmN0aW9uIGNhbiBm
YWlsLgpBZnRlciBhbGxvY2F0aW5nIG1lbW9yeSwgd2Ugc2hvdWxkIGNoZWNrIGlmIGdydWJfemFs
bG9jKCkgcmV0dXJucyBOVUxMLgpJZiBzbywgd2Ugc2hvdWxkIGhhbmRsZSB0aGlzIGVycm9yLgoK
Rml4ZXM6IENJRCA0NzM4NTYKClNpZ25lZC1vZmYtYnk6IEFsZWMgQnJvd24gPGFsZWMuci5icm93
bkBvcmFjbGUuY29tPgpSZXZpZXdlZC1ieTogUm9zcyBQaGlsaXBzb24gPHJvc3MucGhpbGlwc29u
QG9yYWNsZS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFj
bGUuY29tPgotLS0KIGdydWItY29yZS9mcy9zZnMuYyB8IDMgKysrCiAxIGZpbGUgY2hhbmdlZCwg
MyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL3Nmcy5jIGIvZ3J1Yi1j
b3JlL2ZzL3Nmcy5jCmluZGV4IDg4NzA1YjNhMi4uYmFkNGFlOGQxIDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUvZnMvc2ZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL3Nmcy5jCkBAIC00MjksNiArNDI5LDkg
QEAgZ3J1Yl9zZnNfbW91bnQgKGdydWJfZGlza190IGRpc2spCiAJICAgICAtIDI0ICAgIC8qIG9m
ZnNldG9mIChzdHJ1Y3QgZ3J1Yl9zZnNfb2JqYywgb2JqZWN0cykgKi8KIAkgICAgIC0gMjUpOyAg
Lyogb2Zmc2V0b2YgKHN0cnVjdCBncnViX3Nmc19vYmosIGZpbGVuYW1lKSAqLwogICBkYXRhLT5s
YWJlbCA9IGdydWJfemFsbG9jIChtYXhfbGVuICsgMSk7CisgIGlmIChkYXRhLT5sYWJlbCA9PSBO
VUxMKQorICAgIGdvdG8gZmFpbDsKKwogICBncnViX3N0cm5jcHkgKGRhdGEtPmxhYmVsLCAoY2hh
ciAqKSByb290b2JqYy0+b2JqZWN0c1swXS5maWxlbmFtZSwgbWF4X2xlbik7CiAKICAgZ3J1Yl9m
cmVlIChyb290b2JqY19kYXRhKTsKLS0gCjIuMTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
