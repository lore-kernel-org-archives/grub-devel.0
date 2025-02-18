Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0F3CCC021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:04:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxE-0007Fc-71; Tue, 18 Feb 2025 13:04:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwv-0006DA-O6
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:05 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRws-0005CF-Sx
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:01 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMbNo014021
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=7TbjhPSE49MqZxsrvd
 8HITdEuPJEXdH2YRlZPfL55lQ=; b=OeWqX/eJ1iUkD7SYEVAlRjDonlLcDka58d
 ZKS3bG+CuO9ZDySPDmEF2VrwxZNsV670W5bGsb5bD7HPLjto2FmxYaf8mWhxrVex
 IWpUc1lJmzZvdmGadCL32FBMreJ6XDBzTbv0Nsf32/vPHvxOYWP+SlM/TODiCK4b
 BtNgyW18+zs84abBOTsgId+wjPgok6WJLlOBSkp3Q9FBytTuTTvTuqHW1iZ+iumW
 CXKHdRDh6Ramr+vnLdlTTNu1eYlkq+RuI0677Eh+GoZ1D3P0oUwBu/zZmlENrEdY
 ehKyKmZIdnxzLzPrGtDEXTma9+ccnLJ6SRLdfUNGbXjEg2A7+rqg==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thuaf5sy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:47 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51II0BZl028334
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:46 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2048.outbound.protection.outlook.com [104.47.70.48])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc95xc1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NMAU0Q2wvLjO5KllXaEvRK1794BUc2+f3cxU59XgGhaelRLgBEl+ZkUW+5x9De+5Rv0p+XpGc9n0wES8mSHnJ4iLZHAFfyYh2YhB+CoCxE/OTi+jZHIvxJB2Mx4Wxw/MuXyQix4YJ6X7ckSNyHf5hLtgPTxm/FGnG7KF3y1hHva9COovNPnvYe2nFrLCZ3r9ukJqnYDEZktJwy8I8l5asuu3HafrdM0jiqZCdCN8jQRwbrwievHEJId/igrpfRHNCpaRtaS4D3wQiEo3q5HxLrQzWMhj34tXXM/8GIQ9NsfuJLaByhFXJcGiMg6owx/cMKGUxgyRTZExC6nktHEBQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7TbjhPSE49MqZxsrvd8HITdEuPJEXdH2YRlZPfL55lQ=;
 b=ebsidtqakZ+75FchHqVASjHrMJ2sfevroMvX1S5jy1XvMa+rxz4jz21bvaMYMPI1jDpRQ+0yp4ztoxfM5HlyAkFSc0Ff70pSVTqKoeZnQL8tVBqwsEHFOmCu6ImOb3ovJ1KPNZU97ZOMMv++4CJ4Q8yUv2Tp6HxGExsNJ7cilGmtsLo79k12vUdAWmnr2eA1hHHwgeJth3nzlxPSz+gqivMs/lHjXWOGxrxOzpXcPSjgskr8iWq+UaQqUtc+m98aHIENA7biF79PuTvqwheJokKJTxfJVo98ROwyem/gNRPaegPuSaxU7QM1tWAwxoa8K4gjSfVa885eHECphAu2Ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7TbjhPSE49MqZxsrvd8HITdEuPJEXdH2YRlZPfL55lQ=;
 b=eBh7bShfPfZsZoHMb0ChX2/18MTNpGaG5MqNq3N0tSUo+/jM216VmER3cWykLX3p54N2DA8/P0Iijnsx0lidHaVTEeL+hAM0YxlxATnC0DtWVDLpfzGXaLWAEtJhEgGGUZwB4CqPXlR8/OgyCjl0+Hn7kBArhBYfKhiSPegO1Aw=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:44 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:44 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 43/73] commands/read: Fix an integer overflow when
 supplying more than 2^31 characters
