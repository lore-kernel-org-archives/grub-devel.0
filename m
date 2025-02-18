Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2E0F9C021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:05:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRvu-0002Yq-UU; Tue, 18 Feb 2025 13:02:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvs-0002Ld-6F
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:56 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRvq-000532-Ic
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:55 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMW08021190
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=CUyy/8VSGiRdPR/RmV
 RO/7owsolFY/ZRf4/LiomBhtw=; b=TMQPrhm0zTUcf8Oy9nfwfZo+bPba427uP0
 CGAeetkfIjRKbr3uxwztodzAoKtq4AMHaJRWPnJZlKlbSfVcJ/jgYK/0sEZTyOO3
 dIJu/G6H9PAfK/Tq7hYrMf6zMmSq8jPIokeiHSrqjK3oPj1HVHQfnJR9FLmHD6Zq
 useCsb9RjIjT3kJVgzn7ZIrzl6ZnrqRoQWsVJXoMFDxmjqy1Rqmjiw8Da29NDH44
 k0uyKbZJZVVwK6ocy81PvQLcvpPehbZWHtnyZ9zf+rrb9ZkZSEO+bYGsBTD9uZ3F
 3iZ7q2+xo493hX77gqSsoyzM+gkgLhi0R4nzBhoa/IKk1XK8WANA==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44vw5agbt5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:53 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHmDO0036755
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:52 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2049.outbound.protection.outlook.com [104.47.55.49])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9cahd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T38C/iuQZgrRqsyhzqGuE6PQQzY3eYtTtu4ZWVCrUZBXmIIsFq2pqWlZxVEhu5kvc6rBHp8x4yfm5uH4nLYWac6KJtntO+/+yBxAYFM+uEId4DL5DfAel9AwQEx1ebq/glFoI3fK7iXAATKfRmy1YyNURhKMyZrn4D9SLejfz0uY16Dv8fQ4ER3j/dBMWZ583w+0lmA/zOAWUwnDGEYYpq8kiWis9VaPPhJhQx/mYBGhpasd7gXQW99aFuTkAAYhzraZD0tbZ3B3KZT4a+B7xf7DK3TnQ72k/A0UZCsNRVUku1hGOpIG9EQMNuaVpdSBucKdjcEFjKz/0Bk/7p3eDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CUyy/8VSGiRdPR/RmVRO/7owsolFY/ZRf4/LiomBhtw=;
 b=oOgzTFpa/eMUF66nXkES0mxaHWo0W0gDdyEyvarYE+IIUF2nSmWaH6f0hq978tib7tS3doSGg+BfqU+ktZgFEK2t2jf9PBHyv0zsTCYhz4g/HPJpdoo2d1ed4wPSjJdRWaZR8jydOqgcnMfTjkbiEKgnpd82bVMVn0MrO5ZAvfV4lymnB6vl6SI0UC5x1YMgHOVHbdC0TGlABRK3EQa4Q8f/gG5Hqe3lUy8zo5FhiK5QJaMzBCjOfSMtWiAD4Uz9VaHVFVqEj3ScZf4744YP7KJvXKAsU9mmqUCC0mx48p9MRHmAEZl7+2afW43NX7dfAMymaTGrvPbwUgjpYYvjgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CUyy/8VSGiRdPR/RmVRO/7owsolFY/ZRf4/LiomBhtw=;
 b=Ka6M/E11wAkTtA4JPfy4AMC89NmQvOEjErOLk8rXLaiI3/9qiFEURiw7jkph0Qa16ECF58AsIzBvmIvJKMMGfZSG43965ZrTnSsk0fQ5D6e+rkDQf/fSSlrJGZDwNch/aIGEnXRULTwHxCIiZH1q3EuTxgXd4S4czjSzQMpI6ws=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by DS0PR10MB6847.namprd10.prod.outlook.com (2603:10b6:8:11e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.19; Tue, 18 Feb
 2025 18:02:47 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:02:47 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 26/73] kern/partition: Limit recursion in
 part_iterate()
