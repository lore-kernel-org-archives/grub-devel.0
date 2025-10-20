Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0B6E7CCD193
	for <grub-devel@archiver.kernel.org>; Mon, 20 Oct 2025 14:53:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vArFQ-0001Ox-0V; Mon, 20 Oct 2025 10:52:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vArFI-0001Kj-Oj
 for grub-devel@gnu.org; Mon, 20 Oct 2025 10:52:25 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vArFF-0004bX-56
 for grub-devel@gnu.org; Mon, 20 Oct 2025 10:52:24 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59K8SGJL001292;
 Mon, 20 Oct 2025 14:52:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=OSn1wv0pVp8bukU9Uy
 vsAW+5nlM6dhO9HUL6C6zYxys=; b=UcW2D+uVvTU9/fM6b11AiQaLmvijyYcmJF
 8izEp9E5rNcRvDx/20g8XidN0KKuOpt8ijwYyQZz84PIqqKbWEj2z+OOA1lXG73Q
 4fpx63ERIxxkaajj3snRqzlLdLy9bbUzXkzlLxqTbE2yXD3DZC716xgPDhtpqEA4
 tjv+4Ss9ot4ZC5kwbd7JIXZoXTTQf0WXwDd0rVKMBO4x51JJpdabwBANAcAA6LJh
 Yw5x3MF32kzGhp54PXDTqUmYSXqiFd+3o/akWA/3XfvEbJe+8WmJP3qP7S/3Tkak
 8nCzfh9Mq5gYxpb1DgGU1ahqLnYU6kyzDU+60Y4sKWmaQFnQtfqQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49v3072dw2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 20 Oct 2025 14:52:18 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59KD3Sjt013116; Mon, 20 Oct 2025 14:52:17 GMT
Received: from dm1pr04cu001.outbound.protection.outlook.com
 (mail-centralusazon11010006.outbound.protection.outlook.com [52.101.61.6])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 49v1bart2k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 20 Oct 2025 14:52:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XJmEOjib3m67fuW8+8Y9CUBihoaxs3I4N7VmN5Q+U7hizzPQ8rWddB7G3fDI/HJiT3JqgXIRG0lMXBejRg1uIEcTYlUGugmUUTyH6FqLEA5+4LHf9OckPrUuFkLGaD9DKip+gsQNc7665OwxAYoPR/iURQrugBG1yAVrRpEHyH8MmNi79k8wbvCCVD49uH4XcF9WortmTl77TzHw/tZ1FlVYBP0aEk0jCni4OybcD6Q6d3um/qdIcvtSVSsgeladYYiGlomybbVg2X0H7ETIBTep9G0cFNGCe10wRDUqiNo21KIFXxBj6bthv+tv8IsJHzHGUjC9OE93u2x/QoGmIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OSn1wv0pVp8bukU9UyvsAW+5nlM6dhO9HUL6C6zYxys=;
 b=wS5jfFdEnOfJxCOs4GzOBoa5ad40CSCGeD1CGFCKJZzH/W+GLTKAwy1VrpPxjvcqNz/1ZOxs4bC0x8KLlnLSYFbdia10CPxO9Qbb6s3Kiu4gOll+9fvJQ9JWV9lunfIei3GPfQzRbzkVqitq83vgttmKsO/H14FVfCrZ+5Afr2RYNFc0XrKe4tg7CfHyTHcHJ+wdVPegQr62TUoHzwVGYot982g6h6lp6RRGrR+qeA9eOXsbJSZ2G7zR1UEXZz1HeYMX8DSsKbSp+8AXShAx22bRXzP0FabKy4BWNCtFimW2UNngAhzlPMX0ytQM5rGS00xAQqLAtMhUZfDotURkHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OSn1wv0pVp8bukU9UyvsAW+5nlM6dhO9HUL6C6zYxys=;
 b=nPaPGneCTmlmEySKB+uqukDGLLKYG2Zv2GfljK+nCXj9UHStCh64oYMRw312uQj3YuOfUskAXVJY9bOrShm854f0b1MJglDMy/ESd0aSt1a6vsUS+TUmN3rOTyxpXtVtvUHXAjDpGDHWbX0STqAO0njhjchVxDviXrU+y5VpQyU=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CH3PR10MB7715.namprd10.prod.outlook.com (2603:10b6:610:1bd::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9228.17; Mon, 20 Oct
 2025 14:52:14 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9228.016; Mon, 20 Oct 2025
 14:52:14 +0000
Date: Mon, 20 Oct 2025 16:52:10 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH] docs: Document lsmemregions and memtools commands.
Message-ID: <aPZMmkFQcKwv1I2V@tomti.i.net-space.pl>
References: <20251019134620.47849-1-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20251019134620.47849-1-adhamilt@gmail.com>
X-ClientProxiedBy: BEXP281CA0010.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10::20)
 To CH2PR10MB4119.namprd10.prod.outlook.com
 (2603:10b6:610:ae::7)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CH3PR10MB7715:EE_
