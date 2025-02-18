Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 32A87C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:04:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRwL-0003ye-5q; Tue, 18 Feb 2025 13:03:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwH-0003go-El
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:21 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwF-00057V-H0
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:20 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMeSH001624
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=tN7YgYfe57qwOOYipQ
 AMqH/Xw+jQzNM83iLrXbv4s08=; b=eDzAucuQeEGo/C2Al1jmyqxgsIswmBg64Y
 HjFGTRW9x5ud670Bwm5w9rG747yJ/XtsiC764xhJ6IUBFboBBlwNUqIlxRdRop3+
 Vh8XMtTxAlRRXrJgJCoKdnYBFQrz6smjO0Vexbdi/QwLOHr7qMSfcgf/+LPqZ2eA
 5aZ+93U8KuqUD0qwsEI6TUTjOSbUcWe9SBIKbmRBpVKMy1xXyfHjdLnwf455/+b4
 Uzc3U3xqkgYCfoapwlCrZfAfLzcEIYJcF6CcKY9b92UJCejPv9bjNGUX95rK4QZu
 2ia5DOt6vngtvw8U6x7hcSa0dwLC9uID0m7Kn/WieJEcvbtttvrw==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tkft77ag-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:17 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IGxq9Q005307
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:17 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2047.outbound.protection.outlook.com [104.47.58.47])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc94bgy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AqeZ6D/JP6n8JrntTEt0ltO8d0Uew1spo+qCFzHRaSNxdaqYRKKrKwVe1RbZ8AD86Fll9HuDezQMXJrdMt51Kdk1Z/JqFP2Kw+GIaDdFTsQG+/d3Wqz+rl+5XVcrbQvWz8ZX+frrqcnUon4Qg+PNvaTJX2ZFCfnD/TAIZSuTSO1nLqjpJ09wSeVY3lIrtR7UcIFHoxoX34ZiqUmTJX8izgAR4FrdaENWZ3rx8uEFa8CsWMjjUQU85F7jM8wNwC+bNulRipc8cJchBxa8F9kJPhL0RBDms0Li1GHGdERt1gxKF35lKoutTgKmMcFmiBwAvsr1nH8tKzRavZ/7MwcPWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tN7YgYfe57qwOOYipQAMqH/Xw+jQzNM83iLrXbv4s08=;
 b=LYUdIwSI72iMuQBz4tt6rPX775MY11k2QbXlYspkK0cQGLdBbhJgDiSB1qkX1bJL4WPVMTelVTlsYtYm7QOP509ep1gMdj+gWLI+ZX7oqCg6lmiD+dATe0jhssU1JF/vKA/ifUy64aKGei5scgCC0w5YFRknDI8/VA6Y9Z8FtJ0A+Df3kzupMT9D1YT7hiTZnjsHWf1nJ27cZ5l9G5DHXqwgRGfuAkC7YTUrkPBHYK4IEXmgJD8CXcmFMUWYDw9zf8V6jWbBkM5aMxUUen3FDS5O8eFwbXUaXrDGP8JHiNNSAGqqrVdVy25MPbq51MBOB5v8THCR6XU7a2YS7fNxhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tN7YgYfe57qwOOYipQAMqH/Xw+jQzNM83iLrXbv4s08=;
 b=OXXAtWt52FVg5jQjKcXROtm0/TXhfQm8ItGdXP3C8nQHlGDuG+VXAEfyqpk2u2j4LNedkfQb3iLK3J0+qYGUoNoWPY1B+2kkUmGS6kmgpt1RI+HWEp+dNkJAHYOQEbyOPz6gn7BsqEU+mx+HahDtvGsdMe21vwWU/NBnS1t35is=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:15 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:14 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 34/73] kern/dl: Use correct segment in
 grub_dl_set_mem_attrs()
