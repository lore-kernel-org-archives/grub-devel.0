Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 33B78C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:03:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRvd-0001WJ-GL; Tue, 18 Feb 2025 13:02:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvV-0001IA-9p
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:36 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvT-0004zL-SE
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:33 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMZV6023803
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=VHMDTkHTMiQHJDEHab
 w+EmWnJmPcaeYw6Nxm3KYyfzo=; b=gKNsLMQ2CjhQzhGy7ayxL29WWdKzhs5Q7l
 myW6SxfZ0zrMI4n/ttSpIlciPrJDH7wssbjknXg37TpnQbI9Xc+o9fs/yyLV8+PJ
 m4d8gABLVSE5E2eqcXAQ+di0KJn60Pbg5+TLFzbVtUd/pol5E2NR6TOMMpaBeUYq
 El71fylx77SzFhOlPrWZXqSFW2gnxvfPcW6rZJveCx/VWWKYX5PwtMDQTSE+ZdJ8
 k/1hjihtajqWA0KXqcQ3urDi/T7zQKtBhQMkfjyMzx5N8+74+N9VuAdWkVwmi6cb
 WqXDY8jubluAOFGYmJUxJ7yZo/UuZs4K0pAFBAOjZpqkFxSNHxvA==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thbcf5hv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:30 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGliS3005248
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:29 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2040.outbound.protection.outlook.com [104.47.55.40])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc94aaq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y6k/aCaA8Iw8gN+GkCsgP6c5Tzas4wHvDxkrlaHw0KS/Rb6qKJ2Rl1Cb25LC41AZN0O/x+AkbPGevHdQylbY7TE/rV/joEUhpNfLO79KabwbzqCbtwQXBtT8ilPK1fT8v4Qhs9vF5x09QO+BVlOqi9D7PMkXognC1OaYBzQfXxz+My2ikJ9AK1VL9aBRfNQfdOODcNAhLlFxZUg3mCTywZcdEWkL/7ANrIPebCscLAzpBCdTSqHrxcxgVtTPdfIIvAhIplYWdQy1Hf1U9QOX/oU3ACjIcUinq+XWUwDYVFWjSeW5dbRI500hiSrSa6iAgdQjTJ683wh5NzLtTw2+FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VHMDTkHTMiQHJDEHabw+EmWnJmPcaeYw6Nxm3KYyfzo=;
 b=qgLTKnUOBvDxFfyq0WsFOktARhB072j9+/HWrPzXHEh6srH+bk2c/jiNv4Ghib/fgVY6ashrzbsF3XBzbVHalAnGnfgGxRXnP78GuZIhCMGvPGiQW9flrAuHgOZp3qUcy7TRm4nbYBGUwcYTSf5Wtuty+26hR9et03b/u2bIQldnQ8pVZDGcG0BFXWV2wEzJIS9M37RwExssZujEBBHox6TE4aUM9fU858mDE4/F97Mu29WB8QQ9VODXETVdAkgsdlMB2NKEaPo7yGcRClFhjQm2i5zDvdpH2zjYFDcOaw2dYYT4GiUBrKIOqdGHYq87Pm1qW/BXZhR3So+vLZ1h+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VHMDTkHTMiQHJDEHabw+EmWnJmPcaeYw6Nxm3KYyfzo=;
 b=zSPsypCLeASfymCZ4kQccv6GUgWm084Lo46y7A4B3d0kRJQ/FnWqS/H2SyHjviUH7726G+T3SGp3RLKkGxRVNyJcdkIVaDjxpxAr0fwFrB5vO2F3LmA4KTLmi5DwcPEF7r9ikRoD2TV3UcDH6U92GY9NQDUOttoLFHwEeC+tBHI=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by DS0PR10MB6847.namprd10.prod.outlook.com (2603:10b6:8:11e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.19; Tue, 18 Feb
 2025 18:02:27 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:27 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 20/73] fs/xfs: Ensuring failing to mount sets a
 grub_errno
