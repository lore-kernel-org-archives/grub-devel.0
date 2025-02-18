Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F0F49C021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:03:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRwJ-0003ot-Is; Tue, 18 Feb 2025 13:03:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwC-0003Qx-14
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:16 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRw9-00055h-BW
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:14 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMZsw031371
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=wBn68g6PdslzPQ/lxT
 gTtYVZrpvw1S9QmHupjRbB0sM=; b=jnADVPVBMNwPyzQeT0mFBovTo6fjfK7F3K
 J7CfvSnh8Jlo1oKCxK8PzXSrswHlyewiPBwgbPAK60wCF1vnhNdtshenUeHJheP9
 sIxv26pA1FSgDDPbN2oefKsZF0evfsNb77+y2FBiPGZJvvvbkBTxdCmcKEgOlFka
 4Ja8HTqRHQkAM2XaDL4DnKaHwsluc4hRJWXnIM83jEl0Ky1dcC7VqU9ErVwr4I+V
 CtEYIMrgEULe9pkGbmyv+a8Rrg+7YkA3yVLyp5JJprlAxwe+kGVX4NOxuyINmGmV
 FQowtnkQmFK/huN0leO5c8ExcLpFZCnu1Wo8IpCCI2LS1oEARE/A==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tqxh6up4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:11 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGpoDT028491
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:10 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2049.outbound.protection.outlook.com [104.47.58.49])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc95wjt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mdk18gYf0csRkTJq+O+H/Jm8sg/ny/kKBPOno7euuCRqSpDC1bs/+Zdh+/DfHt/eMejKQ6DLe5vbbyFlwUguiMug5bO6UlwcGI2sWo87RpOwO2lLz9IhoFUc/9alEuNSbOyjm1fWRbSSBn2bnHf7B6JlzjaF/bwF5VfZfZUnXhXhkDudr2F3I+yOTRr3LZplnQCba5q4RCZF9gxWMmvwy6XE4FSZnYCRDghYmvUGH7WP95jZDbEKKsBkwgMil99xFyUyCBivEyH28ZLHVIN68CTaGgTChCBfLVdbVgHbNekdeZ1xFDOkvF/dMpe9Sjiro8AGr3ub0C18qjt08boN4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wBn68g6PdslzPQ/lxTgTtYVZrpvw1S9QmHupjRbB0sM=;
 b=cI6DH8tuENH0q/MSiMp1hp6iRe6IE7p5GshqWsNbjAnDiy0pmPehgvYpYAWuyNiteYnW0BmScNmXbhDqZcSfyX7U9KK26Tc5Ld8Xq0EsjaSRaTlUz4tBYVtN89AmcHXQIpLu/HIYwZyN3HNFaCpOciNo/bfD7lUWURSyGFzYbFZlG/MnjhDTFxkuNdBDdul3s/0scZoMZNQh/g3iFRIrVK1RKiGsF4l6LrNbj9wF779ISSctLW6GKMm1Pn3LykgaD8dr6+c4/i0fq65YCsfk+LNRDtsZFNMk+Ue1GYg3fwSC0Isi1ujiYbEc9y6ORjrlh7o0GCDmKseD/WrSKljuaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wBn68g6PdslzPQ/lxTgTtYVZrpvw1S9QmHupjRbB0sM=;
 b=HzIbv9gIC7HmWK3cWE8JJSrurwbqytCwiEU/yEV69Dhd60lHnLNyX7XqmM3W61ma2ocLe/ajMHUz3VQe9HKyjiIjXYrvsWGITEKx4CpvuOBM+XyZpYclhLBVwRZkIfYFgTaKL06SqFcheUM6a8erO8kq0jQpiNFide2aBxqxkPg=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:08 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:08 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 32/73] video/readers/jpeg: Do not permit duplicate
 SOF0 markers in JPEG
