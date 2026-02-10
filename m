Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DA7BFEA3F18
	for <grub-devel@archiver.kernel.org>; Tue, 10 Feb 2026 22:06:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vpvrP-0000Ec-HY; Tue, 10 Feb 2026 17:05:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vpvrN-0000EQ-K6
 for grub-devel@gnu.org; Tue, 10 Feb 2026 17:05:29 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vpvrK-0006LC-No
 for grub-devel@gnu.org; Tue, 10 Feb 2026 17:05:29 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 61AInJK83796741; Tue, 10 Feb 2026 22:05:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:message-id:mime-version:subject:to; s=
 corp-2025-04-25; bh=9K3ilnxg9X1nTZKrqkJV7W9I0nH4Tb97i0+WC9vzyh0=; b=
 SCiFlfZW3Ods9jIhqn5hnmgC8E3bPGk8gXN7dxbcYtCvqE0q/jCNtMk31L4QuPDG
 aZmo4UHSEPxVXGS+sYF5jH7zVGNPiis02ObaZKlCpE0WqgtUGCflBCFItdwTBtoO
 lB9Vxh77vowE9ckATg+dOwUsGm6gqEw/CQDm86Wba2GXVoTNOTYWztkSVSyVE03A
 Qi1MfXp1Z1blTcHeCtrA6iBu8niglmORQmWYixVLcZE5urVtBR4Dva6pO+Hxm8xn
 nyaPcI1EX153tnq7XV087jiL8eZMTdqr78HUP2mE/iy/Jd5sQ9wGdqdqZkPTz/HT
 ShGQHQbT9hCrVRR5llsgXw==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4c7s7rsx1s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Feb 2026 22:05:15 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 61AJx4gd013036; Tue, 10 Feb 2026 22:05:15 GMT
Received: from cy7pr03cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11010050.outbound.protection.outlook.com
 [40.93.198.50])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4c826ypb22-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Feb 2026 22:05:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LcU35k1TTNicmtS4sGV3nz+xSgqplbsU13pC7GQ38Kf+ebcBh+pLRrYWotucyyPECieiL6HPDPNUvAVBFQzkcYOdKEej6LHed0GuT0iNIUk8u5nav8pu9KhPd8c5kN78gJmzNKmLQWslqxC+TzHRrH3hA6wq+J1ELZSXpMB6B18Ar2zkPSMO1v+M828t8yr4h51bCTON3Cux5hjf7N8+tnUqynjaNiWZ9R5gYOio+C5BdJyyvohd9H3F8BuQZ/6iIzOFPaIgEN1MPJtelzG2dPP0oL5poungiqJ1PLUP2ecdwa25guV7qufp7pyuSyWteq6SHP3S167s87E5qGmUlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9K3ilnxg9X1nTZKrqkJV7W9I0nH4Tb97i0+WC9vzyh0=;
 b=hhZ94JzwSIW03I0j1SjjDTu6m4/RDl1BonWLDsdXaTG1LIamql9l1gBvDgkidQOgZGS47i4TJLirIy2IL5WeqaiwpcOnnnC25I1P0JVIM44nnqaRe+oBmT6vnc14EKg1SXumT2CtjYQe8Jvvj9rA4THbQgNxeHBtZkDEwbStOkw3Hc91ALkA867TmsZFK1VaQ+p6Wu6h+NMTLYSPrEqswSwTZQa44DNvk3ilJnCQh/4cqlggcRDakkZn1B0dEmaOBs2vTwMVQytEuT/uWE+u3k6sPq2LopWqaAJgaOygY9baLeVZ5xjSwLIDU3v0WdNumcW6s1RzjxusleWP3eK0cA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9K3ilnxg9X1nTZKrqkJV7W9I0nH4Tb97i0+WC9vzyh0=;
 b=KryoLAz09/qy16miR0cmqGCl0TKkLcCv6bInnsw5uIuYNL7Q7P7+PG/ypcL6f8FihcAUtjcg+wPkxpKtyTUIF7eAnzuqxh1Q+UErnZlSl08Loitqd7iY4GjlH6Ar59PBNJKTdSl0rMbjbI07QrMdXUv+Bgiw1A8bPpsKOgEpBKs=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SN7PR10MB7046.namprd10.prod.outlook.com (2603:10b6:806:346::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9587.19; Tue, 10 Feb
 2026 22:05:12 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::fed3:ab31:a424:cf83]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::fed3:ab31:a424:cf83%4]) with mapi id 15.20.9611.006; Tue, 10 Feb 2026
 22:05:12 +0000
