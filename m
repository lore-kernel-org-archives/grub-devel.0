Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 19284C3DA6D
	for <grub-devel@archiver.kernel.org>; Tue, 20 May 2025 16:11:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHPYI-0003M6-VS; Tue, 20 May 2025 12:10:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uHPYC-0003Li-QV
 for grub-devel@gnu.org; Tue, 20 May 2025 12:10:46 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uHPY9-00070C-JM
 for grub-devel@gnu.org; Tue, 20 May 2025 12:10:43 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 54KEOFuk019592;
 Tue, 20 May 2025 16:10:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=mHbvrXgSkoH2LMkQLL
 wVkBhLBQEtNNk0v56dFihMB2A=; b=QTMWZ97ji5o24avXCbD9hV7j+k7pESG0bU
 bndEVOHfWh2yPCDxsXIIi1BElV2zLkO+lL4QiziQTOcs5Qip6dWI8G/52EHv5NEM
 KFB3kARn7CiZnmFb+mcoSfBFAiWvrkcW5NOE5xDx/M1hFLjFACpUBTIo8gj9b33u
 19aNLY7W39NBm14k06WXMfmN2SqpnXaeIlGKeX2ewIbtFCqjfJErp0uC2SyV185V
 BV4mhvjo2wYn5grVMqKYG9DEpRnb+MnudulpG4jL1wEIK3z5mXxCjeCl6+/NsPtd
 sbaLmYCW1wnnX10bdjJUMrPX5OFnMqaPZaLiohoe9VrLHWsQuyJw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46rufdra0b-15
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 May 2025 16:10:38 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 54KFToq3028950; Tue, 20 May 2025 15:53:24 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2040.outbound.protection.outlook.com [104.47.70.40])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 46pgw86syj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 May 2025 15:53:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mzLhTB0p757YzExLK1sTNDe2f7ZWTaG6/za9tnTKJORWGHbfx0C7BHfKm/gEnmmXn/AvuRf8aBW3sD29p+5v/GNCfJLco8KkDDdf2d9lIQQqSAaIZ/YPK8fWYA6xaSEqgieHwNS7jA2N1JHww0KByd98TXhfvqbFrrH+J/d0lXepvEk9oHbjvQWudkEq8Yxoaoh3MmdVbUhx1kS4TfAUbmho2IbFfkFJZd3qtjzq4FJqQFksxc0Eb2Fk4XiOpc5GHsHfg/Ouk2HSganatwHoYgMd1mo3Akg1dzV7t77xi3OIVFbsRdxn7Fk7moF1uDniw43vqTDAPM7RscAeqrjpsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mHbvrXgSkoH2LMkQLLwVkBhLBQEtNNk0v56dFihMB2A=;
 b=Al5J8OFfuFpa2/ME+tlYl/L0pVenlMRwY2dzsbalpp4PNbczV+7fwuMD7qmHO1mdx7sNqXD5YwDAfPgqLkxCz+q+AaP1Guke/9eWnMSiVeRVw86Vczp/NGmsN5erfIsJ3EOdcBIxKkkqA2/Hcc511FKwE7xwKGux3LcK65pZpgFfebLeDh5VXctwIhoneNUF5wUCGYzUN7692CoTAs/7oAm0Lm66UH767lCCwhbU4ldGaTft6tzfzryo1LF72qIwZhEBl59Sq4kXEKUCnsvl+qxJN0K27lNiPXvcLUE16CvLXrWRXyPp4/z4a9bAjIoK7XrxXYsJvd2CGM0SYk81zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mHbvrXgSkoH2LMkQLLwVkBhLBQEtNNk0v56dFihMB2A=;
 b=XKQ3H2ALMe46PUMMBnXeNIgP9PCR4KZVWWpBbHOUMkXGS/nzqyDOPF/K9wisROWsPlZSs6aaUo0VmPLd60sQSYQlyMIycV1wbrwnEaPeBxD+LoE3XtKHtAcWwxHBlz2BrIexa8fQrfyoT7+i72VIUrHYbsMu0hw50tQwOaGCCCg=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CY8PR10MB6563.namprd10.prod.outlook.com (2603:10b6:930:59::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8722.28; Tue, 20 May
 2025 15:53:22 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.8746.030; Tue, 20 May 2025
 15:53:22 +0000
Date: Tue, 20 May 2025 17:53:15 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v2 3/4] fs/fshelp: Avoid possible NULL pointer deference
Message-ID: <aCyla0N/MvwSLT1i@tomti.i.net-space.pl>
References: <20250520020318.24602-1-adhamilt@gmail.com>
 <20250520020318.24602-4-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250520020318.24602-4-adhamilt@gmail.com>