Date: Tue, 18 Feb 2025 19:00:49 +0100
Message-Id: <20250218180119.16617-43-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0045.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::19) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d240039-e630-40f9-a744-08dd5046957b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?gQvtTMIKtfbtair9vIbkjQnyNQLheJ7ju4o9CiQO534ZAA4WU90mun3KhExu?=
 =?us-ascii?Q?6H2PYo4dyJiafOSunwdpNQs2X8d5X6MVgYmTZsDYEHQCCgOw1cVNETL46X3J?=
 =?us-ascii?Q?oPuF1rM2vPWL34kX83fbcp8NafFMCjnnC57d8LfCL4c7nKv0KvIqIT+wq32b?=
 =?us-ascii?Q?xmcwj0UzaPd1LfF0bwOqwdx2YE6BaqAXaH1KusPQ08ChJhwJqgunND3/Ca89?=
 =?us-ascii?Q?WcKbeJJzGLEFBb+C35rhAmVt8Xu1VQFB/0MEommqApnXA7ddsNC3hQede3Ix?=
 =?us-ascii?Q?/W75cWuYqhxYj37uyJZ2iQXqQcdHqfTEnjnms7o8jMdyI3GkK8GYz5zTOdOn?=
 =?us-ascii?Q?a0TL/yXKtr0iRayes0BdeDiTOBJfGc6K6MOYeJANIv8orN9sEKK2uBP8YjO5?=
 =?us-ascii?Q?5g41E+X+dzPp00fqRT5HJ5sryRKpSnhX+OUfSchwB1iuGSUbPeESYZmLXO6d?=
 =?us-ascii?Q?AsQ4qLUI7vmPX9vEEznWEXaogWUZ1GxSebsM+5STRXcw2SMvls+Cilb/sRrM?=
 =?us-ascii?Q?wh01XY9kcR51Gx93hh3kdg5ienD+LG1E4WRA8apW7x80OqgsewIiaKkhqfxa?=
 =?us-ascii?Q?d8glidXD82kDBk+EtK0VhRXYy1ZehCZssWkVeNbTEVs9EydRcZLQBjLF9WCU?=
 =?us-ascii?Q?/Vj2+Y1pou0+nuZ6HuyZWrxlxc8fj8EK/jqocTO3dWkdj/Nb/8JL6+Femhsa?=
 =?us-ascii?Q?xVQxIptC/BcVoQb+5zG/4CDsBL4Ij3ZfCMZBlyRN3Ii/Z/XA7sfmf5ASPxlG?=
 =?us-ascii?Q?F6c85JloqzlxeKMe0QkJekUegyPJUh6zChdR4rExtAEe896+kIjksW5msXLy?=
 =?us-ascii?Q?xoHMdqH51Ym1ksgpi7BmOE2o9zTFwUOOsKQD7ZA2CUBa3sTC8OYVD5TXxE9H?=
 =?us-ascii?Q?R3xPOpxCCCGOAoEVYVINB1XhwyYJ9LkFnZA5hgiQI6+IaMUmeUuT/V22yJem?=
 =?us-ascii?Q?t8be7nhEN+0W6Y/HVERckrJQRdnqBYHWbuK9f2ly+B75QTzINx0VUUNQ8QtG?=
 =?us-ascii?Q?D+ItsjH6qH8mRpHQiQCP4yVKQh3smx8fGjltqgXs3iA6H13rAs6L/w/ix7qj?=
 =?us-ascii?Q?HEMvzj9O9+D90oRNXstbp2YTVMI9SSIoUo40gI8OT2Df9jwDQ0l9Mjk5R4Ge?=
 =?us-ascii?Q?cANqIzKMoa6f5Hce5NDVqyh28tsIVKMf5BcQDOZTKswq/4WAEo8KsqwQXEjR?=
 =?us-ascii?Q?ApKwY8cFuc5XpqSs4ET8/O/zKDe7LN0iCS4b6dtvXEDwP90+cPpcTxbcURrm?=
 =?us-ascii?Q?v0s6HjOi2QUROE4APHGPCS3c0OqGmOdQPVo4SxzmHGkPDS2n2MZVtvG7UQQH?=
 =?us-ascii?Q?AEf3lUqcrlGMGA7Y2xQQEf94QymevIoV3tDsku/Dg5yb1p1aoNMYdFULifbZ?=
 =?us-ascii?Q?4X66GJSA+pTFW/p9DpvlB6v92R3R?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8pjYKFfnItMNBtgoyxwEqWbeYV345aAsTjGHIQdP/XXRkr7ZzYnuoX36U5id?=
 =?us-ascii?Q?8dIhPUZH+N2f6oQrdoiPQMqvpYVsOZZG7LacNAnHcrx1UxbQbFl0piGgyybA?=
 =?us-ascii?Q?krg90Xk6YklsWrUWN5yQ6Wn6lzPqqjnAXC8Td8xJJvRy+Iev90CFBuEjai3l?=
 =?us-ascii?Q?RbMO7Dw5N+p0FU21u0ZeQwe2HccAMRbUgpPKbuaYuB2Clm2nI0QlqcmDAvMx?=
 =?us-ascii?Q?LS98LkjSM8equyNt8mS62GimAPa7scHfjwHfpW0TUw2lD6RRJzBY2HZJKVfj?=
 =?us-ascii?Q?GQte/zQG5Dro6G47KSNLT6+NoeOdh4xadxtVEEVG80hyGIpsSVd/MRohvvAZ?=
 =?us-ascii?Q?nabrVKgNFFx5yfXCehVzp6BFwk+7W6kMYRMFP5QaKYeleGYDG56e+Qsd3CLy?=
 =?us-ascii?Q?fz9YWiZERvfnvJ7g7poWZi1LKtCS4H2P+zg2UzaaIC5QNQ3bWM034FMQmmAM?=
 =?us-ascii?Q?wllklh4P1gu2lM9zt5gcR9m44Rk5IK4BIkOB5OTxya8ol9BmF3E4UL0yaVxR?=
 =?us-ascii?Q?PvshuAWRP8Xmzf1BRUrgfkE4hrODv+xlqdZv2FnIwtP4p0QoeQubvJeaekSq?=
 =?us-ascii?Q?+TzzErlniVxRUrLXV2oC4MMLy1Q6DwGeJ59fM7c84eVU/rpK35+UN0IKyN8c?=
 =?us-ascii?Q?OfZp21T4hLTEHrvOL1+Efo7y8y+2d63g8zzDW1Bjv49IKtgGOMSgCewyajKB?=
 =?us-ascii?Q?IsaB+XK7OXRQA41P/GQ8Mdksds/IOgqHIyBGlNbor+WVEbXSJmMEWeniu/6Y?=
 =?us-ascii?Q?T6B4xc6zLhgT5ucL8f4YmIYKDZuovP+/AHsoSSxKL1YYPsWfmgiMjCbgr5Tz?=
 =?us-ascii?Q?i3MS67VBCtpD1qq6SGqkZrmcHu7KLu+SdEuyGmndJgCe+wRHY74sOlob3lN7?=
 =?us-ascii?Q?3v93Auk3kuUO5r+94mPWSWzfUQDPHK32IbNeJ6AmT47nb9e7D8ZX2sQp88VT?=
 =?us-ascii?Q?bQi412OejRH1tSZlL5al6wHSsxjUcqKcovoAGQz5Ke98CoZCrQUXGr/bU2ZA?=
 =?us-ascii?Q?ujwELv5yRoXJYjvvXxe1mrhWcMgxDqR6Sd8ImFRp6zbgTKHoQa98T6UVungf?=
 =?us-ascii?Q?mImaIYSCmYgHNqP/nakcjrWzBILThdrFMtbeaXD6KQfxpkllODECqkhjFpeA?=
 =?us-ascii?Q?NftX5Km8jxUASHJjiRQm3D864YPN03mw4sxzoEANRfdV1mLuP29Sw4byQBjh?=
 =?us-ascii?Q?LfM4OBpNUzSLx9cjIr8Ena0wdiND05Dxpdhm+ec/yZi6jQ37EBABmFHg7u4e?=
 =?us-ascii?Q?JzMj9D6bWt+gPaYDQV82+6eFfthF79GCRu+Ze10dzervxw7R7eM8+BXo+GP/?=
 =?us-ascii?Q?9iBycVk5faNbBu3M0RMwgvB71TaeDAQVM7xImqsj3zNaKpMqDGgDQ7OlV6ff?=
 =?us-ascii?Q?aXN9vE5NPJlRQ+YiaxPaPAiCdOTJ4HEQJVRlcHdKNkTr9nRJ3Me32woxB3Dh?=
 =?us-ascii?Q?+JQzEo/ewU9JJkMc2KtzD8MCOXGyz127oNalZWJ/xejzuVTG3RUBt3P9cemU?=
 =?us-ascii?Q?f593orbRdNoHwxvtuVVdfiz4wDUhDk3YW1DbKAmIFE61qSm6R0B17v0Dz+jv?=
 =?us-ascii?Q?BJbEG/LO1Cf385vOP+aTwM70pk3PSZngeyXK45eh8Y2286ljPCDXhvUMQOJp?=
 =?us-ascii?Q?jQ=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: zLqja4nR6MTIP/d/YPHGm9RFiRsv8ntuc7nVXbzNhrpQ/yLqk7U/3z5voONDtDb5LPqRG9zaZGIKEetMfIFMrzAQhydhXDnU5iMuMBmX+RTYgAmKiOJXvBkoR54R/9cFBg+MIeONAPOGoQKkpLELe38Kkj/dKZegmhjZx0J+gt5JdGAQAEcl/ekoxVBRmvYlQJcUxCVY49lRKL4nQ57s2Yh2kR4HiMpoltGusaYCGsIpNN2LH2YhYmmA4fuD2i1S3yG3QeB6hJzzxl1d5nsTUIIS1AeGAjIBEysUSvtMYgcoxGJZutrKLzsaTvbieiGDHlsjhqjnEOnjeVW0yjMDfJveeH5ZtqJbXX5TlFgwJAsow5gGapOqb2B+xZzvem5YE75PkVPRDBcQRt5Xpi8Ednv/deI9NXcSEdW3ZqSojvFDeOgEUNg+OCSTMLa1XGbpLH/30FUNMj+U5pqdbbJN7Ri8ucXQxonj9LxrzJFB175pS2rQZq3WkxEiWPM8AQG4JlN/nqP5xVFw9c48WQxlSW5HgZ/ZPL7aiVbqJhBkr6Rx/sAxKC57VpAa3LZhRfNQKzDGpyEJCVStIUKD7zZwZx5QW5DMOUDGSIw9roFyJUs=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d240039-e630-40f9-a744-08dd5046957b
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:44.2995 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Hfa3XBKIABI32QTUe7bfQWZyEUIJPcpFHrYx/cYT3RaHtm6ImP0imRKqVjJlkunG/Lpz2hnA/dVFJbRfeHSyrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 suspectscore=0 phishscore=0 mlxscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: qp46RX77dsimBD2PmE2_vsuc6GRVlLY2
X-Proofpoint-ORIG-GUID: qp46RX77dsimBD2PmE2_vsuc6GRVlLY2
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