Date: Tue, 10 Feb 2026 23:05:08 +0100
To: grub-devel@gnu.org
Subject: Daniel is stepping down as a GRUB maintainer
Message-ID: <aYurlP77tWMVInSf@tomti.i.net-space.pl>
Content-Disposition: inline
X-ClientProxiedBy: WA1P291CA0017.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::17) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SN7PR10MB7046:EE_
X-MS-Office365-Filtering-Correlation-Id: ec457216-f639-43f2-4264-08de68f0767f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?S1hX5P3sUrDyol6I5x6cwbQ5+zi39YEo3FEPMnOXDd8EnLHt2IwiNdOKJfD0?=
 =?us-ascii?Q?XG+jtTLHUfAe+STvkO6NjPy57eZgQ+k9bW8pudsXxkjSbqP+tVGEX45W1o3W?=
 =?us-ascii?Q?I7+tjvT7hzlsRnKWFdFOkWmWcPVo9jt3ZWGFGsqI8OoMgajb9ya93dG5teUR?=
 =?us-ascii?Q?HZIuTzvu4TiznK52R9GR+7Fygc91LKCsCXMo5wX7sQIt7joJpFm0Y/xwoMmL?=
 =?us-ascii?Q?Nm2CCKGJNgTZd0LyJHHEBycHHfn6VIeSvT2yKM25ttNNfpdXU7p6Ge1Lcnp8?=
 =?us-ascii?Q?qg1AQb9EBnkXFz7REwYHINUgpAJ4CvNHpQ1snSMiPJFf1VYt7Zh9vQlzAhGT?=
 =?us-ascii?Q?RROJUMlowU05sHoKksSs/bA+JvIACF6Z8789iH6oK8GWIxI5Si1hU538W4x6?=
 =?us-ascii?Q?mFlUbhB/n5zZeSETn7ghFesVFI2Z8J35CrqTVvH/9KBJBuNhY52v1Dh8TK7v?=
 =?us-ascii?Q?pSAb2UVu4KuxYkIf956w8ikepwFNWeREJ7DfhESZaxZyn6kh+oSpTnkx5c+V?=
 =?us-ascii?Q?9hoAjiHjFpjKduK2fM0icUZx/xEo/qMy1KRosNx4rr+bEb+UB9CU7oPrQ1pP?=
 =?us-ascii?Q?IhAmu396Gm3YxAU5+cdFn+x7yIUqYTDcg/qIcp/t6eAgI86qz52aGRcoHxr9?=
 =?us-ascii?Q?HTgfiNyfX6vgpKXUZ4GihoGtOTKlQDGynjNuqsjFM9028Q0XzNocSlReyeK5?=
 =?us-ascii?Q?tFbJrd8JXm/TkswGlxdeaflXkSh1+5GGrx2CnlPeo46jLr73fZKD6hgN+Hj8?=
 =?us-ascii?Q?VHT/AF5yaJc3p6Ett5TkDR52Ab6ASGo4y6EyaKrw78rmTcuvjuIJDdLakVGz?=
 =?us-ascii?Q?HhtBierlE2qv0rtaiede+TQ8Gw0EyHLsflU8027+XlExDMRGS/lAt2jaX37o?=
 =?us-ascii?Q?UNzn/28bgM63ol7mF3JzNlusSyy7rgItT4lB3350YYUiu+wpLj8C5fvkLqwN?=
 =?us-ascii?Q?+Z4/1fCDDXrbIMorT0g1OcddFEnAxGZIlYXfLlVUXgUDisXcEW+BEdUCP7XF?=
 =?us-ascii?Q?yLjOm4WTJtZt+7bCRA7I6ADXVixeUG3rPH9n4z5yyWA2sHEy5tr2vniKIxwE?=
 =?us-ascii?Q?2sXm7aQxEdclG8moepB9ichjQK69De5WGHwEvGZD+5Wg0UGCvjLQMl420bcP?=
 =?us-ascii?Q?bhzwxuR5qYc1W/pPRM679qpHcR1IYylDSsAjj387ffDMCYPwS6VY5Gp65hqz?=
 =?us-ascii?Q?O+Yzn6MZbA5AY7PgRfdN7rF/KRmlK4NLkiUZb3ph8tEuuNgiOn0FpWYzPYiN?=
 =?us-ascii?Q?wFgUfgcxgRYkaoAFx4k+DbCTRiNs5i+Ut//mKF5H7hxH85IZvBtsZ6yBbEy4?=
 =?us-ascii?Q?VTfUl8FWLf84+vvKKZNQJD5QFnWFfK8F+1nMwizYSeYNfzv14wQUzitg9adw?=
 =?us-ascii?Q?fsmIUvNe/py0x/oFCJQ+feUwwqFtw5iwEB6Uf7E9dzITEVW3SrXyVLHK4MKm?=
 =?us-ascii?Q?pl8mPiXZqYlSYHeKWw7RSxY4ca5Gwt6JGrsbyJCM0ys5Enr3R6YKoqzq+7CE?=
 =?us-ascii?Q?cswQilgPKrB4zsW7ItA2patD2trUgwFn1hcSm9/3k/E5o0D7RddVhTakYvSJ?=
 =?us-ascii?Q?90QsDgCNxG3YSGewsS0=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eCShetxow7ua4xF6l09ZcKvCHtWbXWS26g+tgotiT4O8rzqGO2tQIgkeO4pc?=
 =?us-ascii?Q?Rio7qKdNOYo9YUyRRplFEIH9xbGKLZs0XuZujGUfsTs9jmVp5R+OCRrE2Xco?=
 =?us-ascii?Q?PjB8VHa5y7s6UxW2V6QQ4VdtX4BGPeYH1y8x+A3Gg6TDmt0XcTAVHNGvibAh?=
 =?us-ascii?Q?71H2ZJv48qZuKcQnphT6PirSysDwoXosM7gIR+21doTO+5ORA5OFMxxcm6UQ?=
 =?us-ascii?Q?v2owZ/TfYmO7SF2SCLhdxlZdw34nNmTb77AToGbJ7alcgsGtAAEzB5rczAKA?=
 =?us-ascii?Q?wlxOZm9UNPQ2CTWb1+sj5u0uJpItLmFonaatf5sbJoXuIu/GbamSSQqyNySr?=
 =?us-ascii?Q?O3JSiN4+IgEr5R+oqEq3nFBdS8L41TdZSwLUFDiz6JRPCk8dwUK9sm86x+t/?=
 =?us-ascii?Q?PTGVyglZSNBQnx7NcMXKOrWykmK7y2dLwaZXBpxDuJLuQONQR9ENj+36ddDl?=
 =?us-ascii?Q?daAPd+0rJ0LrUNJySCRNWGKLNZSJ3EDZmPGPCB7EtVnzTBnk+yt9F1qC/VFH?=
 =?us-ascii?Q?p+DN/HSSLqmiLB/bbOvjJzdgiC496jQfU8O9XXyeVyqT6h7vnRNQUGszdp6Q?=
 =?us-ascii?Q?MYDCtV3+rBkk4JT6sZTzAU8cBd8NO5rC0iPhV+hFfyD1uryAv+UGpwM2Jv2F?=
 =?us-ascii?Q?B/UFvWSCRQhV/7e3aAivCKb9nAoMBrGYXW5jJwHzVf0y5om2fq9iPl9pLRrs?=
 =?us-ascii?Q?aV/JOlCZ4aTzE1mGaDRRdK5t8/UiguO01XSYPglZT65Nb2iEDRXSJMo65+Wn?=
 =?us-ascii?Q?14IYMYyUa6zcD95FjCksh5Yxd6JIJN+BCbBMgVbgMxibCqeE+DbzY3fXP4bu?=
 =?us-ascii?Q?/+BuDrHbPmN9XecTQVQcJHxFpfPTRFPyvIt+Q1AXQzf/Mh04Bp094+tPen+a?=
 =?us-ascii?Q?ldA/hiS5tP7QksRaL7yxXMbDDYZxPp6KE91VQNjB1f1G2wuqPNgvaIip1/Qr?=
 =?us-ascii?Q?y85YcuNTLIiW/NmSi8BHvaZy4wF2i/Sug6erPwFLG/9EW+vRz3NrYWncZxlX?=
 =?us-ascii?Q?7GmdfyQV4FxVvOCHHEzAEs7iAl9fI/TtFSKfHHq76dvWMECKXu8ZJHMGRuR+?=
 =?us-ascii?Q?PUz2Lf2T2bSknE3avGvH2Tyuhkz4xqcQ68R+b1cDUJnf8TjhNRdXl9tSmQcv?=
 =?us-ascii?Q?bmm8DWEOkDzuf78LBWvD7LeHOPFyXXKu3Kqt9f9gn1RwmTdftDlVJ9ZnM5TS?=
 =?us-ascii?Q?1iklVh6YPVSseETSy4egc3146vtAj2c6Y/08wPwYXdqIj043JKc5BLJj7H2P?=
 =?us-ascii?Q?jnXumT9m01OT2gMi0CH6DmTZn1o7+2GT/OW9UFMf6xB/AJpr3gwqC1maEXIp?=
 =?us-ascii?Q?WWlEe5dlNm9vhTXSiKNJAp7KggqoGBHJdKx4yariIXKtQHbmGFXFa+GdiD3M?=
 =?us-ascii?Q?uW7WWhr0lZE5Qs8Va28zXbsvhzA2HLcXkB54z2fgZLCMvIyqDPu/MOgfL7UC?=
 =?us-ascii?Q?DMCx3BRFQ7jE2Cofrxu9eSjFDZoxjRllOM1hVRMb+8xl2SAlceYn2RLyh1uQ?=
 =?us-ascii?Q?ZudV6A7r2ovh0y+PaTp3AFmIc1v/fOjkq6E784vBqpr4JUWqxxzsQ35QBjpH?=
 =?us-ascii?Q?ekuTJxRxPpZ8ljkWeoOcHNoNfEAL1Xiuk6len3IsYxUwm1+oGoD0LfsxwkUw?=
 =?us-ascii?Q?RUavpYpkv16E9ZS7bYVYN8YVUPJjBVwEFft3cEFYU4+I08eCMuCSCqBA7OJ+?=
 =?us-ascii?Q?fpZgw28azV/TLS6uXjin1blxfIF6ikykxgPed6Xm68CFd2W++o+uP2MyKZ64?=
 =?us-ascii?Q?jYo/qTp5lA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: B8blu32ISy/ltdWXk6iSf7iOQrMWPUjdyRO53vQDlqkkrhBQ36x361xNJaaiwC3J6GIHyeL0pal1AigK6x78UzhVEYV/oYw8kHimVGtDeh9AB+e9GMH6knHpfOWINtlNh718XdvhgjY4Nd6eJtYVKlIUr/GzKnesi8fB92ez+buw2djMPpBxUjxObbgB6Mrs7kNTVWWK4whk4+rybVR00xtScryrkmX/Gzxn0TLPZdaL56zS+e4Ak9hyPNpxp4NYzohREfN47ekyt1q/gH05XeKBsIG+9Luv4PCjrFCc5nvJ7BqCWfV1ZdeCqtGcL61HQC51BqKkA2nzdOW7uPr1eGxGZMx1tI3kc7sVnHN1cT6eJyq1Ppn/DUFP7wdDsMP0a3pcXS1s/qRI2sUZDApmw2TddaSvLdSbBMCyTqFB42LYnSkV6Q/so05RuNjaieY9AV47RR+mdkEtvb8ZGmb852Wpf0jmMhXDS0I18wrvkKTDeva8KmjFUdoLv3zMR2rtIcfzrUOy9XLxj/fvqkZASUnCdmIiMBSM9w7I1EDDj0FqZQa09y95B7CpsUP0FtkMRFxG7C6x0P3a3VMdEUaGkbZC5DB+GGBonUfTXjpdYS0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec457216-f639-43f2-4264-08de68f0767f
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Feb 2026 22:05:12.4375 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 73ZmowPK02ov03fMmYkR5BYChQhHTVYzckPmDYKOmHIdAC9g4FQCjVbsUwsNWGwpc6PIP0sokzo1xuTJVLaKDg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB7046
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-02-10_03,2026-02-10_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 bulkscore=0 spamscore=0
 adultscore=0 phishscore=0 mlxlogscore=746 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2601150000
 definitions=main-2602100183
