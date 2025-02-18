Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4B6F1C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:04:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRvO-0000rO-Nx; Tue, 18 Feb 2025 13:02:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvM-0000gi-3W
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:24 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvK-0004xL-2O
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:23 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMasg014015
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=2AJu2ixyPscX2u4WmS
 aSVDrlCHsW60+4Yv23+yW1g+U=; b=QDCxJV9P89YSIOL03J6VSZg+DjYNCd5GGg
 lEsIZkFMwuzZ54d3AH4gnqVqUWRuja9zfMf+WGGXZT19fXMGWIoPVc9G12xgJpgl
 1KgBzRDx8uphNP5vj7LfsGBIJqrfvd7KkPBOYhFuF8i9nPRnBsphUamGwNDku2m2
 p9JM8tFTMz1w4gdsNcCglTiA7Uek1c+9DzmocuWzPxosWO0AGcklR/0ti2zHvKXx
 hJ3bt8GyOOTwHwuw8PwkwWHr3vVFIe/2/yIPiAVR0QWYtjv97+lRrx755BGBYzcN
 9SfRLVku59u/IQmAbVgH01Sd0vjYo6HQvYd1f3HwFMd6dCCt/yhQ==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thuaf5pp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:20 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51II14T4028405
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:19 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2040.outbound.protection.outlook.com [104.47.55.40])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc95vam-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:19 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TvuzNdb6ehZANJ9WWk0uGHmPJOej6C9dUnIy17sXNtyUDZ/TuRQ115BZqbHEUMC8WuL9zx41OiNDDmhUtpdhmukr9obdYlEWfVlBz3/Pugkpx47mxyX2+dzbVtjv7KirT9y5XdYx6hXPr2V8cmZPHBaMtgacL+0Lgvh5evGENCfs2MrGyekTKNofALYrNzWGf8v7qrgBcmMj0G0jlSW9uM8jh2vOHksT7GSbLPAC2Mic1dM2UuYoyF4TNbzPM2OSIM2xdD5earmFmO9rG87D+uhU8EUBQiFZ3tJ9Bmo/8F01BXmalGuMNNTl7VGnShr05GjnuPxQi/VauabVWPdr1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2AJu2ixyPscX2u4WmSaSVDrlCHsW60+4Yv23+yW1g+U=;
 b=KypIWw1IJm17T5FBzU2NiFU0SzMPDxtHm+C3gmmbV9FrD2/ir0SI2wdz6OH7KoKEKiZa+XGLvJCkhXRzzNeduNUUmi4UoWNj7FDnGiaHEufr1+wwt3XqfjvQJrBNn0+bCtGtNdlnJWOPU7nBl/9TqY4gggVeCTc9vhZ85bXQyeC/ZWCvbsUayfr8AVMxJ0CXG/86XUQ0b1LH1/SBxHy/DUBJh0/10+0jSXloODfDnBoiKyLsJ2uKwjhUIKarySNmRdHsw6JLnQpeyMjtdg7CT/6xSvQmPXa7y+aKFAWlt9o4bqELgHEEfHamOCOCoGYfqmmEzDnGWrHHN6h00iLkTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2AJu2ixyPscX2u4WmSaSVDrlCHsW60+4Yv23+yW1g+U=;
 b=o1Lc5wyMu0SVywyyKcWlg53mOONT4xLM1ClnQf0RmhjzaU8q4IYsTgfcTbdH0XPQbD58CpXTJA8mCgfb8PjP4M9dBV/APsSDvJBMRavdyHgcwrDewvtPWru09S4UhiAcjcaAP+WNbe9eJuwfLvZlO9bcNoYVvkBCJeptU89z9ME=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:02:14 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:14 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 16/73] fs/ntfs: Track the end of the MFT attribute
 buffer
