Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D5EB4C021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:02:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRv3-0008R3-BQ; Tue, 18 Feb 2025 13:02:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRv1-0008L1-Ic
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:03 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRuz-0004tZ-Lv
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:02:03 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMYp3013982
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=PppzUKEVt7iIboN8bz
 g9++lxjLb/ly7scEHHzIkCnAU=; b=TgGlOj7V7LCkB70mbkFJpxU5EHDIzKOn/I
 dB6YznO+A3RB8C2by19F0cJTJZtlnMNiV0xw5xOvyzUus6CP9cWZh0LaaU3HF/IV
 ZPAt2g6MD5ioRRjHYjMcWg7kTiM/854rcrjfE2WzGRfUI74H8TEl8wxOu0PXIw/j
 iD2FbWbLZCvvllUKAbfdFZ3W7avNOji8sDQrTFmDdlwmFjSQFtH3yrIcIw8tHIIq
 deXpdJu3/WPt70ib4RlXw8DLGACOQzN8IHoqTnzR/AOzxAke9Gu9rWgRWTifzjl1
 OxYqpUvf2MKtBKf99imxj1Hg4UIeS5HeYNcjCPuHcCl+dWvS6/Iw==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44thuaf5na-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:02:00 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHo78j004104
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:58 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2048.outbound.protection.outlook.com [104.47.55.48])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcfnr16-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:01:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GMhwCdhaHSjXod2hKohWtINbfPNL3VUQjWWyEqpwY6z7nxDaBJ8oRTT6O/pC48MQn6b0VBmSBUHStDxIWGkRdoTMN8+zElHjDVdeOOyfYEpdevbJ7yR0JHQefXBWziJF7Jr77NpCf+HZDMzhUybuzYXFPTzDp+jIQWUCEzJ/OtCFJDcH7L3cO8wZ1lbeZN6VwOYrJgWCsGI2KduSHLQrtMgrnH87kFh3E+ZvImyZ3NNWdBFCy8CgQcv98bb/YJJThz+ELJbBR1Gppq6Ht0Ttc9OCxZ1XDGMBtm86bwyidiIC07S/H6BAwYHJ37np/ZUnzBo8PWHcqG0fcQrDb+4YMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PppzUKEVt7iIboN8bzg9++lxjLb/ly7scEHHzIkCnAU=;
 b=KOWwsl2PIHHJeGZIhrfk8N/zNGnjMTz1DHw8oQIw6RAr/HjxRUylbIhb9r8ghEOUoiTkFWp1LFhqqG4IgvyljUSnsBexDiet6KEZjBJiWcsKkLdFnx/GhPpEEL+aBe/mPCLkiqJRKI735i7WMQwputH2IIqbhtTcl+txqF1aIo+E2HOchVJA2E0V3vNv6Qf0zpaV2HKjakX6wgS+1Yp7S+1VPYs6pBS7kSu042VntemD32Z0okwFbdoPxoaMmLvm0JkaI3tRpqNPgaGKPJhWat0Z36wbw4bCkqp4PS+/1DssZ+3+/K3dBXcO33RcKbSjpF8Xtcat5lPvhhB6zySEdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PppzUKEVt7iIboN8bzg9++lxjLb/ly7scEHHzIkCnAU=;
 b=mQu8mS2Uc/5O410ikfF1vp6GW4qbWJ19r7ODG8RlZfyBVzwcgdMt217Od8lDX1l7ojx7Iz6e2FSx8HaS8W5DI48HG/G1sOSQHhY1FA3jDysRuJqxBIAks1S5fiwi/vzHHfSJxamF2mK1b5gkDJyQ6W05USoSlrtyu3d9BiQ2EKY=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB6267.namprd10.prod.outlook.com (2603:10b6:208:3a1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:01:55 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:01:55 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 10/73] fs/jfs: Fix OOB read in jfs_getent()
