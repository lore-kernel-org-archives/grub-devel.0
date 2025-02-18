Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 678A0C021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:05:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxg-00019E-MW; Tue, 18 Feb 2025 13:04:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxd-0000r5-Bf
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:45 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxY-0005TN-1W
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:45 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMZtG031371
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=/KJGCdnAGv+5/WLCNx
 iR3IazGYzd8ZxJLMeufiUMEF8=; b=a5FlLLLW/RUMYQvd5lzOeHsq9YEiEqZRIM
 whTXYvvBDEmboDlRgUqNDPLnxtplIzdRcSpl+kbOMqvp3VBAQt8UMmiSpnBwd2Pl
 CSkJl/f9jm+yQ9nJ0D036G4ZWD6yUHPeujlNmOv9f26ayPSzJNULb+7qzCAVHsqn
 HPk9aMUskaw6kdYOibmeqQlYUo7HDeTEiIsB4JwoGasZsyUUbDdjyRGulpozd/vD
 UYtZxJCYwmODjWWs3kjwfhnJPXlDN1X4BgiFlM4ODogu5lPwgzmDgi7viLwRiw/4
 e1cKcnHVzhKQV1ltqBgOLq6LF2tMUlRbbNsoZq8X1kzLLf8RiqMg==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tqxh6usg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:28 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHB1fa005326
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:27 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2177.outbound.protection.outlook.com [104.47.55.177])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc94dbj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GjMikAX2uAT2Piofnryd9WRmUQdyzyh40qvlqE5XSEfrZGTSN0WUYE+WLssw691ocAamLw41zQfRkyQLbqmJjeaiBmvCfosmgNQ8fafZWqG9LwYPAp6kH9uPBa8tXeUgV1JfJGfgdMpYwbjmnpqaXqHQv09rtRYUGsgk2nmyOUWbl/LH1IVrvyINlObomVP4wMdYsUlEVCMNE0HxAEzlkuDe7CN0pIfDwC+ThWG0/A8hC/4nQ1mVSxTc4Ou+E4e3vl0djY0aX/KNPcKm4kh3MzdoUYEksTw6ct3dacOYAB3F4hmYUo4ERh1HwU1Xk1N+aBzgch9l+xJbIxYcKLFW4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/KJGCdnAGv+5/WLCNxiR3IazGYzd8ZxJLMeufiUMEF8=;
 b=FdmOg1adwFvg+thVV6/8cGkscljZEXSvSn69E6pP8KaldT1GovUFgNxlr1jYU9sM63nhvfsrGwOIVv/sbm86JJqymJAjaFIxsB9LHTgy7aIf/+V2Tb2iXWMDwctbf9JwQ7xf/Dz772xyruTxhFhs552N7brC/Zb1YHAJc7D//hegVYUHJuuCHbrOHJhtmfFJbMuPXQgAlWEstM1n8AqewwZruTi5tYeeNevtPEmqOt5qr+Fbt+NdVtME/zBvWTlglhY4CWgYrRelqYZimI15eU3vsClsgOM8DqG8g6CpA0rV3VBkkCvJBIGsHt9EhEck1sTuCABslO6cxboxBE8KdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/KJGCdnAGv+5/WLCNxiR3IazGYzd8ZxJLMeufiUMEF8=;
 b=JWEdauQ+rvO2Aqz4OAL0q4GTZi6dJOucJ4ymhLqb3NAIau/rBvP0Ad7QDvxM7IJzEn0QY1URNwlg3mmk/aT8X4Ict8k9UcyrjN8ByDXIZpVB8PM0lrSj2idaedWbq6aVu4nhawwBzftkjvGduNfxcvPOD4EQlIiHancsRonYh1w=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB5845.namprd10.prod.outlook.com (2603:10b6:510:14b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:04:25 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:04:25 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 55/73] fs: Prevent overflows when allocating memory
 for arrays