X-ClientProxiedBy: FR0P281CA0239.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b2::10) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CY8PR10MB6563:EE_
X-MS-Office365-Filtering-Correlation-Id: 4137be7d-c6b5-486b-5506-08dd97b67291
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?D48+gvcS7vTTDhLLrSRS0CB1Ls64LXlTf0R5jFy922WgXYPrFedpUTrDP9Z8?=
 =?us-ascii?Q?pnc5qVtygC2AYdyL9g3xdTs7+vqc48BChw6ELPVJE6qSBiEo4wpiGVUNFwvd?=
 =?us-ascii?Q?Nj+eHFCxR/Qsjgx5RY9EU3UOXlm7L/xrhJew34LTCWvUY5UjYYJ6ho6TTsuQ?=
 =?us-ascii?Q?QacucxM4/xrhgM2cL62Pojva/PlGZGI30/DDkwkiYFjYwFSYdLglQ+s52niE?=
 =?us-ascii?Q?pgKYxWcs7L05CnyvRzPTbmt5J21Ydv1iPZZNqtYLDzItOpH6vaDlsolfYAUP?=
 =?us-ascii?Q?b8SESNBx94qqI8plbPqWDOCAnXO6XMQ3ZpJIrT5WGhMr/gUDGxMOF1hBL7jR?=
 =?us-ascii?Q?ah2xBV24hRDdNApx2dh0L77vS8QGURP+lLK0+xScjI+9lLGiLUSIvj1S9kS4?=
 =?us-ascii?Q?BrYSFyCJVC4LRydbGLnTTpIv1fjihmLzEHIN1/+PeLkVB42OvKKJJElDycwD?=
 =?us-ascii?Q?rhJHRue2n57jovrUqFTzt8fajP68c+3SlHyCBQGeJKcW10pD2vQTMdjF9vZi?=
 =?us-ascii?Q?vq5Qkgc8ZdBgQdnUxhmupmkNiONfmMGPInPoQ9cf5PAV1bSBSg+LnO9Gfxip?=
 =?us-ascii?Q?BcpnBzCH1ir1Mq/ZBgG1B5KLBWga5C1nKKVijyN476N+nvLWllfMD4Z4DoHI?=
 =?us-ascii?Q?JT5jA1zkR65bwfJFp0xUz4W9itNwzFxatWo/jZ4mw/Kz4owG9/JnFbsMAoXq?=
 =?us-ascii?Q?4OtIePMBDhKVJAyDeBxB5WzpcGjCSfWK2E933GqeuEWHrTcIGEjHmPesleG/?=
 =?us-ascii?Q?+9MndDai4xJOkPNKrGFDEdA+cv66zfOzC6hPa4ZREONyKeNpFNtUxeuWJyM4?=
 =?us-ascii?Q?PIh5/6IJ5zHGyfhkxtTkYjCgWhwgIZVn1tS29P+UMEunQyhuT4ZhDQ9Qk/Lj?=
 =?us-ascii?Q?P6/kD57aUy64UAPl7tTCaiVaexcOFC6TRKYUc5QTZn6RCObpcgcXUrb3zyPd?=
 =?us-ascii?Q?ZhHoiej1VvjcHMuDBNP5FZDv7aFM3VjMP16chttr1VS7PtB8+GhSFgek4jMt?=
 =?us-ascii?Q?tvIe4QIib+6JBO1gSMmw2DRJlvmhP33Ao/+L2Rgle++nEFpL6+PuKgyl+cHh?=
 =?us-ascii?Q?BId6XuFBAMN5ZA2G7M3tTrf7bGrZedEWFP4Jdf02BewXzMCRiHWiXbDiFkY1?=
 =?us-ascii?Q?rNyv98J2V6xgMEtvGEy9ne15GcGPBWFyMwSDuhlvosSZy+Lu5IulRXHRLrl0?=
 =?us-ascii?Q?0ztUXYyb11vWA/454CR7c0m26Z8xT4yoJoD2y+R2wFFZh2EtIQ7UlC2TtUKu?=
 =?us-ascii?Q?0a+cmLlVkVknBrinugK3GdgPkRO6nD2Kaw1eKOaI/hY+1tIChQ1PT6EdLeh8?=
 =?us-ascii?Q?/aPoXvClJDihEvU8smQXLyp2kbC1G3GIEzkFYQGhSNSNpL0fGML39Abedi1g?=
 =?us-ascii?Q?J+oFWy9tuw+U0QOJ6Flw7sCjc+6hvz52+QrNSnM9Pu7YTKjl/EUmNw0NjtPn?=
 =?us-ascii?Q?o2OOOHFP5Ts=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RwXF6i5K3z7F1iyPNqcM4UP1DIGjpQQQV0SGGBXYwrwGyxAZrtfSP8RYESGq?=
 =?us-ascii?Q?j2E6U0KciBMCyFEe8YeCPrN6Nkt8ho3jwan1HT9dkzBPzBG2mTY5RzRxs4Ay?=
 =?us-ascii?Q?iVdMx7X77wpDXaVlb5kaZ0s7BGTNzErHnrmBGjXY101PixgZxXmYqFX1PLhr?=
 =?us-ascii?Q?8omRpQFMM9uxfNjVREMhy5onqpPXosXiOMruF3KnhbYh9Mvkhu0yT/NMxU60?=
 =?us-ascii?Q?W22TS9IWpSUp5vo+x/fEJSNtDgkBxlZb4ZFib/UScwK86M3tRfFi8mHKh+oU?=
 =?us-ascii?Q?cpHgYUyRxG3C3ZXgfKmX62tbbWdog+ox8E2tArE413Jzm5CtnKiLNLe6m5rW?=
 =?us-ascii?Q?FlyCXfNjUbITSUSv4Lqpz3BNcvbg6cJbcouDTFKkhmnFneOePTNR+COc0dca?=
 =?us-ascii?Q?S5DRe390ph8AJFPg7EEfr7ds5BWQ+CWMne1w79bT/emvPsgyqs0D4t65GZPz?=
 =?us-ascii?Q?a+Bhq13YuIv6tI2ICyotQFwUjxjyb5itgzUkBBwqX7kVpBeCU94DP2kAVIA2?=
 =?us-ascii?Q?Am8ixiCRUyHRuinJ2DTPAHzS4m5YYc6MXu69B9u2Yop9r30Pc2PYbLsYLYVl?=
 =?us-ascii?Q?6VWOM2NvK1m71NE1vy44cDMGEUF8SWD1oo0qoWDH6UsqaMXEhhINuejacou7?=
 =?us-ascii?Q?vP5BvkbmCEp6JWVa9tKDFqmo1aPn1fbGzzFpteuwZdviMDSt3Dzlr3WAa0jX?=
 =?us-ascii?Q?UhZd2cHD5LC43ozHp7MbkZsB7dE+dM2SEnXrzxZix70sLPkx2ccJH3HFyBrp?=
 =?us-ascii?Q?MPxRNvRhunyvIWTyx0MPhcC54ctKgvx04KJ0A7CADA2ILmgIS8n2kQ2imy01?=
 =?us-ascii?Q?+p+aasHy9v3CIjtyj2QNrhZ76JFd1GiAoLQv/liozzDCx1mNUJukdN2fmumh?=
 =?us-ascii?Q?xQki80pWkwJK87wa5U+1q71v8O/QAMgslnoaiZTWOhw+TStire2oeKM1j9F7?=
 =?us-ascii?Q?TPm+rkpmiqu3neJxCQZwMWBiAp4s/F7s7Z10GKz3mT5g3Y8oW4eV+ZbpufMY?=
 =?us-ascii?Q?6IgXlqDecVm/qbtInzgCxQmQ/ZAAJGwsQpuNyGUBJ7hXMjDRaPQ4Xpdzy96S?=
 =?us-ascii?Q?VvnVsT6Bjij96PJYNGFA5pyqP2aAOnINTrRPoUF0JXcGEh+0Ge6WgC4J9Q8M?=
 =?us-ascii?Q?TwwiT//pNw9liE1J+D8I1t0vDL7fFKXteWsgbk2+7/8NIeE+Z2k4qxE6wiMe?=
 =?us-ascii?Q?NoLVrctt/Z1WDyeWoePurjKUdQLoFL5g4q+9Wy5YzgHMCp2CcOakT7yUF7vE?=
 =?us-ascii?Q?J5xqhKhDjoQzUqRVd6V+KQZXrK/0jSfuwQD+99k8NQw4GWZJsFjQKcIRYof+?=
 =?us-ascii?Q?Tw0xWlpgrop0PKU7qTGJIsTsrw+498xV1cWwUjMh7eJ+f3mys4LDFtBH1bEp?=
 =?us-ascii?Q?HXRWqsbniL/FO2n79c6Snj/fwReYsZpAOTDbgtGxwI+nAzHdCJioYZgl8Fmc?=
 =?us-ascii?Q?tQYWhjs4I1Z2/jqoT3d00wPWqTbb3HjIQfqXUBwr40zs590X8013c+6GQQgZ?=
 =?us-ascii?Q?ZUQ8vsCh0DNufm0anY4IqBfDdIJ2drMZllwhjM9QaUbr4GutR4fmsFVihlY+?=
 =?us-ascii?Q?jz3lcFkZYbdfFWeOCz1AAwjZRYm7fX9xK+71jhKJ?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: f9z0X7QaGYipCwNxrXCn7z8qZc/Fiou1CqJAv5PrVgKxuA9bAQw1R3ZaF0eQxceLR6WOOinqtvtwvxF8fbub9lRZiLpV6+IAuL0WlnoBBVJ1CHWH2u/kNh8bHdoFDoEOrogVIZ+HmDpUIU4GcS9kQN7SgdPJVwWbVq+TTFiQNTHYujR1Dk8jlxY6MWmroQ/aAAJoKngHOlNYABVzbwF8HudjCxhCiqABLjQfiHQ+fXmFKX91s2cmBoVzssSJ1Ml67QQgQPOeW+f3Sh6EYGu8Xvv6E1PyvbOnx4LmX9ImuUMMNUOAhwBi1Yc0xLIc9yInWVQX8LDsCdPmO5kbAkc7TxHvkLttpWGh3xINE82tlHmheMLKSQrZ2FHhYSE0NcY+69+LDXsd20BjTIuLWWZ+BmaUuRZMz4f3JCmSo+oP28OgHAvPYnh8zaNOMI5/8SrAEy+7oJJ7y0DWWh40wza7j8mdOgyUWjex9/VuQXVgwDwfoFunLrbQppa60aMvGo5+/PivgMWxBjhyJWlpZvCpAoJQ/auvsrylHmRanJtmSuAJABvpco0tTm+UR0byCIKG6QkJ5sM4A7qBVaz3rKcndlJttUwTop6NSbGR7xYpN2E=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4137be7d-c6b5-486b-5506-08dd97b67291
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 May 2025 15:53:21.9397 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vRc1Gwl5jAt70st0q4G8Ivni7zmwlK27bK6jYhItVZvYvbiyTh0hJqCA2KmuPBcW8BdrGN554Cly1VjCB2H2CQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6563
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-20_06,2025-05-20_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 mlxscore=0 adultscore=0
 phishscore=0 malwarescore=0 suspectscore=0 spamscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505070000
 definitions=main-2505200130