Date: Tue, 18 Feb 2025 19:00:16 +0100
Message-Id: <20250218180119.16617-10-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0029.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::29) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB6267:EE_
X-MS-Office365-Filtering-Correlation-Id: 4d7ac4bf-3fca-4e8d-f4df-08dd5046545d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?/xNIfRFpVJUe93eAI6VlDS7MKDSYjIHfmv32jz2HUmxxzhSo6GqSQOyVGsNe?=
 =?us-ascii?Q?v6BPd+MaTj9YgDEeMG17Ny996ezrV/uFy1BI72alJ9/L3lhg6yqw30m5/fyw?=
 =?us-ascii?Q?FGZcyFqhtPCw5yyik/3yG8Y/x0P29LpXPyG+ajd6cAlSozUvrwRfIEw7G7yS?=
 =?us-ascii?Q?+S2JobDVk6Sj04vX5L9iEFyWQvcjYsLvhCfRHI445xxaLHIcuJpd8SbKCsNn?=
 =?us-ascii?Q?SOO3bVqruMu+f+7zwpbklg1ktLBKWopPj7jjIOgtMJ5cyXg6n+pk0ZDD4yT/?=
 =?us-ascii?Q?W0J8zj0pLGqxA4V38J1y+LJvQZZTguCU5+10nO8W5otHK73FdccJreokf5ad?=
 =?us-ascii?Q?JwHgW+FzWtWzIS8yjlb3r5tFvVYziqdIxCPz9z6lbLzCcjNI3i2VK2L1HDXC?=
 =?us-ascii?Q?bbf1a/kF9RAy+M2v9BKQBnZ2Tfq9xdyh7FT/NfVFSFkZC+nxhhBYGfF2Sc2S?=
 =?us-ascii?Q?HxQyqdAkSXACBuWF65slR934QB17CCDqYhOGxNbUn0KkPlTWAOu9k3LiGBf3?=
 =?us-ascii?Q?AfExK3xc+JvlZ0aa13GM/cHDgtHk+FxFyod6sn5gwQJx5UJhqXQfQ3e/71NE?=
 =?us-ascii?Q?6TyOb9IO/axk617TmzfIntUCfzOGKW1t+6AQctpSI4fqqWpWcvsXtisDJ6SZ?=
 =?us-ascii?Q?UYNjkMHZQQPUCRL3W//cnd5IlkGYu9ggHRW5LJsnU7k6ufe9UarjP1jTVF3L?=
 =?us-ascii?Q?B0dhEvmAX0iLXFg8ywqTWyfhlvhutrdGe4i9Gw85pO4OW5mRL40YQhyW1H0v?=
 =?us-ascii?Q?CDK5OrrlUOLu5ebXharzreq41bDIBQ2duI49oTbM0dVCf2R/oW1SFiVZETZ1?=
 =?us-ascii?Q?/vSn5Y9oRCCFMN7E7fvLkVKM4e+/7eSE01P6g6j9H9ETxeRGruNq+C7DJmfx?=
 =?us-ascii?Q?bUICdJpoOerswXO4Vq5BpBlS7QrBXqM84K3ZOhqS2IxmOtFLJp4tO0z16mqh?=
 =?us-ascii?Q?o+D67hwFzJlaxPjIyg0P+rafu7mjFUnclOQHF0IlKiQQTxKi29uOSGf75pDT?=
 =?us-ascii?Q?Jkcjy6oLQz+o2lbaY/tjzwnaPPspZIT+3Nf/ehXxShEjhAES1E8Rn4rfWWPJ?=
 =?us-ascii?Q?d+7xOou8H6+Nf9FX5vyQu2GIiE4L1t5HD/0rJC2eQ8yqLC1kLZymeP7jSyTe?=
 =?us-ascii?Q?+ziglLXLqF7IvH2r6+vfydPYpPIoFsGeys0UymGXmuD4fuYWmpu7mgrs7oid?=
 =?us-ascii?Q?QloNU5u4F4pxt2NXKRi8PDWFp9CWOKxzVQ/0kY6h+jsmOS8i1MCffbgaHe13?=
 =?us-ascii?Q?d6NfINbH2xKQwry1YgKn+rlW2XrjHMavoLJ1ljyGdDTSfWyo7uAl+FPW8A1B?=
 =?us-ascii?Q?ETc7WDqh79hZxi5SFs/42x2T?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?IfnMgocayM50FxtuZXSLBmZGoqgNR6AnLucQFj0Jau5GVt8IiatKFiplUAUy?=
 =?us-ascii?Q?Yw+J1Tv+W09TrmUU9c/KdinY0+xpCeNWIu/66LYT2zFACq4Ja1Z6DG0qX9DJ?=
 =?us-ascii?Q?RwN9Ze50FyThAYjnfUAAD7IqqXSADttnUP60x2gSxdKpwjz7LWAFNLthDwbj?=
 =?us-ascii?Q?VM3HfSkZyY/AsfhvWU1XDFNCXdwKm5jX4VfIEDmTpyrfsG+pQ/z4ZZ+H9aJA?=
 =?us-ascii?Q?1++zfJ+ABA2FiEYiIlbMHhAuZMkMYGjgqyzQMxjYWndjiW0Qvvh0sCaYpIV1?=
 =?us-ascii?Q?TynFjxSRefXC7VJERHzsgFIfDLoj4ClLx5abY0bsTZtY25XaBiHPhfpSPT9/?=
 =?us-ascii?Q?G0bbpXF/rYu49sTcG/kXhJa2NXQEBd/vii+gNKpaxNk7lkMMYbUoYqRN4Hob?=
 =?us-ascii?Q?mGWcj4vUeiu8AYXHXbxAY9+kVTMZLm1p5wFgqRE6iPAkxhmGTtowgD3DMPnu?=
 =?us-ascii?Q?katBr12wxwnH8K2u3ODjzKApaHCTe+xVLLnOHJltstvKlg10v1iORgLwQsAH?=
 =?us-ascii?Q?paw+qlDiR0Hjy1JDBPCJ1d4+8Vj6JgTFZs6wz1+DbFoLLZeATYl0pi89L2ZC?=
 =?us-ascii?Q?t6BL9hDludpS+QxbR8be2iVH+h9424TUOw34nD1q46hAEzhguOeysXhAYdS3?=
 =?us-ascii?Q?iKOgCReehgcjsupB+Dl+M0eN+xCaC7T9Kzhd9y45k32jjZpeORPFzB6HQRvp?=
 =?us-ascii?Q?VkdEvDVwAVzyN8YCzf0zf/5sNGpEL+CkidbyvMz5Ht/8ttD5sk97051BcvTp?=
 =?us-ascii?Q?Jj1iH6k3bXaYdczHYSKGcDGj/em82kygXlX3pkttvjacVP+WUttICdMgn87N?=
 =?us-ascii?Q?x3NLlc02CQAsXAAXp8N6TuMvH7ToyUYuY48m/fWvx03Ty+enicnGRD6Yt2EF?=
 =?us-ascii?Q?0gbEZ4RdfcLSIjKCS43DtPwNwMUt9rQkoff7pQEaJPxoitLFWM5I8c0iwlLX?=
 =?us-ascii?Q?VueXt8yJuL9vXi5fymR+RoFuj29omhZ1rDdh7yFhzOCNU+meWX43jWTP2s0w?=
 =?us-ascii?Q?uOk5q9RY9HpTbC1nGfX6qupa20Ges11YaHhpiqflLxZYA0ERQS8KfIzJ8+Gv?=
 =?us-ascii?Q?AZ2n+wtP2Ab58Psg4ZeK0H2jqkw5XZmTAfieWtVoXTbRXax2UXLFxRlna6n6?=
 =?us-ascii?Q?q6ZwzMF0akc1EUUZ5tylP8/NdBm7FcTQctJXT3iy9oGsQRQFfkmbYTumKCbu?=
 =?us-ascii?Q?mW1qyvkniYQH6ym5azjgX4o3RqKOxePXlTL8JtMGZR5iD92doesjMsCO8mE/?=
 =?us-ascii?Q?Zha6MfhJifXLuY9YwObneAgliLenVOG390uuz+qraMVudHJfYq611imZ5rdL?=
 =?us-ascii?Q?ZzPSnvM7Ksz6zZEDp0psNMkfCVh4hPjaNz80RxcMkwoH4d0Vul/nhg9x2m2m?=
 =?us-ascii?Q?2iTvlcT4EaTrwguUtlBBAGiEhcoCRX8clGiKlL1fikxfTPIJSWyiOZ8uJr+V?=
 =?us-ascii?Q?QdQQToAqljuQ3tYH9Qzr7BxzJsgcUg8LPmz91tAFCedwB6tpxfmqjgbTQT4U?=
 =?us-ascii?Q?fQvQ7hNmJWWt6Cghd6mfTq4Nbg6Zd3klLtUiMy6ohX7yvOTTiuaTwWH7ii2o?=
 =?us-ascii?Q?nwryv8H+nDiRdQHRJNieVG66vWWah1GN72El/0lSJwsPwKaYYeu8uJa6nuYf?=
 =?us-ascii?Q?Nw=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: RT7CSpUOrHJt2ZmG0XCJzWR1smYnCze5NXOtSCtJCT8DM5U6RWaRZZIFR7zpXoUT5T65tcirSBYuhAS136CbmjQdsyexyEhzvOxph53OQPSZsFU+SANgCBT6tTjP9V7h/BkVCHkLRWDgn1oqliFsaR2eiGEWX0ZxVAjmFJcoNLLArLkkLckdqNW6dL6Q6c6n1Fw2kGrvdtSMbXUZc/KlBpPFnhFlMnNuWcaIMECoMZPoZoSjI6eyv02+vpDgUi59BywEjCSaMXVtyUYROXjkbfF6uyl6x+zsOlzpAZ/qu2NxBGDZBaLR86baycJYuTctV3ean5NuEYekbeKWsgynUXYdSyyprlc79VDkEOnofrxJ4+3q/gBlvkFJAXhiPKUM7YACt6Ls1JSdflK40SKI+ydkB22y+nYOIpm1l+KfPxsFNo2HDcM8Nm0SA9Wn/cXriacaPdLDIzpjWu6vHGc2O02PDcpH4xgo+r8029OsdBViG6xelsUBIBNedtrGwwXgVSOSYBo0IFNfF/yyTpR3vx+zD5z1B+VDJQM27Y2ZUVAfsIqzT5aGzXkzYfgE3H2Vo7jAJHQxwsaLsiu26CTUu/QTuRtv8+t/fJ22pkBpwAs=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d7ac4bf-3fca-4e8d-f4df-08dd5046545d
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:01:55.2241 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FvDxWFJgQdx0UWWuXHf3nzcnVBGnhxrtXLCa40RyebOjc5AZAlXFtp3CwLPLn+Hj3UQa+jWjqp7Xiq2AjGzcSw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6267
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=965
 adultscore=0
 phishscore=0 spamscore=0 suspectscore=0 mlxscore=0 bulkscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: frz81QMy1PYpgyI_dBoPr5h4MJTnxm_j
