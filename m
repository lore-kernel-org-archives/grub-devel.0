Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A85FCCA0FE7
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 15:10:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqYpd-0006Zi-LH; Mon, 25 Aug 2025 11:10:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqYpb-0006Yy-OU
 for grub-devel@gnu.org; Mon, 25 Aug 2025 11:09:59 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqYpS-0005yb-6u
 for grub-devel@gnu.org; Mon, 25 Aug 2025 11:09:59 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57PD3bKO025178;
 Mon, 25 Aug 2025 15:09:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=IlcMHdaCVwKRBS0mn0
 Lge+BWwaCD89WvmORGrVfxnno=; b=PpF0ggSkfOTl2LlCNU6ZZeoS3U3jv3yJv8
 n4epsP2n/9smc4EXdxMdPYRGePUEXlVFrvVxEGpQkndKFWD5z3+2dkpNLukRBwRr
 6BpdFsUDNCcvYsJyIvE7OTETQUr8+EwRsAQY/TxDdJyKuRIAJ7Yu7Ge0AxYj3OLF
 iMWqF0kvRQTqRpdf2p1bJKjy5zNT1BRHm0uwoLfrBQu0z7Nq/WDzO61enftGbe/T
 jgXa9jULfHHVy9OmNpaVmvzS9E+RX/5Qwd1s3XiQQveYz41rj7+C5HCjSqnDnU5i
 gdyOgr+m1nfIQpEOkNfn7KJy/TT6YB8rJ74AZT/EuKC1OIA5TQTw==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48q678tfp5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 15:09:45 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57PEqE56005167; Mon, 25 Aug 2025 15:09:44 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11on2079.outbound.protection.outlook.com [40.107.220.79])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 48qj88kc92-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 15:09:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xDdHb/CKJIhbWe1233QA4qwKvn2S/BP3+VaUsQxmJBXt9KpQ9XNB7LhhvqAeztz9hru+DtXGtKlvc6tG4Y+KPYqQjsiBjcfUBsEmcFLcXoJyqwHI5HZLE6lUeWUerYmQ48Hlou/r13kS82uOiSqqIuK1rdP19Gvw3+eTC3hunVX1G4pvALoO9/Gm0sCZL1zRc/03UPXBd4NEzpjqucserv+o5ypTZJ+ulPNdiRLdMt/MN0JHWbsfYZEIfssiLfnyiquhA0Y6utJhWkyz6s8h0AYxWx2bSdf30pT8kJgHmjF0PJQDFll0ZpOkS6fMd6Sc1YV+F17XJ6ivDdujKSkYQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IlcMHdaCVwKRBS0mn0Lge+BWwaCD89WvmORGrVfxnno=;
 b=D+ubwxUrEi0mnJFBgw9z2ZvwcFS09NSxwccw1GGd6T3mAbRH3+M6/dMNL4KUNSKUyxpRzFGNF3x6/IgOdluSzE8KjR4LmN76fNOkgQxkkozOrkWI8olSv/vbJ0HI1+2K8IYTTZTpMEVPSQBAYFj+UC8NvGeQAlH86rdq6buMfotZZ5MT/iRZkR3rRqkOPRo04czUH+tnP/6L3xleVRkp5xzLNYvS1crm9BrkIQEnhHb0MMDt/VjqUfc6W4RS75/ILv8dBlTt4RGvX+g+u8m2K32qgJkREhRUaj7psZepMd3+CkgeJU22XBEYQ3nUqwJROLDoLpWriXAwqrj+WCQ42Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IlcMHdaCVwKRBS0mn0Lge+BWwaCD89WvmORGrVfxnno=;
 b=lnLXRTNqkNmqI2ogOcAQrATwoL8YXHADo7zZJLkiQeomIIbRwxaRMSNkNfhLJJt98toYT7MSyEGFrdMhbJM9SzMiHZl/UoXRkQ89L2fZ3hptdHjLF9kOD1pXnbZxlfxumg/b//52ZnAn4ub4o5XSPuhxn1C2RY2lpo918ZdALbc=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by PH3PPF272D9E96C.namprd10.prod.outlook.com (2603:10b6:518:1::790) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9052.21; Mon, 25 Aug
 2025 15:09:40 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.023; Mon, 25 Aug 2025
 15:09:39 +0000
Date: Mon, 25 Aug 2025 17:09:35 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v2 1/1] bootstrap: Ensure shallow GNULIB clone Works on
 Newer GIT
Message-ID: <aKx8rzvs6LU9VIHd@tomti.i.net-space.pl>
References: <20250825013841.60952-1-adhamilt@gmail.com>
 <20250825013841.60952-2-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250825013841.60952-2-adhamilt@gmail.com>