X-MS-Office365-Filtering-Correlation-Id: db9f1c58-4b0b-40ba-e3fa-08de0fe841a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?dfCYitjxqzijw9ctWKh2YnBYSK7H5CDMUXvLaDCDmDk74KTYjr9f3khvBOK0?=
 =?us-ascii?Q?/P8pFur0ArXPJRajK8px6jgp8HDOm/2JjDwd/LUfr6dkXpwSqBYfaYCNu5yi?=
 =?us-ascii?Q?TB08+tTRTSO0i3AgaHPyWIZTlQgaejy1M+NVEvepHWpA5Yv0zQrv5y3rA0RG?=
 =?us-ascii?Q?NvJC8vgGUytsWUMCWDGOH0P5F8psz+kuHdIFlMceVCljqDXnBQTG1xtBoPQ4?=
 =?us-ascii?Q?svA4E9qfOqQ/NiE6OSYC1WmtQqNSxkaFxSzbBqbcbhseBwv4PPMXTssp3eSF?=
 =?us-ascii?Q?r9mrv9jOycGSOtDL87E1Z+RCchLVEW+7nKpsmojxJG9k5QmhSbqNHVjcnW1Y?=
 =?us-ascii?Q?hnvdykworxTpZYeuAcoji/3bWwYnsiM873rEhqxWX7uqBpRc/HTEay52HESw?=
 =?us-ascii?Q?c8fSh+vXghwE18aBd5dXUQyi5Yp7aPMO+8nD5liqNLlxxJnhECPzXNo+Eq0g?=
 =?us-ascii?Q?t7byPIb02Dx2MMTdmzzep7Qk7XN5no8LcDXYkMlLbuarB2pjfCO0DtaNMYn4?=
 =?us-ascii?Q?o+ALIO2a73/cI5iwTtG6zWDWAGJGCaZ4SdrIK7UJjBhIHDofVsr288yhF1W7?=
 =?us-ascii?Q?LO2SvXHV/gGwO/aKno8Kq45/miwzAzKvM7hLL3xt8rUdbrmKR8xw+q/iyWIO?=
 =?us-ascii?Q?qJ1P3jsx4FRWqCQ4rNsJpvkrIz4EDQsHTn2ZcIItwpj61x1czdTT7nOEirJq?=
 =?us-ascii?Q?TxnDAmFqRxsD42hAJt9KgUkkDK3+Keoj6U+4k11Fh0RjjVEAYGg/cRM74e2H?=
 =?us-ascii?Q?/LI4FObcsVMVLxcaLAmfAcrNTHdjrnEccYtti2S1TA3FSE4ZHOvFhOWH1abG?=
 =?us-ascii?Q?6gpKq4ut1ItA8mYs+DdYjaHPqJMNl6Y8RL3OEbeL2zb3rwvPnw2H5oVxoNkD?=
 =?us-ascii?Q?9035gZ34I4PA5zile+VdA4F4P40LmjR9yQt2CMyBmcNb1BO5eIHdpsTE+5Gw?=
 =?us-ascii?Q?kIE6h67sZW2GqsQmqpubRvomtKz3ym2nbiTTDgHiAZeYkh/FQCR3sVKWR251?=
 =?us-ascii?Q?la0k9+R67xlQU5WOt0nu01QDA7IRBAuQ+7ZNTGpjDWVJEF78p0UhsrUvBd0p?=
 =?us-ascii?Q?AW73ZSG5Af7RYel7OMw9GfGfywvuJjeX9RjSVi/NhFoCHqVFpqLVM0hj1J5M?=
 =?us-ascii?Q?oKg2gu44ozdgKgj6fgGfMwE0gAbTsWZ12PWQ1RhlO1nn4DTqUKMdcdGqzaul?=
 =?us-ascii?Q?PF9oYIqPwwtFkyMwNysV6oicdQ4PwPlbKVJKbxvMcmD7JC5YgDb80Q+uhTp9?=
 =?us-ascii?Q?5xYYp4nnY0GBAndyin7NjEVQ/LKCiGmEZTAJZ+5gwrAEj3AQMAP5xowfKLTs?=
 =?us-ascii?Q?k4wiNCaeBbIF3XKLGh9rdZ5OipuZShg5AWn1JChYDcNwpyL2EQNOALhcMv5A?=
 =?us-ascii?Q?0NHejmTM56OboJiE1a12Ur+ARu4cl97XDzZ8LqfEI1Lvhe70kRq7vV5QVBmW?=
 =?us-ascii?Q?ZNAk/8W9YgPGA7N/5ib4TLr2PkRNayaM?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2ibAzEo7UALqj3ZMNgGs2BjmhZdrwqwl+IUWhCsUXREdWsC45hko6XhCV37b?=
 =?us-ascii?Q?bQ3e6aq9hjQ9rKrwlODhK7/MHEODRDlLH++q9E28Ns8p5MaIswjOtw8SAn3f?=
 =?us-ascii?Q?j/IRJEDUOiDT+Th4y8FwGRefZ+2m0v7Z8ITj85HUbcCh8DNnnSzxiM8+10ku?=
 =?us-ascii?Q?7OpfrM7E8jD8o7Fb2a2fpoWSjFWiIpZkwT/hWdfMtazGb4R6J94mLITdCr5O?=
 =?us-ascii?Q?+ERLWFROzBDGrZoLELiOZ8SfGG27OYQEEwOUXFzkL8uNXaZJswA+Jso52nW7?=
 =?us-ascii?Q?U4tnCcSnq0WQHEwTEiVY4K42FmCYSgWboBS8nDn8fBDncE6uAuFZvk/DBmC/?=
 =?us-ascii?Q?9unx2KRoUReJNsUYdWacvC3tgDqH3c80YCiaBvT/UFpK9I/IvB7rD2lXXXCp?=
 =?us-ascii?Q?sh7dWYFWZ0xheLeE7mwHRLOVIzKuaLIqcg8J4R47WuQairwsMoTkPgpNFF8n?=
 =?us-ascii?Q?1WT8G8KBFNlx5FV2jK2y1HHRJ85/169PiTuRJuOgfPb+tmHqm0pd0l3AjYHR?=
 =?us-ascii?Q?l2VQQc/yqv/S+Qptrbiau0cdgRh52cSXS3bZHX6Cm4pycwfjouN3CAVFPkfy?=
 =?us-ascii?Q?1AH2w7qMmaULvLrWXTt95gVsb+DZ9pTnrNd53jQv8sz09yBUhrXCL5MarJcx?=
 =?us-ascii?Q?W0Dh+5yXcYqKHHTOX3eRcEQoFKWJAmXzSztEL5bn/DjnoDXqIdj/RfoktfPs?=
 =?us-ascii?Q?SX/Pg+zcjBA+yAeqy/apgC83OSfce0t5RGQVHWS2EIrEr2KiOR415yd7BtYI?=
 =?us-ascii?Q?j6Hbm1TVmxpChIFNTqDIPN1Z1V9ZX1/Zb8QQSzFPkOxXG+0wLit6lu2xD1hW?=
 =?us-ascii?Q?Q8riXW+R6y2yL65N8AVwhrnC16ETaKTrU5gWtVSFwsAvjQFgy2Dive9xGoHC?=
 =?us-ascii?Q?mPPMQ3xU6MCHZkh+gTSA4qtkc7Es61caCnE4IZBd++4WBHkKKvoSovogbuJm?=
 =?us-ascii?Q?m7TDGdApkA8umnUlQJgAy+JBah1mwGymKCbHy+cLIi+IhipdkzvR4RowPNO6?=
 =?us-ascii?Q?w1GBgNa2E7ADTLbJZ3rrtIjoooi7tEivdyf6/fLVwo4LUWHdJMKmk3Yg5b0i?=
 =?us-ascii?Q?oEBMxAXI3C9OafN+9VPVHYvhVl8vBZRugOQrPVN5uPeyuAa/l/1g7dXYhhQ0?=
 =?us-ascii?Q?bDi8QjaSAo4r6lpIjUZiFpxZSHH21D3d2ptQNvVui5gfgpdLEjwv+EU+9J8s?=
 =?us-ascii?Q?6fMaYjdWRxdbkViUXqoZ8NzLTaXvEn1uBqFewS3AH1SiXpXezXiviTSUlCkG?=
 =?us-ascii?Q?T3/GNiVWR0O417VN+2VvI5JRt0wh45oGfJUUlObeeOdH5VWYStNN6J8L3MC3?=
 =?us-ascii?Q?WzQhXNWTxgODFOYkSfnfGsG28cSOTDjqsXh/WNfmNul2fr+YMJDJufFIPWsJ?=
 =?us-ascii?Q?qdfq3g4dv3Rt9T2qbbgGRBZVIFdy/DRu+10cNMkDAmpmKhA7UZ3JTQ6Q/IQc?=
 =?us-ascii?Q?PgLHYBywJzVgLE6Ft4ge4QFTmhLk87HfSXCksDqx7p9qT2Q1x0HxDWzLFwRo?=
 =?us-ascii?Q?TCwILloA6b9pC4bMWZ4b1Td+d55EllmW2w0VQHD/+bPa8jEQk98rSb25N6tW?=
 =?us-ascii?Q?8hiWLIj2cy2UXWf/09EeufTgKF0LRotRb1YPotVL?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: isaGEOXe6LiIco71js3oT1SPPE6GPtRPv2WFprvBFagaThiw5040nftbn2EK2dIjnyZp9fcAuuDi9Eyw1IGurjUMzKVtONT0NXRMiI4wvdw8pj1lHI8fTaGW0PTT5UMjU/pBoQ6eMAudeHYMZIOy5csZMInX/TBdMZEZ8iyxHF3EEovH2eF3iU8KdomD0m3bul0qCIEd4Qla82/s6ARvyz+6WhX83JVD2z8pjcT84S7xi+G0IV4dj17SjhY+kVNAbMvR1qkeJJRZAPDWPj+59Ueokl75PTZYmPNodII5CusfkZNADrUveFkcqS1U1SMtB045JSstYjrP6pOKEVoYBfI7q5dYXAp5h5/GaA+6otCf6X7j8TbcfvoHV6cTQI2+sLnVt+DJ4NYlmcVqzEykHHD9H9eOpJvFS7ztYCs9EcFuQ+tvHRk2WeooALwuW77qOGgy32iQnKOciNF7tKoIqPciD5RXbkk1+S4n5N1jshi75Z0nVgBsBT7jGyBnZQOxKB8FghdJYutpxTbmVIrwjYerxFi5SRpj3JKU7gub4rgBEdiS6xrTQ9PALl3UAj1BmmgWTbv8I+NUH66FXw3T7GMdLVHUJQRkUPfL12cqetQ=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db9f1c58-4b0b-40ba-e3fa-08de0fe841a3