RnJvbTogSm9uYXRoYW4gQmFyIE9yIDxqb25hdGhhbmJhcm9yQGdtYWlsLmNvbT4KClRoZSBncnVi
X2dldGxpbmUoKSBmdW5jdGlvbiBjdXJyZW50bHkgaGFzIGEgc2lnbmVkIGludGVnZXIgdmFyaWFi
bGUgImkiCnRoYXQgY2FuIGJlIG92ZXJmbG93biB3aGVuIHVzZXIgc3VwcGxpZXMgbW9yZSB0aGFu
IDJeMzEgY2hhcmFjdGVycy4KSXQgcmVzdWx0cyBpbiBhIG1lbW9yeSBjb3JydXB0aW9uIG9mIHRo
ZSBhbGxvY2F0ZWQgbGluZSBidWZmZXIgYXMgd2VsbAphcyBzdXBwbHlpbmcgbGFyZ2UgbmVnYXRp
dmUgdmFsdWVzIHRvIGdydWJfcmVhbGxvYygpLgoKRml4ZXM6IENWRS0yMDI1LTA2OTAKClJlcG9y
dGVkLWJ5OiBKb25hdGhhbiBCYXIgT3IgPGpvbmF0aGFuYmFyb3JAZ21haWwuY29tPgpTaWduZWQt
b2ZmLWJ5OiBKb25hdGhhbiBCYXIgT3IgPGpvbmF0aGFuYmFyb3JAZ21haWwuY29tPgpSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNv
cmUvY29tbWFuZHMvcmVhZC5jIHwgMTkgKysrKysrKysrKysrKysrLS0tLQogMSBmaWxlIGNoYW5n
ZWQsIDE1IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2NvbW1hbmRzL3JlYWQuYyBiL2dydWItY29yZS9jb21tYW5kcy9yZWFkLmMKaW5kZXggNTk3
YzkwNzA2Li44ZDcyZTQ1YzkgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9yZWFkLmMK
KysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3JlYWQuYwpAQCAtMjUsNiArMjUsNyBAQAogI2luY2x1
ZGUgPGdydWIvdHlwZXMuaD4KICNpbmNsdWRlIDxncnViL2V4dGNtZC5oPgogI2luY2x1ZGUgPGdy
dWIvaTE4bi5oPgorI2luY2x1ZGUgPGdydWIvc2FmZW1hdGguaD4KIAogR1JVQl9NT0RfTElDRU5T
RSAoIkdQTHYzKyIpOwogCkBAIC0zNywxMyArMzgsMTQgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBn
cnViX2FyZ19vcHRpb24gb3B0aW9uc1tdID0KIHN0YXRpYyBjaGFyICoKIGdydWJfZ2V0bGluZSAo
aW50IHNpbGVudCkKIHsKLSAgaW50IGk7CisgIGdydWJfc2l6ZV90IGk7CiAgIGNoYXIgKmxpbmU7
CiAgIGNoYXIgKnRtcDsKICAgaW50IGM7CisgIGdydWJfc2l6ZV90IGFsbG9jX3NpemU7CiAKICAg
aSA9IDA7Ci0gIGxpbmUgPSBncnViX21hbGxvYyAoMSArIGkgKyBzaXplb2YoJ1wwJykpOworICBs
aW5lID0gZ3J1Yl9tYWxsb2MgKDEgKyBzaXplb2YoJ1wwJykpOwogICBpZiAoISBsaW5lKQogICAg
IHJldHVybiBOVUxMOwogCkBAIC01OSw4ICs2MSwxNyBAQCBncnViX2dldGxpbmUgKGludCBzaWxl
bnQpCiAgICAgICBsaW5lW2ldID0gKGNoYXIpIGM7CiAgICAgICBpZiAoIXNpbGVudCkKIAlncnVi
X3ByaW50ZiAoIiVjIiwgYyk7Ci0gICAgICBpKys7Ci0gICAgICB0bXAgPSBncnViX3JlYWxsb2Mg
KGxpbmUsIDEgKyBpICsgc2l6ZW9mKCdcMCcpKTsKKyAgICAgIGlmIChncnViX2FkZCAoaSwgMSwg
JmkpKQorICAgICAgICB7CisgICAgICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JB
TkdFLCBOXygib3ZlcmZsb3cgaXMgZGV0ZWN0ZWQiKSk7CisgICAgICAgICAgcmV0dXJuIE5VTEw7
CisgICAgICAgIH0KKyAgICAgIGlmIChncnViX2FkZCAoaSwgMSArIHNpemVvZignXDAnKSwgJmFs
bG9jX3NpemUpKQorICAgICAgICB7CisgICAgICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VU
X09GX1JBTkdFLCBOXygib3ZlcmZsb3cgaXMgZGV0ZWN0ZWQiKSk7CisgICAgICAgICAgcmV0dXJu
IE5VTEw7CisgICAgICAgIH0KKyAgICAgIHRtcCA9IGdydWJfcmVhbGxvYyAobGluZSwgYWxsb2Nf
c2l6ZSk7CiAgICAgICBpZiAoISB0bXApCiAJewogCSAgZ3J1Yl9mcmVlIChsaW5lKTsKLS0gCjIu
MTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