X-Proofpoint-GUID: dgqvno6U4aSomrHuVm9LmXVIvLl1tJ5Z
X-Proofpoint-ORIG-GUID: dgqvno6U4aSomrHuVm9LmXVIvLl1tJ5Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTIwMDEzMyBTYWx0ZWRfX/YVKJxHfUl7o
 5e8q/fJAaQ+oPbFeOLnC1K+DK7Blb1VXRV78+QMhZp+Z4C5flzLAeQbGNZ6+f28IbyRzw23fwNO
 kmGej0uhOm/yjU3uwWwAJjh/EXJU86xK3BK4enp+UsBs9jCIHt2EflOrOxNvjfJWKGw1wEaZT+x
 AGRJ2wxq3QTtpGeX6XsX+wg6NzjqzfOt6zc3fpflZ2w90djWmCBMjwQhcd5twQGmoOPBhtpouXB
 UZdWc3Agyl2dy1r+BA7RAQDFg/Xl6AZnEfFj1OHYrRCElhEHi36BbQXOdHjG4pv+iyyWW2hVQEx
 i4UTO+P1gJZ01uC2EqJkpJVR4N17L+LLUKGN/g2WEZ5/52HvppC2mN79bdHQUxn0pu2Nk58XpH+
 AvQYdS46MF0UWqverhX+LWM4lCpejr1HJ1sjY0adKlt66SpN3gvFZZEb/a2kV5cllCYl5ytn
