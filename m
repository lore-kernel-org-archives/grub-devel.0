Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E11D3C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:06:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRyh-0005HS-Gr; Tue, 18 Feb 2025 13:05:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRyX-0004sb-1Q
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:41 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRyV-0005rq-CT
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:40 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMYac010336
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=gjur4M9Sxqc9U7vgkc
 G22PGZoIJziVGdjRc3F/bEeK8=; b=W5eguPvm545QdS7wWL+uCAG7Ze8AKHBh0v
 aJeuNZpPp/i5rIiGTJdW75b4ojDh9h8XyUEIQ435YMuUlYlffyFWuQK5sO4+S/m7
 1mmDxnwAICiLdm08NAk8TyeGB1gdml1fISjtM8nz+scY9pI6OHboorDJ//vt/WMv
 Yidr723JbzKWBbyTEH9OQHznTSOsCW5Rbw0Yo7li02HK9FW5ExhNm7odsIyyjPng
 TZbRNHGJNmPhVZRLlwLaGo4Ypv4sj3t+0sVKu14YiKsbVdNYzM45AkyRFL1HPXWu
 Z9CffFEyeZ6hRTpxCihYqdLscwBbxLa5085tA2iZhfgA/1/p3AoA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjhsf7na-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:27 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGs2ek038849
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:27 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2041.outbound.protection.outlook.com [104.47.55.41])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcannfb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G0br9zK0LqZwtMPmzgRtyAaTpqEt6cQlXPVRg3pkpmOZUDfehaUSon4JZPd8hXfA5VvP7ORJY6tK95tq0PWubGWXcTXdv1+PjiRo6kK6b4FQluZV3Q1T+Z3EcRboObY0PIRXXpQZd5BUlayP7/ak/ZrTMxscsvHExk0yG2FYBxAr7aA5ohWGcYR0umaWVIoOOcnsO8/HQgoAi5tsWnRRiWpoIGsITlBWQj2UbFRlhucFkM1mAnXVp62ttTp1nK20KXz15urV0CzHzefU37C0BxNk7qtFTnxRKrNxxYP0BS3kDGOBpgxPoK55fqjog1IaFtGcdLcNi6epZqB1YP/7sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gjur4M9Sxqc9U7vgkcG22PGZoIJziVGdjRc3F/bEeK8=;
 b=c5z1j3nySrGKX1MRBZJPzDgIOV/j3BH6ajq9T+zBFz1WlZiiFgSlXE9qYeTamfAa8WDIYpj/lqOM9Q+Y47jGxLiKMtdi5O3g5EojHcFKOX4+KAI3dQSODE94nwj7C9b7qxnMbun0Gpdh1kJul9bF6wnGmm3PvibQJLJ3WhgmYkwj+SDneadngEQrXReuGcUjG+LyzpHqVN+Wn/S/IcLfzuIhLAyyD2pZUFK2IAUNfZEa1OysU5LL3RTnnV5dPLTUAt0Yh2ATIBsX59/rGwlP8R2kXe/U+5fq8eHZouNydWNiXkQdHMrjvTziIG5ivLRhZc6B2eImCb4vz2FWsf/MJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gjur4M9Sxqc9U7vgkcG22PGZoIJziVGdjRc3F/bEeK8=;
 b=La+UwfO+TUq8oRhJJz/pN+L/jxMoUkxrVcCb0AJOR2odqpfm1xrmJu6B/KKCiEq+Wc0l1nrYBUWdeVf4+Wajf71Q8F5o0Z9Ew2p2nEHufmeORerttEEmWeXkvJWQJ4ep5GhyPMe2GbNMcXdtbBIzKKw42S7MBywJWCTgnkHYoBA=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CY5PR10MB6094.namprd10.prod.outlook.com (2603:10b6:930:39::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.18; Tue, 18 Feb
 2025 18:05:22 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:05:22 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 73/73] loader/i386/bsd: Use safe math to avoid
 underflow
