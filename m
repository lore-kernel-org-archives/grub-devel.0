Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B85F1E77184
	for <grub-devel@archiver.kernel.org>; Thu, 19 Dec 2024 19:12:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tOLwY-000502-4P; Thu, 19 Dec 2024 14:12:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tOLwU-0004zd-Po
 for grub-devel@gnu.org; Thu, 19 Dec 2024 14:12:15 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tOLwR-0008Rf-4d
 for grub-devel@gnu.org; Thu, 19 Dec 2024 14:12:13 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BJIMiTS002696;
 Thu, 19 Dec 2024 19:12:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=m4A9J8S7wg2uXEWUn2
 dZJ6Ie1NgJ2nmM0j7omA8qp4c=; b=Lg7gJL0QsjBYfDmOhmPnGAVqKNit+xV3RO
 LFn1inkiBBuUTtHz0ntTq5j/TC8iImkbgaJjiVI40l10pcWIRRJLQvYVcK0Vxz9x
 oCdqqSyUS4Z7dALuPI69u0iGDjbeS0Mq/NmdALl/QcsqJgf6SOoQm7wsnHj6ik9+
 lCoKLa91QiLa6OFropZlQCYYCXwcXuTwsjGMMPqzCh7Rpj+D1mdoZREBUBEg2as2
 IHWaRIpFGUwKJLzCClpACzhMLEOaEHuBireSOapdTfzC05krwYsGcS0gcRAZB5LW
 qG4FcPTE+0MivAp4mW3eiFx0JAbwqGSLBWg/w9PZyv5NlHXxMnLA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 43h0m0bxrb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 19 Dec 2024 19:12:01 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 4BJIF1Y5018362; Thu, 19 Dec 2024 19:12:00 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2041.outbound.protection.outlook.com [104.47.66.41])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 43h0fbuedy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 19 Dec 2024 19:12:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TsymnU/GK4dpwj/fKtyaXH6E5xdkkyCyqpAfpnmCJUvsBRmbtiHXpoYoF7YMmb5KPlLx4DnNssgywarGUYyFBu2kM7KDsGjlWkpmr2+Vzi5nRBM2JGMfYeBobdJAOAA1mbRZsr8siF53Zck3wsMaeZ7MAZBSqCXtAGtiwFfM3rAcZD3CTmtKTg2QmASfN8D4VqXIHSHrL7Qs2AGygVNuvSFobkLuC18o1XZ8HH7vG/B9S72vgsFWW6Ub3AWxNWWD8y3TKGn8GvYQziIHyxKt7vPPO5FS+F8SYLkshNcKFrY8hehaGWtHuLVM80c+AMOzntegzqNu9zcdrrc+rOQxqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m4A9J8S7wg2uXEWUn2dZJ6Ie1NgJ2nmM0j7omA8qp4c=;
 b=YMhNpi8bbSdQ55k+NEqLmmAaseqQtdXqcuNDcX3iDgNrmlss39MWq3h4FzevOQdQ2L2jhbxJQWhGtV1pdBOLMlDvhcUYLxkwt0IemDAzqLW0XzHE8j947AQ5UI+YuDlIg/x4RDunvMA5nyF5A1/w4/+nW4aD3K/fQVPHoj/vGog7vYKeVrPG33ml5CjgMKJA221bIcNLaAjR9VuptZySXqaDOR9r/Zx/ADzlsRmkGMvAMYuqVjvqc1QtChW7AVJ2qYUnrdW+n12p+vdK3rDW12zQ4Z8z49Tw+zgGNdCetVJZz44vvS2kRyE70HJ9PdOM8HZHqYIklmKsg+wm37xbXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m4A9J8S7wg2uXEWUn2dZJ6Ie1NgJ2nmM0j7omA8qp4c=;
 b=SQKeM60l4wurqQA4Rzf3DEr3HVQ7O8VlJttoAW+VTkVEieGaHepoOkCoBIx/JnarpLlNR6i1ZOzy5QYuFVANqrRTWO/3U/sWNHNzBtSk+vqKfyyBt743Px7qUQJ6hgQawyJFCL9AhrK3slptM+jpdfOE7cRw+7HpOKsMj5YUrHo=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA3PR10MB8044.namprd10.prod.outlook.com (2603:10b6:208:515::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8272.14; Thu, 19 Dec
 2024 19:11:57 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%6]) with mapi id 15.20.8272.013; Thu, 19 Dec 2024
 19:11:57 +0000
