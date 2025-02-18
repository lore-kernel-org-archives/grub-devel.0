Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5C8EBC021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:02:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRus-0007ol-8I; Tue, 18 Feb 2025 13:01:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRun-0007jy-Ar
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:49 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRul-0004rl-Ca
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:01:48 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMcud008593
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=0YQR+4Q8D+6ARGLClw
 CFvL1WxcqQxMjqJe8XuoILZjA=; b=OIiRl4MXtfOKMKquwHlaR+OpZPt7kIZcnb
 4YbXTczeG/fOdBmIIGE6ieLWizFFYRIPReLjFTzD0AlBffl5eCyKkv/yJC7mwvDZ
 R11ppr2lBx0q8BqnTAWMvNPWHyHpUWaiwO1G0YXqzVidYSL3tfRNjJ0On5stm5kR
 1AdGhZzCV9mPNGHNbyaX6Rlz39LAeabuaYF1ecUCugEzo4jLmkWSlUzHkyDWfNQ7
 oZRnxMJWZ5QspffA4FY8LhLsxCjYCjBJS+AMU+wqtqq9VCkPY5YwaHi7FCeR5igz
 IzEwFAiYfRTaFI3iBExWUnn23QW/C/2tMjBmE3mAbbCPsS2x5Mig==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thh077t5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:45 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGZaxs025113
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:45 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2041.outbound.protection.outlook.com [104.47.55.41])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9chxp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xz6WqZ8ojD5+Eovja4h9RHxIpHC0CYAS/eP4yCfGPJn296cKzeyGajFmeeIymzzli5iVu40dP3U3L6APjsEb+VLVvxSt0IiyyLHWyE/plESue0cqUznPe/RllsSU/EFxzs2BA6WyM8nkcnI3Um9JOsqVZptJUjCWnid0czNbWTQgraPpDGWR3JDJqdYmbSUv4lGQK3F8pGxFtNBerf9vqRxOzL62Cs1LWktLwwc1mhQV+hMdxVKs05CCHZ6r99ujxEeNMk8rozeAuB3RjdxK9GxAEaXcmICXLRWENVhfegaJQ5sp5CBZ+tjBq7Kz/ksoKytnEFyC7R8qG7JdtcodTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0YQR+4Q8D+6ARGLClwCFvL1WxcqQxMjqJe8XuoILZjA=;
 b=hkvg4FzKBtbQyOrccHpvKWsltp5DLbmf1dQo0/0nlDkT1JxRwsUlTcTDOlOE6uj6E0HrvsQHN+AcfbNSMbQYEhO0U+QnAA4pcOuE4myo7ZicqcqolXtnq7v4tgZGvstJcC1yqNcaH+7sHS6QwcpKuQtpztXnFqXJnjHgb7YZ/dHpYiC3jXD+zgNz3L+SI77mK+OOqKVK7mP0SbZGiWNCxVxfwEeYHpSyWG9aLhB+Dw6Pr8Y1VXFN1IvK8e8s2ZDwtU0dYNX0W11tMsbh9cXuSUy0Xzmh3PVoDiXS8O/9zrUCl4b1Ac3zffc48gKG/JjoSAmlfjB0mqJXafO2dGjXlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0YQR+4Q8D+6ARGLClwCFvL1WxcqQxMjqJe8XuoILZjA=;
 b=iLbsmQ13B9QdwWHoe8y3SQXWFozyvSNb37jtUtiPGWuHHc1WyVAji6VCJVVab+Lva3ZrH27balKzrTE8OFCarwLwuXSwkDXu5fksl+NQK6y2q2LaHk++irf3iKMPZl+ycYBUK4TyHeqmNFSrv1JFvuB5jQDqknV6TvD1Zem2S1o=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by DS0PR10MB6847.namprd10.prod.outlook.com (2603:10b6:8:11e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.19; Tue, 18 Feb
 2025 18:01:41 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:01:41 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 06/73] fs/f2fs: Set a grub_errno if mount fails
