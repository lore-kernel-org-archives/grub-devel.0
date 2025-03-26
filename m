Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BBB8FC36008
	for <grub-devel@archiver.kernel.org>; Wed, 26 Mar 2025 16:16:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txTQo-0002su-Mu; Wed, 26 Mar 2025 12:16:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1txTQn-0002r2-BQ
 for grub-devel@gnu.org; Wed, 26 Mar 2025 12:16:41 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1txTQg-0003Bv-N3
 for grub-devel@gnu.org; Wed, 26 Mar 2025 12:16:41 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52QEg4Jt000902;
 Wed, 26 Mar 2025 16:16:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=6P6t+cxaspZ7P9aeWD
 ypNUG3Perh77j0E9rGYfqtKsM=; b=VV5imSl1nSI6tfFslM9eGxGXCnCChNhsPB
 OI0/8fnxXNMIloX59EhKvWenr+Ml5VKwQ6MAwDHHh8zEPbr25tRQKbDdgmh3+d/W
 KAXxow66PSPf0uSvZI5gGbK5IVfKcvY9iK6Y2pT5YNGcEnkdVIdBePTqyY7McgX9
 8+VNPbg4Ic6DwpkdwPPbI9cie/sW46YC8vB4Q7hbynQochuVrNHsRnqSCerItPlH
 Z2tl2pNypiug8Yzv6DLSLAoEAs5b7WvJvn0lfH5uFJjJojhn5Be9iaFlqWHG+hOq
 +QKYtz1Gce0duMYvG3OVhkDjnrQ+v1c1ahKkyPid+ay4PhPGIHHg==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45hn5m9xnv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Mar 2025 16:16:32 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52QGBr4B036488; Wed, 26 Mar 2025 16:16:31 GMT
Received: from nam02-bn1-obe.outbound.protection.outlook.com
 (mail-bn1nam02lp2044.outbound.protection.outlook.com [104.47.51.44])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 45jj5e3n1y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Mar 2025 16:16:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A5i/Taycmfe2DExKJldUqsLCYKz+0i4zk6dvZ2hH9n7NreUVS9M4bohNte3bClHJDZgX8bMpQxiepY8FG/b89kLuYQyT/2KItUVttrt/BR+1TsWKAXMu8ERyIQwb/eFE12tVFEoWMfWurdxwRUKWBClpeW4JybwqmyFpWwOAJPWBYWfpQ0n3MPAeHmfx1X/IHl3goAeOJfCiuD/zjn0tWYB2aKTeX39ykKKDPL7tXEwSwMXQoZVynzM42F/hyfgIKSt4w9ZQcu4Dn7sJUWHeaV4MkdISOKJ47RnzfaAyxYU/x86ovv1+AXoaESGoXGWgtvrc3L6YEsgKTMkuiw+NHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6P6t+cxaspZ7P9aeWDypNUG3Perh77j0E9rGYfqtKsM=;
 b=r2EN2+ur3Ow4wPcEOaCXEjQ/+xJWAevvlqJgwdaRcL/HDkAHI8RLOlH3c+TZmdazuRC/y1avexme4GXAxV34xXCw/UZh2g9gMeubjGJrft66xgipKFAQMAyCDwTkMm08BfTCLkBeQIG4254oEETgF8whtT02Q0UjuWiH2xtVEaLpJDQ7Wy6eZnUgk6JTqfXstZWfjEFfHZoA87vl4/Q4bkl1TQltPJ+f/TflWYSzpGEmlDSShGgt8w6ZzLf4t7o0ae4dPKW/2Osthw8C05yH4Cbdj4wzXUJtkAOAfsEe0rHWJHEZ/y17yJ3weKGWtqOsteGlshMArKCZpVb2H4Ae/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6P6t+cxaspZ7P9aeWDypNUG3Perh77j0E9rGYfqtKsM=;
 b=T2oFNz1YNOZkLA/zGyD5DFCB2xE/Ska/b6CfEK9SavSUpylHALo7C1Q/CFQSLvAJnxKN+r9zqMuR/M5HrF8Mlsti3PLen3laLTE5AappnufdE9ytS2xw+yzlj281+TZhpqVjJU6b3jyA0dJ7qAImcDq2+6ROiQ+Cem1UH1yECVc=