Date: Tue, 18 Feb 2025 19:01:01 +0100
Message-Id: <20250218180119.16617-55-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0017.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::17) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB5845:EE_
X-MS-Office365-Filtering-Correlation-Id: b12deee5-99f0-4320-f3f8-08dd5046adfa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?gnQREOiZatik8AJxu9yeVtjvx5Rpgq38rF//4jqZ2GaEnrTvHrOvDpA0kY9M?=
 =?us-ascii?Q?TSnf9CJ551wpBp6J+8r4g0gwfuO/wJGb+Y52rjEzDw8QWzrNt1se3i6EHxne?=
 =?us-ascii?Q?3TyEyXlOuZ6JxLU1+mcgwy865CwQ05GnErE2lPEsrJlcAEcWZmJK4nAJKg0b?=
 =?us-ascii?Q?UcA29YuSai5jKPl0oW6EJTuiJd5wVVGA5PUk6FIq9VanZWD38/LnEl7oi2Y3?=
 =?us-ascii?Q?+c/0fGXtLvRP3SswISt8WXN5iay88gaUFPVVTdUmJkFcJLTrr+Re+pJWPuzG?=
 =?us-ascii?Q?FswOirKnMhxWXm4hy7kYCDCtPt357QtqXHYOYRvM81atGKqQp4E1HugpiVdt?=
 =?us-ascii?Q?aEv0lZ+GHapBA7UjhVXQPTYJPP6c3wojtDH5JZ6oExpcn+xy+vrlFWXoC/vd?=
 =?us-ascii?Q?IUHfHCpgPn0ldTPiFC09oZmdLPUhS4guJSDVn+hiACy5wp+Nul4Q19dtsrQe?=
 =?us-ascii?Q?A+0dCqdmva+lJIXkqkPg07b+CNuJ/q1xtb+Co+vRewLupXDDIg+hfYgHPgyW?=
 =?us-ascii?Q?XcFoWKBWAATgYLe1j5RPpS0uj4tnwNun9Y0dbgo4yuz18w8dKSvAIT7e+O7y?=
 =?us-ascii?Q?tQV3NleJM+r05DuIjZjW65ydvzEhv2bJOp0ZVJOboJPRpRj3LkencjSKQRQJ?=
 =?us-ascii?Q?vHhQNqjod9vrlr30Zumz7EM8FMvbnuwfC1Fxb851tDtkPU8ATf1t/85ZzZGl?=
 =?us-ascii?Q?AcZriOgTN3OQEohCy0FyaR4f7ZL3YraMIOL2NGkL2wHhu9wlUG7pp9dJ+0n2?=
 =?us-ascii?Q?1ty0Q8EV0vZh4IUiNcUUpAH2k1Kebn1Oh6kbbO2kvjLnoQS8i4TC/wjyWWJ/?=
 =?us-ascii?Q?ZUcVl3leldrzoPUqG+3feZBDg3xA2MGyr4taT7VsCWC3JI4sPjjbTlgCMT7G?=
 =?us-ascii?Q?Agrn7YInU8pWEtZ7J10JgJG2AKvRqsgV2HHxuKOiK8/94nDVL+dKlOZ2Yj+o?=
 =?us-ascii?Q?iNQ9M3fF7uDIt2iluTRldh4iYkQ1dL5Of11EX/Hv5k0BiXfC2lj9566erRb8?=
 =?us-ascii?Q?XVxfJgbDJ9FTOi8n6UPhdaIXpUt8zezprmqf/Z8koRPLLtmEiIGdZdby85Ed?=
 =?us-ascii?Q?qPipIySA53ar473x065EN3aZRStmxloulXgYgdhM9c/aoq907BYDq5BL8zx4?=
 =?us-ascii?Q?bASCiYVD4wbiKRg1iwAYjYOXa7JxWb8xb3DohqME/wsJ4tXaCAw4H0OQ5qm5?=
 =?us-ascii?Q?3KHq8GyNE+VHbb8MoaH9CCsRNWW3F1qaQZfrkDeWrvoNsvpi6Vg9YxiaFgBD?=
 =?us-ascii?Q?gGmf14OpKATsxHLLPB755Lh70/9V09Gtdh3IiLgT9a2YeKcwqH8UEjM7ZzyQ?=
 =?us-ascii?Q?z9QWXnEkjaBcSzq5R0V+ccwZPcafhen1OR/gsv97YjfB3HAARcV8Cn3FDzPJ?=
 =?us-ascii?Q?1jq+jtC4X7jVbb2Zpr2InLvZ0wgh?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fY5K1mCrVRjB6lmBGHtdu2GRG4x8/Oa8dMqE7Z5INmrqdBT99lwyZ/7YX79T?=
 =?us-ascii?Q?Z1icz0nwevPTMfiJ/Dw8J2CzbISdp+/0MucgW75QlFKP928oXa1nLq21qHud?=
 =?us-ascii?Q?jjpMo/VQh39mecBuK/gZpCNLisRi/xIEJV5K0Pz6IC0RMagTY0bx5TcoFoPC?=
 =?us-ascii?Q?ZAI1Kl5P4R2Rj0FPnBCRP+n8K02aXoQG2zUhq1B1fa8Mr3s7OdXUEVp3mLvQ?=
 =?us-ascii?Q?4OvWxke7XApKRTLKALNLK4sM9XNNWdyCG3xT48NNeE4dQoeWo0gK+Th188ur?=
 =?us-ascii?Q?Ie0axl1da43iTPygbiOxEOu1aZAH649NSwu9LJkc9TvImZFwuU3SRUtJpKjE?=
 =?us-ascii?Q?HO20jG0nYZ/fHF3e6Ffc+4SJdsQvym1+bke6U+I0phBXal2KRjWYZpOZmFEQ?=
 =?us-ascii?Q?48NCvhHhMeQyXTTs7zvIEQ0yubIIm0mscMr7UvrNYLH6RE/mtvkV2iQHCbH2?=
 =?us-ascii?Q?uEUCaQBViVOFRNLQ+uRctG1wH68KhHuiznah2J7Wx0IT+cHS8xmpU98YCkmn?=
 =?us-ascii?Q?+QqvUQELN87/OG3M8uU2XL8vFWCqDQrf0q/uRQxNAsVHpTKoDIDBQt0p4Wxi?=
 =?us-ascii?Q?9GOhRGFAi7LShlPMBvKMJOSXXMc3MVJ6YfD2orpqznYljQULgs27LYq5u5SZ?=
 =?us-ascii?Q?gQVTOqQANMtrU3ns+ZrzKVhIf3gtsQjJzBu9fds337roQ6RYrSodN3Ot7lmG?=
 =?us-ascii?Q?pcf8FRMeTB8bOt+W/BXnDBYHIT0KzUoGv6Kvs8zyOf/lFYFEAxxUPV2yVkc1?=
 =?us-ascii?Q?5nJ6EEvDpZNHv5p4FN2yy7j9r87l7qGrgXdIm6P8ccIklX9MyegM723bdOVV?=
 =?us-ascii?Q?0Ylkcxe9mM6ZhceuC2PX6JBCn5ZDUndm8e4MMWg7YDWMZouU/HagG5iGhNDn?=
 =?us-ascii?Q?4Yo/mQzu1wM5sLSB+Qo/UYgz5aruBMdFzqkDdovPOQ8qc/qADo0WJOZHEbsI?=
 =?us-ascii?Q?YoC4T8KwxlyoAD561vvbuF4cklQcV3PxdDLAOICxgvxdtl2TESEygYBheXor?=
 =?us-ascii?Q?tlPCzBenlsoEofyk7KfCHUiAT7GkV9Ur2+FZNjKMNk/XGcmDadJpYYGVrJHT?=
 =?us-ascii?Q?sMWpo7YBI2zTJ+AYy9lAUHmvOdkiHe5C+MKUGVW7XHoC81qH3clXfHFEBk2W?=
 =?us-ascii?Q?Cy2d+OQAfSGeo60AisnAmlFpwAmNmGga8/2I1d7zFHUjgQD9glk3XmsPS4mI?=
 =?us-ascii?Q?p8YErUgDf5Ohb8vada4avE4cqj2pTLMYqauWmPUGa5NS7yuQilwCAXFXUMSl?=
 =?us-ascii?Q?K5dosfdfOvgmqjJvpWf+csEA07OMBEhJZtCMs5Ik10J1gVLRm6gQsLVbUprw?=
 =?us-ascii?Q?aRXOYLm0up4prxUkrMx/ja1q2w3mMQewf6Uz5UFPVgJXdUfiVQV53Uk6G2TR?=
 =?us-ascii?Q?eFsUKWNf2Ku45KJSLVA2EkfI4tns2K4PzfkGh8FY45xazCuRVqUs1BKZch9N?=
 =?us-ascii?Q?7BcG/vlS1z2NVwoBDly1Ua2bbMBkyEeWhG/tAvJD8V/gOQdJ5214ZK1M49qY?=
 =?us-ascii?Q?9cNWvzbei1+Znyrm9GSpXmcee38IPuFnNvqvK9u1knxeRN+TES4Z1e7c9nXE?=
 =?us-ascii?Q?oMdHAe70we8v3MkPE/PXMIP9CAIv8i09OrpK6LNZfs5ABsg0kWRMdngs5UFo?=
 =?us-ascii?Q?bw=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: gsg4sadFBvzOnjrX+XBO93G9UGskPouGAPdfKQrC9n3r55ztU7zFBLpdydPoat7ih8wFNJawD9bAhRHeJ/tYE4HVk6Cx84rMGLFI8dNsB/aBUUcZl0Zo2oFCZAU7VAGrQ+nI7Od6emXDBu3OeWTxWdlNvNK/FYWka0RDmeuO4OoGT/XPTGwOzS0Z9iV4HJT2uJ7wY+1AJYe5MlQEWeMfh78O61LrTqBr+ZQERvbi5jZIw3ckDdV3KZA1szsryo8mjXcCed4vBlJEWy7lLsWuDOtPVDT5jRsI+n0rbiedMJUzyyDQIeiJMzx/MixItYRAN9la27ZEhsGlyTyC+Uue6o0WdLsT8zpDwjsBf6Fn+vjBY0L2wzZmwd7iwD9gW2HQvQU98aKEL5RH1cAn0DPytflHO7NZQBUDxdt5OfrNton8rLznvOv01tjW4xNFuzOthgqagVJkU/Oudqj6w5GctjNdMU3Or+LZmKH5ouY5z8+ZuAenkhMN+fOsW81GExt77Sp2RZUhiqRaXYxsvhCyclCvH5dgec4CheJ5Zr2fihTJPL6t2HKgU+/qi1vaI4HEqsNpiYPruqsomphRSNUWro689iBOCXMCTe65owC1C0U=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b12deee5-99f0-4320-f3f8-08dd5046adfa
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:04:25.3976 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5Pxz47SJoGbUP4SwqTgf16SholxyaUZ9BEbL7l4vuyf8lzKHfiFbNTKwWowV7bsGzP9SfzhCaievSkZZNsl5pg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 phishscore=0
 adultscore=0 mlxscore=0 spamscore=0 mlxlogscore=999 bulkscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: yb0BDVCxVR1Xy7kiSlTO3WiOs0du1SMe