Date: Tue, 18 Feb 2025 19:01:19 +0100
Message-Id: <20250218180119.16617-73-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0023.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::7) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CY5PR10MB6094:EE_
X-MS-Office365-Filtering-Correlation-Id: 61bb07b3-b682-4556-f40f-08dd5046cfcc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?MUCG2gb+kqU6BxSu4lM4BbunAP3cGV7rmBP+GeSytXhdB2HU3aPjh4yCsHJs?=
 =?us-ascii?Q?R3IuCGoiCs2VcEvLeof5X9ElBMbz462eK3osXpczDS+K/ttEdHydWctBMP8o?=
 =?us-ascii?Q?gKhvqITJcp18LNbGo7KGQNZ1GSkXoj7/sAXE34rk23mbP+CuG0JeGoKWXIuK?=
 =?us-ascii?Q?e1vxhNlTxKijwW2OKsoV+i/1eO/2RckmSgHNs3dsHfalYh09V6kYJwgF1oCU?=
 =?us-ascii?Q?1klWI3BdXin07x5M19SZq0CDhTMlv4uk9LwTjn9TSlM2NTv3SzI3mnpgVa9q?=
 =?us-ascii?Q?tA73XcMGotCTj5OX7Fyx+cpl5XiiPAh3pb8sCaV5cgaZE247Rriexup8Ivyu?=
 =?us-ascii?Q?OdC9SC7if9UlwemHHr90EVLGfJXvE8esvTa+uG7qqYbnZP8j45dTxABBwXuy?=
 =?us-ascii?Q?PWnVmprldgksGRCPaIHcm578mgpPAYV3p+js5XoEpJtY9ttvB7pjoWqB19ES?=
 =?us-ascii?Q?GMrRypNdOhYIQwx98dvLnxMhMkf8HqPQ7gO5oQ3k8eeor7rEMqyjj+jRsKWX?=
 =?us-ascii?Q?Y5Y6TkL5sBKh02MeT820qi7VlVe8PKo19mZamrJ+q5BMwWub3hs0JMqllovQ?=
 =?us-ascii?Q?ZPlYgAGo+jAcJsSqVsVwEX+zyLkvk6ufRXFHsrl4DneGWpnvqeupLG/JDCJ+?=
 =?us-ascii?Q?GgNeNGDXuT0kpAjnycQ7Aum3W046irhtyLDz7hKqXK2otPq4FwBrQvKL8reJ?=
 =?us-ascii?Q?Af4ChubbGDlb5GJ06AOYtD0XrDkLeCihmvm5azf4yiwjAiL6okiasa8fjbGS?=
 =?us-ascii?Q?EC6iYCV5/YOv0zr2TlNWhBmTAPUHUXMOmNyuEvt7sR1A9OImuROLK0sfOnX2?=
 =?us-ascii?Q?0+Hq+4NNTZyWxk/Cr0+aEJKCQm/eN4Ey0V7a5QmVjCEz7Djf/6OqUrpCIRxQ?=
 =?us-ascii?Q?6Kh6b0gx7vQU+8/3+r/3HFHZjd8ybfwecD3NPXw+kbGtNKWTf3TJpFfVG9E9?=
 =?us-ascii?Q?yrON5s95bBTo0KkXDUGnStCwWoy3TZ9gISQ2sDgLk8tBPiPQCjrs7AxNxg3z?=
 =?us-ascii?Q?L5EQVUPXpJMvriH8bK8ddRdEPmzCXOpLFWntswkoGIvgXh27caG87+fUW0Ic?=
 =?us-ascii?Q?Nbeb/rgPWBdRjTMt85KIVNk7i6cG3aKiaiB1/mZS9C2v57clQ8AFII0pqVLL?=
 =?us-ascii?Q?nOHot0AI7QiwRF/ZM/+o+flRV/mLFnk251uP+QpBmVHoUpg//fkXN+4iYPCC?=
 =?us-ascii?Q?fxA1B+qZWNZdJ5fxKkYbrZf1g6lwjHln4C77fsMUW18Ql7QQOHM3Jee35PDb?=
 =?us-ascii?Q?GKFCTaWGtvEzwMyPDkhxzq1kz3Zplhdb9ruBlqqInAfb+gUEKuTWbSYpiuxt?=
 =?us-ascii?Q?1Vi0aSSQ2Ce4XR4WsJyPyZG6owaKLSXx+IEG3l2jXMrES4RjI3WBJ7wWBRj1?=
 =?us-ascii?Q?GHPSAI/QqGw3NeLJ3w4xdxjdXa7+?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Rss5q0a0jyCWH2tqgxFpedn1ucJr6T2pEXoUSCwzUCLn+Tqwn/Pk86SIsqYE?=
 =?us-ascii?Q?bvyg1TXvBb1jzaNaHFeJ9e/QpeE6aMXnLGigGg1pmpiSCJzVs6hEry65kwpc?=
 =?us-ascii?Q?8PIloGzWFp02c9Xiam7wzr2Vw84cWmbekREW8EYfSe1Wlsfo1ltqrIAhwliP?=
 =?us-ascii?Q?veeDeolfiYKin0n865teoXvl6WBR2Z2fVAXmuWIbYrjIADl3EW8eOQBJP87d?=
 =?us-ascii?Q?GvBtHxGAa8vFLvvkO9ehbjcBnSeXEdEE5l5E6Qq1w16LTqLXHIFvgrh7JoGU?=
 =?us-ascii?Q?cc0zvQ0ub54vLL7klaRTgaZ3fZVrDLl6DPoatzbmqbXivDBGJ+5K50Xo+CKD?=
 =?us-ascii?Q?CdBw3hWM9Up1Zct3HFt4kqjmT99OZ4VurPn4eMHsyFJtAXW9nzFKPGzCt4l0?=
 =?us-ascii?Q?5Ng1oKqhgtJsAwsOxgQxU9oohzZZjOBNul+ZTiVwkqRiwTpYz5Wmnlq7n0ZZ?=
 =?us-ascii?Q?SyQl7Wh8I92DB8D/XXOx9sRZsReQ0teMzTUuGbNSp9E6sWotBtmDGqjPzA1m?=
 =?us-ascii?Q?8nxyRBJbEMPDKOOElf4tafJ42K90Oe09iXI3YiiUEDWo+ggCTHnf20CNMZXb?=
 =?us-ascii?Q?NyUEEMN9pQaRaY0F1jZ66Xj695USWfkmimC20gIizE7sZRn/lm0IEnTzfOUd?=
 =?us-ascii?Q?9xi30TzbRzpJeAsGGJsxTc/z2V1Si0U6Ad1OyQCitZc4ViJS1ubajuFPEiNR?=
 =?us-ascii?Q?Z2jUf/qg+JlmBHESU7f4YHSrbGidQ0llv+hCh5m2/iS1UZNW4d3/Nd01OHDW?=
 =?us-ascii?Q?ER5P0UqcnorKDf+hu/+zGLuemn59/mXaOwEgUEQrXuxzprTvTF+opf3xuKcT?=
 =?us-ascii?Q?QvGNYyPXoyk4/sbClrDZ6FHBnKrKcxkwDMM8nwwUNQBNkW3JZ6VunKm/de9U?=
 =?us-ascii?Q?mUKDc1BmDEb3uyiX9dJSpzLvbUPym6i0XNfolunMi2o3ZXrHQsIXgtpO6e7/?=
 =?us-ascii?Q?egxRNrsHrMFvvMH8gCZ2s7Teo8OQEnoAcYQlth3pEufMipY5e+W/8m1XbDyj?=
 =?us-ascii?Q?dcXSzz5MYyFS/SDcKOSKOKBlWHusdpoPXbID5VDzVtDLwAtI40silrjfdz4n?=
 =?us-ascii?Q?MgNEtvXqhYnTJdtuDICXE4ELG8dSgFSp5USOOd38W2LfPXMAm//WJLW57fTu?=
 =?us-ascii?Q?nZa4All6/cjs6VQtd71AA+oUnFoF2piKPbNP7DjXu7sCUytmX+KubqaJDyky?=
 =?us-ascii?Q?McIyNC4awfe3RHcToh918xRjgYia5urvovyJSHC4WeLIOD5BKn9sw06HU8pH?=
 =?us-ascii?Q?7VwbMoHPjuUHQhJVuK1MuFImpQE4eIN+WUj/V/Y8jpnlWyGEHFtfze6us2mX?=
 =?us-ascii?Q?453tVfo6iCX0xlBeioRhTcEvhXBRvI8UWjoJsgexEsRNv7rzuUY2RhZR5rOM?=
 =?us-ascii?Q?Xc4Xzo3MXoDDqHCBKuLbwaWVuwokUHuJEy0ZFfJAfq9EqzuikUrCHNUgimql?=
 =?us-ascii?Q?qX4nwwUtUBWo9QZ1RRp4ACy6Hg8CQ4j21G6/wjX5/zx6olMwf8hPZq6Cr5tk?=
 =?us-ascii?Q?vBe/nJmyOU8G2qJ+3A5gVrnyhdOYNLT3/qGvJDy3nebEBIKcAfYpTlNQB533?=
 =?us-ascii?Q?/HofVs9pdls1ikjY/Ync9SKkuFrx86F2rW80FSGf9YIJ1Jo3EtWRlD3w6Soa?=
 =?us-ascii?Q?Sg=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Csif5H3HfFqsZd9Uasc97K5WT4RuiB83KTOwbKrc7Kv2rkdy9/XSVCWcsyXjKFyMFfEPnoeLOpXethNa/1LQ89ZW8Lt+kk5WTF5rN9z6VS1VxkkfUR9bRnixjmYexF+kyJMvoclfkiiYCNPEXHzOwhKTAD1JiKd4Hl1eekubP6IHTJR+rlCkAIDVPs+M7UdUR1DtYjb/rZDB9QB+cl/hBx/tumqH0GUbhBuSzLm1TceGxILBprWpU+NVMY8CtYmilA7mAdEPcoOGWEsYte+IzFDABBEYgUYxXA9nc4rq2C8wZ5NqDWphqmQVv5lZExbR8AMZ9SrhYSaZACZE8N9xC4zdnj/RBcgaGf7tywqE4RkCsLk7GUMbpTaMT6QE8g1d7Jhmg6ZuQAGmQIA5sYXa76tVKV15IhKyyquWjk/qKGhEKSonQqXVI6yDgI63oZ2gKeZ7qm6VIw9WTFThScP+z4ji7TuWqxwr4mL9lDVvAQpCliiFdk2p2duYJvNm7KPn3mK2L5ngT9xV/S15PJaC2DKvptI1chLjjYrll06zjxBO4A/VRLg5gm2Do0juHMnhGunGB3g/oZ9aP5HmpZHwEa+pKLk9HJQIrp6LnLhtehU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61bb07b3-b682-4556-f40f-08dd5046cfcc
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:05:22.2980 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i8VzfEz92+up7mWZivT2PpODf2cAwXXRdBL+9/sqYdH+7pz0GhPt21Wm7MQGl2LxxJB16X39lsYX8wCbZdjGDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6094
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: 2W3lAqlj3rVlGE_zcQSkGx6n1S0Y_ugW
X-Proofpoint-ORIG-GUID: 2W3lAqlj3rVlGE_zcQSkGx6n1S0Y_ugW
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

RnJvbTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+CgpUaGUgb3BlcmF0aW9u
IGtlcm5fZW5kIC0ga2Vybl9zdGFydCBtYXkgdW5kZXJmbG93IHdoZW4gd2UgaW5wdXQgaXQgaW50
bwpncnViX3JlbG9jYXRvcl9hbGxvY19jaHVua19hZGRyKCkgY2FsbC4gVG8gYXZvaWQgdGhpcyB3
ZSBjYW4gdXNlIHNhZmUKbWF0aCBmb3IgdGhpcyBzdWJ0cmFjdGlvbi4KCkZpeGVzOiBDSUQgNzM4
NDUKClNpZ25lZC1vZmYtYnk6IEFsZWMgQnJvd24gPGFsZWMuci5icm93bkBvcmFjbGUuY29tPgpS
ZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBn
cnViLWNvcmUvbG9hZGVyL2kzODYvYnNkLmMgfCAxNCArKysrKysrKysrLS0tLQogMSBmaWxlIGNo
YW5nZWQsIDEwIGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2xvYWRlci9pMzg2L2JzZC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2JzZC5jCmlu
ZGV4IDFmOTEyOGY2Zi4uNTc4NDMzNDAyIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2kz
ODYvYnNkLmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2JzZC5jCkBAIC0xMzQwLDYgKzEz
NDAsNyBAQCBzdGF0aWMgZ3J1Yl9lcnJfdAogZ3J1Yl9ic2RfbG9hZF9lbGYgKGdydWJfZWxmX3Qg
ZWxmLCBjb25zdCBjaGFyICpmaWxlbmFtZSkKIHsKICAgZ3J1Yl9lcnJfdCBlcnI7CisgIGdydWJf
c2l6ZV90IHN6OwogCiAgIGtlcm5fZW5kID0gMDsKICAga2Vybl9zdGFydCA9IH4wOwpAQCAtMTM3
MCw4ICsxMzcxLDExIEBAIGdydWJfYnNkX2xvYWRfZWxmIChncnViX2VsZl90IGVsZiwgY29uc3Qg
Y2hhciAqZmlsZW5hbWUpCiAKICAgICAgIGlmIChncnViX2Vycm5vKQogCXJldHVybiBncnViX2Vy
cm5vOwotICAgICAgZXJyID0gZ3J1Yl9yZWxvY2F0b3JfYWxsb2NfY2h1bmtfYWRkciAocmVsb2Nh
dG9yLCAmY2gsCi0JCQkJCSAgICAga2Vybl9zdGFydCwga2Vybl9lbmQgLSBrZXJuX3N0YXJ0KTsK
KworICAgICAgaWYgKGdydWJfc3ViIChrZXJuX2VuZCwga2Vybl9zdGFydCwgJnN6KSkKKwlyZXR1
cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCAidW5kZXJmbG93IGRldGVjdGVk
IHdoaWxlIGRldGVybWluaW5nIHNpemUgb2Yga2VybmVsIGZvciByZWxvY2F0b3IiKTsKKworICAg
ICAgZXJyID0gZ3J1Yl9yZWxvY2F0b3JfYWxsb2NfY2h1bmtfYWRkciAocmVsb2NhdG9yLCAmY2gs
IGtlcm5fc3RhcnQsIHN6KTsKICAgICAgIGlmIChlcnIpCiAJcmV0dXJuIGVycjsKIApAQCAtMTQz
MSw4ICsxNDM1LDEwIEBAIGdydWJfYnNkX2xvYWRfZWxmIChncnViX2VsZl90IGVsZiwgY29uc3Qg
Y2hhciAqZmlsZW5hbWUpCiAgICAgICB7CiAJZ3J1Yl9yZWxvY2F0b3JfY2h1bmtfdCBjaDsKIAot
CWVyciA9IGdydWJfcmVsb2NhdG9yX2FsbG9jX2NodW5rX2FkZHIgKHJlbG9jYXRvciwgJmNoLCBr
ZXJuX3N0YXJ0LAotCQkJCQkgICAgICAga2Vybl9lbmQgLSBrZXJuX3N0YXJ0KTsKKwlpZiAoZ3J1
Yl9zdWIgKGtlcm5fZW5kLCBrZXJuX3N0YXJ0LCAmc3opKQorCSAgcmV0dXJuIGdydWJfZXJyb3Ig
KEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgInVuZGVyZmxvdyBkZXRlY3RlZCB3aGlsZSBkZXRlcm1p
bmluZyBzaXplIG9mIGtlcm5lbCBmb3IgcmVsb2NhdG9yIik7CisKKwllcnIgPSBncnViX3JlbG9j
YXRvcl9hbGxvY19jaHVua19hZGRyIChyZWxvY2F0b3IsICZjaCwga2Vybl9zdGFydCwgc3opOwog
CWlmIChlcnIpCiAJICByZXR1cm4gZXJyOwogCWtlcm5fY2h1bmtfc3JjID0gZ2V0X3ZpcnR1YWxf
Y3VycmVudF9hZGRyZXNzIChjaCk7Ci0tIAoyLjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
