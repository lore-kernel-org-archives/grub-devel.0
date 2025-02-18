Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BFE24C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:06:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRyp-0005Ur-Is; Tue, 18 Feb 2025 13:06:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRyJ-0003nQ-3Z
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:28 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRyH-0005qq-BI
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:26 -0500
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMVhJ004582
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=TVOpMdZvIZZZb7hklf
 ijnThon4WfaWeD0NQ1qiFN/mQ=; b=mnAEmws4wVrhwYbUWBa4LParcscLmyCS05
 Fbv1bLjgVz4iBQzdO5sCxz63wq8RjX4O1NA6vDnn+4RtZuBsfCFFKXLPLEMGk/mP
 PN19qzPPYi34lLR3YvbAjdCe24FQOimo0cAzDQEa7Rkf40jVk0z1BYS56HFT+TuI
 d2PlCmglAVkJprLBppba5iWZ+D1MY2HnQDl38EYTflQhFAOXjs7jH3ti6lMnP2Nd
 LYTNWh9A2YI9hbN05mYcc5v+U3WiQ1L7TsDkVo6yewgkCjSFDXmEv6ubT7OeRhr3
 F40Cv+KkXIad4FTMRKkZBK4Lw+PjKRhry8s+HTfIhCcMg6My58yg==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjybyg8r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:24 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHVHwC038731
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:23 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2043.outbound.protection.outlook.com [104.47.55.43])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcannc2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ayU06xKWFZw0Vyy3RimmCy6ltTZ55rBXG5iWdCQLnU0P0/rTmE7gWMT7UyCNN52pjQFU0drE7SuZFOrE+DvI/CE8p1NzaQHqXt9bfkmurt/4i5kOelw7IDzcezpRzhwnqQ912tvCsQwCpq8drywCTvVY8zxBAvWeEawZBpSxC0V0j31ObMiW64o18egpsF5RP47fgDXTzBbZvuHctmN9W5NluNzepYVdFcolJhg7mmxFWnlT7/wxr5qnPF8udb6dEBvg3wBe2Fya1ulYaiDcgjKtS+J7PzNenp4QA+OItGBBvkwr+9SgZ97V9FQx3gUnfT37sMO6mwoOXGUkXzSBIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TVOpMdZvIZZZb7hklfijnThon4WfaWeD0NQ1qiFN/mQ=;
 b=OeQCgzB57U7JhIH36Sp9KJW2XqnlBoMJU9yai6a54izdN/FISNCDcWU6pOH3RtK4Xk936fV7MMTSCqSvKujPZrbAlRw4MSljFIjfY9It8BekTAivxheCblr97znY1fU85F2iSDNyzqO3Xlhr6w3PK4W56J0ZNW85xZ0FIuUB5/2ILxVPw4LofiY2/hLZxiNV8Bq/8xistDo5a2V4ZyJPVDuA61XhUKXt+xrZz0pe/4VWvg3zKLlqg6BfZ1eGvJmeiBi0oHSNC5aR+IS1mwOJUeYfcQdPjLCJf6kqorte/M49JXolG0zACDaX1WRl93bMnRYLCXkCgTSr6+hsclW0kQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TVOpMdZvIZZZb7hklfijnThon4WfaWeD0NQ1qiFN/mQ=;
 b=PyY+dHsMpjCfWsDtDQUaUyIzUoUZcNyeErCT8M4PzA2pmHx8Eht/JwCg3p85GSMZ6jfGctxorAa8RrL5Sg0ueYuFkFaNKpBTK0jlkF0qaN/kmdbTE6ZKKzV9WuOR/SeEU1Sf4rKPl+ALQaTr7Nd8g8kztTH/AcMp+H5mssFcQA0=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CY5PR10MB6094.namprd10.prod.outlook.com (2603:10b6:930:39::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.18; Tue, 18 Feb
 2025 18:05:19 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:05:19 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 72/73] loader/i386/linux: Cast left shift to
 grub_uint32_t
Date: Tue, 18 Feb 2025 19:01:18 +0100
Message-Id: <20250218180119.16617-72-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA0P291CA0003.POLP291.PROD.OUTLOOK.COM (2603:10a6:1d0:1::6)
 To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CY5PR10MB6094:EE_