Date: Thu, 19 Dec 2024 20:11:52 +0100
To: Ruihan Li <lrh2000@pku.edu.cn>
Subject: Re: [PATCH] Reset grub_mm_add_region_fn after exiting EFI services
Message-ID: <Z2Rv+Oye15d/5HaT@tomti.i.net-space.pl>
References: <20241216042708.749547-2-lrh2000@pku.edu.cn>
 <Z2BQ3HmBLVtqGPXo@tomti.i.net-space.pl>
 <s2v42rs6nfyk5rpv5irajgngfxjosixrimjmoubisqvu3a4skl@3p3zusnzd3bb>
Content-Disposition: inline
In-Reply-To: <s2v42rs6nfyk5rpv5irajgngfxjosixrimjmoubisqvu3a4skl@3p3zusnzd3bb>
X-ClientProxiedBy: WA2P291CA0041.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::27) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA3PR10MB8044:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b4a6aa6-e77d-4e06-350e-08dd20610232
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?9SniUGnQv1AO4vQjogreKXLnRI+rQ/f76NFNPcB+npMLEnDIxxC/flBKHFI5?=
 =?us-ascii?Q?4rewd3XqP3EsvqcW85iAdIUYQ+sPLL4ed31bFrOFQOZeWi+2vAUpVR8A8t/3?=
 =?us-ascii?Q?Rlryg8jtiJcsqxN5FnrMG68GMKJd3NTVRWKW2wzgaj2KnYce54eRmk5ly8SR?=
 =?us-ascii?Q?VF6w8Ez0JrOYAvis4X92oQl7mb2QmDUG12BGRVu9w1dEnVzmAFIy9eV1Ming?=
 =?us-ascii?Q?mwsv7dJH5WWRDnKP86OxnxRJ+bb/e9h0ldsuEMUdBv3FUDBL51vhazK9pRbk?=
 =?us-ascii?Q?0D1JEIwArbgxIiJ4ZVWfkGMLy0y8rlYp/VU3qw64/Rp812j7gJ0qjhYxg/Ei?=
 =?us-ascii?Q?7xVnTJbPFE5TQwKR0mV71pv9zIxCNaJbjb8nQ21XP6ae1QzbuMg9qC4ux/SP?=
 =?us-ascii?Q?AsfEBJWENZCKAkhBCSzdf/C3NUQRr9YNHe0B9eCBcRAf4mB8VOQlELSrq2Or?=
 =?us-ascii?Q?k1SebV2I1VT/BCtFtXoWTO3Zry6cg1pX+U7VS0pJzJPH3g1V39zSDBIdBmD7?=
 =?us-ascii?Q?1krVChGv+ePW5lg6fGBvteXXdIRd3e5r9wxkIx3jbVRethQgtM8rXD0JAwJv?=
 =?us-ascii?Q?RQ5/aIr6hHNQTVB+4+J3HBTy6vkMiMJ8xGEp+MQSOyXJviwZ2tZxEVl+xuO0?=
 =?us-ascii?Q?ZWllIjPMlxj+zLfx39plxgiXKFl1wu0WEfZZuGW+0ew9ErUeFlBv3zXzHrvx?=
 =?us-ascii?Q?1IzmgD5kSMw3Qa5cDEh1lTAQ0RfyYlDXiIh3j7zTB2bUqYI4GV9w2Fv6xBjE?=
 =?us-ascii?Q?02PuIfd3yWIQwT3EiYu+bYrkhmFPJoadXcCEr29uQDyzzURxEjkEVf3XWOsa?=
 =?us-ascii?Q?2/1stR8dAHGd13yehvpFnHP4E4dv2lNLPBLGX1kw4HV/yHDIZZcfqhK8spPo?=
 =?us-ascii?Q?lEbgPjahOs7XELhY60SPBBlyJZGKPmDxlhO5uAICNejgsbR/QAt95t85c38O?=
 =?us-ascii?Q?7lHfQDmgoKmx7NjzsbwJryboYNa0rlsBc/D/dqzhopIUb6GEk2nq4jS0puK+?=
 =?us-ascii?Q?zoXr+tn7fbC3bOhgnZUM6hBxlpSfC4Uz0XQZnaiK2EJa3pLOw1tcCUxfnC9U?=
 =?us-ascii?Q?I051PW9BjPm7E/rkc+3hAfAXwGC23QIPYtjW9NrCMUHQWzFO2SiptjUGK6uM?=
 =?us-ascii?Q?KNXliVPJlXGCDat8imJYDxHr3nRFXJzP+g3hr+FGoY6R6UJaBXFTJzttmBkN?=
 =?us-ascii?Q?6fNCEHZnckj8e5fh/HsqxHoB8Ndht1SihDozxZ2zDA9ofdjK9T+cn8Gu8PTi?=
 =?us-ascii?Q?KkwrNbwiOi4rhZhpCeR4hCGEE1XSpg3hjlEVcEIta4N9+AERBMzrBV+Hktcn?=
 =?us-ascii?Q?z/rYcNImU8W/FN0xNjbXvlwvcOmENvn1s9nrV+Sy8/NaEnP/C/Tdf/v1SEZ3?=
 =?us-ascii?Q?HirzXq7YpHLEQzueKLpyNzAuKbOn?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dYjhyL/ID1ZSL0fzK4eiBI7866gb5mGdh8zasx12v4Ru1HQQe2MOZHlG6HrZ?=
 =?us-ascii?Q?D36a3WEeIQlV9gI8ojxLY6DW02IGl+u7BbZM1mxvMbD6cLwwLP2S4VTbwWC9?=
 =?us-ascii?Q?23OSFPCVjeai0ER314DG4Z7OTIWbbO/cCiI+Wdog467CQ0EZmgYAY6DabXNz?=
 =?us-ascii?Q?S7pk96xbFlYQewZy8nJs2jQ4ZABtloBDEyc4/QbDT6EK/DpAXVWdv8r/HLtB?=
 =?us-ascii?Q?b5zM+aAFHPi0fufTobKM7epKh35ZVRt8Frc9qkwxV3Srd8m2rvcz5flHt6sr?=
 =?us-ascii?Q?9gogrJTkIbDQsbLAXrJEGL02lGZ9ZFO7kmCpnObD66OLzMskWzKXngPY6kSX?=
 =?us-ascii?Q?16HHuypbTyWD8Ae7C79mWXR55E5Q6Zcw6NiY517PN6H0lxbAjAJubUMPtH6L?=
 =?us-ascii?Q?GPn1aU1xplPRykAjAo84uRgUFt3M2TSAORl7TNAB0tRVNTk8g4g1LhIMaPfn?=
 =?us-ascii?Q?rJdr+asE3wRrJGnudjZuJ1MyNs5HJrrWm/2DYKKMlQJC9Lt6QAK+3Fizryl0?=
 =?us-ascii?Q?bFMWFFjOerGggmrXYqggu2O1BU7jFygyMb2Xe2jCcCAPeUS4XU7nYRxso+LF?=
 =?us-ascii?Q?h1PfJTNv6bCgKC3WHXiY/C3zX1N7za39e3COSZFw2Y0xLUd909kW+GzutXbG?=
 =?us-ascii?Q?eTxGFBFRORbinp4/y3xS3oo8jPmGVqIAh+byJziM1lzfwzM0ypzJ735NyYSz?=
 =?us-ascii?Q?MsreHsAha6nqpuqoP1mqPyufBwke4RLbaQIHGL7tD3umyQNQWQetJRVoRK3I?=
 =?us-ascii?Q?T46ypIPGY0KIFUU+8B+PLMPR/Ogek5/cz5l1HZGRtrsfB/cStZYBFOZvqtv/?=
 =?us-ascii?Q?u74KtKkbRnwYWTMQMwiFR9KB9meGoLUMLupMvenXozITA+vjkiOPrTsKMb43?=
 =?us-ascii?Q?e4Ens32S0C9oJZ2P5G6zaAXItPm8F4TLfiyWZlYX6/TqBhHFHhoXIbGKRx5j?=
 =?us-ascii?Q?inebWDtlyaSNbkb5Ha5xQKzXhh5WzmTlQtnEtVCQWB54bu8H87XyZQmwKKE2?=
 =?us-ascii?Q?8H0olQ2yu3KudNoeiG+BKxN8xtl0e3ODeMqJ2WiVJr95su84Z+1wFsiB7/3y?=
 =?us-ascii?Q?DyUovi0QMuPVnrVxCcNulCkEgwmSfYSe2sEXAACAHQanxqHYwM+MRxPMeW0f?=
 =?us-ascii?Q?zcpBPoGMM4czQWZ4j+zD2x4j+xKMrB4JWL8+31IWvet6SWICnRZ2O6umGjFS?=
 =?us-ascii?Q?xyjZOxAQV/2GJSey4DzIClP+mLfotYTvEt2taum3qm2bpFY4bGk5du6lEbv8?=
 =?us-ascii?Q?bTzdDc80zTTB/BKLbD3X2hTOIU+OcHlyB8xSgmsk0owmRWuCefYWNtiwMDQm?=
 =?us-ascii?Q?ynqlQCgNtGgleRcXUjj8/YcB76ObpTI4/xGBN83/QApxEXBq+Fh/p1MQDZOh?=
 =?us-ascii?Q?46XV/tuLu72hNT5ql9hbiLW2WvVrRYa6S7Ie1JpLl8+hTvofP4TVEovfN+yL?=
 =?us-ascii?Q?ukEsETagYX/sCQFQBxM+PvGKQ5aSHY7f8jeuxhpwObxeSBy3jstRhFem9FAN?=
 =?us-ascii?Q?8s5uXYUcxfflHzZW9GWCqsCUNdpanQFVEkiiIUYR+o3It9iOsDMDHUye+HB5?=
 =?us-ascii?Q?47hCmxWdNCcr8f5K+ZNAAOOd8LRc9l1ausvLWqpH?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: aOd3voxE8f0FqcVEPCK2n/HYAN+oB3PnYCFiUY4HQogQ8h3L5ke3ZHQNZnl5akG93CK6oeSXFaArP+pt+v+jRepKvs7nyRuIRsiuelH6uvltZYyDUIKN1vUs1GmiMMgOkjJUDYhmfl+51w4wA7QhqHsc1jmYNeFGokm8GvJGcufkT+17n3La/vxWczjl/sNaPEJgeoDhJK/DG2Ydul613Rt3u+R7sW8wZde5xQmDMmdRu7A7H/58ppkX4xjx5csd3b4cnanY0p1EozJ3o11yTaKIDhSqFTPj7r+mWqUu0Hs+LGVi4qm/MfnLFGZU14zoaV0vyMZcmr223idXdjsLrUJC4wPPspJ9sk1UqKjNHZzdUkI6L04z58goj+y0jy7HRCklrpqgfcnDSQDkLRGT44E7VNb1TbjMPjFMFZayOpIGKAbO4TJ2dBACEROtJPGYJpFVN3eOVJ24cu4CicW055wOJ7lEeV7y5CkcHVynYU10Ud2X0qejJJYwKMktCbSD6QFoEA/NJU1bHB33Ucl9UIjeLIByVMsnssUvJw89L4Zket8n/Dtd1MJaW09jqJf4RvWALU1NNQINooHVAl/Z0a8MQYJRfOPO7AEYvqyClVs=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b4a6aa6-e77d-4e06-350e-08dd20610232
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2024 19:11:57.8212 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oW3roMZYWgGKnOa/i6/nWI3LwtuGEsQxCAa+KyU0HJMoontQkp4GXNOVZpxOhl98tKT3CeQy+U17NwL23gIk1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB8044
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2024-12-19_08,2024-12-19_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0 mlxscore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2411120000 definitions=main-2412190152
X-Proofpoint-GUID: C-q03s4mOEvu39V4txW9-RzdykcQkqV9
X-Proofpoint-ORIG-GUID: C-q03s4mOEvu39V4txW9-RzdykcQkqV9
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-1.116,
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
 Mate Kukri <mate.kukri@canonical.com>, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBEZWMgMTcsIDIwMjQgYXQgMDk6MjA6MjJBTSArMDgwMCwgUnVpaGFuIExpIHdyb3Rl