Received: from SJ0PR10MB4607.namprd10.prod.outlook.com (2603:10b6:a03:2dc::16)
 by DM4PR10MB6743.namprd10.prod.outlook.com (2603:10b6:8:10d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8534.44; Wed, 26 Mar
 2025 16:16:28 +0000
Received: from SJ0PR10MB4607.namprd10.prod.outlook.com
 ([fe80::5292:e8fc:8ded:6a4b]) by SJ0PR10MB4607.namprd10.prod.outlook.com
 ([fe80::5292:e8fc:8ded:6a4b%3]) with mapi id 15.20.8534.043; Wed, 26 Mar 2025
 16:16:28 +0000
Date: Wed, 26 Mar 2025 17:16:22 +0100
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v4 08/12] tests/tpm2_key_protector_test: Simplify the NV
 index mode test
Message-ID: <Z+QoVvMlh6vJXkb7@tomti.i.net-space.pl>
References: <20250321075908.10523-1-glin@suse.com>
 <20250321075908.10523-9-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20250321075908.10523-9-glin@suse.com>
X-ClientProxiedBy: FR5P281CA0028.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f1::10) To SJ0PR10MB4607.namprd10.prod.outlook.com
 (2603:10b6:a03:2dc::16)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR10MB4607:EE_|DM4PR10MB6743:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a8a1b14-7692-496e-73a0-08dd6c819010
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?OrzQKYnSXntd5OBTQGiWN5cYNEKe5wvTIpt4FcwvbShnurdYEBlUbrVEkFR6?=
 =?us-ascii?Q?oOG80sP6kB0ayAL/8maBFacqrdrWk+kLtIs5mY3FoT0S28I3SoIqBXUf8rUk?=
 =?us-ascii?Q?3s3NV0UTbJ3VWb2Y4d5MZktdA46HsrrnY6SBSO2Kho1bjAeQHnqYNVWFfozC?=
 =?us-ascii?Q?689AkI2kos2r6FlZPJleTdolnWsiwgjlzo2KQ3rnoUXNR+B2NwR5VHy4+wUT?=
 =?us-ascii?Q?nk7/B1F01Kn80dqdeNN0GjeRStjdqikzS6ehLH/XzJeDY0wHjRlSic3PcATO?=
 =?us-ascii?Q?Hxnu3IEIWJzF9UJX9WmuTUpA45t7CfWrt0fJGatsIPrEbKRSEZplp7S02hUA?=
 =?us-ascii?Q?Z2zc6Z5vGm/J3zBL3lAZOiKpgbhlO/h7+wJzEefMXX0RG1F1TXCKNVSX3gUx?=
 =?us-ascii?Q?zI0sDr0gd+Y6wPlxQwGSSzJlp2PffuL32qYW3GcReGcd1U2SyrrfdxH6dprg?=
 =?us-ascii?Q?y+sdRgI7ALwI5eZ1z2QF4vkcCMPrHX2tDMIjX8DWiL+BGFXrFTyNoCrz1ruc?=
 =?us-ascii?Q?SDBalm0xAmKUrEsQ9Mf2q+NH/hTZSOCcKa0VkyeXeV8EF0lCsdmHQeXE6sTG?=
 =?us-ascii?Q?0SXUZMzM3wRbC5qN4zHT3E3oaDktIl8prw0jtK43d/Kc5b4Xr9elCO0d7FSL?=
 =?us-ascii?Q?OHFYJ8JJSlOAr+qldqQ/6mlaDzrpaqAt4QFfv/XFMFxdIvLoyzROIJnjk67w?=
 =?us-ascii?Q?Kj09C4bZl0vm+vOEJKOt6bhpzJptrWWbNo3YVA8fCH/FrPdtcLYKaiCELa4S?=
 =?us-ascii?Q?BuLwKxaqbF7HDsHB4qcS2zULUJNTIrWClHEarmJ3IIc1JxmPvpLiSdk9MDLh?=
 =?us-ascii?Q?jC8oUeMB4pmfZTj69bGpNdbxXXnjDTvDfCYdl7eI51xSX1v9xxTi1WhuXnGV?=
 =?us-ascii?Q?1svqGIKYzx55xBxr4l7c7gO7vJV2NIC/wxcjMndgnXhP2d8b9SGEDa1qTSzo?=
 =?us-ascii?Q?B0jseVVJGuT9mMmiqQc15rtbC+Fn9x6dSDziCRWx1NncPLsw5hsTskbOLWff?=
 =?us-ascii?Q?xnwrGLU5F3FyEhzhB0RLdXGSpXIUnLQ8APu9HePJT2ywhmUQXmZazPy7PLPA?=
 =?us-ascii?Q?9hQF2sEQ7M2BVti/qgPfWy0wbKSY3Rw5aO+bTyZLJw6SmhCuWhm4Dq8DRDX2?=
 =?us-ascii?Q?Ue7llt3/SzMmsN87KMkcnaBwMzfE+Lxnb1J8wI9mvJn3G392l8MNS9zsxSny?=
 =?us-ascii?Q?7rw9wu/tF58K6oIbY0I8eQQgV5KQUdS4d0CRNgfogk6XnxKuaZ3m42JW9ctv?=
 =?us-ascii?Q?x4Wj0/uo9hFDPUfPUISUunEZ2FqsmQCkhaBeQBA0XpjRr3uYPR2fEBw0MBIZ?=
 =?us-ascii?Q?NsLHVP8XHAMqTNwiN4mJomiiJybmITIk5q0vwn0EAMqTaRl7URq0beUBNLfa?=
 =?us-ascii?Q?KTv097Ktos1ehUrCMLFFg5RRkeLn?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR10MB4607.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NutKvDqPwMS/c1jLP7guFZ5fEGHnxF7dG7llvnAdJqDLZotkIICkcH2hPN/I?=
 =?us-ascii?Q?M7Ljh9XfZVA9BCiKvYSO8OTLcP2w3/ujX6bUwzoMSCzs/HCBGoBTkKZjOK9w?=
 =?us-ascii?Q?ocHFDRohfz79cCNl1MPxJsuEHwN5RZIq/wuu5Vn97OI5enFrMAODHMap4Z/3?=
 =?us-ascii?Q?Hox9QEMWdHkziXuvdB4cB8aRGjW6/GFaAgDaMNOXGMolynVN8MP3uHqYF7dP?=
 =?us-ascii?Q?YxfMjUd6VTCG4oZV8HteIVDBLHNdUdhp3DxSq4YECW1LisHolxTNklgg6Bi3?=
 =?us-ascii?Q?x5xhIsUwPpKy8kPpM2D9CbrdfK71orDT+1NVk7NsppcxE3oENht1Cg5jaXJM?=
 =?us-ascii?Q?sZFuFXZ4+X3lLxN4xNHapr6yH1ablvHT54TAAvvYheXuJqxbgnhdq0ROO1LK?=
 =?us-ascii?Q?KROLC1WcXRhxjHcLcF5cLhy53dN+I5k8QqKt+31Gf+NdDapauuTfmD1tp948?=
 =?us-ascii?Q?j0YfY1Ue4C5iGeojRd9NKHWT7MLIzC9I4MzXd1r5w1EuuznM6h2s5eZfxdyz?=
 =?us-ascii?Q?Ybgoau/H1me8ZTsPsK99gEZPzfqvYFjewQsl1pfXdTe7ARJQJzDIvfzJBPBX?=
 =?us-ascii?Q?rac3WdTJeda7ZZAaZdtlzUUpJMGw4QDM5idIiTiqgl/5VC667NO9yu1odyvC?=
 =?us-ascii?Q?bJgK3eOXT+JpumZHOAe1d6OgwlfHhBN8LzKJgf3RJIznkaa8iHVNsGgeXtzJ?=
 =?us-ascii?Q?coHE34WpMS2FzxwW++3idzYqiqx1fqC6r9+kQBf+p3a3wXv12WYNvCTFCB1E?=
 =?us-ascii?Q?WADcqDa+GVCqc5fNogTYYrAi6sbVawCjtEPV3UHECzRM55OhbSUREIELEQrj?=
 =?us-ascii?Q?M01KaStaI2e7K/7FNyDgG3JsHT6antsge9SLutr/D7JzBHQIixZyWX12mtoG?=
 =?us-ascii?Q?z38joOvynupqfINTtf0K7Fvz9tOyvLSApn2poVNUndloyv1cJH+HMVHYdBqR?=
 =?us-ascii?Q?9b+MQ2SHb/hCnD4mc94ZEnTt8tTUUlDPvsCDZP44zYA7TaNX16TePHlujFpU?=
 =?us-ascii?Q?J+n5Tz55lqvhDgFhTI671wJh2AtN//ZZHRmwe5G+rJBP2udFBV9JNoGLqGXe?=
 =?us-ascii?Q?9zKuSa/GyxpR0VRMUqZbM8VWdncCzZwcj4vt4AMiG/J3VYVrPf+sJHkWhzbH?=
 =?us-ascii?Q?DKNPIHQGWb6fW8mUN72EPXaXNLjAsq+JLSg/0qnwVz8VgbGw+V9cX/Ehfgl2?=
 =?us-ascii?Q?/Y4EjVymGrufL+TgDeznntZbsr5Zp7TIhZaYqILVBH3krOtVNWG+XGaQ/mDS?=
 =?us-ascii?Q?qhZc2hzrNtSFpLVRXzf/nEbpluz2p/hok4LD7js5O9VfSKk4fET//Z1gw3bX?=
 =?us-ascii?Q?JMFVAI2e0ooD3losavFOq//DJH/wedG60BTqA4nQzG9OIDRL32+MFL3qCXzl?=
 =?us-ascii?Q?FPQyIRNVUM7xIJE5BJq6VzonEENIx55t86KfPy2eyUy91E4rfKlXw+5HdhBk?=
 =?us-ascii?Q?ZhqugGtkVD7idI+OHeNmFp/gle8ZkPvBq7k8Fbcq0Lj37GQp6Jg1+cycrfP1?=
 =?us-ascii?Q?NqRRXV0js57ZRU+E3aC7wXvl/bQKZwUwMZvWPJX2yE9WrwQQSla35Xrw7axB?=
 =?us-ascii?Q?eHc9oX9Akt+TBr7LYEgksj4NkVKvYDA4EeYlucVH?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: +lK+YI7yzwxaVEk78oTyu9JWWxXIGK4dNz74c9WmiHqXLVLHzEGba9hK2afwwp26FMtJWmka49NmP/UwX3i1eufnwV2PWYYP/MoabI3yIfijPvKWLRn/kgPIzdMM379FZsVtOPF4jeDh9qRHOlhKkZZauabSglvnaWJlPsfgKanUZMXpiC/sM+/ZSUdFWY2CKpjd8kAIoExYMEhHyjQLZF7j0SHNl5i9QLBt5mmcvSYH7EBr9O1U7N91ttI5nvX7ZnAYb0IKXY3ZAVJv3wiCFVS5afhJLw9q6nVf1+shXqk/ZOgyZDUvXnebwJhStT58CiOBKeZZL5FHwx/qZOtmP5ib/R9Gqu/TZJhi6kI5RgE2/y8r2V6jVd8lyqw04hNvLOBrJvWX1kPUuyaaltmmKYV1Yri4M2l/bjsbUGPavcld3fSfOLjbAsmjlTSYW7M/WHNLQRRD5Li3SV2OXXeiu4IrGvTDCJB/rH5MpnAxTirUwv2ueUCkhpaTXw2gof+LyANSZ5nmwKAf5L9Rmnm1w0zRU9E9oq3GcTrZ9lyif4+a8rDgeH0IhTErW8ZFK0KFVtISA3ncbP7bR7ixhwVqFKfTi0TjsyKQHCK4TiD9Z8A=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a8a1b14-7692-496e-73a0-08dd6c819010
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB4607.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Mar 2025 16:16:28.1118 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: syv2CMzRFkn5K9sBzVHmBdDEpikvbQ8m9jfjdjA3BBgrtJXlHuRAJoswkPqZ7ej0GbQ6lfsDbRitpcpPOBxpPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6743
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-26_08,2025-03-26_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 bulkscore=0
 malwarescore=0 mlxlogscore=999 suspectscore=0 adultscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2503260099
X-Proofpoint-GUID: OHtMoSGZqvR8Ipcjsf0tJcH2ykzCWPyY
X-Proofpoint-ORIG-GUID: OHtMoSGZqvR8Ipcjsf0tJcH2ykzCWPyY
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 jejb@linux.ibm.com, Glenn Washburn <development@efficientek.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBNYXIgMjEsIDIwMjUgYXQgMDM6NTk6MDRQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gU2luY2UgJ2dydWItcHJvdGVjdCcgYWxyZWFkeSBzdXBwb3J0cyBOViBpbmRleCBtb2RlLCB0
cG0yX3NlYWxfbnYoKSBpcwo+IHJlcGxhY2VkIHdpdGggb25lICdncnViLXByb3RlY3QnIGNvbW1h
bmQgdG8gc2ltcGxpZnkgdGhlIHRlc3Qgc2NyaXB0Lgo+Cj4gJ3RwbTJfZXZpY3Rjb250cm9sJyBp
cyBhbHNvIHJlcGxhY2VkIHdpdGggJ2dydWItcHJvdGVjdCAtLXRwbTItZXZpY3QnLgo+Cj4gU2ln
bmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVs
IEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
