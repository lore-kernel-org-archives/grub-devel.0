Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4827EC3600C
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 15:50:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0MpJ-00019A-FB; Thu, 03 Apr 2025 11:49:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u0MpG-00018X-Ga
 for grub-devel@gnu.org; Thu, 03 Apr 2025 11:49:54 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u0MpE-0007wO-3e
 for grub-devel@gnu.org; Thu, 03 Apr 2025 11:49:53 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 533BHbdl032035
 for <grub-devel@gnu.org>; Thu, 3 Apr 2025 15:49:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=7DOPsTRYn7yHEbDIsC
 ho4pt0BlW2kP6xFQ6SgxyxUOA=; b=JhcmH7G24malTz/aqkCubjgmZcwxsCi93l
 wvPY6S6s4oQMz3dwIMg33Rf5C2u+BS+y/5OZoueMFVaNHnIaHEFwyZUfTnZrSX0H
 goIWFf9FfwKP+XCHTNnn7fH0YNHNncJ0U3mmEH8MBun0kqLXlSWnXvSwhN8AwhpL
 akNZv+j3nAU/Czqaihk2o2QHR0trwm2SbdIHsfuCBIGqIL+VqPEWAy5nEZ41Y72p
 OONzzOjZqYQ+6fWdNE54ohlUVtL49EvpEypQZf/mTiWS3BcjJbRFA/+wj/oDmcyl
 IFGsYU3VzdRYC7JtuKy+ojxYwWlXLvY+2om7JcX0a68CYTvmG4uA==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45p7f0n2f6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 03 Apr 2025 15:49:47 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 533EsP9l004236
 for <grub-devel@gnu.org>; Thu, 3 Apr 2025 15:49:46 GMT
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam04lp2042.outbound.protection.outlook.com [104.47.74.42])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 45p7ack9tr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 03 Apr 2025 15:49:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QGwvXQ0bQ1vKGQwkJYZSNWzGqzgOWnoyg5cDiZMgJ420sYxDRNbz81dn38eb1fBO72zdRNEFVNkirbOwdTljGU0+vdtFj44SMJzpE/T6f75Jd6bnqKeuaGceca3o/2C5s9Su3fLJD+BlRj8kpUlREhv4m94xj+I/ZSKSRdhwnt4i71777Fa3n6JD8oA39xpr9wNGWXILSDMz02KIz9oMXOPqDQaOq/G7xP1TEa188iA9Ii6FMP3rD/k15ymzmoCMesoA8e0mxDHuGrj7gamgEEdxRcpJ8KSGs7oCcQo631xUXNuWVa8I8Rxnpwr9VcAo/Hg1Vc/qSguD7P2G84tTgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7DOPsTRYn7yHEbDIsCho4pt0BlW2kP6xFQ6SgxyxUOA=;
 b=d4H+n6DUBX82VO4/UFzbtfrAwaF54wCyks02qJEDoEjsNi/64QfQs1K0e0mJP75kueKpi3hd/VbxWubc8Sqy6dnyv0F4tO6p/7km5TjqoFvLUbJvnhcXRVEo66fKmCwPPT5teA9sWLxeO/AoJFcnt7HDkpmp7hm6zYN29tMah3oDLOqOPVNHtYJism+xCpD1AJlYMMr5bp7XwiG8FD583u2PIA1i5PICmwmyrLdsAEd+54mjEUWDHPgYc616Wc/Dd/aF0WUc2ECcKzF0RrBNwwV3nRILhRlbEuI00I0zC0+6Jd2PpqbwflDBa1OqCr558hLYk5Rsi7WF56ZjYQyGTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7DOPsTRYn7yHEbDIsCho4pt0BlW2kP6xFQ6SgxyxUOA=;
 b=zFJkOM9EOf/LFVTF9YfFjVRcvKtJVsXSer6FaxOKWVJtX6EFmB4Aoz2P0B9DeBMF03uDdgpCiJpXHqjgqP9JJ6VP2p9h0YxWZ8/Gm7gpF7Er82aHS+9IdhuLBiqwNK/ltyDCWPs6YL5bjUm7Rn4F7ywvo025UgIg80/a1z8SF4Y=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CY5PR10MB6261.namprd10.prod.outlook.com (2603:10b6:930:43::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8583.36; Thu, 3 Apr
 2025 15:49:45 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%4]) with mapi id 15.20.8583.043; Thu, 3 Apr 2025
 15:49:45 +0000