X-ClientProxiedBy: WA1P291CA0014.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::22) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|PH3PPF272D9E96C:EE_
X-MS-Office365-Filtering-Correlation-Id: fcc3dea3-1773-488a-1cd6-08dde3e969a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?5ji4Y1GwY+DItDrIyBrDEd+mhmfEDUrL1eErNpZ2MYvXT/Y9b3EEFRlflx29?=
 =?us-ascii?Q?QAuAFusjHi+KcA7VfArFod6gjTBe55/LydrFV2HZaHraTIRE33KeGo1+hc9G?=
 =?us-ascii?Q?tJEiJ2PRZwQkZ4OLwE9AiiB+8CICTS4HszUYPwEGep6MKQAH1sqYYs+AzafC?=
 =?us-ascii?Q?dLJ8ZeT+qGiBpczjANAPid4yD4wZn/mo/24TVp1rlbZsWs7lrRxUAr/kEpx2?=
 =?us-ascii?Q?ANNbdOjLCuMAU5vrDIm4v1tJ8JSRoNVUsCvYpkXfm6Yz/o4OqDbW2O/S3tuG?=
 =?us-ascii?Q?OfEMAoNyIniV6SiuPTrp5p0ntvlPCHFAIfYSMvCa1+mB2U11PAnpsxU9ST4t?=
 =?us-ascii?Q?fq0EYsZ/2wUbzjuNBdcDF+L9BkIxignll34U7ej68VFlzKBZ1qebxYjPEZT0?=
 =?us-ascii?Q?BjxL4Zzw5T1o3syhWtGr78Zi81d6IpFi81ePCKG96IbKdlFws62+IoQ5y8IC?=
 =?us-ascii?Q?IN4dLdeRGpZgM/EIzYeWUIrkUu8fJ555e0NwM0f2ukZccTvQUhTqW4+3bYE/?=
 =?us-ascii?Q?Jhah0ih3iOpPTCEuE15Ibxl4ViPbO+3liDTXE2Btay7ucYbs+G+hha9jgDrN?=
 =?us-ascii?Q?CcDR7fiTCRV8w4zKUG01INMOTAX6ay0t0mKnSLLHy2eD2iewH78SoW6KycT8?=
 =?us-ascii?Q?clCGGmjYyl2kGtgAaaiOt+Q+6SgVfPC33FE6uQTUjXlycinmJ1td/0djoWX+?=
 =?us-ascii?Q?6X/nIXxXB0573k07SEBPj5bmQT3fDE1mNMbHL4XRAevTe/4lyhkTX+61M9hU?=
 =?us-ascii?Q?Q9ac1m0i03uUrZKHXastNuXe8w2/v/iiYUZMLz9CaCh+4xJOr6/kvG1aFOyD?=
 =?us-ascii?Q?c+8uf0xG16yswcmbiPvFq1H308AhzSEAfqx/zbXfxQ7QygJMpfv01TQgVqMe?=
 =?us-ascii?Q?DvOeTFrnSROnCJIWWt8Uzq+VltuFayf1sbpHSTBiKwaiTkzOXeLY7LX5GgmR?=
 =?us-ascii?Q?MW45Q3V1M4HnfVjxAE5GbPbyec3K8pMXD1NiRKAJ3rRzjkcXR4tA2eD4CYgM?=
 =?us-ascii?Q?Air6zxQhOTlIlBe02/qtLvpQwXZfhiXFojb4hekM1g83IywUMMqkhZ0jCs0Q?=
 =?us-ascii?Q?RNjCDh/F7goc7ZfdTqKO2GU1dh6FTxkcuMrP/eOLvjBT1e0uGivDy6Z2juUF?=
 =?us-ascii?Q?3zT32FYZKIMk4kkI75WqbHaEDjQCBR0VY1b5IyxcnnM0Xv7B442nfB/shxer?=
 =?us-ascii?Q?TdhMLwFfQo7n3tug+vKYQ4n8+h28QABWz/ztj9fOgBHUybbTbnVVAMojOpN7?=
 =?us-ascii?Q?rp8G+E82OzMz7wnl/OQe5S6Q0pdu/MibjIGGctuF7/50gSMKcsz7f1EAj0vL?=
 =?us-ascii?Q?aqCaxaIO8pdAazNiCwYkwD75/KiF3cysEmgsWvcFBsDdMv5+nNgsJyWD7G5L?=
 =?us-ascii?Q?uc3ri2ui1oNJLlw3CK3GrR1aD6ZkJQRFTxm1mrYp9i1SFHjGkcPpN+lwaM+/?=
 =?us-ascii?Q?SFp8WntzPmw=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pihFrsPPZBggr8PB4pW3zOvZ2sL/toPwhf5XLLSD6IYKr/yavoQ6pQa45Q9u?=
 =?us-ascii?Q?CEUcu9Uf51zmsz8xdkl0zHF6j598lHVCY6Yz7HgtgBqKN/EDmE2Ji7sQlOsn?=
 =?us-ascii?Q?epzpZzbCfxtKsFg1jafgQpVlc2sCE9HOmLKvXaoqoyu50cmvZJ6yINeIxYJJ?=
 =?us-ascii?Q?X8UQjko7MOqxBM8PuHYF/LHbrBTvNiz4p9sn88q7XjvJJSTGtsi1fJ1Sg7RW?=
 =?us-ascii?Q?pRbWu+twOSDe0KK/Af3gvGgZj7wE3ldCZ+CQGW0rf4+6ToZQUIUZ3TWmgEV+?=
 =?us-ascii?Q?hygeInJ71MAc45rpa3REIEVJw5Jyf4rqgA1ti9Ew/qFbiNYAeVLsUGSfQXUf?=
 =?us-ascii?Q?btWunswbcSYu2bwTiBIoJyJpBE1AYbQFbpx/993CaWeZ70RGYzZSJ8bOtwgT?=
 =?us-ascii?Q?VdtxefZ+Skf3yVkd7EZZxj/cGBtPec8CLRO2mbJ6M7ew++OyOIP//meaIYp8?=
 =?us-ascii?Q?8ks51o8fUq7otmokB7ZCUgemNcB1YPMI914fXQFeYx4dXAdf/Zj//H7MLR6C?=
 =?us-ascii?Q?KGG9mBftwn7+UVG4DL72NZjD62lMlubhnCSbRa4651rjnr6T1I26/3T/r87M?=
 =?us-ascii?Q?w0SGux4be/PEuSS14Lt2Afe1VeCuMU9LF/4xkPH5/fqHCG0IzG2apyI5C3Ud?=
 =?us-ascii?Q?HLgHnx0wUJ6oJAE5gsheeEezw2b9QYi/3LSNK8s1Es2UCDRMj2aGIJGRM40U?=
 =?us-ascii?Q?nJQ8uWHiBxxMRGXj274HRmsc7QZpsvSra7anYEcvyVIWjN328hkUdyIJ0pQ+?=
 =?us-ascii?Q?IXtbgJy4+cOuKqCfimEhJi6bXMRRcsImXB/rlyC7KdtXC+mlf1ParSMhaTNH?=
 =?us-ascii?Q?3ePGZqSF90ZKf/gzcC/J6nDdvCSoblXqhfGP8912AJFHCFKtQGLSIYf1iB+L?=
 =?us-ascii?Q?UBbauw3vHHqEnOoO5NkU7o8AKzggIqFrckk25O8mHI+mFjzIyKU5LT1xA8M+?=
 =?us-ascii?Q?p0/jE/duYRUu7+XGa07C2lqN9MReFbWkprbSoTkIIPG88fwvoMHFK9oEDgEu?=
 =?us-ascii?Q?wTLbIBmkZ69tGILE4mbY/pZKtlEJc7XCwkL1sG0cTUF+7Eop9zIXcwsDssZA?=
 =?us-ascii?Q?LdhMpAC7kk5PgJOyuAZPJFfEDiESf0sTRAU/juiDSlbZaEgLEYfa63jgh5s7?=
 =?us-ascii?Q?oyt8IVWHCLqXzdGdBqR+2WVVGye0U0pTMyqwqX6WJwQB0rwrjqygrQsXfT+p?=
 =?us-ascii?Q?OM0FvhunaCrpcLNGoh9mDHno0HRG/VvUVYWnTFOPsku3ICjbjsZENun4QzCH?=
 =?us-ascii?Q?fmXfV2iCngpzST/2erhah8IxHKrZp2i13PpZDXEjfw9rmqXZpXMwRhwMnsaV?=
 =?us-ascii?Q?7lgZnrehH1wmOm7n/7c8+i6llihrOwmQ75Y4g6jswzPTFPfo6VPQsyeQr5mx?=
 =?us-ascii?Q?OncyIHbCN7eHORr2j5yNkdkfhoU1IWSdJ4B5gfLntfmfsLrsVOrWHndWiywD?=
 =?us-ascii?Q?dDCXFMgHrGw2AEkQq17DE1W9FlfezTQwUyTMDKLEfKA5oaJPlqvOiQVb1dxg?=
 =?us-ascii?Q?h7WkAu32PPjDd5swXmvgb4ejktX8p6Mb50yhOFn8rTSSkzLNNwvrPcKTbZjT?=
 =?us-ascii?Q?TbcU95yEq/pbfp3JyHL+PUdpWXgf98+8z73S6R3O?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: RCqag9zYE6e0VGCO5lb8aXRiVvJBho+NkkjVcnUj+aiqiTfNUVdTRdyZIPER5D9aEnR2J2y5YVb+O2l037lqQsSjveLjVz1SqkCV5pZqEIEKN7dsXbBP+7+otmddZ5bm1EwF22OAj7XR3KM2jE3iI5/P2JLSm+Rwnjb0AunOZe9mSpVM0O22oGViQSLKqW5gW8gXaFT0gFva4OheJX+61LiJBE9HRfjnvp4oZBoftoct9yx2VfjtRrr72Rt6ZtbZy92CJeoSidRoqs7duWXKOI6YE/KU3kI54RWAjF32F4f0stNDZ7oRjRbQfkOnt1le/NJpSf7VSSG0Pr1P2iT2l/rI5sbFDHw4jyyS8y+UzfOxHK0twkBKBHfUch8EDP95Onm6czdzqk661sNKImcIcY3eEtbFbc//PDAfg6ST/Gd1oX/MeCi16kl5rFLmsAjxdX6hkjggW84pz8yKqUlre/m2ccyvuyF8bAKLS7u3AJoryqmSkcjnQCHrJlEWAZaiQqNa25QPnWuJxAZEr/gRnan1EmotprTAj/dd/LeIreUiwgjNQArdKUBsESCHBXYZcdgZr6/WeNFJWR38n0J/mukgfWqcbpoWppPjmsNZsuQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fcc3dea3-1773-488a-1cd6-08dde3e969a8
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Aug 2025 15:09:39.8913 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pVxBeHatxlxupIXJgYh0WBao7OGLvjOYt/KvMcAUN8FH6jWijYAs/Jrg45ES77FwSvoUR7L1uk209wrt33LaCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF272D9E96C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-25_07,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 suspectscore=0 spamscore=0
 phishscore=0 bulkscore=0 mlxscore=0 mlxlogscore=999 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2508110000
 definitions=main-2508250137