Date: Tue, 18 Feb 2025 19:00:40 +0100
Message-Id: <20250218180119.16617-34-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0030.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::26) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: 020cc2ee-b8f5-4136-cc4a-08dd504683f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?fDd4XYSSepid7KjluVCohulDuJfeLlktJG9y3xx/po6jhfXmcQIsKehmvmgv?=
 =?us-ascii?Q?uHgeWuGLKZkiURsCFKqoLkUID+hB3s5mNfIrCkaXD8IfYXSCa2oy8r1Zcndh?=
 =?us-ascii?Q?XkT5P9Tk6tSYIRsBm9tDfx2T/Ccq8XPNf+L2W9BilmyxELag5To+qStUuCpO?=
 =?us-ascii?Q?ZoGnkvgtck2cVEMwL/RvBw0Ze+RTOd9HiOQhll67+DQd/a/iLrUiqHyFKfdg?=
 =?us-ascii?Q?4Ry1lkRZQHoZLOSJs2fI2M3I1YN2OUTOdi71J4gXzl1ZgS9BWArdbEoAl2D5?=
 =?us-ascii?Q?6jrnpvHWa/9CnE4coPXnFzip3ag7a+bwraCQk6v35ZznMK1xaXna2Ot3nw2Q?=
 =?us-ascii?Q?SlWwQzXw231Y1VgNE1mYBrhYz/KKsqqJ2+abKV+hhyP6bxfdX1yO6TXi5OyZ?=
 =?us-ascii?Q?zriNIYSxSmmAoX06U2+RWruo17zMAWoxIFE1pRXon114WearHCYqLTMnaVq7?=
 =?us-ascii?Q?coQiGv2zIkDLxn8bYScW+Zc2D61YGjRhKpoewhVvATlNvXQmUfob0yk63O98?=
 =?us-ascii?Q?x0WM4g7s6jRXumcI8QqH+zQNPOCmjAlu5rfextlim3kFWPY/IxB7A6LLU/5t?=
 =?us-ascii?Q?PHJluD1v3sZINEWTi/ACVBfWOJYoqMpEQEzdpsaqrWT1OIsCj8U8aZ9YtJ2W?=
 =?us-ascii?Q?3NBXL6FAHHaSMFNxaNfuqL4KSbVMa3IZh6TxB39w3wG9GKLhKM8zM9f9O75g?=
 =?us-ascii?Q?kNjpJvIondMzXJoSl9wtQz/DY+I5otQfATsd2raFVL3oVgTxWS/wsKMYy2b3?=
 =?us-ascii?Q?r0bc/PmI5HGlJjlzmwNcGGSDj/UnAb5TOO0ZAVsRfOXOIJ6Wj4ci7BMs0AIw?=
 =?us-ascii?Q?gSSDw3ABIhvXhIy6PjDXN+uYsl58roxz59zMvVgtIJRjZ+iSb//mlQ3wj0DM?=
 =?us-ascii?Q?nrLH6YE4pwNm7cVJ1C2ijJ4/mNx+CxLJ3E8uZ5iRUZ6IoZg4eqNg09O78i8w?=
 =?us-ascii?Q?CKyiBPAtjTYA9xsPaBmf+LK+wne+N0HfJRm5XSkqslyO+ydA5MHqYpKR/43k?=
 =?us-ascii?Q?pIoEOeSOud1tZi/KMW29AEzJ3qlwBoAgek4GQOqoiIvubyLhNZo4Db/3ofWD?=
 =?us-ascii?Q?U/v2xGq0mzMqPnSDjpW/AIlxx7Snq3/LFLru3xyuGQRNmwNBAunKCfoO2sKU?=
 =?us-ascii?Q?YrgB196jd7DZt5xu6VLUQJ6xKQe/ohxLtfbHmlsscaA0UwSzightk2EevWkp?=
 =?us-ascii?Q?cSdqLfqXMxOpynJthBj2lWlXoTRfy2HuxogMvWZJ4/KxxTNNwR6tNtsenwo4?=
 =?us-ascii?Q?axmY+EN/LG4bzZq/nmDWjHWTl06v+lb+e89WvyGLOuCa+GBqtIeX6SqG+0qV?=
 =?us-ascii?Q?DRu9hqwZf8q6ASvSkYZLYewowDkGUTIcIIKEE4US18KWWD5ypDWco/OiSu0g?=
 =?us-ascii?Q?xdHNtjIvIBwkipPQ/kN/skF16IDp?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jb16lAHLXulfn/zizCw5Db7NtEgUVRUIDZjkYwfmYltl+PK3txUff25DAQqQ?=
 =?us-ascii?Q?ABqCVw3hHwsr694y2gyn490XHoW7SeA+ekGl3HQmwxz/t1+8JEoOkpOoT9Mg?=
 =?us-ascii?Q?HKvRvobTK39qodK7OsHd7LhssaV19nDAhMhEiVNDv/j6DzSmcta3x7ESk/uf?=
 =?us-ascii?Q?i03uH2hxb1gOsOLuw+MiWikVUmYxboSOY2UkMV592IHskvKxKgvZOS3gm+Zi?=
 =?us-ascii?Q?4AInY1cSIPnz1ohyZeXfmz5kX7UTi36Rm2XnLqda7ewaDauMOlebZbQuQEOa?=
 =?us-ascii?Q?jy0cq+MLNfORlsak/FOTyS1erq+20oWUQXLbhIDDmpONDIbV3QbQ6BQjedjS?=
 =?us-ascii?Q?qmjMuYoA6lGiGIfd1u4sdStD1qDdpQlgCx4fIzqLt5u8ZqnD8pzdFEh+Biq/?=
 =?us-ascii?Q?zgJohT/W5lVyi3X2kzVWvj+cbBP27hVSHhZStfyFbsePxzsvjnOuqwxlTfZu?=
 =?us-ascii?Q?JlVODIbO5R8ZyrmpW3r9B1neQNcRPZj0vbSMAHSpgltgJJI6Y8ttuCptyaHj?=
 =?us-ascii?Q?nyXGkFJ9WWtUdu4lWKZbo1qWxhJZnR/01LUfVNpsboudnZ/qAIKjb7fXSbcM?=
 =?us-ascii?Q?tI32k5HNGKXvFSwDaKxc9WOJYDE+1uX0TAYdJnxwGOS0lhXsrqUL329qAnJ5?=
 =?us-ascii?Q?RwqLI2ZrS0TEyG+AQVgNjJUy+T2Nig34FKm8KnktG5YMUIOx4EG/HC3ftl4Z?=
 =?us-ascii?Q?st0P//4+XrTgwuB9y3AIUl8Lifqm1RBHea1TbYwh42o4gR63OTPJ9101515e?=
 =?us-ascii?Q?+akZlEMNTWJ3Pir44E5DT587o+vxhgAGevQSPxpuD9AZvJiVreYKITU/NGy1?=
 =?us-ascii?Q?N8sKYSgkd9/x4TF+MewSBjy1d3OrYSMbJ4exrTpIuo0X1yK7eHDKfkcHmOQy?=
 =?us-ascii?Q?AXH+XH6PsilmRWUcvZ29yZCUfxBhfcpf8S9rAF+7FQe5JvD7GQgj3y++0Wg+?=
 =?us-ascii?Q?PSHrgsmDpM5/ZffJNoJKp3oITscO/QamadiqXB0le0/xlmSrzWslrDSUAwpg?=
 =?us-ascii?Q?R7quH//u4OtxTaR+4ZnqvAVmnrIotIDyfbWl3GlSpNXESeVY2UeHwD0Ad0C4?=
 =?us-ascii?Q?7+nyXZRkgDUiyDp7DVEyXdkWF0df9UWzqaZsocgWQIbmE4ajo3nzlDmbyLZ0?=
 =?us-ascii?Q?Ojt7+8tDomQN7GfkG0DwGFphFoGW2oohahqzJ04TPNGovp6xb0AQBIgeWdjQ?=
 =?us-ascii?Q?04dT2hfpHlhyk4HbTsZhl0GTXbubgoGsQiQx014JyP+6Ybtc3bcRfY5iYdIE?=
 =?us-ascii?Q?Osnz2GyiDaVLlyAGv/t1fAf+YTuurlmA6wkgKpnXmGhxw34ruvDqvr63GXh/?=
 =?us-ascii?Q?byFaBPzBvJ55SWzv76/krj5+262+52WKyITszkgS4LxkXALHYwHnYQfsHWSP?=
 =?us-ascii?Q?RkfKbOP8jyQ8CoM6/P74wRgAeGqcEya+K9m8mSMpNZSxLUguv68F/Zhwv/Z1?=
 =?us-ascii?Q?S5u/ATprmJ8vxE89P7xA+EIUQ6cme/9XflRVZ9U7hYYJUOmNFfx3PKEolWv+?=
 =?us-ascii?Q?LsYeH3nT/LUdZWL17RMeGFmjfQtUpPu5SKiVSVrzgKwrIZ9Xw7xnPyBTIN4m?=
 =?us-ascii?Q?R4fabFvnXSmYeWh2nOoQM6kjV/5Sa8gTNDHNknLQa2wg/J0bm9SRn2ZbCez3?=
 =?us-ascii?Q?Yw=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 0g+9eWDvuOkm4j2yLPHeABnHl+iQ3k//OS9boBJa5tnlV53xeBB/gXSCjZP9XIvKzRQsqY00fQkZj5gLYMlZqP/HLxe6fQnZOdzzJtfEJDvkhLdSg4/tv/xymxvtFZjxj420Z0PXkwMP1rtbeODfsnph2sxygw1TDVaoYuUuGX+XFSR4VihmzgTMFsa/OS1viUj+DcRVjJqgJwUSjjwPvZCAXqK+Zjsp1fAAsnuyAvs4MR3sWuc61kyAeSY4dAssvHvFv3damWeclnGOq4qUjBW25HbhN1XLtyLpzNVXSvN2AgsCvZ62XKcKyUXGHY1+tTMJAHMQ0KJpbiIyVLUK3h3OHH8NH+6R8wTIEq0z3z1dnKtY5ewEsaq38A9Xk1VWc1cQDTdOt4ucH+xV8FQ8RnJgEXewXJvoIDP8J0JmKQ6gKEDeRQawm5BtQLmDPSPJfks3y543Iti/+CeeK8VNxW6Ae34moWWxZPAzVOqvOpGi8pxAZiYlXTRu9NJP4VaCt4xvbrZFceGdwbFNZrBenDsvXf+JQTJkBgv9zSxtauJssBeTyPZyWdAfoJMkBVFjXOahGdA5d9Wc9GF5cc+XIJ8ismYUI5nBdCwoX5OQ48o=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 020cc2ee-b8f5-4136-cc4a-08dd504683f5
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:14.9022 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VCVURULOfD2Ojpx1LzmB8x0QW5aEkgPS/OeHV1E/KogXN3a/MTr/Avb7phawWtLYEXgIZr5k6BZ5IQlpy7AZag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 phishscore=0
 adultscore=0 mlxscore=0 spamscore=0 mlxlogscore=999 bulkscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: 3DCGDFRB_fT9_2xeKea1Oia9J4Nhn_OC
