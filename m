Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BC5FEC021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:05:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRyC-0003Du-4l; Tue, 18 Feb 2025 13:05:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxw-0002ZH-35
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:04 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxt-0005Yn-E6
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:05:03 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMW0J021190
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=UBkUw9dtEyLKIRsrkH
 Ch4oWqCjOEw16JndPj/C8P1Ik=; b=JT4rulDwEWPev4drQvpskKJ7p4P60mkWp4
 3wT41iN0cPAzG0ykTKZS1veW6Jeu1Ig8SOq9j2ougPY78nz1Jn9fPAXnIkT63obH
 w96xYulO8q/I2ANq6LPlmfGyzbDnVbISkuARXoTiAbeUx67ghN9WzmhNw96omy/w
 +pMjhBOa82qv4FJ/0qiUnWvzTKmRgve0UCgvFrBAiUn7AipfFeIs1wNB4ulSS21+
 vwhcCKOtGZddpN6cZyk19UrOelnaoFfxnbvuAqBGqIIXOXSpLUN3daPolz73GE9t
 l45amWdX7O4q/498AYPUNSa+TfITkwTfWe7iO+nYVxwhPUSzPuYw==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44vw5agbx0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:05:00 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHsGiR004217
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:59 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2043.outbound.protection.outlook.com [104.47.70.43])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcfnvkc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z36ZRrw5M8D/IsEYxjnksfu9BwsNwovz+B2Dw5Eo+fbKxSybw2UaTLNVeahu5U1rqFuyHkllcA2twu6EyGjENgRu0ojgfwLNSiy8YIPfQr+NxuHHsJ7Mvbngw4yJL+ncDXhKQR7BLOSDrQbdC7o2/GFLSYaie0hqicU50s36i4vmxiIWMR6j5Ez3/HemZI73sD2+PChDQ5uY9tkXAXiVzLV8IJLIz1F3pb4OE0boPPnw2kmtJgUo7+UT1lWCtI13zXk3m1ib5SgZRjoQmZmFBDfF+o+/9XPKakkdOQ2eOtSPvhdcPZpj+bK/YBr0ZUPU8xxrlhHu8IQmMP8xm4kKuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UBkUw9dtEyLKIRsrkHCh4oWqCjOEw16JndPj/C8P1Ik=;
 b=TJbdDf0vP2PbuTlmT9PeA/Z0EiT9CnKngCWDexU/Q35V7HgV5QfWTZb2GiGXcsIUtAq+PqqM/aU5D0nZHtTPgAUYiDHDjQbnhaPyP/YmO3roAALDfhGepCG0jLB3FzVxL3gHdrEQlV6MgBksYJxbSKUgLay6Cxeyc8HJ1RMM07tUoZM2ctPtsvTxSTsvU+UfX0NRXKP2jbu2Vfu9VaKqs31oH5lvSF2tVkJzvPiTsoY+rSRngpusUhcnT2VQEoOd/zLtZ3COaPC7ldXY/t7PHE4KCngbxyKXRLc3tZlwc3myVDQfupw5BpTe+kC8p8HAs4Sdy1qZC2bHh0rl+QmfAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UBkUw9dtEyLKIRsrkHCh4oWqCjOEw16JndPj/C8P1Ik=;
 b=XiBkVdKwt0GbAn+vvip14qspAmZbQxWYwxKtZHca/vUNexw1FGkWVh1mAJJ0t2YLGZj/O3UHedZ+R/adouaSG+ua8nZmKaVgIhmg0yhAvXw4hkG8Ae1tATOQXdyAwZoW6lkn+Zl+2+Ys3gAJugYGCohgpA2rd7RENbZWN7JEQmw=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by CY5PR10MB6094.namprd10.prod.outlook.com (2603:10b6:930:39::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.18; Tue, 18 Feb
 2025 18:04:57 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:04:57 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 65/73] script/execute: Fix potential underflow and
 NULL dereference
