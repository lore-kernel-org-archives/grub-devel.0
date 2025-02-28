Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 89C78C19776
	for <grub-devel@archiver.kernel.org>; Fri, 28 Feb 2025 13:06:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1to03L-0000PB-A9; Fri, 28 Feb 2025 08:05:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1to038-0000JY-P6
 for grub-devel@gnu.org; Fri, 28 Feb 2025 08:05:08 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1to035-00071q-0v
 for grub-devel@gnu.org; Fri, 28 Feb 2025 08:05:06 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51SCfqeG006621;
 Fri, 28 Feb 2025 13:05:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=HNmpo/xlf1MOchrBAn
 /dAmJeenvQWTk1wgugRHNxy+0=; b=IW9XBju1QHJKjL6BIWlZnEmpF69HWp+fVS
 hAvEhbZDhl4mPCrKMgkDRS96Lqk/212BO7Yt3N3PMK2dXT3RgriVvaWvzO1MutAc
 bvmboQIXrGJrlx2QhmqBfNgaVbji2S3Oo6ELq9AM6n/DZ2pGCGkRCRnZBIv41Qmh
 5ycO82PL/YwwSzBhsuQnv0e+ZjvX5EL3v7A52aYpLhLZW8u3y9vIjbOVJKh9AqbQ
 KFF+X1OpzkF8R2ytTc9XEejmCOn0e7EgL62Jj4vahf0NxUHg9jTZ7pzyi/u354ks
 IZ7jf4v0BVrwlf36eU6j2eM1DP2E4ZpDFCKQ5BihmyKknPKFd2aQ==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 451psf5hvn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 28 Feb 2025 13:04:59 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51SAvr47013265; Fri, 28 Feb 2025 13:04:58 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2169.outbound.protection.outlook.com [104.47.56.169])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4530jwu45q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 28 Feb 2025 13:04:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=atZ3lD0V3UiSvFc2Y3PFCp94TnOBKiv52m0ceOV6nFw+DUmgTkOia7klC7JJWmFngn8ia2RLrgoqPlVfHOBelV8zwez/F5LkRkhFmxXkw0S857gt++3vkkhXx9LWkUJbaI5NoPjRWfGiZ4uUO+B4+Mqws498r+yS1ZEQfAZ3u5yo4RIAV03vD1V8s0hNscj9nnv+PodOcqbGNRPQRsVcdmTWHTkDIiCQBhLmmgMJkSZy2BFY9Q13N4QUft3RdPWMRiH5ZW2lF3QWYoIjnmUDZizjFQn3PM0gRMnIq12mTqvktPqUj5LdlUrMv2cufns2ylLJY5NONUcTyWVav7TRdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HNmpo/xlf1MOchrBAn/dAmJeenvQWTk1wgugRHNxy+0=;
 b=fkvxcMYi8gYE+amXHfHXULYV8hYP81Td5m8qdYta5Fe9UAIDIFwsbo9RKk59Hz1DwwU6Akx6P6mkHDcrkQQnF+KzwuiVTQe9Jpe3hYQ/LQtipjN1y66VVglWAnqEbt1Ia42yxUD8D2ZEYr8US9wyX9p42MCP1sKmPt3ZmShoRIWrJvviobDcDk/XOZRFZNPsmOIT3xBpzK+RPsf7ijOiOklXzpNkxJ6sT1063hw4THyHYgODQYv3W3iFoqcyj6wA3KRN7uHVRUO1gAodBFIk4un+MCqY+ALR5YmZh6jV3HvfN09q3B6+LwU01AV8Au/dFnp6MPuyb+0J3C7dFD9yQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HNmpo/xlf1MOchrBAn/dAmJeenvQWTk1wgugRHNxy+0=;
 b=KQ1xY6sZzvQiertmWMrzwVy+O1q6rqehq0h47CooO9hYI83C4TVjTciuDWUmWzv6DkWaS/veOhCHHLBVi/2GjGwdceo6PllzMjVT2N0yXSTLGQAQ2npo6Xq86v/9ddIDzsRkWrLzcwOvt1++iq1zbf/pW4NWEABu8qgOsVPq/us=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by MN6PR10MB7467.namprd10.prod.outlook.com (2603:10b6:208:47f::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8489.18; Fri, 28 Feb
 2025 13:04:55 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8489.021; Fri, 28 Feb 2025
 13:04:55 +0000
Date: Fri, 28 Feb 2025 14:04:51 +0100
To: b@horn.uk, Andreas Klauer <andreas.klauer@metamorpher.de>
Subject: Re: [SECURITY PATCH 18/73] fs/ntfs: Implement attribute verification
Message-ID: <Z8G0c7hYu1tLFjuE@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <20250218180119.16617-18-daniel.kiper@oracle.com>
 <Z8GIInpvyPBN5Zwr@memoxo.de>
Content-Disposition: inline
In-Reply-To: <Z8GIInpvyPBN5Zwr@memoxo.de>
X-ClientProxiedBy: WA1P291CA0014.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::22) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|MN6PR10MB7467:EE_
X-MS-Office365-Filtering-Correlation-Id: 0fca03d0-b429-450f-0675-08dd57f87f59
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?M6Y+YrCajbWSPvokdlAp7CbD2K7T0HfVjUHrTrLpgZ5j1Zs8tQq3oGwBiFPX?=
 =?us-ascii?Q?vshLrpfnPW3sBRSgOSXPZfkVMSeIjQTP3Qv4THmmH0uztjM42mNOojESsNVJ?=
 =?us-ascii?Q?F364djqM48HF5iGc8jI4tmn6FFA4vrnUqHP8l0QDc1/yzCNSgJ5jxiiGSGn2?=
 =?us-ascii?Q?nNKg0gJR57lpUFU991JSqRWQmuV21Nkb3UdECq3dsHuUzIZll7uzESrikJtZ?=
 =?us-ascii?Q?aREoEb3f9m4q/IjzFw6uOhCHEVtpgMsRFe0imhHJLJ1Ep7o7990wO/3pBW4o?=
 =?us-ascii?Q?npk+Oqd6SAp452dLpNVXS8J/U47ASf5ybAk38WV7k5RxBRZSypzQ0YqOTUQV?=
 =?us-ascii?Q?cSeheVlSDAWOrtfckTbu+GhMIQtYljYHCM1PYAtycjYr6zZOVEaQ47PYQoyb?=
 =?us-ascii?Q?Z74+VxXuvvZ6Qz7Bg8OVtPzn3tUVFzlX/QNzIKPZHgck70zRQxhdfJgr9R0W?=
 =?us-ascii?Q?CU225jULySLemlo1WGsq6FMP2NGtpsrXaTKj7MV7VYec52UHeO/gYT5kRbtS?=
 =?us-ascii?Q?nPHEolm6mU7IZLH/AMx2zspIPrOLR9kYHTJOL8et8dGDC+vKL5TLaKDM7pr1?=
 =?us-ascii?Q?DSHk4v8hyeDRP7wkSf7csIETfZsZ4gIohCO+E2zLnjpQy9y7+GM2/nz+h3YE?=
 =?us-ascii?Q?XXP14QaCRPCICyCaSAKo+Px7Y4thKbhThIGjrvl2P7f3Q9VT5IRr6tW1eZ6Y?=
 =?us-ascii?Q?rozno45kmmGLRj3pmzpOjJESHrqv7BbNEsToyGssW3nkSecfypCLw8LduEyC?=
 =?us-ascii?Q?9ILWKxNuVaJaFLBzHtlmQ3Ac+SKjv+rDAltZLfAZ8oj3kPnVy+vXzOl0mUQv?=
 =?us-ascii?Q?duqXekajL2kLh04uvKJamlIP9FhCPs6doPQwUepxE6Nq3z53cHhs44SGPaTz?=
 =?us-ascii?Q?ecMaV++CwiCcVnHDK1W7Z/LLswgB1yWc3nT3LeHIvYaACeKrCCYKR+OgqziD?=
 =?us-ascii?Q?4Y86RG8+MmSpNt2SzDO2t0G6KrF3v9fcStOVVRCsrQSYovDKv9A60X/9yTmN?=
 =?us-ascii?Q?RdJrzAnUdvGwgZWF8DJdeo5WvuerhjGFQHHUZNSMHd/2s42Llazg3pgGBLzO?=
 =?us-ascii?Q?IimavycAdZD7/FguKOF1ae/gw0hFo0nXSxZKFhdg1xXfEmiAbKEOID5dvmGS?=
 =?us-ascii?Q?InsmXnXbrgUl0rhX3bsGYkiIy8HojSqtb/tZEEtNEmUzt4urIK8qW+rZETIU?=
 =?us-ascii?Q?FmREhyWSP7nCLfueHXmrYL5KUlmHTfQKdMmpnDMWtkQyp2i7HVifMVb4gpfN?=
 =?us-ascii?Q?dyB2QiOroQKxeDmPRTsOHESSwJo62DpvVliBqSKpFk437ohM+A4C3HBapYov?=
 =?us-ascii?Q?3oPeiDnF9WG0nl3uTGoLCD4R60gFBQYA0lrTzNzACFsZQQ=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?W8buXVshMk3bpVCimQYa/ftpz3CQUMqCJFLW+R7LGirRFSbBG5TBZ6ScVhTd?=
 =?us-ascii?Q?V1eaEnSOM/PWhST4PMXkdvNu+lhuyjdKcPaHrH6/tAznULxltHlazAYkjmOk?=
 =?us-ascii?Q?8e/GGrtTB2+ZGtnkyf+gjZgcTxoAuL4NPeXmgDPEei41UfR26oiFnY+hu1sI?=
 =?us-ascii?Q?6Vh0OIr3SOlJDnhT9t+Dqk0KV0HI122qvumYtmuF7dgbPO0WhQqxbXrl7xR0?=
 =?us-ascii?Q?5I87dwkH/eUTMCeqDu5IgzAWuXE926YbgsQSnHvywZkP/A9HqYxmPUkqfav+?=
 =?us-ascii?Q?yTcahAuatAK8RxmCRf8wv5Yib+a+k4UjSUAj7qYxYjGxxhumKGncWgcIfBZf?=
 =?us-ascii?Q?5m7snVlfQjG6OKETa/wLGSZZ2DhBg6zN30Mgqq+jukmyX2sMLfDOYeYP/Yry?=
 =?us-ascii?Q?hH7JUffB4QScpiTBaXyO3P/xLtEsnlfOjhZqAuJEwEYJ45qx6FULmImVNAVr?=
 =?us-ascii?Q?651hMJNLqShEAMfB7/oztxPOy0a+FONoEoqo3WKntRjE04oJqGb4er1ykTAC?=
 =?us-ascii?Q?gkNCBKHvQUtgrCES5v4eK3XYbgPA7CywAILVihTnCOEPGMXlZIPvP7ongL+V?=
 =?us-ascii?Q?8pthRDp1JFF2u+w3flPahCgOp8AhvEEWvXUTp6b5vgoFR6McEAW1eG2G2sjm?=
 =?us-ascii?Q?4Dit/2pyuukU/Rql6CBqB/lTSD3w/IYeAfza/KaEZqlx8gHotKJvOJ5+sA5/?=
 =?us-ascii?Q?qDTbsDE47oOENPHKhQm5mpyrfTLcLTYyd7pTnpGbTqLcnarWVCCyGQXqG3Se?=
 =?us-ascii?Q?e5mH4xdg9OeWwYpFh5WZ5HSPjiDKaGmBu6aWk9SeXMQw3ogE3iEEhF9FNMno?=
 =?us-ascii?Q?nva/K/YoonbfjK/5Cw8a27naD/oggnk0OeNSlsEF9zxmvQJIpAj4lwFO1hTZ?=
 =?us-ascii?Q?s1/v0s3pErh0ugL0bAgszArnIgnFLrDKE67N5NA0SLvuNXa+F2PO2BmNWvXr?=
 =?us-ascii?Q?sNmW5GuGRGYWAEPAc6+IwA11W8ALF5KUTv9MktTp5S1ZZ5amDkUuxUIa826s?=
 =?us-ascii?Q?ZGkGLeJtjMb08KC4wnW2MyD6UXavdoFyvBKJNNFw7XuvwZamyLOqHE4ndgTw?=
 =?us-ascii?Q?bDxm5aZ5l4bP6sig2IvZE78wGSy7RDNlIGzdxM1ev967y6Evhc6M9q1nZI6N?=
 =?us-ascii?Q?iI7VHtZlkcofEwz+NKOue3v42yQnrZzJxPocvZRdbdVqeSSu73WVZUgqItb7?=
 =?us-ascii?Q?TjcagpKnDgfltbnqDJQVzLmg2JOJveRTNO2pBG7EwMRHQlExeaonP8N5U7TC?=
 =?us-ascii?Q?ubJJO+c+qsJcL0Bg+rdkwHvhEwMvuIjc8vSMbtG7VlP/7og2IFgjmaShBB89?=
 =?us-ascii?Q?iHXcAslSBpSsfSGeTzRYIo+EoFjOkvuLYkafUeCBwMgjcYpcDNJS8PejOjRh?=
 =?us-ascii?Q?xNnQee50W6XGdo5YwUSNM4V4LBl6u47YRf/f3ehBRkrD55xGb3nT6hd3jGVz?=
 =?us-ascii?Q?0AOII3dKaFhEBmf8tKZ4NFwyCjDv5qlqLqTtVilk3kaYCzgG+HgYpweOYOWF?=
 =?us-ascii?Q?sAStwSfTlWCkrqIrguNuUUHLbK3ximuvgXTW9Ce71b3qdkml6LSr1xK0uOXw?=
 =?us-ascii?Q?XwLFA3uSwpBmDy6p6NstBYAvnRDxR3bNz7jiTc4d?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: y1Ft65OyC0ylGVq5q55pMzGSBvztNx2hA8MbdFC+68r2pRjV+t7pYvue3GtgAawpKAaCeT2S6G1zPqjrnhfLIysPeFaCwOM7X2E51ENyApJ1NS2Nja4HPAFVhjhUKM+pqdX9IgDyIQ/wmbD7bWxpXOGBdJvaiyEtdu7cG81UPTbsAjElTbGs8VNL4/x0J9+/coPURq8PBMET0JNij40gbUVvarW4ljYSlgMIAL4lNquoR3li+ELGOgcntlBNBz7Nj1Qi/OzFIATDUxdCNQlVSylCj0F2+YQGuMQ/XdUI8aP4GHAPOnAnKu6gU03DgtGOMRnlYTaFTyES3j5AobO7o58wUDTBDn6Kpuhe2DR/NuwTh8wzLi4ZqAx5c8zbZAhuIy/mlXtsWZnwbaAEUr61bFBjm+dQsX5nofjdwqsx3XeAl/fI3IexK2ygxcrW0Sp52gzyHJs2oU9i6i8cdiNyAV7e3ei0vjf0EmHwUl2INHCXqmHByc9QOD7S5yfQco4FiDnLrHx13Utcb8i8SEhIYHkGJIh5s6pxZGtp3aJ4lSaRZ+i/Xh2gUuQhM/XLnrpMRNPfmpcu/NLvqbPhOPT89oBoaqEMhNKxMqRJB0drnK0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fca03d0-b429-450f-0675-08dd57f87f59
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Feb 2025 13:04:55.7977 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0Vc13aEBxVpriImZtaheT0OWLlJUsBgNpAf6Vtfd4Fne4++ihmQq85p3sI3lJlAnM/AahQMsBIBpwuoTuDKXvw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR10MB7467
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-28_03,2025-02-27_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 suspectscore=0
 adultscore=0 mlxlogscore=999 malwarescore=0 phishscore=0 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502100000
 definitions=main-2502280095