Date: Tue, 18 Feb 2025 19:00:32 +0100
Message-Id: <20250218180119.16617-26-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA0P291CA0001.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::27) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|DS0PR10MB6847:EE_
X-MS-Office365-Filtering-Correlation-Id: 660e70db-398a-475f-0f4d-08dd504673d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?PJJBXOVYVR78PmsxL/yJXAKHfzak0w5IMomHs7dSWOEkRupLEjSVetQEXFVP?=
 =?us-ascii?Q?Qt/Jwa/pQShVM2Z+8s1zpEZ5F3MdGCIRdgkmZ5rUNcoyTIRw6ps/Ga1jqdAm?=
 =?us-ascii?Q?PaJDpFrs1p83qxkT7N6A4QlJWPdLoXPMSHU6+bmVa7hoYJzbEXpVFeIFfAg9?=
 =?us-ascii?Q?89sx6MVyOPTxf+94/QxUk91fSP68eYILUjnaHRMT69raqguY+qjolC+BBbhU?=
 =?us-ascii?Q?4hEDkOPWnxEF/wTgVn3BJzs6j283df5jimvywNHjgbUkE25jRY5oUKp8XAVF?=
 =?us-ascii?Q?PIzstNVCVEoKL/9PJQyzhqlXZMMU6HGyJmtooQvCB9/U49Mr/J3yFS8dflmm?=
 =?us-ascii?Q?7aKfmOXMtE499dX4YFLgfFkWCmm5tQjpyLgr26xcG6ZoeeH6mvAuEYffkxOb?=
 =?us-ascii?Q?NewSi17Cko8mO1G87gEu5jSIsAwLmVndDZqdBEFyD89Z8OGsCGEtBhuMnM9M?=
 =?us-ascii?Q?HpF67dA8QIOSXKkVRhjbZSDxQNTpcN6QlhRXlZo0KlHAkP5edE4nGuAaAlHt?=
 =?us-ascii?Q?pBX4L/M+DG7TxFsu64SAv793hWs1RPsRBRvhNqQ69jd6/CB1kzUpyPKk4F0W?=
 =?us-ascii?Q?TSP8S4PERM/GcQIML/t6Uzb5Q9JfoZSqjbioPiCOu+WN29rW9+T3MtDjn3mA?=
 =?us-ascii?Q?JvT2il4WtQXkgpWC/XFPrqFUtGKSJDontrTy7kclr9Vfe2lLZ98A3/1UVCzK?=
 =?us-ascii?Q?3RddzNF/ZRYNOC8lh6oRUcQQPk6YTjx5Hcm+I1UjT1lxIK3Ucj+uE+Z14EEH?=
 =?us-ascii?Q?FAC7fQ/uwCAFLTOFg/6YOiKhIPJ2zFA7ogMjyCPSVL5DpJafVvRjwTvWkXPk?=
 =?us-ascii?Q?MBHbcNjfqib49TMsNs5Ar5+KQyCixrW6VFVq/Ssc41Jhev7F+Lr2fYmjli0g?=
 =?us-ascii?Q?9iAcm3wciNhGiADGNQJpg0w3YjWEsWjMEDhLeSDthyL0cTsIjyOT2APRtIqw?=
 =?us-ascii?Q?oHjc7lga3acf/84Uue8YXX7pC1U+Xa8JsPUzK9Xbyvdhups5ga2DH5WYu6MK?=
 =?us-ascii?Q?adWFREX6LN0bho/5dUmcO6K+cYLKroA3Ko7FNXzfOwAXxebJEPQsVncAd5Bp?=
 =?us-ascii?Q?17Og9xrXXFkJnxDmLv7CV4TK/xW8XUYIVwuRStwNsBM07S/Z44X/2mybSHUN?=
 =?us-ascii?Q?C9npkJNwbYlQwak76meru2wFgxfCl2YLMo89gUDWw0hY8vNDFSO23ynpUPay?=
 =?us-ascii?Q?h64bPdtA9vMtQlQfsheBoc4CB+EnabURcm/Uij8buEtMbsrJWYFbR0DfLmG1?=
 =?us-ascii?Q?fdezMYDU55ScRPcvbuO9lwJrtxyEgfxNO+Vlx+F2GrDVh7TK+8nuU6xzi1aB?=
 =?us-ascii?Q?QFWLF5zRtat41W9zAN0TLSMWdZuTJYGr1L6NpuNme8SaBzwmzpY56yZNxjdO?=
 =?us-ascii?Q?5A8T40IdkCyVOLCaqgjCJ95XrNJz?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?t/GNqcBczpn2v+f7nXFuAhcmHcbC1gIz0H7ZtISHTSgvQ1m/hBQoKoc3zYCa?=
 =?us-ascii?Q?y0I5NEq2fMDCHIOG5E/CJv56r6BborYPQ9R/wkptDVhAJMoWDfBWtEfObWDB?=
 =?us-ascii?Q?I42dt4OfLznOP/BROapNTJcvap5mjBI0HBxk+0Yjy26QkV/efIOJIQSuTNII?=
 =?us-ascii?Q?7GOfbxJlHmyFmxbjdpJWAG1961RXLaUgIJ/pk0T+/s1kcbWxhu9Min7pncOC?=
 =?us-ascii?Q?EHVbajm+UX2ESvmLU4R021gvv4BIrC57v4wk/B+mVjBEzWeTGE+zmYI1/mfG?=
 =?us-ascii?Q?cKwZip8pHNixavTVRkL5DAos2LHShWELcARhSCRd48lVjKKTiJ5lTkbZlAX0?=
 =?us-ascii?Q?nAHiHQGFsnq1gQXmr+jlsQ7YfisXnJxUaGxjjl5Cil8bIY3BjXCmxLeKWYM2?=
 =?us-ascii?Q?x39zYV1zo+k/V4Eomhex8KVv7TTBeoO/f20fPSUNJ4H7SrYQN0rY0w9F5WlO?=
 =?us-ascii?Q?Rk8j0AWz45t948ulKk1cvfZHhRd8k3ExTdUMy0xEhW4STRzdHevgHgaXLuEG?=
 =?us-ascii?Q?yv9E9oG079goK8FI0wndJnUcSHBK/l4LjmylJ03zd0KpDXXkw5udOHpFUlpn?=
 =?us-ascii?Q?gcHj8/noiKdqbHKjm7fq9c8dbZUM8gf3G2ucK3k7Cp6kFxh6F42FeaZFTdFg?=
 =?us-ascii?Q?e8qKUwqAHs5YbV9/kySV+HWE5B9tk9T4rqPVHgHgS+0EP1+7JgEv/IvK5GN5?=
 =?us-ascii?Q?+BlerYNx7tSkeZ6sO9ABMBm5m53uIHcNy0u2B2Z9Ydi2YMmHxJh5WHMRm0TI?=
 =?us-ascii?Q?E27/viqevpad7uXz9lEauNhrmJ3cx81ZOInc1Z8W7s7FYSWfD91pCBnrGYop?=
 =?us-ascii?Q?MTqLBXtPe9jm3twAAJPY0vuaGKrg4NSdqxbhhiRpFN64MsEFUZ/7O4a6cFAK?=
 =?us-ascii?Q?wIglozVwjl/ecQEiwTO2NDTeKqSJZtfRaZZ319wKkoi7XcbLRwqKxDK7ifEg?=
 =?us-ascii?Q?DKaq1y+6iv/4cwFKjWS5OhPxp8PHmyi9BMNKVViCibqYmMv1fb5FfUMog9sm?=
 =?us-ascii?Q?sx6bNQWYeYToCnKIQah0pxanuKdnhhaMZWCMpyzARxaMM6jvutQOXSXAl4Ms?=
 =?us-ascii?Q?iGUWAlY3xRsuRnTJ7fn1oUJUrf+xLMUKZaIdAFr6Spf5r83AsFkxeA4A00CY?=
 =?us-ascii?Q?GYfv1tLB96K34VlUc7u0xK9KEqkwBqVxPfNr1+VjJ2rdihOzF3xzALFlC4FI?=
 =?us-ascii?Q?oflzmjRtyVMRw8cCmI3IbFNjjZ/aOQmSzGBb0p8k2lnkn2gNBEU08lNoIIxd?=
 =?us-ascii?Q?YeFo/BtgC6Od+IiXKZJyFkpaNBw59aPK3ENEdPl+dNXPG26wi7a4Gyg2MYD4?=
 =?us-ascii?Q?wQKMK/QBudA5xqc6qSuXH17KvxnQBi9r+iCjBTASM9kYKV6noDvv3rSemPcF?=
 =?us-ascii?Q?RfNULRNUMNq1LJJEum5j6hVPFSyAQm592UKf07sk3nvfaSBmAYdA+FSJhNrf?=
 =?us-ascii?Q?65GSXch/K+DuOtrYkFQ36GaJn8TWV/8BmpsDJ+Dt6WxpuWx+tQoe8l1iKTLe?=
 =?us-ascii?Q?vx3hznltIzPBJ3PvKoro9QW886oFx3BcUDj+0xtS6mG/jFB4TAyUvO3c2Q/Q?=
 =?us-ascii?Q?v5T+3Sq+YEKUn9q/WV4fRbupAKsOMI8ccJZ3WwlWoFaurHwbF4hdThz8KYxi?=
 =?us-ascii?Q?ZA=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: L1PVrT8xiEpNAt/OYWtAEJlE/lFzOE7AfRwAs2Tli7zz8vQi/vtYS2ZtqgVXf78JihhKzxOuK7nh4qn4ro4zlVOFKMeLizFCdw7wNl0zyZlt3gVJu9Lb9wRDGyQRny7LXLUizwoO/vihwH/4s0ZX8Xpwe2m8RDWVQWQdCfQ220bw/+MS7yPvHNB1E6qkAtf8Ngc26rSLyNiSZ8oA+5u/mJ4KYyXWl06O2pImuoEjKm/wUQwD+SxZd8+YxMMykrfeOstfM8zR/cc/XmhvF+EdDAI5ZbQhi81YbJfjXideTUVrUML2rwzafDpy95E74DXG1Z3OfGx0mVdEYobOEq0jp3UUVrzlIyS85By8y1Fqu5QyYFCZV/dj/F5CRL6yQMkQu/x7/CjUHR0LP1LqnrpUJMyu/jJMTpt16XseVGjcDNeNBYyKO/vVUHMVvthAISndGCRH4FVb6j/H2alOJkaTiuY11F/VNTrZuk+IM/QBtwSzAtBnOKtNu/KicGbuHmsh1HQoidlYiojxMjo/xLuiF6rUqquung20YCcVF9GMpvAhMTT4L7Y/rJWoN3vIPSHjuasYWeuoxTSMDmDCbEAGPIqYjN+AqUcUrOrLGVdiRUc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 660e70db-398a-475f-0f4d-08dd504673d2
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:02:47.8341 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MIp6C7JIL84sXJDmgx7CLxZF8oEcPdR6aHQzwlDYzvsig9+p1FaGSivTEtRn7RlsT0Qh8m699ZjjvgkYynJmVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB6847
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 adultscore=0
 spamscore=0 mlxlogscore=999 phishscore=0 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: ZEfsYmH7ZsrHdQconvZZ8aUh1vT-9x9z