X-Proofpoint-GUID: Ui4PDYHBTdYjtI7hsAIdjagN0tJV-34w
X-Proofpoint-ORIG-GUID: Ui4PDYHBTdYjtI7hsAIdjagN0tJV-34w
X-Authority-Analysis: v=2.4 cv=NrLRc9dJ c=1 sm=1 tr=0 ts=68ac7cb9 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117
 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8
 a=yPCof4ZbAAAA:8 a=KIIgBHJmTRl7jf92ECsA:9 a=CjuIK1q_8ugA:10 cc=ntf
 awl=host:12069
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAzNSBTYWx0ZWRfXw2+U0CWMIoJj
 rGtLB9XQl8531tYtum0cc/RZn3br9hMxZODKVoJwfHqts8b6rMxG5uXqHmIqUUGAQTFhPSuzQfN
 g5ws2muaWsAPjzBbOogZR8DioCsmvDdt7xyXiDtCK9Ran6mZXpaM01sjVL6jc9yMN/U7DAaR7/h
 yyki1UnSFAJ2Y9jDwjBlXhL2/E9wVIu24TZxSkaTCNjns6qxLRudSpSOwwWc+8JfcKBmS6MR43L
 g0aapYhqIE3VmEDeckwOYNnkQZDeyCZ2tfvXfyDHEIExhzK6fAdABOraO1sx1r+9bF6o+mn8ewJ
 RwCUang65C0+1Gf6skPnLDTzTPc7xqdPqzBw7nU2gFQ10srxrV4hmLKwaaFfP7oyWOC+cjtUhHY
 hv0eVe6mH/yCmQQObTbfcQ7vPOpWyw==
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 ghetman@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBBdWcgMjQsIDIwMjUgYXQgMDg6Mzg6NDFQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IFVwZGF0ZSB0aGUgYm9vdHN0cmFwIHNjcmlwdCB0byBiZSBjb21wYXRpYmxlIHdp
dGggbmV3ZXIgdmVyc2lvbnMKPiBvZiBHSVQgdGhhdCBjaGFuZ2VkIHRoZSBnaXQgY2xvbmUgLWgg
b3V0cHV0IGZyb20gY29udGFpbmluZzoKPiAiLS1kZXB0aCIKPiB0bzoKPiAiLS1bbm8tXWRlcHRo
Igo+IFRoaXMgYm9vdHN0cmFwIHNjcmlwdCBpcyBwdWxsZWQgdGhlIGxhdGVzdCBHTlVMSUIgdmVy
c2lvbgo+IGZyb20gR05VTElCIEdJVCwgY29tbWl0IDlhMWE2Mzg1Cj4gVGhpcyBjaGFuZ2UgYXZv
aWRzIGEgZnVsbCBjbG9uZSBvbiBHTlVMSUIsIHNhdmluZwo+IHNvbWV0aGluZyBsaWtlIDUwIE1C
Lgo+Cj4gRml4ZXM6IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82NjM1Nwo+Cj4gU2ln
bmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+CgpPSywgbGV0
J3MgdGFrZSBzb21lIHJpc2sgYW5kIHRyeSBpdC4uLgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBl
ciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