X-Proofpoint-ORIG-GUID: xPDdFaQDwNo-G0ASoisM-RRttxm_1U1s
X-Proofpoint-GUID: xPDdFaQDwNo-G0ASoisM-RRttxm_1U1s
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SHVoIQoKQiBIb3JuLCBtYXkgSSBhc2sgeW91IHRvIHRha2UgYSBsb29rIGF0IHRoaXMgYW5kIHBy
ZXBhcmUgYSBmaXg/CgpBbmRyZWFzLCBwbGVhc2UgaGVscCB3aXRoIHRlc3RpbmcgdGhlIGZpeC4K
CkRhbmllbAoKT24gRnJpLCBGZWIgMjgsIDIwMjUgYXQgMTA6NTU6NDZBTSArMDEwMCwgQW5kcmVh
cyBLbGF1ZXIgd3JvdGU6Cj4gSGVsbG8sCj4KPiAoSSdtIG5vdCBvbiB0aGlzIGxpc3Q7IGhvcGUg
dGhpcyBtZXNzYWdlIGZpbmRzIHlvdSB3ZWxsLikKPgo+IGl0IHNlZW1zIHRoYXQgdGhpcyBwYXRj
aCB0cmlnZ2VycyBhbiBpbmZpbml0ZSBsb29wIHdoZW4KPiB0cnlpbmcgdG8gYWNjZXNzIG50ZnMs
IHNvIGFueSBzZWFyY2ggY29tbWFuZCB0aGF0IGNvbWVzCj4gYWNyb3NzIGFueSBudGZzIHBhcnRp
dGlvbiBnZXRzIHN0dWNrLgo+Cj4gQmFzaWNhbGx5IHRoaXMgd2hpbGUtbG9vcCBpbiBmaW5kX2F0
dHIoKQo+Cj4gICB3aGlsZSAoYXQtPmF0dHJfY3VyIDwgbWZ0X2VuZCAmJiAqYXQtPmF0dHJfY3Vy
ICE9IDB4RkYpCj4gICAgIHsKPiAgICAgICBhdC0+YXR0cl9ueHQgPSBuZXh0X2F0dHJpYnV0ZSAo
YXQtPmF0dHJfY3VyLCBhdC0+ZW5kKTsKPiAgICAgICBpZiAoKmF0LT5hdHRyX2N1ciA9PSBHUlVC
X05URlNfQVRfQVRUUklCVVRFX0xJU1QpCj4gYXQtPmF0dHJfZW5kID0gYXQtPmF0dHJfY3VyOwo+
ICAgICAgIGlmICgoKmF0LT5hdHRyX2N1ciA9PSBhdHRyKSB8fCAoYXR0ciA9PSAwKSkKPiByZXR1
cm4gYXQtPmF0dHJfY3VyOwo+ICAgICAgIGF0LT5hdHRyX2N1ciA9IGF0LT5hdHRyX254dDsKPiAg
ICAgfQo+Cj4gbG9vcHMgaW5kZWZpbml0ZWx5IChhdC0+YXR0cl9jdXI9MCkgYWZ0ZXIgbmV4dF9h
dHRyaWJ1dGUoKSByZXR1cm5zIE5VTEwgaGVyZToKPgo+ICAgbmV4dCArPSB1MTZhdCAoY3Vycl9h
dHRyaWJ1dGUsIDQpOwo+ICAgaWYgKHZhbGlkYXRlX2F0dHJpYnV0ZSAobmV4dCwgZW5kKSA9PSBm
YWxzZSkKPiAgICAgcmV0dXJuIE5VTEw7Cj4KPiBhZnRlciB2YWxpZGF0ZV9hdHRyaWJ1dGUoKSAo
aW50cm9kdWNlZCBpbiB0aGlzIHBhdGNoKSByZXR1cm5zIGZhbHNlIGhlcmUKPgo+ICAgLyogTm90
IGFuIGVycm9yIGNhc2UsIGp1c3QgcmVhY2hlZCB0aGUgZW5kIG9mIHRoZSBhdHRyaWJ1dGVzLiAq
Lwo+ICAgaWYgKGF0dHJfc2l6ZSA9PSAwKQo+ICAgICByZXR1cm4gZmFsc2U7Cj4KPiBTaW1wbHkg
Y2hlY2tpbmcgYXQtPmF0dHJfY3VyIGluIHRoZSB3aGlsZSBsb29wIG1ha2VzIGl0IHdvcmsgYWdh
aW46Cj4KPiAgIHdoaWxlIChhdC0+YXR0cl9jdXIgJiYgYXQtPmF0dHJfY3VyIDwgbWZ0X2VuZCAm
JiAqYXQtPmF0dHJfY3VyICE9IDB4RkYpCj4KPiBidXQgSSBkb24ndCB1bmRlcnN0YW5kIGhhbGYg
b2Ygd2hhdCB0aGF0IGNvZGUgYWN0dWFsbHkgZG9lcywKPiBzbyBJIGNhbid0IHZvdWNoIGZvciBj
b3JyZWN0bmVzcyAobm90IHNlbmRpbmcgaXQgYXMgYSBwYXRjaCkuCj4KPiBBbHNvIGZpbGVkIGhl
cmUgaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvaW5kZXgucGhwPzY2ODU1Cj4KPiBhbmQg
aGVyZSBodHRwczovL2dpdGxhYi5hcmNobGludXgub3JnL2FyY2hsaW51eC9wYWNrYWdpbmcvcGFj
a2FnZXMvZ3J1Yi8tL2lzc3Vlcy8xMgo+Cj4gS2luZCByZWdhcmRzLAo+IEFuZHJlYXMgS2xhdWVy
Cj4KPiBPbiBUdWUsIEZlYiAxOCwgMjAyNSBhdCAwNzowMDoyNFBNICswMTAwLCBEYW5pZWwgS2lw
ZXIgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBGcm9tOiBCIEhvcm4gPGJAaG9ybi51az4KPiA+
Cj4gPiBJdCB3YXMgcG9zc2libGUgdG8gcmVhZCBPT0Igd2hlbiBhbiBhdHRyaWJ1dGUgaGFkIGEg
c2l6ZSB0aGF0IGV4Y2VlZGVkCj4gPiB0aGUgYWxsb2NhdGVkIGJ1ZmZlci4gVGhpcyByZXNvbHZl
cyB0aGF0IGJ5IG1ha2luZyBzdXJlIGFsbCBhdHRyaWJ1dGVzCj4gPiB0aGF0IGdldCByZWFkIGFy
ZSBmdWxseSBpbiB0aGUgYWxsb2NhdGVkIHNwYWNlIGJ5IGltcGxlbWVudGluZwo+ID4gYSBmdW5j
dGlvbiB0byB2YWxpZGF0ZSB0aGVtLgo+ID4KPiA+IERlZmluaW5nIHRoZSBvZmZzZXRzIGluIGlu
Y2x1ZGUvZ3J1Yi9udGZzLmggYnV0IHRoZXkgYXJlIG9ubHkgdXNlZCBpbgo+ID4gdGhlIHZhbGlk
YXRpb24gZnVuY3Rpb24gYW5kIG5vdCBhY3Jvc3MgdGhlIHJlc3Qgb2YgdGhlIE5URlMgY29kZS4K
PiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBCIEhvcm4gPGJAaG9ybi51az4KPiA+IFJldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+ID4gLS0tCj4gPiAgZ3J1
Yi1jb3JlL2ZzL250ZnMuYyB8IDE1MyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrCj4gPiAgaW5jbHVkZS9ncnViL250ZnMuaCB8ICAyMiArKysrKysr
Kwo+ID4gIDIgZmlsZXMgY2hhbmdlZCwgMTc1IGluc2VydGlvbnMoKykKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