Date: Thu, 3 Apr 2025 17:49:39 +0200
To: Lidong Chen <lidong.chen@oracle.com>
Subject: Re: [PATCH 0/5] Fix memory leaks
Message-ID: <Z+6uE9pkz8NQfpF6@tomti.i.net-space.pl>
References: <20250327175635.925615-1-lidong.chen@oracle.com>
Content-Disposition: inline
In-Reply-To: <20250327175635.925615-1-lidong.chen@oracle.com>
X-ClientProxiedBy: FR3P281CA0062.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:4b::11) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CY5PR10MB6261:EE_
X-MS-Office365-Filtering-Correlation-Id: aec56cdb-1712-4dc8-5da7-08dd72c727df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?yj3CDizEXl9fAGa91qj+HrtoQxGwNjuJJ5q9frI67IWRYdArPKqys7I2j3ew?=
 =?us-ascii?Q?kQe93byRZ6uE7+rBqKkgtyDppDKRBGKmLdwKJzCg4kiok24gK4i9+g5q/32V?=
 =?us-ascii?Q?EgLc9ZtENzoXkHBtNq2nQqIVhrXfbrwLYT32CrXoEJ8qgXsroHE5x/6qd7FX?=
 =?us-ascii?Q?EHVaRtvPv8vQSwIAVqS5h3nMGSsp0MWz45S/95bNyS0rNc4NiYiZ4EDQQRzu?=
 =?us-ascii?Q?GAg9BbjDV5QF1Woil/JEULd0GyGks2p7oum0bfwTiXQFlRDIQDyxjbcCXAaC?=
 =?us-ascii?Q?2s7j09V0lRpgFBonuBL/lNYv1k+tT8BNa+nc1Cu92ZeM7+7Lev+t98zS+M/o?=
 =?us-ascii?Q?a/HPrjyH5MsR0ndzVukYdmFygBSge3Jc36/ozz6ynEcFlt0b3ye78x+ZmEim?=
 =?us-ascii?Q?5ubX/ffwnyUNa84iWkt7L76sFVp+b2mFG4ABxnLFi6VgsBdzdMU4gFQhfbDE?=
 =?us-ascii?Q?BqHhZreG+aKYLA6lSSGIscqtTOWLir5LTX7ouo/3KUJ9u3AVUe6jK7CXP6ny?=
 =?us-ascii?Q?/EUBxsKdpQvysqfX5h7O2oNk5aCCCAN3irfxPj//bpx9cFYsySz91Rp0aI+8?=
 =?us-ascii?Q?s6aA8ZndtjO/U4XbQjxK4/vv7I7MfI2KnFj0EHIlGEwcmlHi5Dulr/CvhtLB?=
 =?us-ascii?Q?fAXxMbNcSSDTJm4rZGNKCyaJBIpO/8DaXGKs7nkJtpCnRwgxTg9Ci1pJmNLC?=
 =?us-ascii?Q?tYjyy3582cHaPjOmLt+7wd6y1Oyz82bSvMplTgWVeaAu0jOci4/7UimognZp?=
 =?us-ascii?Q?gCs5uRr9OlSAcR9cK7q4h1ho54SsJ/douPtITOZqs5mocPuq5ScJZh7ROYXJ?=
 =?us-ascii?Q?QqRAYhl39ut2w+lGYKTRRg403zt7tYs4q77UgwsDeMQg51JwcIkTlPDSDw1V?=
 =?us-ascii?Q?9BYlS9HWQc2b2dmQK/GZ/7z8RZ1YuArTNJvINUdozYB4L/v7sQ5PZbKb4XYS?=
 =?us-ascii?Q?rNL+1VXUMhwfbfW2iCdYXEagWKzF5GqBMudDi668DuqG3ctNexoqbcMfaUAw?=
 =?us-ascii?Q?tzggAj7CV7F9MhWBaYhaiBr1Krpl4t00Nim/8GjDOHlPohW6/TsYR/ryMPR2?=
 =?us-ascii?Q?bIOAfXfBHdS1iXRoS4ZPTYkB8NIk6IOBjjBmEksjqTeiUXvN/v84lcz4tuU/?=
 =?us-ascii?Q?wTpVz8438SgEhzsXnQ8iJrktOYjNPTL5uSg7amzgOHR+jEM44JczMJckMNnB?=
 =?us-ascii?Q?kofNQw5cGtufL6bTiFUjUG/v6DqyedS6opkbiVG3yWxRUxWsKQLjiLmAb3kg?=
 =?us-ascii?Q?oxlAtIMnLSW5pzhnEj70JZJpv+hSA6lAc3Pw4Wsne0Hpc1zyXa+EVXnEtkbz?=
 =?us-ascii?Q?COsbJSlFSWuz/w1AW8jQdifY4wZT+SjSQnAkkswyfC2v87dYKk6m0Xg3aeGN?=
 =?us-ascii?Q?g0+2SxpLOOFLbkM0uhX/KxuHGQkp?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?e2BwcHijAMHYeEpLAzL3hL1igT8qFKjrBc7veSoH2YhfXwQZjkMF10UYUl4y?=
 =?us-ascii?Q?YWiC2MkTsXSfMrjUYh6UKwwHg1gn5w+6xUBBNBKVL8re2MLTaQ7ZsoAA5ekx?=
 =?us-ascii?Q?nyRjToWl1OX1tH8ajDrWsTobVWfZv7Q9eV/lY4gSctTHENGeDzhpPJhVWCp3?=
 =?us-ascii?Q?51K4qYVdM63rxH53q/fnevHW930l6mo2ZkrqE6qIFnROEo/jJIMTudst7UKV?=
 =?us-ascii?Q?scP1ILoTm9gviCH0VOF86VliQWtnhA9QRS/V+m3sIEqPCD7XBgllr91DxOhK?=
 =?us-ascii?Q?3Axtc9+tdsrTDW4oeBAkKeroiolFAVtsgKDTMERBpO4KLw2UVF2XGZqkF4z1?=
 =?us-ascii?Q?99C90PUxtEGMPIXg1g8S64F1tRG5OBHG+OST8Z8cUZwHHNydGJoUKpxcWlPi?=
 =?us-ascii?Q?YTOQKOKAQRWCiBD9HWD2AippapqDhKDsJvvU18lcjYll3x2+Klz3nCDaXtCW?=
 =?us-ascii?Q?Vmz6hnPR+lF5pMcEWr7Qzyf4zxpUY8cSrSE8zIiwBUiZ7B6hBAIqmsBWvxBI?=
 =?us-ascii?Q?nxYbkDibct5y5yXnh0Nb59mgeWKHeGDVdKDsp055Y+s97hQlg17COUUfQP8b?=
 =?us-ascii?Q?QqmOgeh9OvisIhPjKloEWkjyUL2GOiCbzGQPB7oKsCNhAmF8Z5b7I657DyJR?=
 =?us-ascii?Q?bXUa5J4N4mADkFQKZRfUeH09qiSibqfPH92Jsapg/oMSpsrsy0mxnekUtInq?=
 =?us-ascii?Q?GhGnqBBXEr0UKAv2TTsj3MXkLNaE79/ZlcVDmfGydCYn4vyZ6LhDMnFLRaN7?=
 =?us-ascii?Q?C1f4tO3fwhyuQHFXjTLuPcRrlN5RYfxd8JdiZD3o1KNzPK/1a6qHjsWVmFEx?=
 =?us-ascii?Q?sHBoRWjXsB8ENKANjtY59oHr5iumbNXvY2fCTU5LVQpsfi8MmOxvbTaZH5NE?=
 =?us-ascii?Q?ZzNpcUasfTyeFlaYb1NFvTpB8elE0zjMHlIR4hIboztiBhJ8nFAL7LL5XAUO?=
 =?us-ascii?Q?VdR9eaODdIurC2kCFiL7ZgJYMj9a0JQ+WnjznItgNasGp5dkMSOJ5sLm/oq/?=
 =?us-ascii?Q?TFWJ7PXRebMsBL2z2ynYcHEDBky07326GVT4y1VtzvxaU6rHgn9OKI4IZWyg?=
 =?us-ascii?Q?pab/Lfj6Ko2yG3+Fc6kYBjZ8CqY/nzAVYjGhaM9SqfPKIuG/MB1He3GtAKkW?=
 =?us-ascii?Q?yHm8F6qNdv4pKFGY0prBSDfTY7VnD1Ep5wc4ag+bzOHfevtXc7BKpmSaCq9G?=
 =?us-ascii?Q?HyrLXnmbhhg/qh4wrCK0HgILmKYOyS/ju/Pl5K/IuKwi1y3/2Ji7c+RmyrMn?=
 =?us-ascii?Q?M7JKar7fqlnJ9xcVQjBp/TXrgaV1ImgMOlhgs1KEkwQSxvi+5Wfcs1cyzJIE?=
 =?us-ascii?Q?9qNW6cmWgBg5iJN5SxwAGiRyQF9x49Eo976GED3GINLEjMeebRstTFHC1mi4?=
 =?us-ascii?Q?3VuwIM00k6ecDDgnyIJlY5hqIQut9GmzpW0oDxkKLgJ3WIs/08TjUcO8SZPS?=
 =?us-ascii?Q?tYSD5nwvMeABD4McbRoMXJ5HQ3leF1QXGwNK8JTtAeZj5ZLJTm0lp9/AGtB7?=
 =?us-ascii?Q?Y3Ijwpeef6yOemNDRAkVhINqG7yzo2iIzYOLJuqJbbQNr5iVb/b4m3xwxrkY?=
 =?us-ascii?Q?wFve01Cunw7+WUhUD4xRjRJGEA75HSersoxICElW?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: EPhXltvzevyzMffRtvotb9zmPGn63lmd5zV/adLmfEp7p1f5h+ezhN+ELgfwgBbDI8VadZbZOAOmwX4Tg6uSvra9xNCyKfX8ri0qBaEh+XO9iAoJXfWa8apU/Xs+F7BBadtHZQEKXVr4I4RNkP0QJXtkMKM9vD1eylZMHU4Imk2mnZ7iMTkPMsgmbZGT12Tb5hQifCBGOeC0ItqyMMEJmqxWvQo4d8bMt3HD1uEax7MVx0Moxn/EjHVJM6npHcoEO0QPxOppGEdbgwH+sCes0QpQhnPLMZCSK1nKrguyO+i3nvG1dszdjdasw6JJnYpTuh843D8UYBReBaYB3r9rAVZaKZylKV+TaZZbf0FJFjJXup1nadVRuB9H+eidyEvAlM/7DNIIhWf2omtoPs5PAfyenESkBWmmHSj5sNQSTVj1X0WUlorpYOQHLt+pC5tfupUZ0HiF9Bd+ZKQQvWxMBCBvVZHmUnxJYJ1k6lJtogb+M6yrxrTPmq/3X+8UgXAtx7vXMRv08TlCgPUVS11QKU2OfJIq9R11dA3heW0M+FbMSDx/N7ZFPDSR13nozj+0gtNCeqD9/jdAtLhSYOYNZn7Av42wWbQJKvpHtnakE8E=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aec56cdb-1712-4dc8-5da7-08dd72c727df
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Apr 2025 15:49:45.0895 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Bx7dERd6xhcj1dpwC/DAG+VofH5f/ZcN59or8+qi3inJYmiBIvmD81Evf2XJfLYG6DZYjEFjXA+whjNP1T4ycg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6261
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-04-03_07,2025-04-02_03,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0 spamscore=0
 malwarescore=0 mlxlogscore=999 mlxscore=0 bulkscore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2504030077