Date: Tue, 18 Feb 2025 19:00:12 +0100
Message-Id: <20250218180119.16617-6-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0006.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::14) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|DS0PR10MB6847:EE_
X-MS-Office365-Filtering-Correlation-Id: 6993698d-21f7-402b-f606-08dd50464c2f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?BOIKMImw6TUOsK5q7Wvhl1aN/UddA5f7fQCIDzZBv9BSc4y6Al6pe+Rx/KNU?=
 =?us-ascii?Q?8wQSXn0bCHW8i4IPTlxxp5tYsdByJXcVigLBUzoRF6rzQfTClXjSUKfv6uOw?=
 =?us-ascii?Q?ByzzbxHN8yVK6taq0rd2j2062rH1fFbNRXkPTuLB5fzUdlQ4vt31I/AF9rHa?=
 =?us-ascii?Q?KS4j3OniHk4e1uOPRPoovUBeVnnKJPi97M4qY9qjCsM+Ty/Xo52u790M3qnZ?=
 =?us-ascii?Q?qSCYQ5yTRqyDeF4USXZ/svyBzco2YegBSgRTd/f88Fr2mD0qukapq70BVLAp?=
 =?us-ascii?Q?WeaZc8oluAyMCEn/bhC7dFNL4nACX+V4pSXnLJcgvzrQyc2B6ydfbC3UpmlV?=
 =?us-ascii?Q?l8hoJC0TpJhEDuIaOc0R4lzn0g/1EqXbZX32N2dj7wcb0zQ2ANpfjw+iX6h/?=
 =?us-ascii?Q?P23DIpFtCahV+ZIxmWJbJpRF6B2AVPqV0QFk/it7lSOHjqROxgrVoYGYNntt?=
 =?us-ascii?Q?5HX6VD79t9nL2EGeiCPbfr0S9+y3mqYs9IgZy8Wdp8H3/YmVJaqbvEgZtw09?=
 =?us-ascii?Q?W3wRVxvVCbnUzWb6ExhQD7sNzI4vYE8DF6fEL9DXujlS5arJ1Y/tmcRitPtl?=
 =?us-ascii?Q?DGOkDcsAFEwKe6t1TxbGOE05H99Xyl5UdEYuVucKePG2oFiXDCEBWX2sEKoC?=
 =?us-ascii?Q?pI52zCMDoq0Un8wCUk+mw2U4H451YFOF8A65orTI0/X9p6wnLcH1au9pE1ef?=
 =?us-ascii?Q?g3auz9i9U/ihN4SWM9DXkcIjDcKCCEegkcQOi+55DRR/RXmamAXIRl4XyOpo?=
 =?us-ascii?Q?9SfYKvEhhpoFMMJU1Bn80pS7nLwUy3/3rrIwXZK16P0R32+nnF8vlbqKEQjU?=
 =?us-ascii?Q?AwP2aiwNyZq4KWeUSTeNiOskk91QWjecC4be3tZJvNQ8O9NNpeLz3HKTopLh?=
 =?us-ascii?Q?YxRE7CYQsF+Z1HEn/OxfgnZj3IXJCtjuKYzu6tvrYi+LxcOupQRJzF3jFfWi?=
 =?us-ascii?Q?I7ZNq1ReRQqgKu3SFVPA4YiGCcHkdJn3c4GvwNRPYRWvs/ZNriljMiMmz4Pl?=
 =?us-ascii?Q?rRrKWDMygPBhYpeJiK7jMVUOsCAAjUQb9/WEwNsenDDgSwOmrauMKbJLubde?=
 =?us-ascii?Q?SbS3IMi0VymTbJ4VYCLFiCR003Rl+3Dv0foT9vEVis3qlO3ymfMN2zba6pSB?=
 =?us-ascii?Q?2lPf4YlmDz2nHXwtnV7Mv3L69k0AdoAGUiqqqGy9nWGE1obkEmfDxCWfiGs9?=
 =?us-ascii?Q?blAuNgMwrjWJsPmoOStgrwBJj4qbNrNmIpYdExdxJLzdnSzlGxiJAC2YkpP8?=
 =?us-ascii?Q?Np9rW5TLYNv2kOfaIGorfW6xuCEkPA4S5xXttf/7M0iiJdM9c7Gg/pAn7e5b?=
 =?us-ascii?Q?lDTmzfQ1+WQk8DgindWdPBBwt+Df9PQo4p4c0dZPDjha2scNhg01uyE+HHHM?=
 =?us-ascii?Q?FCnl6TvDmxjNYMHhWrxWG5Onm/FI?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4FOQQglHvpN0S+dJFESp//5VzVJhAayBbZhX43lLbX+6fnEgtpRc+fey4JxN?=
 =?us-ascii?Q?oDHtyjPUHSKgVJJKsFbCSz8+XXNGmI7znnF58NvKwHhC3swo92GKZS/FYxub?=
 =?us-ascii?Q?DOVGZMDSk8jQOQmQ5428zFtrF77oWF9bn+5YETIJ0BGbyj1GPItrT4cu1B28?=
 =?us-ascii?Q?qCCLmnze6thsTqF+qik0OSPa/ImQm35DnNioGDEGR+JWBV2QViO+wzXH1Pfb?=
 =?us-ascii?Q?NFNJYuTX5agXrqVgxX0stMyDkvZmXGnrjaJ9TS6BhuH0qa+y8WOyNSoWH+NJ?=
 =?us-ascii?Q?BoWtGOY39GkYWNLi3a4uCnIJA3E9XyDJIZDJbxVDXUBcynRyLYdRFg6GX58o?=
 =?us-ascii?Q?QQseL6XMrtZxmnvz+mILvKshljux3aQ3dC0c7FXFlz4d2/qIDHjGCd4iKC0W?=
 =?us-ascii?Q?9+APa73kfmzIrC5o4PtWdq5rzD8dj3e214OEpTTPauKB5r8seKmGI6faPYk8?=
 =?us-ascii?Q?Ex2EGfrRdHMhWDDZ/fT3R++YxXLyFN6Wk73eGwbkhCNbgVw4a9QeZs+0nzz0?=
 =?us-ascii?Q?5+pUlwyDzeLiE+ev3q9yZ7q5u/ZRi5h34vWm2V4P4CVEryOBPT0OtcjwifMU?=
 =?us-ascii?Q?j/Z8qpsifYa0QfGNkMEQEXt83R8ncB/M5r+MnUZQ69gLhnQEJ9RxHBgRA42l?=
 =?us-ascii?Q?DM+2vVaeYNiGdPQH139c5iWXFR8hQDEN1b4DXy9Lf24yKFY9B2IkoURwvsLb?=
 =?us-ascii?Q?d+mmN5clsz6Y2gXB/1tf09MRByWR4RD+wY703wMgRJMHl8USL1Jfgm4ufD/U?=
 =?us-ascii?Q?SpwbeeUgHwzb8KFYFKjl1ivyBmw1t6J5s23iVUouCRGBbAXkcrk51MerHjcO?=
 =?us-ascii?Q?HqRVSDDiyNwD8rXjj8asPYrwL+njm78lipmuSEbGUlzt1HJiTpTaldd8Fq7Z?=
 =?us-ascii?Q?e3hoHRyteZk+f9+UFsTq6/FErVhSdddGu2JQXyZBYT7DnVoQlqa6seaAWXjS?=
 =?us-ascii?Q?+doBfGdD3720pIlZDnSk/unwI0VSv4fCWaRGYirp3QyoNOxwh/hkeq3FI7Ol?=
 =?us-ascii?Q?YK8fvIbHRLexmbXTGOf3hft5kwRiDyU571GGVClNcgzn5NxPRooMF4Bgp5Z1?=
 =?us-ascii?Q?dXQteJ6suzQWDjkYxthHYbvNJ2QlmNu5Ht4/5JBRlb6DxUOIV65qNShKOmdG?=
 =?us-ascii?Q?o2OOXjbrN7hh5v4rHHumGe9PizUmdZADlAOg8znCJlN5Rg7eZ9Ni7LXb/vTl?=
 =?us-ascii?Q?BeziJSlne1Hb3lJy6hp3NTuN58NzJd7Qbj02cDSQHLP5EF6GC82R8tkFyHkn?=
 =?us-ascii?Q?2rrkul1l0Fv9M8u6dSOV7pndOyfrPDzkMTs5dm7+lB6xRr7Yo+2bYIhiCk4U?=
 =?us-ascii?Q?fR41HRbbnV/IwRYOLxbT3Mk847fPIDcsqaLzjLOp3wAj63qUEOY8MPeoHPzx?=
 =?us-ascii?Q?oGFaeo82RWzMjERr3tV17LpBFtyVZusZZSL+NHqK0hDiH/o8mfe1Ws11JBch?=
 =?us-ascii?Q?+f/m2RfD5+XYbEzjb8ldLjR6GY8i9xYL7jVjqB05bwKOoBemOyiGTAYC/rbr?=
 =?us-ascii?Q?sQo0gbCF5dg2KMRwazEyBt5LlH04Iqp9hvag0Jzmy2zUDjl/6aquLZa1WgQy?=
 =?us-ascii?Q?lsttrNGpcQvSqh5L9UerdnebuV+b/Bzef9Hp0s5c?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 1L1GAUo+A00MYu3YNpKyronpYyYy5D5li+DQD/3d38fSYor4QaiQjdoUGSdllD/t2qWbeluDuT2AWEKtDM9qJWf1FEF3STOnnsax0N/USt0trhQPeCokJ8E0eX298mnSGGn1F5PAaMxeh3fC3tqgH++4zBKwFTA/PGwXAWz0ME1QYC6LaS/yB4kgqjANwVKjrt7DBaUvKYFovGbO3/v/C4YYimppewMZmLszuG9/XcNqExGQYdRYwONGXu0dveulcheQ8Wz8Xi8ZaEe8fKc5Z+RcRZTAHT+6Jz01gjvQYsNf1nnMwERgSJKUqNHsjvi+ZaL2w6pLZpeZklogIPdxgt1Q416ylXudtWhGjc1m0pXEevND7PIe7hS9YT/VPuyHz6kPkYNwQ7bV242D33VeAo2r0rYSGk8eUmLd0P6fyNo2+/Yf7vwCJMcnBKLjiyCOfwssCe0/4JXl9bTvP1EFCNF2WVob1RopP85shsxo5k/MCAo6n0R/wfvgqa2j9CqBiSS57HM4YBEXChqXeOjzT7sa/Eip3XVif0TrYXVFvSA0o4fcKd8QgL//j1Arg/HMAZSEh4k1Dnc6WPyWMmMc6uWxTQmv5V4ZxnQYMERbCTs=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6993698d-21f7-402b-f606-08dd50464c2f
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:01:41.3805 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jifYVuzbf3VKbEWaYHtamgvD3fB/uI9gF5Ok9/anMXtGIfWVNPpsHgFw5wNWIQZO5Y7X4ArJsWLvXonpqAWOMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6847
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 spamscore=0
 mlxlogscore=999 phishscore=0 bulkscore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: tVgQCXD9wILYI1iB-uWSUVKpM-AJt3Hq