Ogo+IE9uIE1vbiwgRGVjIDE2LCAyMDI0IGF0IDA1OjEwOjA0UE0gKzAxMDAsIERhbmllbCBLaXBl
ciB3cm90ZToKPiA+IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFj
bGUuY29tPgo+Cj4gVGhhbmtzIGZvciB5b3VyIHJldmlldyEKPgo+ID4gSG93ZXZlciwgc2hvdWxk
IG5vdCB3ZSBnbyBmdXJ0aGVyIGFuZCBleHRlbmQgdGhlIGhlYXAgd2l0aCBhZGRpdGlvbmFsCj4g
PiBtZW1vcnkgYmVmb3JlIEVCUz8gMSBNaUI/Cj4KPiBZZWFoLCBJIHRoaW5rIGl0J3MgYSBnb29k
IGlkZWEuIEknbSBub3Qgc3VyZSBob3cgbXVjaCBtZW1vcnkgd2Ugc2hvdWxkCj4gcmVzZXJ2ZSwg
c28gSSdsbCB1c2UgeW91ciAxTWlCIHN1Z2dlc3Rpb24gYmVsb3cuCgpJIHRoaW5rIHlvdSBjb3Vs
ZCBnZXQgYW4gaWRlYSBob3cgbXVjaCBtZW1vcnkgaXMgYWxsb2NhdGVkIGFmdGVyIEVCUyBieQpj
b21tZW50aW5nIG91dCBFQlMgY2FsbCBhbmQgcHJpbnRpbmcgYWxsb2NhdGlvbiByZXF1ZXN0IHNp
emVzIHBvc3QKRUJTIGNhbGwgY29tbWVudGVkIG91dC4KCj4gSSBjYW4gc2VuZCBhIHYyIHBhdGNo
IHdpdGggdGhlIGZvbGxvd2luZyBjaGFuZ2VzLiBTaW5jZSB0aGlzIGludm9sdmVzIGEKPiBsYXJn
ZXIgYW1vdW50IG9mIGNvZGUgY2hhbmdlcyAoY29tcGFyZWQgdG8gbXkgb3JpZ2luYWwgcGF0Y2gp
LCBtYXliZSB5b3UKPiBjb3VsZCB0YWtlIGEgbG9vayB0byBzZWUgaWYgSSBpbXBsZW1lbnRlZCB5
b3VyIHN1Z2dlc3Rpb25zIGNvcnJlY3RseQo+IGZpcnN0IChzbyBJIGNhbiBrZWVwIHRoZSBSZXZp
ZXdlZC1ieSB0YWcpPyBUaGFua3MhCgpJIHRoaW5rIHRoZSBwcm9wb3NlZCBwYXRjaCBzaG91bGQg
YmUgYSBzZXBhcmF0ZSB0aGluZy4KCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2VmaS9t
bS5jIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMKPiBpbmRleCBiYzk3ZWNkNDcuLjZmZmRkZjNj
OSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUva2Vybi9lZmkvbW0uYwo+ICsrKyBiL2dydWItY29y
ZS9rZXJuL2VmaS9tbS5jCj4gQEAgLTQxLDYgKzQxLDkgQEAKPiAgLyogVGhlIGRlZmF1bHQgaGVh
cCBzaXplIGZvciBHUlVCIGl0c2VsZiBpbiBieXRlcy4gICovCj4gICNkZWZpbmUgREVGQVVMVF9I
RUFQX1NJWkUJMHgyMDAwMDAwCj4KPiArLyogVGhlIGhlYXAgc2l6ZSByZXNlcnZlZCB3aGVuIGV4
aXRpbmcgRUZJIHNlcnZpY2VzIGluIGJ5dGVzLiAqLwo+ICsjZGVmaW5lIEVCU19IRUFQX1NJWkUJ
CTB4MTAwMDAwCgpzL0VCU19IRUFQX1NJWkUvUE9TVF9FQlNfSEVBUF9TSVpFLwoKPiAgc3RhdGlj
IHZvaWQgKmZpbmlzaF9tbWFwX2J1ZiA9IDA7Cj4gIHN0YXRpYyBncnViX2VmaV91aW50bl90IGZp
bmlzaF9tbWFwX3NpemUgPSAwOwo+ICBzdGF0aWMgZ3J1Yl9lZmlfdWludG5fdCBmaW5pc2hfa2V5
ID0gMDsKPiBAQCAtMjMxLDYgKzIzNCw5IEBAIHN0b3BfYnJvYWRjb20gKHZvaWQpCj4KPiAgI2Vu
ZGlmCj4KPiArc3RhdGljIGdydWJfZXJyX3QKPiArZ3J1Yl9lZmlfbW1fYWRkX3JlZ2lvbnMgKGdy
dWJfc2l6ZV90IHJlcXVpcmVkX2J5dGVzLCB1bnNpZ25lZCBpbnQgZmxhZ3MpOwo+ICsKPiAgZ3J1
Yl9lcnJfdAo+ICBncnViX2VmaV9maW5pc2hfYm9vdF9zZXJ2aWNlcyAoZ3J1Yl9lZmlfdWludG5f
dCAqb3V0YnVmX3NpemUsIHZvaWQgKm91dGJ1ZiwKPiAgCQkJICAgICAgIGdydWJfZWZpX3VpbnRu
X3QgKm1hcF9rZXksCj4gQEAgLTI0OCwyNCArMjU0LDQxIEBAIGdydWJfZWZpX2ZpbmlzaF9ib290
X3NlcnZpY2VzIChncnViX2VmaV91aW50bl90ICpvdXRidWZfc2l6ZSwgdm9pZCAqb3V0YnVmLAo+
ICAJCQkgICBhcHBsZSwgc2l6ZW9mIChhcHBsZSkpID09IDApOwo+ICAjZW5kaWYKPgo+ICsgIC8q
Cj4gKyAgICogV2UgY2FuIG5vIGxvbmdlciByZXF1ZXN0IG5ldyBtZW1vcnkgZnJvbSBFRkkgU2Vy
dmljZXMuCgpzL0VGSSBTZXJ2aWNlcy9FRkkgQm9vdCBTZXJ2aWNlcy8KCj4gKyAgICogU28gd2Ug
cmVzZXJ2ZSBzb21lIG1lbW9yeSBpbiBhZHZhbmNlLgo+ICsgICAqLwo+ICsgIGdydWJfZWZpX21t
X2FkZF9yZWdpb25zIChFQlNfSEVBUF9TSVpFLCBHUlVCX01NX0FERF9SRUdJT05fTk9ORSk7Cj4g
KyAgZ3J1Yl9tbV9hZGRfcmVnaW9uX2ZuID0gTlVMTDsKPiArCj4gICAgd2hpbGUgKDEpCj4gICAg
ICB7Cj4gICAgICAgIGlmIChncnViX2VmaV9nZXRfbWVtb3J5X21hcCAoJmZpbmlzaF9tbWFwX3Np
emUsIGZpbmlzaF9tbWFwX2J1ZiwgJmZpbmlzaF9rZXksCj4gIAkJCQkgICAmZmluaXNoX2Rlc2Nf
c2l6ZSwgJmZpbmlzaF9kZXNjX3ZlcnNpb24pIDwgMCkKPiAtCXJldHVybiBncnViX2Vycm9yIChH
UlVCX0VSUl9JTywgImNvdWxkbid0IHJldHJpZXZlIG1lbW9yeSBtYXAiKTsKPiArCXsKPiArCSAg
Z3J1Yl9tbV9hZGRfcmVnaW9uX2ZuID0gZ3J1Yl9lZmlfbW1fYWRkX3JlZ2lvbnM7Cj4gKwkgIHJl
dHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9JTywgImNvdWxkbid0IHJldHJpZXZlIG1lbW9yeSBt
YXAiKTsKPiArCX0KCkkgYW0gbm90IHN1cmUgd2hhdCBpcyBhIGdvYWwgb2YgdGhlc2UgY2hhbmdl
cy4gQ291bGQgeW91IGVsYWJvcmF0ZT8KCj4gICAgICAgIGlmIChvdXRidWYgJiYgKm91dGJ1Zl9z
aXplIDwgZmluaXNoX21tYXBfc2l6ZSkKPiAtCXJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9J
TywgIm1lbW9yeSBtYXAgYnVmZmVyIGlzIHRvbyBzbWFsbCIpOwo+ICsJewo+ICsJICBncnViX21t
X2FkZF9yZWdpb25fZm4gPSBncnViX2VmaV9tbV9hZGRfcmVnaW9uczsKPiArCSAgcmV0dXJuIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0lPLCAibWVtb3J5IG1hcCBidWZmZXIgaXMgdG9vIHNtYWxsIik7
Cj4gKwl9CgpEaXR0byBhbmQgYmVsb3cuLi4KCj4gICAgICAgIGZpbmlzaF9tbWFwX2J1ZiA9IGdy
dWJfbWFsbG9jIChmaW5pc2hfbW1hcF9zaXplKTsKPiAgICAgICAgaWYgKCFmaW5pc2hfbW1hcF9i
dWYpCj4gLQlyZXR1cm4gZ3J1Yl9lcnJubzsKPiArCXsKPiArCSAgZ3J1Yl9tbV9hZGRfcmVnaW9u
X2ZuID0gZ3J1Yl9lZmlfbW1fYWRkX3JlZ2lvbnM7Cj4gKwkgIHJldHVybiBncnViX2Vycm5vOwo+
ICsJfQo+Cj4gICAgICAgIGlmIChncnViX2VmaV9nZXRfbWVtb3J5X21hcCAoJmZpbmlzaF9tbWFw
X3NpemUsIGZpbmlzaF9tbWFwX2J1ZiwgJmZpbmlzaF9rZXksCj4gIAkJCQkgICAmZmluaXNoX2Rl
c2Nfc2l6ZSwgJmZpbmlzaF9kZXNjX3ZlcnNpb24pIDw9IDApCj4gIAl7Cj4gIAkgIGdydWJfZnJl
ZSAoZmluaXNoX21tYXBfYnVmKTsKPiAgCSAgZmluaXNoX21tYXBfYnVmID0gTlVMTDsKPiArCSAg
Z3J1Yl9tbV9hZGRfcmVnaW9uX2ZuID0gZ3J1Yl9lZmlfbW1fYWRkX3JlZ2lvbnM7Cj4gIAkgIHJl
dHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9JTywgImNvdWxkbid0IHJldHJpZXZlIG1lbW9yeSBt
YXAiKTsKPiAgCX0KPgo+IEBAIC0yNzgsNiArMzAxLDcgQEAgZ3J1Yl9lZmlfZmluaXNoX2Jvb3Rf
c2VydmljZXMgKGdydWJfZWZpX3VpbnRuX3QgKm91dGJ1Zl9zaXplLCB2b2lkICpvdXRidWYsCj4g
IAl7Cj4gIAkgIGdydWJfZnJlZSAoZmluaXNoX21tYXBfYnVmKTsKPiAgCSAgZmluaXNoX21tYXBf
YnVmID0gTlVMTDsKPiArCSAgZ3J1Yl9tbV9hZGRfcmVnaW9uX2ZuID0gZ3J1Yl9lZmlfbW1fYWRk
X3JlZ2lvbnM7Cj4gIAkgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9JTywgImNvdWxkbid0
IHRlcm1pbmF0ZSBFRkkgc2VydmljZXMiKTsKPiAgCX0KCkRhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