Date: Tue, 18 Feb 2025 19:00:26 +0100
Message-Id: <20250218180119.16617-20-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0029.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::29) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|DS0PR10MB6847:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d195747-0a7a-4522-307d-08dd50466777
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?fs6hRf8rMp+PN4DvMNVG05EduetJsgPRNtodFXji63yIHUsnxTvT9Jc1zhd0?=
 =?us-ascii?Q?/9Qb6D481mWXWTT2qTTH3nYkq3AB8jEg5STdak/IosRCV+R3blZazW09YNg9?=
 =?us-ascii?Q?lIO/x8eS0VBomjOKuUGcO+43pRX3Be04Usk1BoQ63sq0H6qaSP1Yr73rnkxR?=
 =?us-ascii?Q?ILFvhffF80c7Pcedoz4VVV9lF0V2SaDeS/3YbkfcZvBYrI/lFbr7zjcYvV8k?=
 =?us-ascii?Q?MxWEjzSZDF6kCl2XiLp4sggPvVlm7jyuD2aYF/cxd1cQAnoBQE8W08UwNf0O?=
 =?us-ascii?Q?yd8llBRzuwQIEHQwCwEnj+bAmlYrVtTR0ZFS1StJNCRMA2q67LqSD0axA5Um?=
 =?us-ascii?Q?fjJxMQDZvDucr5Q6tCTnNot6CQMFFlaNUVhSQxSjbLXHpe2RJaGBvzNqOWDj?=
 =?us-ascii?Q?IEomVChZeY/aPRLFbNbsmdzLa6Z1PmwYVquOBYmJ+jNjcweoUCcqUsMSlM/3?=
 =?us-ascii?Q?//ZP2neFrJsyAV5EQ7TQnn9hLOxBpuphZxnM6NzagnLKRuR24zlIqPciJXR6?=
 =?us-ascii?Q?5/5WbsG5775ztygfh/Dw6ExJtyUsnBVPkGJy/TKcoMygq3Zt/zAVF+rHmaO/?=
 =?us-ascii?Q?lpFCpzMk5zY+6F3Nu6wFohJGaCLUNWljhsBGPIjQMaJRa8y7YNTxVyRMn2Wf?=
 =?us-ascii?Q?vs7YaCuVSl+smoX5B/HGf0IzIx32mXwYvhooVi632gcfgadeHLl01Us4uQ2F?=
 =?us-ascii?Q?kQ07SBN4Se0WbtOveQ+wo7G3RSh7cozaAf4Ff3yP67Gk5pLf1/Omwfgep/ON?=
 =?us-ascii?Q?SOGFt4X2LgYopS9adTLeXQri/Drr3RDauaP66b8HklYjKql61Xp6UA18oOK2?=
 =?us-ascii?Q?Dt9LOgq6dmfxcEuQER+uhOTJUhviJuXjSOD/qgjojDoUFlbcgFJ/lRd8gx3r?=
 =?us-ascii?Q?vgt6JXj36oYsW4UPeNsL6Wtp0k5smrLtfr1eFF/iCo6vXKxa32nXWkQJuje2?=
 =?us-ascii?Q?jhEM5WeWxTooLTidrn5biega3s17HUNjRY+e7eu7BhRnDen7xuPWGv3ME3dV?=
 =?us-ascii?Q?PNpPWBnjM20I1Rm9tRWMRFozScTUaoyDA/zcHzrPehrMxfDtq/rdV+483IbP?=
 =?us-ascii?Q?O+ona+3xdSNsDUlK7V17xUJR1i8TVFq1mTQo+PxYKXubbin4RJfz5orKd+HP?=
 =?us-ascii?Q?4fnB4pkGzWqZbWCsntCmADIVQCp/w3+oWFpqyAsrH380wU9KZmCmyT6Yp/If?=
 =?us-ascii?Q?vhXTDFlSzOfl4XUhruauSsuo5dYy93anaPr5/eDzY0JZtozVUkLtvcNMj+Gg?=
 =?us-ascii?Q?bpO5XLlcTS/y27DjvjHHwm6o5JrXviOVYHaSAVnFWpXgyB86Ztyn1rDz5RD4?=
 =?us-ascii?Q?HLyYJ5wbS+V5y48mN32JK1vw9FB2xX8+s0YsbKB3oeIYVT8YS+dr75Z870fs?=
 =?us-ascii?Q?fybHVVVZRXyWDkF6MSReZFNMUfpw?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gabnzT8axnyp/vhPnrv+xiNgv5XRDZY8yJi61EcmaNy1ueiVUDKLzg3ysxPn?=
 =?us-ascii?Q?wdv+2bPnOgxRaqr4vGOMYPLdJf2+tpqmrMQXBUg4I/kP17H02wPZdz7RZP7X?=
 =?us-ascii?Q?nXppRyc+GGZ6g8jqPeQQixak4jVrS2KyzaiB76Dkhw+IFTd9zK+HikgDcOFc?=
 =?us-ascii?Q?kcW+QJQ/AvljnC9lDL13Ma4XjYxWiMB3dUj8mzJvRNmdQapoWwolFz80x3PO?=
 =?us-ascii?Q?0DhIToQDlJXYfevZJz7iU/CijD9u0C8cMzyQgAyxmIkcJeq4K8oTXLz5fpNW?=
 =?us-ascii?Q?p8u4NmWa8pyVuTLTNX6OSnmh/mtbniLE9RsB5Gx+YgikJ0aE7B1TvzUez8Ml?=
 =?us-ascii?Q?nEbhONSgmKS9ONtEwsD+f/q0R+wubtIyjuV/lUfIMj7HC88+1D9SSPlNMIG4?=
 =?us-ascii?Q?bDkXgxoSB3YSirU8+NXoaSc5sM7s9LQomaRNUUf1Y8g3dwMQK/I+mA2OyVBk?=
 =?us-ascii?Q?Zg7byMX1ByO4kfmQ1T1i3CtYoYHA7xynTzpjcRAiP39PjKHokAvKygd5cegj?=
 =?us-ascii?Q?sxMsaTzKKz+Xxv2eJTt7kRkLMI3uHH0nBwIeyNVrjBHhQnxPwitiOEP7wpT0?=
 =?us-ascii?Q?ThlgXC3C+1G9zVh+6GEx/wm4rsdbkkSAwlFdyQKiqXhHz3sztkEZ9uO7GgBK?=
 =?us-ascii?Q?oZLM19AfNvoGRTZZyXt8/AFFqSjxAlWQHCefAx9c2K3ZsLKzH1avhfjS5leD?=
 =?us-ascii?Q?MKun7M06C4jKot+9BjI01MHKEu8PLEiJNAJ5MB8i6dA2hezLzIgR2o5U8mcr?=
 =?us-ascii?Q?8DspFgUZhp4HkhSH8bacY3wCyT0awRbaol2ZNaRpc0+om9MZoTwI8IbvmSi6?=
 =?us-ascii?Q?axybbYzmkl8Asdq+WhdymTtousWB4qQd4TH21UTUPgygGVUfIw2KnivzguUv?=
 =?us-ascii?Q?fL8lE8n1Jgw3r5lwbp/yWxS979Zd43d0k6lhUth0JIk2cBaJjvq1O+V8lEL3?=
 =?us-ascii?Q?s2GLTn+OWR8gVeXwD31NDqfM5xlJn8XE0TXfgH8lPg4iRejQJPKNqUlMh0xj?=
 =?us-ascii?Q?XJk4Ah6GxEE13grEQ0QCo/ACJcvzVWJqg2b+1wUYuWEGJ6W99druTPmucqBL?=
 =?us-ascii?Q?kbVLIiXO9m96ObHK+MMQXXUlpn1JmOL+7hjxkQ+DbaGWWmtlOykGE+wJKTcl?=
 =?us-ascii?Q?wXyOja/V/fwwZLlJsAksbNWFgSF7nUEOKl2VqyOHIrRhwS788zDDE60Ou4im?=
 =?us-ascii?Q?7sFMb08lZ8cNEB6No5YfId0YZz9qvP4dhhiApvmku2pt+vmV8hkmQkI28aFU?=
 =?us-ascii?Q?akSs4a6e3jYVebAhSg1EUvAmP8O9JCTGQyt74c6DgnA+a8oVqgnettyNUHIq?=
 =?us-ascii?Q?AuNxCRq9QzlNfey0T15U5R0QjHA6FDlujw4qcwOF4cGwNyWZS412SSvmlAjg?=
 =?us-ascii?Q?8ZwaXFkppKUt5ObEgZH/r9uHLjNglTf5VMCKTkNk1MdsiKGNu4jIYnMHTAnT?=
 =?us-ascii?Q?IJP3cnGDC+0pGVr3ffXTljN1Oh5uniz5UrK0rnoo8Gostzy+8tg3PMsJDKVZ?=
 =?us-ascii?Q?8fpwSkbBtUpgnb/06zjXU9fmAUhTMeE8l7zb5tkDZAMAxoPwx91hkPGlMBHJ?=
 =?us-ascii?Q?52p35TpyGEtOddqKT4RIjYWTRwsgB2qxt3e1KLJHf4vsuRI6e2tnxwiR3dBK?=
 =?us-ascii?Q?Bw=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: XTsH7jCGe0HwCqxxfqh3ado9TYtIaTnuM7YOTwKfZ5Bb2wty0xQ/RQ/4+v6ht8iUgkUuEdPZEH42XwtTJ9MFPUoImwdB/j+szkNpJPaCQK2CTPr0wxiTggM/QoKWdmKU1W4GePe7lYsRuNk+hd5jyr/xiYUuO1JGq9bHOgYTqAPbViYJA09FI5D63pEpRnP5syPEba/NuBwq45NHD0Z82zdGtod9poKMO5YKMGmYcmphb4KRJFIOTiB7Gf9pkmW9AOP9TROO3Awei3y/i2DVHlKZtWrQtKttjf65SSUCIhtuATC2ix1VMOoiKaJVK/ou0SkrQgMTO/kmJb4P/XmDEE3aUScXR8DnLDkcqbCjUGmfqG25hktLN1PDhgIfKb7mKJvpwarDa9lEjNLq/LHO6bw42CQNw9NEYf05XTFs42rAuB854icgk9zH6uCSCh7pGlyFThs5IaYfqgTqTitHYxx5fmu05TtOK7oBfHHI25IS+w9vqJQX09slRAK+2Gmm+u5j5D3m5NmbxKiBzW36C4DXEMTRSryxzBIeXoTnzCD2cTLQpgTh2Ld8apFAPU4lmub5J3o6F5IEtD+adBReJ7BCb3c+3fEIS9yZUBg+Hlc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d195747-0a7a-4522-307d-08dd50466777
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:27.0905 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Olx9TTQIrpC9F4Tz8Qb/Vfi36Rv+PgFtsXB4en7PnouBjhR5kMQRqJK3tUlFTMqSDW1HKKFjCyYCdbBJoC0/Dw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6847
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 phishscore=0
 adultscore=0 mlxscore=0 spamscore=0 mlxlogscore=999 bulkscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: PmKOdm4QuL7NrjQtgI5NjY2kT5Dlfhop