X-Proofpoint-ORIG-GUID: frz81QMy1PYpgyI_dBoPr5h4MJTnxm_j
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpUaGUgSkZTIGZ1enpp
bmcgcmV2ZWFsZWQgYW4gT09CIHJlYWQgaW4gZ3J1Yl9qZnNfZ2V0ZW50KCkuIFRoZSBjcmFzaAp3
YXMgY2F1c2VkIGJ5IGFuIGludmFsaWQgbGVhZiBub2RlcyBjb3VudCwgZGlyby0+ZGlycGFnZS0+
aGVhZGVyLmNvdW50LAp3aGljaCB3YXMgbGFyZ2VyIHRoYW4gdGhlIG1heGltdW0gbnVtYmVyIG9m
IGxlYWYgbm9kZXMgYWxsb3dlZCBpbiBhbgppbm9kZS4gVGhpcyBmaXggaXMgdG8gZW5zdXJlIHRo
YXQgdGhlIGxlYWYgbm9kZXMgY291bnQgaXMgdmFsaWRhdGVkIGluCmdydWJfamZzX29wZW5kaXIo
KSBiZWZvcmUgY2FsbGluZyBncnViX2pmc19nZXRlbnQoKS4KCk9uIHRoZSBvY2Nhc2lvbiByZXBs
YWNlIGV4aXN0aW5nIHJhdyBudW1iZXJzIHdpdGggbmV3bHkgZGVmaW5lZCBjb25zdGFudC4KClNp
Z25lZC1vZmYtYnk6IExpZG9uZyBDaGVuIDxsaWRvbmcuY2hlbkBvcmFjbGUuY29tPgpSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KUmV2aWV3ZWQtYnk6
IEFsZWMgQnJvd24gPGFsZWMuci5icm93bkBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9mcy9q
ZnMuYyB8IDE3ICsrKysrKysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgMTUgaW5zZXJ0aW9u
cygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvamZzLmMgYi9n
cnViLWNvcmUvZnMvamZzLmMKaW5kZXggNjJlMjBlZjZmLi5lMmZlMjg1MGMgMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9mcy9qZnMuYworKysgYi9ncnViLWNvcmUvZnMvamZzLmMKQEAgLTQxLDYgKzQx
LDEyIEBAIEdSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsKIAogI2RlZmluZSBHUlVCX0pGU19U
UkVFX0xFQUYJMgogCisvKgorICogRGVmaW5lIG1heCBlbnRyaWVzIHN0b3JlZCBpbi1saW5lIGlu
IGFuIGlub2RlLgorICogaHR0cHM6Ly9qZnMuc291cmNlZm9yZ2UubmV0L3Byb2plY3QvcHViL2pm
c2xheW91dC5wZGYKKyAqLworI2RlZmluZSBHUlVCX0pGU19JTk9ERV9JTkxJTkVfRU5UUklFUwk4
CisKIHN0cnVjdCBncnViX2pmc19zYmxvY2sKIHsKICAgLyogVGhlIG1hZ2ljIGZvciBKRlMuICBJ
dCBzaG91bGQgY29udGFpbiB0aGUgc3RyaW5nICJKRlMxIi4gICovCkBAIC0yMDMsOSArMjA5LDkg
QEAgc3RydWN0IGdydWJfamZzX2lub2RlCiAJZ3J1Yl91aW50OF90IGZyZWVjbnQ7CiAJZ3J1Yl91
aW50OF90IGZyZWVsaXN0OwogCWdydWJfdWludDMyX3QgaWRvdGRvdDsKLQlncnViX3VpbnQ4X3Qg
c29ydGVkWzhdOworCWdydWJfdWludDhfdCBzb3J0ZWRbR1JVQl9KRlNfSU5PREVfSU5MSU5FX0VO
VFJJRVNdOwogICAgICAgfSBoZWFkZXI7Ci0gICAgICBzdHJ1Y3QgZ3J1Yl9qZnNfbGVhZl9kaXJl
bnQgZGlyZW50c1s4XTsKKyAgICAgIHN0cnVjdCBncnViX2pmc19sZWFmX2RpcmVudCBkaXJlbnRz
W0dSVUJfSkZTX0lOT0RFX0lOTElORV9FTlRSSUVTXTsKICAgICB9IEdSVUJfUEFDS0VEIGRpcjsK
ICAgICAvKiBGYXN0IHN5bWxpbmsuICAqLwogICAgIHN0cnVjdApAQCAtNDUzLDYgKzQ1OSwxMyBA
QCBncnViX2pmc19vcGVuZGlyIChzdHJ1Y3QgZ3J1Yl9qZnNfZGF0YSAqZGF0YSwgc3RydWN0IGdy
dWJfamZzX2lub2RlICppbm9kZSkKICAgLyogQ2hlY2sgaWYgdGhlIGVudGlyZSB0cmVlIGlzIGNv
bnRhaW5lZCB3aXRoaW4gdGhlIGlub2RlLiAgKi8KICAgaWYgKGlub2RlLT5maWxlLnRyZWUuZmxh
Z3MgJiBHUlVCX0pGU19UUkVFX0xFQUYpCiAgICAgeworICAgICAgaWYgKGlub2RlLT5kaXIuaGVh
ZGVyLmNvdW50ID4gR1JVQl9KRlNfSU5PREVfSU5MSU5FX0VOVFJJRVMpCisJeworCSAgZ3J1Yl9m
cmVlIChkaXJvKTsKKwkgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgTl8oImludmFsaWQg
SkZTIGlub2RlIikpOworCSAgcmV0dXJuIDA7CisJfQorCiAgICAgICBkaXJvLT5sZWFmID0gaW5v
ZGUtPmRpci5kaXJlbnRzOwogICAgICAgZGlyby0+bmV4dF9sZWFmID0gKHN0cnVjdCBncnViX2pm
c19sZWFmX25leHRfZGlyZW50ICopIGRlOwogICAgICAgZGlyby0+c29ydGVkID0gaW5vZGUtPmRp
ci5oZWFkZXIuc29ydGVkOwotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