Date: Tue, 18 Feb 2025 19:00:22 +0100
Message-Id: <20250218180119.16617-16-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0001.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::20) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: 7da9f3b2-5f5d-4baf-7dc2-08dd5046600c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?ePT4/iUAkW9G71VmXn5zI5AvyrDnoaWilQ2ksdJsjTC1uJGOezeRo9YRadVK?=
 =?us-ascii?Q?PvxH4gQmaM7U8h3ClLeFUTYsBixzXYmTu4bnQlD2WMT9KMT7Zxb1Gyqk+XZX?=
 =?us-ascii?Q?Sc9fnwlOi8sX4z5MiCMqPDXQam8/z93xbe9iJJ6e9NzQ5S7x1hzz84kRuaYc?=
 =?us-ascii?Q?U0X+KBFVUhjJ1ocWeNGvLNVBCCNsHXZCQJwjanB1nkDhZ7NWf0+3Vi4N1Okp?=
 =?us-ascii?Q?p8MXQJqbudW6BXZLd4TyRjX1ZVPTEEzoAmQWMC9FM1hB6iF8TAposvLh7MyN?=
 =?us-ascii?Q?fmbwU+0gvFY7NeocXnpvzD0giKbAlEAycPtBEuRR5NPs7kcPBxib3shrZON3?=
 =?us-ascii?Q?nuAly3iD2EGradk83MVAfGnpOY4DGZNV4rylL+QXpLRj7Up0jzSxtwFFmNby?=
 =?us-ascii?Q?MgAQWWQle3NTqPYZJu8/sNjhOwMeBaWp4YVRmNo5VJsWQnN0N27gjhK9B1xF?=
 =?us-ascii?Q?iEdPKflI+PKVPvmhjHQsy7P3fnVfX46RpYXTBWwBxmD6ktWB5pzbUJiwcdXc?=
 =?us-ascii?Q?mM+ULJ01bcc+piOhFmfCZpsTZu9yrAsfPRo+ZeWRB/rB+sq2Ec0h0Wgpjzql?=
 =?us-ascii?Q?tRbAd0ja4fd7vF0JwkDd44HFj+ODNlz6bb39IIow5ykxf1EcHbRMJgDTKMCa?=
 =?us-ascii?Q?jS22z5wiizYy3UhzAXh8j/uTJRTmLFALyjZ7sYC+iyiEzcZJo5HkOxYsazxH?=
 =?us-ascii?Q?mPVgo7+dRjfA50zra149BmIU2k88myjWTAaRz2Yrs7h5gSZttAih3/4qBvvS?=
 =?us-ascii?Q?CKbPWwYKkafRA3JIvT4/yJ4PfMYtguBw97gNMlSgAcFxkk7iV8MkmWWjc0mN?=
 =?us-ascii?Q?pxMH1pQM8nVVqEwM3yGzKQdiioZqAEhOwKjeLHzbUfVjT1y+m1aZo7Ucr5e+?=
 =?us-ascii?Q?JmdZSPS9fB3QTrHbyMKE5KHldSBKQavor4il7/PDV8SXR6iMchJVBa3KxCnF?=
 =?us-ascii?Q?IFUD4yvDVf3JxIz36DZbMFEOhGx20SIqAkoiLm6pEL8mWuOfberKHSWIUhXt?=
 =?us-ascii?Q?7KWoaGouS7q6oaq2j68JtdsX/MVCqPIH55+v17Hpw+3RWv/lVyIMD9zRxZ/8?=
 =?us-ascii?Q?N+qFS0zAWSHS8sY66MV0ieOAZWlf8v07tXmnVmrZOfTWi0SbVMWuMhcq7EX3?=
 =?us-ascii?Q?cQRvkjyiEyZfo+v+m8/93K9Urz6wpKHDG+vPx2Nc9KDeh0VVg8s3Vs6hG6Hp?=
 =?us-ascii?Q?3CX83J9YlHa9mk5Hq5Z3vmj7s4N8OBZTMWj/wvI+sT4xvJMmARq4bHxuOGlx?=
 =?us-ascii?Q?cM3dIjoXY9cJWj/0hmDw9J5ttFH2MbJFqNWGvAik0CXWtFz8wbyCauVfkKvj?=
 =?us-ascii?Q?Zdk/JdR+DORaJ9Rs0HmA6dXl1BFOE8savfTjf4+vpCe01U5uuHl+86ZU3qzE?=
 =?us-ascii?Q?RwH6/bt6CjG29A5kDxy91pJACckw?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9WRb4VIqaezOlqL6GloUa9ZklYKu7bKSY2IF6oMnJ7JgpbGLcMGqiS2/XccF?=
 =?us-ascii?Q?lSgFI5OVfG8fK7beaUhhEZyCQJvMHN++LjfdL8fUz24Mky06lpcSlrf2TxEG?=
 =?us-ascii?Q?DpPueJH5eK0p6psjgkxpdOAVejoXEwpcchbhidj8EJMfPdiv7T2zFUcU8kGN?=
 =?us-ascii?Q?FLAN5AolLLb+5PCZqxrwvRZIGNNK3CFkfz2TwklyR12Db1r0ZFb9OK47S/ys?=
 =?us-ascii?Q?lt21a2SdtulqiXXSUfs9uKLK9y0/e2u5A1NS3FBqJCUd0iFXWvHF+9rASbzz?=
 =?us-ascii?Q?qp3ATSlqiIL1K9Pb9cmT6fDwSaFbEWggRTqF2CfeT0GMyXjJ4j78CjGUGUR0?=
 =?us-ascii?Q?82Bj4W9eWkejJHcsYjnw2BUQOx2aOm4tM9Y70u8G4zDweIRkMsCEzfrl17La?=
 =?us-ascii?Q?DNx+Is8TWwJFGWlXNl0j8D0I24EGkn3Dpnk/T3A4fm8vxTvWa3kjysiXSPAY?=
 =?us-ascii?Q?P/z/OhVYyf0mP8Sbx0ib3CAULof49Q1cw6/io3ycRic/KbjEhzrhX1Js7Kgl?=
 =?us-ascii?Q?NXO/ULAAtQt/EIeyUiFZKIsHa4Z4qvc050HJJgW03ZjcXj+qkH/48IN0m6ke?=
 =?us-ascii?Q?dbnbE6j8WVf81VRB3DG+IlOGY4ZY3Qy7PqjOdRYOKwni/rr1z9IybaHhgTjF?=
 =?us-ascii?Q?B36o20J90aceUfrYn71JIua0RHqthO9RI/t8j0x1uuA3lLJHHUq2scX6RoAh?=
 =?us-ascii?Q?hSg9Es2km5JaxcMqGOXZ55jYVXlgCX3xsUio4twnTpv7VHZYQE9krCMFUtUR?=
 =?us-ascii?Q?mw3YdJXhCOU3H3wsJH2cF4RMjBBfjUTvykjIOWZlF0eTPUfIsXun8sSQtGo6?=
 =?us-ascii?Q?DsyQtcuJfqjcWK6SpltKwFbm1Xw8qSQvECLTpwkIIJig6I/1NM6Ok7nvNgYl?=
 =?us-ascii?Q?hXnMWdBu2ZIYTI9CMEqg/TZfAfnydv9pxkif+TXxmM2VojGXO5D9eoeWsDoe?=
 =?us-ascii?Q?iIuEXvIM4RfMS/wPsuF7/13kCpIz0dGe0z1ckdwwI/jl2Wfx6f9m5eTyj0I8?=
 =?us-ascii?Q?hol0sfi1it1BH9nfK7sSrE+sLo7PmgasKjcGeier+vKW+VnzeYqX6FIMTy0f?=
 =?us-ascii?Q?d9ABPaaZeJTO2mZ6OXTQH+Yvbj3A20M059Uo2rce/Ade0t4RTPiuLehi/e8w?=
 =?us-ascii?Q?I2X4tIdFgGXFMBuryQxBuC8V4S6jLn+0YyJk/ERS9681ahl7ewyKp1uJje0f?=
 =?us-ascii?Q?ha5qej/I997kmfeUQsGXaV8o8TaGSfmLiK5JKU5Tslt8PoxdvmTlsBrW5HMA?=
 =?us-ascii?Q?BKhnw4mX7/YftZfmE30hvsDtrl42Fmc35oaIOD+i7ggJAATBCTcOd8jdR/wr?=
 =?us-ascii?Q?rBIsDAXqdLqgi2/4MMKIpbHEzaUHAjuqubdTqgYrM2GW1bWDqADToYsOVvaR?=
 =?us-ascii?Q?4RVzxQ7DV8xMAiHbbKfy8a7jtfGAeJLPPjpmulgXkB5Adw26eup41iR39FC6?=
 =?us-ascii?Q?t/usjjhHi3Z5LCjaA61YP3fz3gnORoaXvXKNi6iBwTQuBoOPjzNI1LAf0R3l?=
 =?us-ascii?Q?F6xZYtPAjiW1dbINyNXojN3gCeAFbSgN9pZ+XUSDJFm3UguHGudgZU9+VjFy?=
 =?us-ascii?Q?P0QFnbLWe28zcocruIEinN25I4w4pZAP70lolPWy4FzdLq435/OAPWikw+Ir?=
 =?us-ascii?Q?TQ=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: qpwk2gEc5fuXln2TL9WzKF/EI1qyFB0+7UTGt+qdHeOJzPgQPh2pUj2uASufsPMk3AEmuQ+s/Fh1SR01RCgV7CtrRWzprG7jb6htLTXF+GbKFFm9rKIuo397BmoGDzIfAoUMbom3njVyLJEoFKOm1amh2LfUeKWBWHM9gFbGoLprGoMh7kjf1iXeg5E809+IgbEbjX3rYvHQ9DqVHL5itpvpDEC4lrk6RN5kXWQbm7dJq1LrcPJiNb6DfmnbYbzxYLFFotFjXT4aPgm1GA7OjvCbyn2a1wKqZG2zAYQBYAG5ppyh7JIkVYNgGjjLypjHwNkVYyWWQm0U7tGxTGMSJAG4t4Zadrxqst92MHKLiL2IdOvbYf4ZT9kyujFpWg1IDO9tdSPuqjp3K90tfIQi8NNyYRLGl7U3XgHcOtspn4AFRCtna+9iUZBouUENpu8rsyeXMbR/f+/yy+eS93eH+0YXL/U+WsIqvQCzYLvw5G5jjSqyiBOJeT755S+nXNp+DzPL+RmKN30CRN2eKmCLwhSxE6jzsNM0ktD9EXkBKgfUMBkaWln4w8YJbD49SU6ksZcve9+DWhHPOmoNCoQbLk7vFcexLzN9jY11qHmxrIE=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7da9f3b2-5f5d-4baf-7dc2-08dd5046600c
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:14.6719 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RyvD+QZb4cmSHrM+Elh0JPttC+bE8rC265jx3Heb47h5fustqqhOB14YzKHO5O+fQKcO1wNIanYku3inwNrKdw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 suspectscore=0 phishscore=0 mlxscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: eyPHG8CQ0ak9ZA-4pkJFaoLcf2c21nu2
X-Proofpoint-ORIG-GUID: eyPHG8CQ0ak9ZA-4pkJFaoLcf2c21nu2
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001,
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpUaGUgZW5kIG9mIHRoZSBhdHRyaWJ1dGUgYnVmZmVy
IHNob3VsZCBiZSBzdG9yZWQgYWxvbmdzaWRlIHRoZSByZXN0IG9mCnRoZSBhdHRyaWJ1dGUgc3Ry
dWN0IGFzIHJpZ2h0IG5vdyBpdCBpcyBub3QgcG9zc2libGUgdG8gaW1wbGVtZW50IGJvdW5kcwpj
aGVja2luZyB3aGVuIGFjY2Vzc2luZyBhdHRyaWJ1dGVzIHNlcXVlbnRpYWxseS4KClRoaXMgaXMg
ZG9uZSB2aWE6CiAgLSB1cGRhdGluZyBpbml0X2F0dHIoKSB0byBzZXQgYXQtPmVuZCBhbmQgY2hl
Y2sgaXMgaXMgbm90IGluaXRpYWxseSBvdXQgb2YgYm91bmRzLAogIC0gaW1wbGVtZW50aW5nIGNo
ZWNrcyBhcyBpbml0X2F0dHIoKSBoYWQgaXRzIHR5cGUgY2hhbmdlIGluIGl0cyBjYWxsZXJzLAog
IC0gdXBkYXRpbmcgdGhlIHZhbHVlIG9mIGF0LT5lbmQgd2hlbiBuZWVkZWQuCgpTaWduZWQtb2Zm
LWJ5OiBCIEhvcm4gPGJAaG9ybi51az4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2ZzL250ZnMuYyB8IDM0ICsrKysrKysr
KysrKysrKysrKysrKysrKysrKystLS0tLS0KIGluY2x1ZGUvZ3J1Yi9udGZzLmggfCAgMSArCiAy
IGZpbGVzIGNoYW5nZWQsIDI5IGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2ZzL250ZnMuYyBiL2dydWItY29yZS9mcy9udGZzLmMKaW5kZXggOGE1
Mzg0MjQ3Li5kYmRhNzIwZTEgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9udGZzLmMKKysrIGIv
Z3J1Yi1jb3JlL2ZzL250ZnMuYwpAQCAtMTE5LDEzICsxMTksMjAgQEAgc3RhdGljIGdydWJfZXJy
X3QgcmVhZF9kYXRhIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBncnViX3VpbnQ4X3QgKnBh
LAogCQkJICAgICBncnViX2Rpc2tfcmVhZF9ob29rX3QgcmVhZF9ob29rLAogCQkJICAgICB2b2lk
ICpyZWFkX2hvb2tfZGF0YSk7CiAKLXN0YXRpYyB2b2lkCitzdGF0aWMgZ3J1Yl9lcnJfdAogaW5p
dF9hdHRyIChzdHJ1Y3QgZ3J1Yl9udGZzX2F0dHIgKmF0LCBzdHJ1Y3QgZ3J1Yl9udGZzX2ZpbGUg
Km1mdCkKIHsKICAgYXQtPm1mdCA9IG1mdDsKICAgYXQtPmZsYWdzID0gKG1mdCA9PSAmbWZ0LT5k
YXRhLT5tbWZ0KSA/IEdSVUJfTlRGU19BRl9NTUZUIDogMDsKICAgYXQtPmF0dHJfbnh0ID0gbWZ0
LT5idWYgKyBmaXJzdF9hdHRyX29mZiAobWZ0LT5idWYpOworICBhdC0+ZW5kID0gbWZ0LT5idWYg
KyAobWZ0LT5kYXRhLT5tZnRfc2l6ZSA8PCBHUlVCX05URlNfQkxLX1NIUik7CisKKyAgaWYgKGF0
LT5hdHRyX254dCA+IGF0LT5lbmQpCisgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JB
RF9GUywgImF0dHJpYnV0ZXMgc3RhcnQgb3V0c2lkZSB0aGUgTUZUIik7CisKICAgYXQtPmF0dHJf
ZW5kID0gYXQtPmVtZnRfYnVmID0gYXQtPmVkYXRfYnVmID0gYXQtPnNidWYgPSBOVUxMOworCisg
IHJldHVybiBHUlVCX0VSUl9OT05FOwogfQogCiBzdGF0aWMgdm9pZApAQCAtMjM5LDYgKzI0Niwx
MCBAQCBmaW5kX2F0dHIgKHN0cnVjdCBncnViX250ZnNfYXR0ciAqYXQsIGdydWJfdWludDhfdCBh
dHRyKQogCSAgcGFfZW5kID0gYXQtPm1mdC0+YnVmICsgKGF0LT5tZnQtPmRhdGEtPm1mdF9zaXpl
IDw8IEdSVUJfTlRGU19CTEtfU0hSKTsKIAl9CiAgICAgICBhdC0+ZmxhZ3MgfD0gR1JVQl9OVEZT
X0FGX0FMU1Q7CisKKyAgICAgIC8qIEZyb20gdGhpcyBwb2ludCBvbiBwYV9lbmQgaXMgdGhlIGVu
ZCBvZiB0aGUgYnVmZmVyICovCisgICAgICBhdC0+ZW5kID0gcGFfZW5kOworCiAgICAgICB3aGls
ZSAoYXQtPmF0dHJfbnh0IDwgYXQtPmF0dHJfZW5kKQogCXsKIAkgIGlmICgoKmF0LT5hdHRyX254
dCA9PSBhdHRyKSB8fCAoYXR0ciA9PSAwKSkKQEAgLTI5OCw3ICszMDksOSBAQCBsb2NhdGVfYXR0
ciAoc3RydWN0IGdydWJfbnRmc19hdHRyICphdCwgc3RydWN0IGdydWJfbnRmc19maWxlICptZnQs
CiB7CiAgIGdydWJfdWludDhfdCAqcGE7CiAKLSAgaW5pdF9hdHRyIChhdCwgbWZ0KTsKKyAgaWYg
KGluaXRfYXR0ciAoYXQsIG1mdCkgIT0gR1JVQl9FUlJfTk9ORSkKKyAgICByZXR1cm4gTlVMTDsK
KwogICBwYSA9IGZpbmRfYXR0ciAoYXQsIGF0dHIpOwogICBpZiAocGEgPT0gTlVMTCkKICAgICBy
ZXR1cm4gTlVMTDsKQEAgLTMxNCw3ICszMjcsOCBAQCBsb2NhdGVfYXR0ciAoc3RydWN0IGdydWJf
bnRmc19hdHRyICphdCwgc3RydWN0IGdydWJfbnRmc19maWxlICptZnQsCiAJfQogICAgICAgZ3J1
Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CiAgICAgICBmcmVlX2F0dHIgKGF0KTsKLSAgICAgIGlu
aXRfYXR0ciAoYXQsIG1mdCk7CisgICAgICBpZiAoaW5pdF9hdHRyIChhdCwgbWZ0KSAhPSBHUlVC
X0VSUl9OT05FKQorCXJldHVybiBOVUxMOwogICAgICAgcGEgPSBmaW5kX2F0dHIgKGF0LCBhdHRy
KTsKICAgICB9CiAgIHJldHVybiBwYTsKQEAgLTU4NSw3ICs1OTksNyBAQCBpbml0X2ZpbGUgKHN0
cnVjdCBncnViX250ZnNfZmlsZSAqbWZ0LCBncnViX3VpbnQ2NF90IG1mdG5vKQogCW1mdC0+YXR0
ci5hdHRyX2VuZCA9IDA7CS8qICBEb24ndCBqdW1wIHRvIGF0dHJpYnV0ZSBsaXN0ICovCiAgICAg
fQogICBlbHNlCi0gICAgaW5pdF9hdHRyICgmbWZ0LT5hdHRyLCBtZnQpOworICAgIHJldHVybiBp
bml0X2F0dHIgKCZtZnQtPmF0dHIsIG1mdCk7CiAKICAgcmV0dXJuIDA7CiB9CkBAIC04MTEsNyAr
ODI1LDkgQEAgZ3J1Yl9udGZzX2l0ZXJhdGVfZGlyIChncnViX2ZzaGVscF9ub2RlX3QgZGlyLAog
ICBibXAgPSBOVUxMOwogCiAgIGF0ID0gJmF0dHI7Ci0gIGluaXRfYXR0ciAoYXQsIG1mdCk7Cisg
IGlmIChpbml0X2F0dHIgKGF0LCBtZnQpICE9IEdSVUJfRVJSX05PTkUpCisgICAgcmV0dXJuIDA7
CisKICAgd2hpbGUgKDEpCiAgICAgewogICAgICAgY3VyX3BvcyA9IGZpbmRfYXR0ciAoYXQsIEdS
VUJfTlRGU19BVF9JTkRFWF9ST09UKTsKQEAgLTg0Miw3ICs4NTgsOSBAQCBncnViX250ZnNfaXRl
cmF0ZV9kaXIgKGdydWJfZnNoZWxwX25vZGVfdCBkaXIsCiAgIGJpdG1hcCA9IE5VTEw7CiAgIGJp
dG1hcF9sZW4gPSAwOwogICBmcmVlX2F0dHIgKGF0KTsKKyAgLyogTm8gbmVlZCB0byBjaGVjayBl
cnJvcnMgaGVyZSwgYXMgaXQgd2lsbCBhbHJlYWR5IGJlIGZpbmUgKi8KICAgaW5pdF9hdHRyIChh
dCwgbWZ0KTsKKwogICB3aGlsZSAoKGN1cl9wb3MgPSBmaW5kX2F0dHIgKGF0LCBHUlVCX05URlNf
QVRfQklUTUFQKSkgIT0gTlVMTCkKICAgICB7CiAgICAgICBpbnQgb2ZzOwpAQCAtMTIwNyw2ICsx
MjI1LDcgQEAgZ3J1Yl9udGZzX2xhYmVsIChncnViX2RldmljZV90IGRldmljZSwgY2hhciAqKmxh
YmVsKQogICBzdHJ1Y3QgZ3J1Yl9udGZzX2RhdGEgKmRhdGEgPSAwOwogICBzdHJ1Y3QgZ3J1Yl9m
c2hlbHBfbm9kZSAqbWZ0ID0gMDsKICAgZ3J1Yl91aW50OF90ICpwYTsKKyAgZ3J1Yl9lcnJfdCBl
cnI7CiAKICAgZ3J1Yl9kbF9yZWYgKG15X21vZCk7CiAKQEAgLTEyMzIsNyArMTI1MSwxMCBAQCBn
cnViX250ZnNfbGFiZWwgKGdydWJfZGV2aWNlX3QgZGV2aWNlLCBjaGFyICoqbGFiZWwpCiAJZ290
byBmYWlsOwogICAgIH0KIAotICBpbml0X2F0dHIgKCZtZnQtPmF0dHIsIG1mdCk7CisgIGVyciA9
IGluaXRfYXR0ciAoJm1mdC0+YXR0ciwgbWZ0KTsKKyAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05F
KQorICAgIHJldHVybiBlcnI7CisKICAgcGEgPSBmaW5kX2F0dHIgKCZtZnQtPmF0dHIsIEdSVUJf
TlRGU19BVF9WT0xVTUVfTkFNRSk7CiAKICAgaWYgKHBhID49IG1mdC0+YnVmICsgKG1mdC0+ZGF0
YS0+bWZ0X3NpemUgPDwgR1JVQl9OVEZTX0JMS19TSFIpKQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9n
cnViL250ZnMuaCBiL2luY2x1ZGUvZ3J1Yi9udGZzLmgKaW5kZXggZDFhNmFmNjk2Li5lYzFjNGRi
MzggMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9udGZzLmgKKysrIGIvaW5jbHVkZS9ncnViL250
ZnMuaApAQCAtMTM0LDYgKzEzNCw3IEBAIHN0cnVjdCBncnViX250ZnNfYXR0cgogICBncnViX3Vp
bnQ4X3QgKmF0dHJfY3VyLCAqYXR0cl9ueHQsICphdHRyX2VuZDsKICAgZ3J1Yl91aW50MzJfdCBz
YXZlX3BvczsKICAgZ3J1Yl91aW50OF90ICpzYnVmOworICBncnViX3VpbnQ4X3QgKmVuZDsKICAg
c3RydWN0IGdydWJfbnRmc19maWxlICptZnQ7CiB9OwogCi0tIAoyLjExLjAKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