X-Proofpoint-GUID: 3DCGDFRB_fT9_2xeKea1Oia9J4Nhn_OC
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpUaGUgcHJldmlvdXMgY29kZSB3b3VsZCBuZXZlciBh
Y3R1YWxseSBjYWxsIGdydWJfdXBkYXRlX21lbV9hdHRycygpCmFzIHNoX2luZm8gd2lsbCBhbHdh
eXMgYmUgemVybyBmb3IgdGhlIHNlY3Rpb25zIHRoYXQgZXhpc3QgaW4gbWVtb3J5LgoKUmVwb3J0
ZWQtYnk6IEIgSG9ybiA8YkBob3JuLnVrPgpTaWduZWQtb2ZmLWJ5OiBCIEhvcm4gPGJAaG9ybi51
az4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0t
LQogZ3J1Yi1jb3JlL2tlcm4vZGwuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlv
bigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2RsLmMgYi9n
cnViLWNvcmUva2Vybi9kbC5jCmluZGV4IDk5YmMxMjM4NS4uYWNjNmNjYWQ2IDEwMDY0NAotLS0g
YS9ncnViLWNvcmUva2Vybi9kbC5jCisrKyBiL2dydWItY29yZS9rZXJuL2RsLmMKQEAgLTY2OCw3
ICs2NjgsNyBAQCBncnViX2RsX3NldF9tZW1fYXR0cnMgKGdydWJfZGxfdCBtb2QsIHZvaWQgKmVo
ZHIpCiAKICAgICAgIGZvciAoc2VnID0gbW9kLT5zZWdtZW50OyBzZWc7IHNlZyA9IHNlZy0+bmV4
dCkKIAkvKiBEb2VzIHRoaXMgRUxGIHNlY3Rpb24ncyBpbmRleCBtYXRjaCBHUlVCIERMIHNlZ21l
bnQ/ICovCi0JaWYgKHNlZy0+c2VjdGlvbiA9PSBzLT5zaF9pbmZvKQorCWlmIChzZWctPnNlY3Rp
b24gPT0gaSkKIAkgIGJyZWFrOwogCiAgICAgICAvKiBObyBHUlVCIERMIHNlZ21lbnQgZm91bmQg
Zm9yIHRoaXMgRUxGIHNlY3Rpb24sIHNraXAgaXQuICovCi0tIAoyLjExLjAKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