X-Proofpoint-GUID: ZEfsYmH7ZsrHdQconvZZ8aUh1vT-9x9z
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpUaGUgcGFydF9pdGVyYXRlKCkgaXMgdXNlZCBieSBn
cnViX3BhcnRpdGlvbl9pdGVyYXRlKCkgYXMgYSBjYWxsYmFjayBpbgp0aGUgcGFydGl0aW9uIGl0
ZXJhdGUgZnVuY3Rpb25zLiBIb3dldmVyLCBwYXJ0X2l0ZXJhdGUoKSBtYXkgYWxzbyBjYWxsCnRo
ZSBwYXJ0aXRpb24gaXRlcmF0ZSBmdW5jdGlvbnMgd2hpY2ggbWF5IGxlYWQgdG8gcmVjdXJzaW9u
LiBGaXggcG90ZW50aWFsCmlzc3VlIGJ5IGxpbWl0aW5nIHRoZSByZWN1cnNpb24gZGVwdGguCgpT
aWduZWQtb2ZmLWJ5OiBCIEhvcm4gPGJAaG9ybi51az4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBl
ciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vcGFydGl0aW9u
LmMgfCAxMCArKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgOSBpbnNlcnRpb25zKCspLCAxIGRl
bGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vcGFydGl0aW9uLmMgYi9ncnVi
LWNvcmUva2Vybi9wYXJ0aXRpb24uYwppbmRleCBlZGFkOWY5ZTQuLjcwNDUxMmEyMCAxMDA2NDQK
LS0tIGEvZ3J1Yi1jb3JlL2tlcm4vcGFydGl0aW9uLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vcGFy
dGl0aW9uLmMKQEAgLTI4LDYgKzI4LDkgQEAKIAogZ3J1Yl9wYXJ0aXRpb25fbWFwX3QgZ3J1Yl9w
YXJ0aXRpb25fbWFwX2xpc3Q7CiAKKyNkZWZpbmUgTUFYX1JFQ1VSU0lPTl9ERVBUSAkzMgorc3Rh
dGljIHVuc2lnbmVkIGludCByZWN1cnNpb25fZGVwdGggPSAwOworCiAvKgogICogQ2hlY2tzIHRo
YXQgZGlzay0+cGFydGl0aW9uIGNvbnRhaW5zIHBhcnQuICBUaGlzIGZ1bmN0aW9uIGFzc3VtZXMg
dGhhdCB0aGUKICAqIHN0YXJ0IG9mIHBhcnQgaXMgcmVsYXRpdmUgdG8gdGhlIHN0YXJ0IG9mIGRp
c2stPnBhcnRpdGlvbi4gIFJldHVybnMgMSBpZgpAQCAtMjA4LDcgKzIxMSwxMiBAQCBwYXJ0X2l0
ZXJhdGUgKGdydWJfZGlza190IGRzaywgY29uc3QgZ3J1Yl9wYXJ0aXRpb25fdCBwYXJ0aXRpb24s
IHZvaWQgKmRhdGEpCiAgICAgICBGT1JfUEFSVElUSU9OX01BUFMocGFydG1hcCkKICAgICAgIHsK
IAlncnViX2Vycl90IGVycjsKLQllcnIgPSBwYXJ0bWFwLT5pdGVyYXRlIChkc2ssIHBhcnRfaXRl
cmF0ZSwgY3R4KTsKKwlyZWN1cnNpb25fZGVwdGgrKzsKKwlpZiAocmVjdXJzaW9uX2RlcHRoIDw9
IE1BWF9SRUNVUlNJT05fREVQVEgpCisJICBlcnIgPSBwYXJ0bWFwLT5pdGVyYXRlIChkc2ssIHBh
cnRfaXRlcmF0ZSwgY3R4KTsKKwllbHNlCisJICBlcnIgPSBncnViX2Vycm9yIChHUlVCX0VSUl9S
RUNVUlNJT05fREVQVEgsICJtYXhpbXVtIHJlY3Vyc2lvbiBkZXB0aCBleGNlZWRlZCIpOworCXJl
Y3Vyc2lvbl9kZXB0aC0tOwogCWlmIChlcnIpCiAJICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9O
RTsKIAlpZiAoY3R4LT5yZXQpCi0tIAoyLjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