X-Authority-Analysis: v=2.4 cv=c/SrQQ9l c=1 sm=1 tr=0 ts=682ca97e b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=dt9VzEwgFbYA:10 a=GoEa3M9JfhUA:10
 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8 a=dRY8G0raBdpM2XA3Q2EA:9 a=CjuIK1q_8ugA:10
 a=zZCYzV9kfG8A:10
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
 phcoder@gmail.com, development@efficientek.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBNYXkgMTksIDIwMjUgYXQgMDk6MDM6MTdQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEF2b2lkIGF0dGVtcHRpbmcgdG8gZGVmZXJlcmVuY2UgYSBOVUxMIHBvaW50ZXIg
dG8gY2FsbCByZWFkX3N5bWxpbmsgd2hlbgo+IHRoZSBnaXZlbiBmaWxlc3lzdGVtIGRvZXMgbm90
IHByb3ZpZGUgYSByZWFkX3N5bWxpbmsgZnVuY3Rpb24uIFRoaXMgY291bGQKPiBiZSB0cmlnZ2Vy
ZWQgaWYgdGhlIGNhbGxpbmcgZmlsZXN5c3RlbSBoYWQgYSBmaWxlIG1hcmtlZCBhcyBhIHN5bWxp
bmsuCj4gVGhpcyBhcHBlYXJzIHBvc3NpYmxlIGZvciBIRlMgYW5kIHdhcyBvYnNlcnZlZCBkdXJp
bmcgZnV6emluZyBvZiBOVEZTLgo+Cj4gU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxh
ZGhhbWlsdEBnbWFpbC5jb20+Cj4gUmV2aWV3ZWQtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBo
Y29kZXJAZ21haWwuY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVy
QG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