X-Proofpoint-GUID: tVgQCXD9wILYI1iB-uWSUVKpM-AJt3Hq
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpJdCB3YXMgcHJldmlvdXNseSBwb3NzaWJsZSBmb3Ig
Z3J1Yl9lcnJubyB0byBub3QgYmUgc2V0IHdoZW4KZ3J1Yl9mMmZzX21vdW50KCkgZmFpbGVkIGlm
IG5hdF9iaXRtYXBfcHRyKCkgcmV0dXJuZWQgTlVMTC4KClRoaXMgaXNzdWUgaXMgc29sdmVkIGJ5
IGVuc3VyaW5nIGEgZ3J1Yl9lcnJubyBpcyBzZXQgaW4gdGhlIGZhaWwgY2FzZS4KClJlcG9ydGVk
LWJ5OiBCIEhvcm4gPGJAaG9ybi51az4KU2lnbmVkLW9mZi1ieTogQiBIb3JuIDxiQGhvcm4udWs+
ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0K
IGdydWItY29yZS9mcy9mMmZzLmMgfCAzICsrKwogMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9u
cygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9mMmZzLmMgYi9ncnViLWNvcmUvZnMvZjJm
cy5jCmluZGV4IDg1NWUyNDYxOC4uZGI4YTY1ZjhkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMv
ZjJmcy5jCisrKyBiL2dydWItY29yZS9mcy9mMmZzLmMKQEAgLTg3Miw2ICs4NzIsOSBAQCBncnVi
X2YyZnNfbW91bnQgKGdydWJfZGlza190IGRpc2spCiAgIHJldHVybiBkYXRhOwogCiAgZmFpbDoK
KyAgaWYgKGdydWJfZXJybm8gPT0gR1JVQl9FUlJfTk9ORSkKKyAgICBncnViX2Vycm9yIChHUlVC
X0VSUl9CQURfRlMsICJub3QgYSBGMkZTIGZpbGVzeXN0ZW0iKTsKKwogICBncnViX2ZyZWUgKGRh
dGEpOwogCiAgIHJldHVybiBOVUxMOwotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