X-Proofpoint-ORIG-GUID: PmKOdm4QuL7NrjQtgI5NjY2kT5Dlfhop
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpJdCB3YXMgcHJldmlvdXNseSBwb3NzaWJsZSBmb3Ig
Z3J1Yl94ZnNfbW91bnQoKSB0byByZXR1cm4gTlVMTCB3aXRob3V0CnNldHRpbmcgZ3J1Yl9lcnJu
byBpZiB0aGUgWEZTIHZlcnNpb24gd2FzIGludmFsaWQuIFRoaXMgcmVzdWx0ZWQgaW4gaXQKYmVp
bmcgcG9zc2libGUgZm9yIGdydWJfZGxfdW5yZWYoKSB0byBiZSBjYWxsZWQgdHdpY2UgYWxsb3dp
bmcgdGhlIFhGUwptb2R1bGUgdG8gYmUgdW5sb2FkZWQgd2hpbGUgdGhlcmUgd2VyZSBzdGlsbCBy
ZWZlcmVuY2VzIHRvIGl0LgoKRml4aW5nIHRoaXMgcHJvYmxlbSBpbiBnZW5lcmFsIGJ5IGVuc3Vy
aW5nIGEgZ3J1Yl9lcnJubyBpcyBzZXQgaWYgdGhlCmZhaWwgbGFiZWwgaXMgcmVhY2hlZC4KClJl
cG9ydGVkLWJ5OiBCIEhvcm4gPGJAaG9ybi51az4KU2lnbmVkLW9mZi1ieTogQiBIb3JuIDxiQGhv
cm4udWs+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29t
PgotLS0KIGdydWItY29yZS9mcy94ZnMuYyB8IDQgKysrLQogMSBmaWxlIGNoYW5nZWQsIDMgaW5z
ZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy94ZnMu
YyBiL2dydWItY29yZS9mcy94ZnMuYwppbmRleCA4MmVhMzNmNDAuLjhjMGQ2MGY3ZCAxMDA2NDQK
LS0tIGEvZ3J1Yi1jb3JlL2ZzL3hmcy5jCisrKyBiL2dydWItY29yZS9mcy94ZnMuYwpAQCAtMzI3
LDYgKzMyNyw4IEBAIHN0YXRpYyBpbnQgZ3J1Yl94ZnNfc2JfdmFsaWQoc3RydWN0IGdydWJfeGZz
X2RhdGEgKmRhdGEpCiAJfQogICAgICAgcmV0dXJuIDE7CiAgICAgfQorCisgIGdydWJfZXJyb3Ig
KEdSVUJfRVJSX0JBRF9GUywgInVuc3VwcG9ydGVkIFhGUyBmaWxlc3lzdGVtIHZlcnNpb24iKTsK
ICAgcmV0dXJuIDA7CiB9CiAKQEAgLTEwNjgsNyArMTA3MCw3IEBAIGdydWJfeGZzX21vdW50IChn
cnViX2Rpc2tfdCBkaXNrKQogICByZXR1cm4gZGF0YTsKICBmYWlsOgogCi0gIGlmIChncnViX2Vy
cm5vID09IEdSVUJfRVJSX09VVF9PRl9SQU5HRSkKKyAgaWYgKGdydWJfZXJybm8gPT0gR1JVQl9F
UlJfT1VUX09GX1JBTkdFIHx8IGdydWJfZXJybm8gPT0gR1JVQl9FUlJfTk9ORSkKICAgICBncnVi
X2Vycm9yIChHUlVCX0VSUl9CQURfRlMsICJub3QgYW4gWEZTIGZpbGVzeXN0ZW0iKTsKIAogICBn
cnViX2ZyZWUgKGRhdGEpOwotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