X-Proofpoint-ORIG-GUID: MgZ0NJwdFXIf0QFVKiCaYi10JP8BFIWu
X-Proofpoint-GUID: MgZ0NJwdFXIf0QFVKiCaYi10JP8BFIWu
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBNYXIgMjcsIDIwMjUgYXQgMDU6NTY6MzBQTSArMDAwMCwgTGlkb25nIENoZW4gd3Jv
dGU6Cj4gVGhlc2UgcGF0Y2hlcyBhZGRyZXNzIG1lbW9yeSBsZWFrcyBpZGVudGlmaWVkIGJ5IENv
dmVyaXR5Lgo+Cj4gTGlkb25nIENoZW4gKDUpOgo+ICAgZGlzay9sZG06IEZpeCBtZW1vcnkgbGVh
a3MKPiAgIGxpYi9yZWxvYWNhdG9yOiBGaXggbWVtb3J5IGxlYWtzCj4gICBsb2FkZXIvaTM4Ni9s
aW51eDogRml4IHJlc291cmNlIGxlYWsKPiAgIGZzL2J0cmZzOiBGaXggbWVtb3J5IGxlYWtzCj4g
ICBsb2FkZXIveG51OiBGaXggbWVtb3J5IGxlYWsKCkZvciBhbGwgcGF0Y2hlcyBSZXZpZXdlZC1i
eTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KCkkgd2lsbCBmaXgg
cGF0Y2ggIzMgZm9yIHlvdS4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