X-Proofpoint-GUID: yb0BDVCxVR1Xy7kiSlTO3WiOs0du1SMe
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpVc2UgZ3J1Yl9jYWxs
b2MoKSB3aGVuIGFsbG9jYXRpbmcgbWVtb3J5IGZvciBhcnJheXMgdG8gZW5zdXJlIHByb3Blcgpv
dmVyZmxvdyBjaGVja3MgYXJlIGluIHBsYWNlLgoKVGhlIEhGUysgYW5kIHNxdWFzaDQgc2VjdXJp
dHkgdnVsbmVyYWJpbGl0aWVzIHdlcmUgcmVwb3J0ZWQgYnkKSm9uYXRoYW4gQmFyIE9yIDxqb25h
dGhhbmJhcm9yQGdtYWlsLmNvbT4uCgpGaXhlczogQ1ZFLTIwMjUtMDY3OApGaXhlczogQ1ZFLTIw
MjUtMTEyNQoKU2lnbmVkLW9mZi1ieTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5j
b20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgot
LS0KIGdydWItY29yZS9mcy9idHJmcy5jICAgICAgIHwgNCArKy0tCiBncnViLWNvcmUvZnMvaGZz
cGx1c2NvbXAuYyB8IDkgKysrKysrKy0tCiBncnViLWNvcmUvZnMvc3F1YXNoNC5jICAgICB8IDgg
KysrKy0tLS0KIDMgZmlsZXMgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKSwgOCBkZWxldGlvbnMo
LSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvYnRyZnMuYyBiL2dydWItY29yZS9mcy9idHJm
cy5jCmluZGV4IDA2MjViMTE2Ni4uOWMxZTkyNWM5IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMv
YnRyZnMuYworKysgYi9ncnViLWNvcmUvZnMvYnRyZnMuYwpAQCAtMTI3Niw4ICsxMjc2LDggQEAg
Z3J1Yl9idHJmc19tb3VudCAoZ3J1Yl9kZXZpY2VfdCBkZXYpCiAgICAgfQogCiAgIGRhdGEtPm5f
ZGV2aWNlc19hbGxvY2F0ZWQgPSAxNjsKLSAgZGF0YS0+ZGV2aWNlc19hdHRhY2hlZCA9IGdydWJf
bWFsbG9jIChzaXplb2YgKGRhdGEtPmRldmljZXNfYXR0YWNoZWRbMF0pCi0JCQkJCSogZGF0YS0+
bl9kZXZpY2VzX2FsbG9jYXRlZCk7CisgIGRhdGEtPmRldmljZXNfYXR0YWNoZWQgPSBncnViX2Nh
bGxvYyAoZGF0YS0+bl9kZXZpY2VzX2FsbG9jYXRlZCwKKwkJCQkJc2l6ZW9mIChkYXRhLT5kZXZp
Y2VzX2F0dGFjaGVkWzBdKSk7CiAgIGlmICghZGF0YS0+ZGV2aWNlc19hdHRhY2hlZCkKICAgICB7
CiAgICAgICBncnViX2ZyZWUgKGRhdGEpOwpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL2hmc3Bs
dXNjb21wLmMgYi9ncnViLWNvcmUvZnMvaGZzcGx1c2NvbXAuYwppbmRleCA0OGFlNDM4ZDguLmE4
MDk1NGVlNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL2hmc3BsdXNjb21wLmMKKysrIGIvZ3J1
Yi1jb3JlL2ZzL2hmc3BsdXNjb21wLmMKQEAgLTI0NCwxNCArMjQ0LDE5IEBAIGhmc3BsdXNfb3Bl
bl9jb21wcmVzc2VkX3JlYWwgKHN0cnVjdCBncnViX2hmc3BsdXNfZmlsZSAqbm9kZSkKIAkgIHJl
dHVybiAwOwogCX0KICAgICAgIG5vZGUtPmNvbXByZXNzX2luZGV4X3NpemUgPSBncnViX2xlX3Rv
X2NwdTMyIChpbmRleF9zaXplKTsKLSAgICAgIG5vZGUtPmNvbXByZXNzX2luZGV4ID0gZ3J1Yl9t
YWxsb2MgKG5vZGUtPmNvbXByZXNzX2luZGV4X3NpemUKLQkJCQkJICAqIHNpemVvZiAobm9kZS0+
Y29tcHJlc3NfaW5kZXhbMF0pKTsKKyAgICAgIG5vZGUtPmNvbXByZXNzX2luZGV4ID0gZ3J1Yl9j
YWxsb2MgKG5vZGUtPmNvbXByZXNzX2luZGV4X3NpemUsCisJCQkJCSAgc2l6ZW9mIChub2RlLT5j
b21wcmVzc19pbmRleFswXSkpOwogICAgICAgaWYgKCFub2RlLT5jb21wcmVzc19pbmRleCkKIAl7
CiAJICBub2RlLT5jb21wcmVzc2VkID0gMDsKIAkgIGdydWJfZnJlZSAoYXR0cl9ub2RlKTsKIAkg
IHJldHVybiBncnViX2Vycm5vOwogCX0KKworICAgICAgLyoKKyAgICAgICAqIFRoZSBub2RlLT5j
b21wcmVzc19pbmRleF9zaXplICogc2l6ZW9mIChub2RlLT5jb21wcmVzc19pbmRleFswXSkgaXMg
c2FmZSBoZXJlCisgICAgICAgKiBkdWUgdG8gcmVsZXZhbnQgY2hlY2tzIGRvbmUgaW4gZ3J1Yl9j
YWxsb2MoKSBhYm92ZS4KKyAgICAgICAqLwogICAgICAgaWYgKGdydWJfaGZzcGx1c19yZWFkX2Zp
bGUgKG5vZGUsIDAsIDAsCiAJCQkJICAweDEwNCArIHNpemVvZiAoaW5kZXhfc2l6ZSksCiAJCQkJ
ICBub2RlLT5jb21wcmVzc19pbmRleF9zaXplCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvc3F1
YXNoNC5jIGIvZ3J1Yi1jb3JlL2ZzL3NxdWFzaDQuYwppbmRleCBmOTFmZjNiZmEuLmNmMmJjYTgy
MiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL3NxdWFzaDQuYworKysgYi9ncnViLWNvcmUvZnMv
c3F1YXNoNC5jCkBAIC04MjIsMTAgKzgyMiwxMCBAQCBkaXJlY3RfcmVhZCAoc3RydWN0IGdydWJf
c3F1YXNoX2RhdGEgKmRhdGEsCiAJICBicmVhazsKIAl9CiAgICAgICB0b3RhbF9ibG9ja3MgPSAo
KHRvdGFsX3NpemUgKyBkYXRhLT5ibGtzeiAtIDEpID4+IGRhdGEtPmxvZzJfYmxrc3opOwotICAg
ICAgaW5vLT5ibG9ja19zaXplcyA9IGdydWJfbWFsbG9jICh0b3RhbF9ibG9ja3MKLQkJCQkgICAg
ICAqIHNpemVvZiAoaW5vLT5ibG9ja19zaXplc1swXSkpOwotICAgICAgaW5vLT5jdW11bGF0ZWRf
YmxvY2tfc2l6ZXMgPSBncnViX21hbGxvYyAodG90YWxfYmxvY2tzCi0JCQkJCQkqIHNpemVvZiAo
aW5vLT5jdW11bGF0ZWRfYmxvY2tfc2l6ZXNbMF0pKTsKKyAgICAgIGluby0+YmxvY2tfc2l6ZXMg
PSBncnViX2NhbGxvYyAodG90YWxfYmxvY2tzLAorCQkJCSAgICAgIHNpemVvZiAoaW5vLT5ibG9j
a19zaXplc1swXSkpOworICAgICAgaW5vLT5jdW11bGF0ZWRfYmxvY2tfc2l6ZXMgPSBncnViX2Nh
bGxvYyAodG90YWxfYmxvY2tzLAorCQkJCQkJc2l6ZW9mIChpbm8tPmN1bXVsYXRlZF9ibG9ja19z
aXplc1swXSkpOwogICAgICAgaWYgKCFpbm8tPmJsb2NrX3NpemVzIHx8ICFpbm8tPmN1bXVsYXRl
ZF9ibG9ja19zaXplcykKIAl7CiAJICBncnViX2ZyZWUgKGluby0+YmxvY2tfc2l6ZXMpOwotLSAK
Mi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