X-Authority-Analysis: v=2.4 cv=PZbyRyhd c=1 sm=1 tr=0 ts=698bab9c b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117
 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=HzLeVaNsDn8A:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Mpw57Om8IfrbqaoTuvik:22 a=GgsMoib0sEa3-_RKJdDe:22 a=Zlpuut5jSNiTtb9G1JwA:9
 a=CjuIK1q_8ugA:10 cc=ntf awl=host:13697
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMjEwMDE4MyBTYWx0ZWRfXzCwn5JeBvzj3
 9FzPvE6U030r/mkALq2RuapGa89wjfgViCo/FRVNikIHbKxY+PiscKd/Jvmpc0GHS1c5aYTqMv4
 mpXfl+DLItk6qeO4ZqDcNTRm6GblEmra54vVGVZz4IahMyGCdgpg4TGJUON5RdjXum/GLRcwg1R
 yjIRGx0jW2Gc1HKmtZRaIybvOQYfygGsa51upCtr0HUvVPY7lzRDfZR/l8gP6vdTt/49zuHYTVH
 6kUcFIgqIHoj+EVBG4cBy6yujwIST4LOwWLtTI1RjLsk+LWh1SWO/rJC8XdjrSvYYvrLszcl//A
 UZtDZZJLK7h7fXl5KxrHaKYRDgnn0Tif/pEnQCacV8ygagBcpYao1ukzqbPNet/tU4v14TTVCpL
 j5TczxApPU/CbFv9VD1YEDKblAB1dortB+u2uz6lrma2M0j5qFI0qJeCCGDJ/TolsXA89et3292
 vgUBJNHryMPmlMAGUut/pxdxuwiABrnGxFHMqwUA=