X-MS-Office365-Filtering-Correlation-Id: 23f6dbcd-e094-4791-bb45-08dd5046cded
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?n03kZLzHFzx44LEzxK0SGoTjzNUMJZk7rbq91fXtts6cJi4MVpSt+wmuYCrB?=
 =?us-ascii?Q?ywrXsQyki4GCHDu3/lP94U6w2k5jPXJeBkBDkA21xB9byh+fQa/fX9ELrE11?=
 =?us-ascii?Q?DCBG/1JxQTodkGIHtNnYyk1YtFNqOBrVb4VEqbZL0n6WcKlVQuM2HpF+wtEB?=
 =?us-ascii?Q?2UDBWaXBIi8rMD1P0robSqbn3Tc76No66kBC1CFzyjGT2LrPnrX16N0Z2sNE?=
 =?us-ascii?Q?wgC/yMlEquMplQxP9ckLK/Vcupv9qnlqJC8+/CmotpHQZhtDRc8abb61qx+R?=
 =?us-ascii?Q?K9q4ZwxF5F8bGF73BAfDeNJXKhY1jML64S8zp/RxzPSR3yrkE4m0XqSkH/ja?=
 =?us-ascii?Q?BdIpAoOtebBntx34n9WFF+qn15eTfc0gkZn31FG0dpfqHrdDXhiED7iIRbat?=
 =?us-ascii?Q?4A/BaI5U3Zx6yZGkyFPZcK2pRJXLlUAHdZltXUVsem/BkGvWqYLeiwl3O7Aq?=
 =?us-ascii?Q?NKuLrutsaDpjlXEvfoxLxvATOKJGJQEf1JEpojYmn/c9Pl03H1n+88h/BqL1?=
 =?us-ascii?Q?u2wNxGTKxFchgohHf4z33mdBsmAME/1c6p83jygsa9YOHBS1yn8Y6oZ5sUJV?=
 =?us-ascii?Q?EIJFZ/6TWzGua4HGazvtqSxwtmBl36Q7dTSTBKsvPuSVVcnXnn5mIPBFiW/8?=
 =?us-ascii?Q?QB2qUeAqkW7ANagAutOeF1Mf/31z7L7qJF23U23GoEBVPTyYMZMl5B5ZJX0i?=
 =?us-ascii?Q?gCoByS7kGlhpqCk+sJ416aMIGjSCMFtpK0/+AJTKYdOaFi2biYJubKyjKRhO?=
 =?us-ascii?Q?PZ5phyw4SuHh5LrqtIZ1jf7AzPjIsRgEadaezULuBqW+JlcZq3NirJy7UkV4?=
 =?us-ascii?Q?nlCOYDC0RFpbzBsmrJvoaeC0tAxBqFqy/WTf2oQalawgTYVOxlhx2fopNV9o?=
 =?us-ascii?Q?pXyUlUitu4IPRFglic5YpM69K5MNgrIlwwJThCofbSqcTgiJJovLum0dNfpE?=
 =?us-ascii?Q?7hkSjAAmrTdQ5Oa6RpnuZyn3c0RkZpzBbwSB8+Sd/gtFEERz2zPzKgCwFVwe?=
 =?us-ascii?Q?efckQmmTbyA+I4BuVujCbOq/QhMSg47wdtJcSvtLgtPGB+b8J2MFgXmgvSim?=
 =?us-ascii?Q?A8wny811RjuRAFk/gGJd+Ysa306d6c8y47szUXtJWS0sF4yC+3sAQf/Le82a?=
 =?us-ascii?Q?w4sjUN1DK8iYVjUg5bRPFMJVsQpY5jmn4EGjhzZACc1X8m8pwVvOOkfIE2TO?=
 =?us-ascii?Q?qwSlmMc70PPZKlhSKmbGK62AW8bBc60W5JJbGme5gWvzSaxwYb+LjZzypZl8?=
 =?us-ascii?Q?gSdpzYpxs9Wdu8U0IMIHP7RkXxn97Dqhz8lDRgPqTMYl2Os4RgZKrLWkqLwg?=
 =?us-ascii?Q?HxScp+aharNu0BwQ0C/oQXT++vxN4U02CfvRUBRwS7wKt4JKKjyuWjHJPJrc?=
 =?us-ascii?Q?DEakHxGvM4GlAMiHDb9MOuwFZaor?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0Gm7rPXUmUNdKRe7JSMy+y3xY51I5h/t5srip/dIn1/FjeGdagKNY1s3Fszo?=
 =?us-ascii?Q?9k4YqlkRSiPLYgAEVE97QBXn+wwJZnQ6Tr2C/IvyRsq6+WAulKHJkbynCO8W?=
 =?us-ascii?Q?jqNXBvZ/aqiERC3zGgpJ1lj4q7SfVTeJpQObXnJGT1we0LIfQ6tDkl07Htl7?=
 =?us-ascii?Q?9WqgUZNgqLWAs1bYNOWVIA4QN9/feCUGsVAN4OS8sx6ko8G+zKsqiddGzagJ?=
 =?us-ascii?Q?c47n+wPmRUDkSNzv4UjORdFT9LrT8gc9RvKxldFg630l/6uA6/haCggPW08A?=
 =?us-ascii?Q?AxZVGg4nklaGtB9c+ERLugwRNA3mjK1Kyhzj3O9NgbrybayIfB0E2MiMdAaH?=
 =?us-ascii?Q?4CP87ctVlN+aW4WDGG/be91hIIILnjc/2WnbBSPL1PGZD+1p9PZaLeH4MDGk?=
 =?us-ascii?Q?pEy5FoKKIiI6OKy4U3DGN1qSGdoMnM4K+9rI27MyK8b25mVwm78lucNBkcIz?=
 =?us-ascii?Q?5qt/9057BpH3HK5XwpqDywtIfdz3OFfI8FSdIqmX/k2TZ91gRdmoJP2SGx2y?=
 =?us-ascii?Q?sG7VmdC8/DRtocs9gs73ugvp+N9o49vwumKsMckl9UgwjXDzodFm/nIa3FrZ?=
 =?us-ascii?Q?NbdoDQ9XzVG6kiZ3czlSX+/Aw5l3OQQw8PdEj39+l7raZzFISW0RT06OTZey?=
 =?us-ascii?Q?1lQZ3vwWWw3FqC0FfpprFqVP5DTgIWU3B8jtNt0EckFeayrijW1xPiM0pARx?=
 =?us-ascii?Q?LME9pLUj0sWV9HEl67WR964ZYFZ61uZ1IfquZGXy6rNaSLhTuAneYoXlX4+D?=
 =?us-ascii?Q?e2zxQI/gpR2+8dsPInhv3AGCf/ft42z8hZsZvT8u58cZayhtHvPLdw4tDERE?=
 =?us-ascii?Q?UJmNsnPetd5984jR+T+8rwlZ++JUs2YdsBikBsRiGTRulirX0IGuHsGFRfaJ?=
 =?us-ascii?Q?GCTIALTGCuqE4uE4EwMz70UAtIDQuQ6ZEqtD68tNjY7C4EXpDfhB3jgEfxsK?=
 =?us-ascii?Q?0liZwY4XXBt/M+wapZGDNUP+VpwMqL2DwMhhX5rN9ksi+Bo+X45DwzPNVWmh?=
 =?us-ascii?Q?dSHnFvAqBHrgK6WI79512xLMp9goKaNice4/FmmoLcz/lrrPDSvejGjd/UUg?=
 =?us-ascii?Q?zsOKRkkqsYXUs3r6u3SO4aA9a/wVYvN5+xmTisWwb33Fx4pGMVSH3wLUZ0GZ?=
 =?us-ascii?Q?OwNf0+LgiI4IST1Jj0YfK8fnQE/HuI0G35QeWbH4YZx7p+R7ts4824VNMOsl?=
 =?us-ascii?Q?PgArGV0gOiE/aVyf4CRiVOnnLfkEagwoI+apC+bEEIewB8d2sS2MdMhbr0zL?=
 =?us-ascii?Q?SZOCAdp3vF3FrTxkkjzEiTvS4MY3gBbAdYWqzBsQ3Dnu4eURHKIGdB2tF2XF?=
 =?us-ascii?Q?eOn/bgkD2XCcCt/Yppf2hk2BIJS26qST2u6L5syzxNKATaPlpAR+Ov2y/F5n?=
 =?us-ascii?Q?YmEjTiIjuNVqFCYIxzDSM9TXMIIFpEO8XpWoP/rLOhLI7a0PCI/kiIODvLRk?=
 =?us-ascii?Q?9H5+mkjLr4+5NiXFiwXyECGd08HV5ksXlImuYbY1F3x/nLF+Bn29OIO1ntjv?=
 =?us-ascii?Q?9OdAmGDydeL6qq0Ja6Oz88tJQqB1MAi2ErJ7Fnx2Airc6xXvFpcg5a2rICDu?=
 =?us-ascii?Q?oWwNYO0LHwgqr4rXjI4bnpjnJ8BhMhxsqhfeGwzw3Vw35iOH+iFPKpeg4AVv?=
 =?us-ascii?Q?Og=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: PbsDEX9tHegRGO8V5Y1I/Wb+1y+o4EKpfTM6g8/tUJ87+CaFijBQoSOmFxRFjHWxAhvI/WlO4BaIj4uAOqIw4gr1r99ovDGGz83/l0sU88C9Pz5Kd5y3QXdFHel7n/0Ygp3db25bPWIFn1ZuTJ4fCFzTaBvIdpukMfBn2/gxlX9gA+4UMBJkHNkEXp/DMkUJUbMfcKf8lZeJb4pNcP/pysKMA4hncrAJK+OUL1QZ7rECgx/36+eCboCiRIGfc2w5/YMArZc8vEgqyagQTyg+ZCeRXF5YqQXzgSNY/sV9gbtjsvfh2hP6AzfNup6vreDxN5xi4mQNjJRHZUJxYlmO4kWiFgR7XdySyUbx1gSbg3KI8fLdHXwvh9xw5PGnJ9K+n00bL0v2RmkaHZKo61S/8LC1KeBAZIiJ/3/mCog96PexQWne8WvZ/ME8ogd3lA91OzlMmIuF/XKPKgwcVLHazrO9RMaZ88qCkaRErWzdjebsgpf9+vspKE/CO+vfAXISwiBWYz8ow3GeF6fJ2c1MYIZI/uBqkNSZCal9Wwv9SzgPAdrMoTvJwMY+hvN+Ei3OIkmkFjGrCK91LAFQuYNTGjuY7bdj9dnsNovEMgQS8sg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23f6dbcd-e094-4791-bb45-08dd5046cded
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:05:19.0042 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nehh1BWoWQpl7dYL2vhLlP9r1qrHNiPqcHhs5RcSwh5CS1e4x/+sn6xDVCH3HD5GC6IxPghwpyVePrVJkGQXKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6094
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: c8Fylxj5QdozWkb9a72dpL_GBfuv_Qfs
X-Proofpoint-ORIG-GUID: c8Fylxj5QdozWkb9a72dpL_GBfuv_Qfs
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

RnJvbTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+CgpUaGUgQ292ZXJpdHkg
Y29tcGxhaW5zIHRoYXQgd2UgbWlnaHQgb3ZlcmZsb3cgaW50byBhIG5lZ2F0aXZlIHZhbHVlIHdo
ZW4Kc2V0dGluZyBsaW51eF9wYXJhbXMua2VybmVsX2FsaWdubWVudCB0byAoMSA8PCBhbGlnbiku
IFdlIGNhbiByZW1lZHkKdGhpcyBieSBjYXN0aW5nIGl0IHRvIGdydWJfdWludDMyX3QuCgpGaXhl
czogQ0lEIDQ3Mzg3NgoKU2lnbmVkLW9mZi1ieTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9y
YWNsZS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUu
Y29tPgotLS0KIGdydWItY29yZS9sb2FkZXIvaTM4Ni9saW51eC5jIHwgMiArLQogMSBmaWxlIGNo
YW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2xvYWRlci9pMzg2L2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYvbGludXguYwpp
bmRleCA5Nzc3NTdmMmMuLmIwNTE2MDBjOCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9p
Mzg2L2xpbnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xpbnV4LmMKQEAgLTgwNiw3
ICs4MDYsNyBAQCBncnViX2NtZF9saW51eCAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRl
X18gKCh1bnVzZWQpKSwKICAgICB9CiAKICAgbGludXhfcGFyYW1zLmNvZGUzMl9zdGFydCA9IHBy
b3RfbW9kZV90YXJnZXQgKyBsaC5jb2RlMzJfc3RhcnQgLSBHUlVCX0xJTlVYX0JaSU1BR0VfQURE
UjsKLSAgbGludXhfcGFyYW1zLmtlcm5lbF9hbGlnbm1lbnQgPSAoMSA8PCBhbGlnbik7CisgIGxp
bnV4X3BhcmFtcy5rZXJuZWxfYWxpZ25tZW50ID0gKChncnViX3VpbnQzMl90KSAxIDw8IGFsaWdu
KTsKICAgbGludXhfcGFyYW1zLnBzX21vdXNlID0gbGludXhfcGFyYW1zLnBhZGRpbmcxMSA9IDA7
CiAgIGxpbnV4X3BhcmFtcy50eXBlX29mX2xvYWRlciA9IEdSVUJfTElOVVhfQk9PVF9MT0FERVJf
VFlQRTsKIAotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