Date: Tue, 18 Feb 2025 19:01:11 +0100
Message-Id: <20250218180119.16617-65-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0043.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::28) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|CY5PR10MB6094:EE_
X-MS-Office365-Filtering-Correlation-Id: 5fe8292a-b3e1-42d8-c8f1-08dd5046c0e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?9Z7SWwyaZZUYEbkB5zTkPc47d7oz9pcEc1W47fbsAf9PzX9CRMYGrCp+b0GR?=
 =?us-ascii?Q?+2gac2CqNJcp6hIUoStpmK7xZWK8yRcq454AWr6S9L/FAty3YsxSXxX7AIo1?=
 =?us-ascii?Q?AXRaxx/cgqvrbbAbQFU40il8O+0YvmourFOQbOn8NLzEBJkNtIxma49WyPOA?=
 =?us-ascii?Q?dLWx62zMpNlRj5/8jownI6uegpgPysiTl/81pdbnodQln3Jm9QM7aquuvldO?=
 =?us-ascii?Q?5KM/BZTSarevBGH64ThnRvkhoRCgo7jQxxPKo+bVqigW9HFEsc0rLHtgeg+D?=
 =?us-ascii?Q?ZWgYYIYTwT+BYvWquzp1ExxwRaXgXLVKodZS4vurPHAlNc6Ic12k6bBUSLZR?=
 =?us-ascii?Q?jyVGMpoQTIHJP9Cc5IyCDd4vpVGC8aT/FUZiX+mvATvVd/5r9VhWIMp93hz8?=
 =?us-ascii?Q?holNEteBDvztWEFaKF9RUQyDus/DhspX2MqS34KVXcWHVeqhei/XlaiYQfip?=
 =?us-ascii?Q?hJy8+sDmCwc32WLFkhivD7K5+5DCXP5Jd8FIpfi7Vf2N1sw2LX5VUOoJFElJ?=
 =?us-ascii?Q?y2aIEMsTuRKvr6S5VmXV7RLtPTk+0zprE7ZB3omyYX5wpoG0fJDsWMKmFT97?=
 =?us-ascii?Q?CEHssRwdP7YnEdoo4jqVHzst7DUwGdJJ38Cmi2kWuANlZvT7qNNJHwQw3pJ/?=
 =?us-ascii?Q?sp3ly9LtufqnSra2CVs6IpOqMckWBCvaYADH0unw0Vh/TYvYxXFejBishG8C?=
 =?us-ascii?Q?Xa1GuGRAOlG933Z/VF74n17NNGCIW7NYqMpmr3tdsL2X/Fidu5LWDxmu3TqG?=
 =?us-ascii?Q?2yWIV1iJra697mnRH5bQRutD395XiSFZQCmcxiZKcB2Dn5Gfe/IM9qNl+ly5?=
 =?us-ascii?Q?lp3nF32qpRo8a9gGbVgncb5H6/Da4SG3jI6LOgOBfX3TPY/rQugJabXSuRc3?=
 =?us-ascii?Q?lR9CJrMcgj1e3Mm/g7jlzFMcZT3AoG0c9yLxZ/BAsAjGYf2SD1q4EQuIxgyb?=
 =?us-ascii?Q?qncp5O6wr9uLF8LgtcXI1WBakAoPQm+L97KMCsXzrs1JTjm9y1wrE5g8m848?=
 =?us-ascii?Q?+64p5ieyO/ntdtMEjkpuzraorA7MBBRL4RTFZvzLHLXqQAnr9Rz+aF+eWX55?=
 =?us-ascii?Q?jhUgJaTHWyv/Iz0eSdVhpvZg6GW+mv+2sAbjINyLTUoyivPuQfHpLGxrWan/?=
 =?us-ascii?Q?wC2Y/leMWuQZG2pasOwVH7+OSPKecRCVDhrQIhkBF3cqYUYK67vLmWWmlg+v?=
 =?us-ascii?Q?ygdYsy9Q6qLqAIGPsfbyv7IFbtndIaC43Ktjxv4TLBKC8h9u/ma1Wjx6Dlmj?=
 =?us-ascii?Q?8k2nf5kXOm/lpBIM5VlPLasVEXWGtwfTzdOpYKQa5uhn5VfmiDNZ8SP/QnGj?=
 =?us-ascii?Q?/wpwPz6N0BJR85qHUL+8RjG53VntDw8sdaeD5PGk1cDOTCm124siv4NHtn6G?=
 =?us-ascii?Q?gGMWiNybfJevCI09RVfpoI25Dzob?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Q9d+xZakjpP7L3xB/X9oPASM7fGss/eDWQCkJF7GNMNBf4wKZqxzyeEj+k2D?=
 =?us-ascii?Q?oSq08YY2RDzjRZavB/OPO1cQ65EIBI4Hi+QLXR69qKjIigpRLXJfL+rTC3zw?=
 =?us-ascii?Q?YwLTVvWy36vTFlTN4ZIh8as3qbJSh0cZCU4FNPoVUO4MSFFbGztEnAt+8hhj?=
 =?us-ascii?Q?DQPgpg9dlwktaUoeHbQoFt0wz/cNtcTfxuOLatW82owc6WgdYWEPEgRlWA9w?=
 =?us-ascii?Q?GgdRnmKWlBL7qwIHDiZTEiiNARHCG7X18kCyIf67MWHET7zHLLaGd1ILDaG+?=
 =?us-ascii?Q?s/TyOpz8r7tbKmB8+pW3UU8TVnA6Bxxpxau6nv6XQFQyeHyrVaHoIU/I+ZU0?=
 =?us-ascii?Q?LjQ8k/LTMaEhBCQYwmIS5yTWGxcCBU8hIxT+2ShcQWvfodv/FO5iUleJyuzw?=
 =?us-ascii?Q?ONlnghaWs7ma1kfhPwA+4emLaUIhpodSvV5l6M21w91sfWUKu2uoSgrtLpVw?=
 =?us-ascii?Q?1ok0RDEXU8UA9lFJ+ZYQbOCiwl0t+epYjVvYCrcLznJ3M7zqoMutlQMX3YA9?=
 =?us-ascii?Q?naAPSgV63lYq2+zey1qfQZW3jOlUp3pE9un4dMwwgkLedw+IBVLb+szD7+Qx?=
 =?us-ascii?Q?od/WWBRL1eqKDYuksQTkphOgUi+9XmgvRs8/v4e/1H9hW4Djat5fZFJwCz0V?=
 =?us-ascii?Q?o1/P7opWBUF2WVOm+h+rwmfKNmtDFcLWJk6UgEGaKcG+UXx8gK/POyUwSvNo?=
 =?us-ascii?Q?LAZPxa1qk8NS+wRwoHk/Qob3+V7ij3tKNQUxVUd5L0xtMAhqYjuhrzgWEVYV?=
 =?us-ascii?Q?lyiVyR35gU6xVbmr87ouzWs9zP2lIFuxI37CYjxbEQUBWEJpY+dh2qgYkenx?=
 =?us-ascii?Q?2/EP8Z/ulV94LASnFl79zFcasrY5dVCLQexcIM5m54YfqaTOEx6TYGuHHBvn?=
 =?us-ascii?Q?eJz8E3yFiLvIqOJQJ2NAAPgirUb+PoxtwcbYavGDxAMqf9ZAR1/FD2f7Q84l?=
 =?us-ascii?Q?hG89ZOOJLycJmHvxccNCnPNCTD/dFmlXQ15TM18gikO3h5F+Xm6tBrqPceAr?=
 =?us-ascii?Q?LaLMJmOi+IQBWwElAu+Nn6ZHo+a6JIAAd2zJgZ2BPvlPnOZ6HtitVTGlBq2/?=
 =?us-ascii?Q?zZnVrDnjT4pX/hZdT7vEZZEN/2bUaRshoiLy0k9dZoZ8g5BA8roQiXr27W7k?=
 =?us-ascii?Q?Et82dIqDKrKu1t3QUJHX6UDPasE7KmaRXbKCdRA9FsNwRxe+Ea5S9alZW6yL?=
 =?us-ascii?Q?brlJZhdB49Y9DLDOEKSmizaTD1U9U+4jyMupQhVMabzYhpP6dB+2ZOI3quUm?=
 =?us-ascii?Q?ua1giGWrLgw6PnHglpOHOXaisDt2sXs6Xao7opmz6LH7e83+RRmIlZm6Fn47?=
 =?us-ascii?Q?f5S7RzoePZiopfcGw2KyTxyOQ08bPFa3eYSBQjr0TIpHldnVTnBVw1R3JQjE?=
 =?us-ascii?Q?N+Z34CRm/8wR1EILX9iPNpdnCi/1dxLaoeGMvAUqj2TGX0/WHhTAacJlfNWg?=
 =?us-ascii?Q?jrDiw/Ewt34a266WEBggcR2wfzHy+JsUEgG3FqVcQbooAyz+mS4eWzy/ZK/x?=
 =?us-ascii?Q?PhgJf6/4H6Uf4mHN7U5yO7vcOesm4kICJFmv2ufhTqMdPOJxldHZZdJe/Y+X?=
 =?us-ascii?Q?B5Mas4UlA/XNAG/m8vs7Jxm4xbGCvEsyE9iegHyjresZ36E+tq6JuPPTAg0F?=
 =?us-ascii?Q?ig=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 0dUcm6tYtW2Y2wIJkXihZ9ezAz8XJtHtLyFbsyUk27/JVhy9TPXR1ZJxigbtlDQLHPEVLNxqAx86Tf5+oqnolVtycIcLyWxn2FoJsP6hX5ABhBOuUfgOnGbp14odJL0NzPeZeA7IooX4yTI7X73E5/BgyNyXifrSyhCyL7c3GCOCcP4PfWMAq80tbAeIpJVyj1JI4qzzf1CjbZbmPRS9P9LKcmPEyxmtqfpzF/Es3EbMZ85IlIhqHGoBLScJVuvIHOSQQ89QGEdf4ALABAQZ+YBQrquQ0KJR88+GtIHfwOYWfz1AGnmJK7gHwVyq2mWIkAEBmKV/PAhj+B3S/qFup0CLm66aLgmecRQ2eR8XMLhCUesYPKy+WJt8nlzoba9V0oLr+vKmtKFfj66iDC845dEj4Bvbm/WMea2z9bA48tMPTCOjNR3xR9LzAgQGQ7j3TIvagDeJ2EsaJUp+SXo+BOkDyuUx+Fds12YpUzK8RH4+ij2J79Eg+g9pjES+ZZ3n6bLyNBDtbhc8neFLO5bC6JvuP4naICcFm7/l/+YI9H05eaJwoW5Exs/rl7nk+To7dg0JYZL7uvJNUNNpmK0UXb3r0WN6z1ib262Mv0G0G4Q=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fe8292a-b3e1-42d8-c8f1-08dd5046c0e7
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:04:57.1564 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bC4XNgWQjz5ZrRJFSN6VNWePPCW7trjyP4ppVlSYzsBDxQk10/8iEa8Z5J65TuaY30XYK4QCNhetp0aigHIB3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR10MB6094
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 phishscore=0 spamscore=0 suspectscore=0 mlxscore=0 bulkscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: pnKltmQjVSWVQrjMYCNBhxLhUUF2Ds3I
X-Proofpoint-GUID: pnKltmQjVSWVQrjMYCNBhxLhUUF2Ds3I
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpUaGUgcmVzdWx0IGlz
IGluaXRpYWxpemVkIHRvIDAgaW4gZ3J1Yl9zY3JpcHRfYXJnbGlzdF90b19hcmd2KCkuCklmIHRo
ZSBmb3IgbG9vcCBjb25kaXRpb24gaXMgbm90IG1ldCBib3RoIHJlc3VsdC5hcmdzIGFuZCByZXN1
bHQuYXJnYwpyZW1haW4gMCBjYXVzaW5nIHJlc3VsdC5hcmdjIC0gMSB0byB1bmRlcmZsb3cgYW5k
L29yIHJlc3VsdC5hcmdzIE5VTEwKZGVyZWZlcmVuY2UuIEZpeCB0aGUgaXNzdWVzIGJ5IGFkZGlu
ZyByZWxldmFudCBjaGVja3MuCgpGaXhlczogQ0lEIDQ3Mzg4MAoKU2lnbmVkLW9mZi1ieTogTGlk
b25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lw
ZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9zY3JpcHQvZXhlY3V0
ZS5jIHwgMyArKysKIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvc2NyaXB0L2V4ZWN1dGUuYyBiL2dydWItY29yZS9zY3JpcHQvZXhlY3V0ZS5j
CmluZGV4IGUxNDUwZjQ1ZC4uYTg2ZTAwNTFmIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvc2NyaXB0
L2V4ZWN1dGUuYworKysgYi9ncnViLWNvcmUvc2NyaXB0L2V4ZWN1dGUuYwpAQCAtNzYwLDYgKzc2
MCw5IEBAIGNsZWFudXA6CiAJfQogICAgIH0KIAorICBpZiAocmVzdWx0LmFyZ3MgPT0gTlVMTCB8
fCByZXN1bHQuYXJnYyA9PSAwKQorICAgIGdvdG8gZmFpbDsKKwogICBpZiAoISByZXN1bHQuYXJn
c1tyZXN1bHQuYXJnYyAtIDFdKQogICAgIHJlc3VsdC5hcmdjLS07CiAKLS0gCjIuMTEuMAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