X-MS-Exchange-CrossTenant-AuthSource: CH2PR10MB4119.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Oct 2025 14:52:14.6733 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pkmNdz6li7VwD8AMeR+G9KuE12gbyydtnXMwi8ztVJ+hLsxm96021Du0OF+qSXE30bBv5NgfI2fKBWe4rNbJeA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7715
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-20_04,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 malwarescore=0
 suspectscore=0 spamscore=0 adultscore=0 bulkscore=0 phishscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510020000 definitions=main-2510200123
X-Proofpoint-ORIG-GUID: ZvPKIEaC9lkJUYpkpgKX-W-YDoxbV5i3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDE4MDAyMyBTYWx0ZWRfX22l3mV1RgLmF
 ImUDKN05YJvFOwB9EU5WwZ2YgBk1uxxwhN1tml3L40l/aCvZEt2nA+mBd0Cec9D7OfDjO6jKD77
 Hx2G5HVSe0iY2T0XLjW08KsYYL2qp1E5A9szvRcmf0jWMEqskru2GSDudnocUNfjQydNu0e4t+P
 l7zAmDqXTOh3ASWK6RzZ6dm2QXqsyoMHhLxFiLJuITfKz+x4WrDlie14edZwmXaXtHfG40Njyak
 ntVRgVznX5psSC+eAFcJ5rF+hcRcF4DJ6B1Dfle5d5vc4R7pAvvKixckc+p46FCZFjzzEP2R9SY
 LuGEb3676bKgKqeVXJITs8c83VN4Q1u8peCw9x8YrRxyAhRY3r7Hk13GY6YwvPiQkSTclv+NSC7
 B5u2FbiIjmO06i6nfKKuAXTnrnOWWw==
X-Proofpoint-GUID: ZvPKIEaC9lkJUYpkpgKX-W-YDoxbV5i3
X-Authority-Analysis: v=2.4 cv=csaWUl4i c=1 sm=1 tr=0 ts=68f64ca2 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=x6icFKpwvdMA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8 a=GU9-KR0QyQJkE-mTz_AA:9 a=CjuIK1q_8ugA:10
 a=VzileCarkCsA:10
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
 lsandova@redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU3VuLCBPY3QgMTksIDIwMjUgYXQgMDg6NDY6MjBBTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEFkZCBkb2N1bWVudGF0aW9uIG9mIHRoZSBuZXcgbHNtZW1yZWdpb25zIGNvbW1h
bmQgYXMgd2VsbCBhcwo+IGRvY3VtZW50aW5nIHRoZSBleGlzdGluZyBtZW10b29scyBtb2R1bGUg
Y29tbWFuZHMuCj4KPiBTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdt
YWlsLmNvbT4KClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUu
Y29tPgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