Date: Tue, 18 Feb 2025 19:00:38 +0100
Message-Id: <20250218180119.16617-32-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA0P291CA0015.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::20) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: bc236672-c743-410f-300f-08dd50468004
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?oYJf+YZS4i2FCCgpEAMaO+NzjHQKWw7/i+GdCcCgabypkqqmxF4BBfEpXUQW?=
 =?us-ascii?Q?kAAROOps/OZS6PhQjS4ipJdeTBvv392s54a7juaEPcjmmLAPO96e75/ZuEBV?=
 =?us-ascii?Q?6V9NZiEiBpeolNWpdFJX/ZkJOj4GJYpg1v189fKvcd3MbnYmqyjYhemFgQQk?=
 =?us-ascii?Q?E0QRbDfeI+besTg7gUsSbJkS8cwEmC+NHFrLKEkqVQr/W7Igar0KEx33Fyah?=
 =?us-ascii?Q?IAfIFzK1vR89Ii0/6KuuECKcbhCL5brZPnCu6ziTx7T/M6IDG5bYctiJ7k3L?=
 =?us-ascii?Q?0TDomadxKTBiVB2FXWRZ1iNGbi7IM9wOwlnKCNgwgiWVeZoee5w7e4Zmbxnj?=
 =?us-ascii?Q?Zc20QTlygCQIiyNW3CAUsgzIzM5bfcR5duqwSgldXd5XFT3EuTx/PbwUOJTn?=
 =?us-ascii?Q?dSsWKUJ/queuCnpiMWBAUqD6FI2SpdnEPGdqj12OZkaZyhDQn7rf0viNxp/N?=
 =?us-ascii?Q?rtKGcQikmO7cLulDMSy9jN5BZm/jl7x2rYSG964MAN2RaUklJFMFQCq8e8Ll?=
 =?us-ascii?Q?SQQkKwQjQSs+eTieE1DUXmlvcVj/JxeBjLBdtigPPkRFEXWuhi/nOi/JkBjR?=
 =?us-ascii?Q?idocW+m3ziYfHyUhvqua3fnSOGyuRu2l7EFqxH2ilV2L033qIC7W1b4wHM+W?=
 =?us-ascii?Q?ezt3IECbGjeLuDhyBD9kBWdeL/PVWWSgDRCn9hrMIMEwGimnC+IY45hPT/qe?=
 =?us-ascii?Q?5q9N4raMew9eHwauEajiTB67Rflp237koPYtWn2PidqCTGSq2IUMJxDZWPse?=
 =?us-ascii?Q?pKC17SZ4QDyyTfgrdoGDBYF+hjFZUe6Ml+r5Xm2PDl08B4UwFHRx5CkNyD+S?=
 =?us-ascii?Q?OUAPNPLDv0Q8hzcLwKs6eb9kuokwpri5d2iE2Pp+vI1fp5d4m8imafeKcR1Z?=
 =?us-ascii?Q?uEoiNiP5ni/03dY61BRd8YMz4WGelM5ahq7JJHq4dOj/wVPGON5pH4sjOMYI?=
 =?us-ascii?Q?ETptXjASBkvCKy45+Fx1ILwtopfLtmXRUfLwudtQ/3BdWNmSH5l/8aYTj9PR?=
 =?us-ascii?Q?/h3pc+VAkcepdbKeBvpp1qPyUgswSpHX6gMvqPVTnO0N1XC4bL9yygWWG2lG?=
 =?us-ascii?Q?yfYvtEZHz2ld4wXUXVp0uTNgfYtaGZI5gmENWqixbZPE4blEYPtq9LrMwIfx?=
 =?us-ascii?Q?m28+AEjD/X5HunmbunvnHQg5jlM/1zxahXSvaNdwRZUQG8KU5Ofy6eSRMLSf?=
 =?us-ascii?Q?lTrcEAJ8W5sJtSzY2tIX1N62U327PrAhCooqkWU4fKM2Djo0BwQwnxTDTYix?=
 =?us-ascii?Q?fM5/2YefBZNEWHZs7EgrH3kux4RA+vtyVbOSZZZrXP/EPphwLYc9TEF3JIYz?=
 =?us-ascii?Q?tUcbY+0USlLjMXfjTVoDnwwB7kB2xCdBT/1Ne/28Kedwaky4Y5XiiwjnSAV7?=
 =?us-ascii?Q?h14lOl0JquRvQWbyuD93k844P3CC?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Uec978d3vVDi2nJFELtAtLFDVrU0IMGb0f882rr5D2W8NJbFjCrey7vGEVJQ?=
 =?us-ascii?Q?SgbciJHa51cjxvc0PtLf+EGQCO9UkxVzbuVdsSoZME6Cfbq+yG3dI30vTVoE?=
 =?us-ascii?Q?+z2Owblu33Tnh+PIbWAWO8h23ejdiQeEwhKOCEztVparkxzqG8yKRp760533?=
 =?us-ascii?Q?pOS0VPLmFyC7uV3joHDg+L/RaZIR16b8Oq6E9OlS51yX3IaIe2dnSwWIK7ak?=
 =?us-ascii?Q?orCKHsb1UgFFnyqMG9OhyXzIN3QpI1dePnq+A93R7BMo+oIXBWkWZ6v1TD++?=
 =?us-ascii?Q?rb7edFOg4B00O9lZLwbyNwmzA3dt95MIXR+ajvR4W/D6RGUjGDymwHDSVa9y?=
 =?us-ascii?Q?OWl8uoBUgwV4OZ+i0kbMzSsKYCQyKOje55kfoaibcNR0Vy8jzKRKEV8TpbqH?=
 =?us-ascii?Q?nytIq6kHKk5mIU+tujGoaz6XU8PCdu/wkDF0tuiHOKzLD2W8f7vD26pQLtIB?=
 =?us-ascii?Q?LHoVsQ6U9AFNvxXceGHD429e8ur0HxnXkB4T1HHbd8TZThks5AREi6wiFVlj?=
 =?us-ascii?Q?Vgos1BvJu4EnoxkIJtpztXKhm9t3kwjZ3i4vsmR7HDeEwbKw9iJzNavAu4g4?=
 =?us-ascii?Q?mL/bCXN+WkKsYbDJFJhFQuTOQYuph5pqNIx5DSPzi/cR/oAneYxQaNBE6nh1?=
 =?us-ascii?Q?WPfUWfy3sV17HZmPD7p2aM/WjIw+jbEB0MLJ3/n2ZRwXe5H0arUjMqsRBrjD?=
 =?us-ascii?Q?jTe9Xuqgj0v0SNVhWDNAuwbtEfO6fnUq44SEFhWZnFk+qb8ggH/MjglIMD0h?=
 =?us-ascii?Q?ctkSDhQKwphpcVSqGwkDveq50HvYhwe8MxGIO9a/bcuzJd5LiQ2TOxDWLHgi?=
 =?us-ascii?Q?AYqVzyN80Dra1VRwxJi800HFUmRHRdY3fsu5nrrWhbt+ejHw7BwNOv193QRV?=
 =?us-ascii?Q?S5f42ToR7fvziPe0gQgU4yO+ol22fI4lDYYQwczeeBOpSxgWYxaJMKPoeuUB?=
 =?us-ascii?Q?KuLDblh6Zcx0zWcLFg8NnjqpDYtQ/IpKJweQ6Z2TWtONMFRaWWSM9w4mbo6x?=
 =?us-ascii?Q?RHcUI+y3d550wgg7uGDXeEpfhS5JeSeLVSwBvHmPNfnOzxWY0BNaiqki6wV8?=
 =?us-ascii?Q?xS6mwlkmH4ntNe3EWizfNy6CT3+x9NDBokvk/Ea3IKOZobRPgAa2DkFJ+fY5?=
 =?us-ascii?Q?bo7gbHjfglU+B+qW0a18o39sjFASLzlwG0FVTC3frhAdLOBVLxsyRvBaNcVh?=
 =?us-ascii?Q?kj8YzNXx0DXhlHTqvf30mzLHXZ60+DBqWx1+CMlruEQJtMoTA1HhYwMDpGxC?=
 =?us-ascii?Q?o0V1Qv1ieGQY2yNpuO+PJ3X4RWKvxNChgAGjkilSIdRsAhUGvUekR+jI1kGX?=
 =?us-ascii?Q?Y5f0ylYEeo7dJ+EZrMao9yLB+5Oskdkv7n0/4N2Va0xAcNJq5OVPjnehsEiE?=
 =?us-ascii?Q?nvdCcNTo2W78iQHjgXgLq0mKdNvt7VmhkbvbShoI+aC+/rpQkV43bH/jiEsy?=
 =?us-ascii?Q?IYuigut5yxdYibsxmKc46MAAbeAqe2x5tHpKbHbrfrI3S/GnvFk/ohHRDtRD?=
 =?us-ascii?Q?39Ss9z3F0r1o7P5Fok4sGKRxAUN8o5G0BL/OLL7HTmSL4+cOU+MFjt+l2C4M?=
 =?us-ascii?Q?Zcj1GHcdnlUXHI5xEMTpTlEFuAfDzg50nCQesE9uIcql5Hgtd6+K6h+OOg6u?=
 =?us-ascii?Q?Wg=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: DDinrYGI8h0EwP+LeXEFwMOGpRmUmrXfGMhd0b+bguYRbBoWBnZ08lUDN+nZXa9P+JhUo8rwgSt/IUnA3G7iPwiZa4fuozTBzhJSdgUg7M2tNWIpCc2noT0HRrqYjuuxqIeNB2Qh4X7wGSaXWP+Bk7YFNrA4xB5p6thwDYSRIIKnPLsdlgRvRRN+4Fm+ePhDsj7q/RqigdFHIo3w8nFfhifDH9CiENcE5XzV9ou2apX0pGlunNTU1z9ykUH7iUr8se8M9A+AutfoopBFdJ38Ow3vM+H9ctjydTLd9rV/l5wBPXOempT3Jot7QHe+YU7atZUmTpnIC5NVBU8krtc/1YSXy51Yja3N2sTD/Q6T3xJyKaxcgJGiKFGQrOGIEA2KzEbKexrBSAMrKjfTuHnqEDVo+yCCBRGHTEsPkxRQR4YaMbyxiNK1JPQXsdzYj3GdEjOQ8vsIaQmj/QLm2H/j3GVwCqbOdVeXc7Bw1h9yjjsfmcTQc/B8L9Pdq48QO9vq/onSSDvbZsxD1TR3EKoAgCwtqzDo57K8jUVNEkjO+WPRKV4LZsFKk2PJHZX33IzMexLmwV7nGWIgc9qgIguCNvEKP+gfhHAA+zOvgIFt1b0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc236672-c743-410f-300f-08dd50468004
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:08.2831 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7unK77lNr50I7ZDXfwUr4vTCUsONURPSl35i1GP9ljs6kW3zmtsDmJTAbFqjh3/hFakTAehkRqYlidkS42yFZw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 suspectscore=0 phishscore=0 mlxscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: A9VSDgeDJxhdC17MpkXplQdZFmv9Zlfb
X-Proofpoint-GUID: A9VSDgeDJxhdC17MpkXplQdZFmv9Zlfb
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpPdGhlcndpc2UgYSBzdWJzZXF1
ZW50IGhlYWRlciBjb3VsZCBjaGFuZ2UgdGhlIGhlaWdodCBhbmQgd2lkdGgKYWxsb3dpbmcgZnV0
dXJlIE9PQiB3cml0ZXMuCgpGaXhlczogQ1ZFLTIwMjQtNDU3NzQKClJlcG9ydGVkLWJ5OiBOaWxz
IExhbmdpdXMgPG5pbHNAbGFuZ2l1cy5kZT4KU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8
ZGphQGF4dGVucy5uZXQ+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBv
cmFjbGUuY29tPgotLS0KIGdydWItY29yZS92aWRlby9yZWFkZXJzL2pwZWcuYyB8IDQgKysrKwog
MSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS92
aWRlby9yZWFkZXJzL2pwZWcuYyBiL2dydWItY29yZS92aWRlby9yZWFkZXJzL2pwZWcuYwppbmRl
eCBhZTYzNGZkNDEuLjYzMWE4OTM1NiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL3ZpZGVvL3JlYWRl
cnMvanBlZy5jCisrKyBiL2dydWItY29yZS92aWRlby9yZWFkZXJzL2pwZWcuYwpAQCAtMzM5LDYg
KzMzOSwxMCBAQCBncnViX2pwZWdfZGVjb2RlX3NvZiAoc3RydWN0IGdydWJfanBlZ19kYXRhICpk
YXRhKQogICBpZiAoZ3J1Yl9lcnJubyAhPSBHUlVCX0VSUl9OT05FKQogICAgIHJldHVybiBncnVi
X2Vycm5vOwogCisgIGlmIChkYXRhLT5pbWFnZV9oZWlnaHQgIT0gMCB8fCBkYXRhLT5pbWFnZV93
aWR0aCAhPSAwKQorICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRklMRV9UWVBF
LAorCQkgICAgICAgImpwZWc6IGNhbm5vdCBoYXZlIGR1cGxpY2F0ZSBTT0YwIG1hcmtlcnMiKTsK
KwogICBpZiAoZ3J1Yl9qcGVnX2dldF9ieXRlIChkYXRhKSAhPSA4KQogICAgIHJldHVybiBncnVi
X2Vycm9yIChHUlVCX0VSUl9CQURfRklMRV9UWVBFLAogCQkgICAgICAgImpwZWc6IG9ubHkgOC1i
aXQgcHJlY2lzaW9uIGlzIHN1cHBvcnRlZCIpOwotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