X-Proofpoint-ORIG-GUID: RLH7wZs8cZCu1_LeDweTZtNHL8HSH7G6
X-Proofpoint-GUID: RLH7wZs8cZCu1_LeDweTZtNHL8HSH7G6
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alexander.burmashev@oracle.com,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpBZnRlciBiZWluZyBHUlVCIG1haW50YWluZXIgZm9yIGFsbW9zdCAxMCB5ZWFycyBJIGRl
Y2lkZWQgdG8gc3RlcCBkb3duLgpUaGlzIHdhcyB0b3VnaCBkZWNpc2lvbiBidXQgaXQgaXMgdGlt
ZSB0byBzdGFydCBuZXcgam91cm5leS4uLgoKSSB3YW50IHRoYW5rIFZsYWRpbWlyIGFuZCBBbGV4
IGZvciB3b3JraW5nIG9uIHRoZSBHUlVCIHByb2plY3QgdG9nZXRoZXIKd2l0aCBtZS4gWW91ciBz
dXBwb3J0IGhhcyBiZWVuIGludmFsdWFibGUuIEkgd2FudCBhbHNvIHRoYW5rIGZvbGtzIHdobwpo
YXZlIGJlZW4gc3VwcG9ydGluZyBtZSwgZ2l2aW5nIGd1aWRhbmNlIG9yIGp1c3QgcG9zdGluZyBw
YXRjaGVzIG9uIHRoZQptYWlsaW5nIGxpc3QgYW5kIGRvaW5nIHRlc3RpbmcgZm9yIGxhc3QgdGVu
IHllYXJzLiBXaXRob3V0IHlvdSB0aGUKcHJvamVjdCB3b3VsZCBub3QgYmUgaW4gdGhlIHBsYWNl
IHdlcmUgaXQgaXMgdG9kYXkuCgpUaGUgcHJvamVjdCBzdGF5cyBpbiBnb29kIGhhbmRzLiBJIGhh
dmUgZXN0YWJsaXNoZWQgYSBncm91cCBjb25zaXN0aW5nIG9mClZsYWRpbWlyLCBBbGV4IGFuZCBm
b2xrcyB3aG8gd29yayBvbiB0aGUgR1JVQiBmb3IgdmFyaW91cyBkaXN0cm9zLiBUaGV5CndpbGwg
YmUgd29ya2luZyB0b2dldGhlciB0byBkZXZlbG9wIHRoZSBHUlVCIGZ1cnRoZXIuIEV4cGVjdCBh
IGNvbW11bmljYXRpb24KZnJvbSB0aGVtIGluIGZvbGxvd2luZyB3ZWVrcy4uLgoKSSBkbyBub3Qg
ZGlzYXBwZWFyIGZyb20gdGhlIG9wZW4gc291cmNlIGNvbW11bml0eS4gSSBhbSBzdGF5aW5nIHRo
ZXJlIGJ1dAp3aWxsIGJlIGRvaW5nIGRpZmZlcmVudCB0aGluZ3MuIFdoZXJlPyBZb3Ugd2lsbCBz
ZWUuLi4KCkRhbmllbAoKUFMgQnkgdGhlIGVuZCBvZiB0aGlzIHdlZWsgSSB3aWxsIHB1c2ggYWxs
IHBhdGNoZXMgd2hpY2ggZ290IG15IFJCIHVwIHVudGlsIG5vdy4KCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
