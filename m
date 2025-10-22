Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49DB4CCD1AB
	for <grub-devel@archiver.kernel.org>; Wed, 22 Oct 2025 11:53:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBXP1-0000NY-82; Wed, 22 Oct 2025 07:53:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vBXOt-0000N6-UN
 for grub-devel@gnu.org; Wed, 22 Oct 2025 07:53:09 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vBXOn-0003w4-9i
 for grub-devel@gnu.org; Wed, 22 Oct 2025 07:53:06 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59M9gKAh030687
 for <grub-devel@gnu.org>; Wed, 22 Oct 2025 11:52:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=W74hi4SbpW6APqViUm
 nwXhlD3Pq5G/SNyQkyG7DvTrU=; b=p3Ws79Kac0eMo4Z9VZ9pRJs76CPIZ1r7ds
 EcsR/m0uHDEWYOnTXAlrkqLtCWsc4T7sb21Dk4F/FuZiELN7R4OVe0osv/ajOBjI
 DUCkHcecSg83PmHCBe9Ye7XhrA1A/haooOYZtCUT/bbN5Nf6tbLmcLMUbAGz1gSj
 EjGM+IuRR96s1k2IoR+/FSOCHTKWqDuQ6HIzzOl9sppkNU9T0GNR1mYup66FCe5G
 4hxzNxM1ECA+jKz/xdVkJd3TO7uNz5xjdpVGp5jzGvUUY9Xs+CsQjMntBm2VR7PZ
 CVhOwwJD5jIOZllh55EPhva0hqTgEzqy7lu7WbuPrXw8xR8b0oXA==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 49xv3k08gh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 22 Oct 2025 11:52:43 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59M9iLDF035138
 for <grub-devel@gnu.org>; Wed, 22 Oct 2025 11:52:42 GMT
Received: from dm5pr21cu001.outbound.protection.outlook.com
 (mail-centralusazon11011052.outbound.protection.outlook.com [52.101.62.52])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 49v1be3xa2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 22 Oct 2025 11:52:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=azPbMI2VUNT5OXRZe0IP13rM+8YalR27O/IfytWdwf5YupmuoaMz3EByCIQnTYfJ5KnIW7S8OTgukpyll5EFuw1Mp1mOXLR0sScAtTCzhWg1UziZ5XqVx4umA4vFoc6xSFXKgxXrZpR8qINVIr1yGfUnse8dxi/PrwVYV4y6DL/7tLDbMFO1813rwpysPnzRUNDMWXHJGnY2BTMXJ55GPdufUxL23bsXm41a+3NCLRAzrW16FpqlVpgs3ZU/pejVXlePUQh46m8A066Qly2EMXlMB3tIB9+1l6Fdh3m3ys2h7K2E3kH9Ef7Jepq8aYmo1qPi/o5xtTeb9HDf7DGrHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W74hi4SbpW6APqViUmnwXhlD3Pq5G/SNyQkyG7DvTrU=;
 b=jvWgAFdyBZfbAvlmwFE6nyY3s4jiFkycnSpWmbXPV6pI/MoNDhtJSq8OJJS6P5tX6ug3YJq5I2DvcuqbaCCloL+9NJY7Qb8kEsZ5gkLokeCLlhseYWzSW3Ok1oz9GduDnfULeKQkOTrXAEsrUX04AWQ4ZxEaCv5MZjvbAbP5h9OjMp/Vix4i4u1sr1DFeKSPcmSD/huUXOKBxWwY5c6Uy6CeCPXroRHLyQ9lOTmArWOD6hZ/yB2ErfmNPAK0kiM+GdJR8mKDsuUJhTcHNIiyZrhx+T2Ys3FFHO73M4hbDPxDzfWVbFRGCG+etZmHDQEVmwxLVIzd6XQ5DEGFOOtnaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W74hi4SbpW6APqViUmnwXhlD3Pq5G/SNyQkyG7DvTrU=;
 b=V0BsrtaYnjchpS12TUSwEn6C2r35eT3F1x6n0FWus1yDvYeHCK/TXNoxjS2BgPPwHg1wau5p3F3Ql3BTDi+81xxhLX0VYyFzBhkH1xRpch07I4RSxS1hRplwRNwvwGHoCxrK50uavsgQVrNjYTPgEx5/v+//Qn5+jjfH9NEVwjo=
Received: from CH2PR10MB4119.namprd10.prod.outlook.com (2603:10b6:610:ae::7)
 by SA2PR10MB4553.namprd10.prod.outlook.com (2603:10b6:806:11a::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9253.13; Wed, 22 Oct
 2025 11:52:40 +0000
Received: from CH2PR10MB4119.namprd10.prod.outlook.com
 ([fe80::c26f:a178:fd31:5c03]) by CH2PR10MB4119.namprd10.prod.outlook.com
 ([fe80::c26f:a178:fd31:5c03%3]) with mapi id 15.20.9253.011; Wed, 22 Oct 2025
 11:52:40 +0000
Date: Wed, 22 Oct 2025 13:52:35 +0200
To: Lidong Chen <lidong.chen@oracle.com>
Subject: Re: [PATCH 0/2] Fixed UAF and double free in network
Message-ID: <aPjFg/5a5O0OTH2K@tomti.i.net-space.pl>
References: <20251021212004.307168-1-lidong.chen@oracle.com>
Content-Disposition: inline
In-Reply-To: <20251021212004.307168-1-lidong.chen@oracle.com>
X-ClientProxiedBy: WA2P291CA0021.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::29) To CH2PR10MB4119.namprd10.prod.outlook.com
 (2603:10b6:610:ae::7)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PR10MB4119:EE_|SA2PR10MB4553:EE_
X-MS-Office365-Filtering-Correlation-Id: 864f6d82-d63a-4aeb-ad4c-08de11618066
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?GTDsdxlhAJLZF3dpSdhRKigwh16ZLQ1TqMq7gEy320j+ZYdImmjkZd8OIlSN?=
 =?us-ascii?Q?Dl9uL5sbY8wtX9kasgWyPQ5uW9FuRCiNsCrmgk7i2tccn+1b8RfPDJtR6Yqf?=
 =?us-ascii?Q?47TIsqDolkUqfYhwdpHtRJkS8ptSI2CKUdqj/wr4++3QvntpVPgQmJoLJTMz?=
 =?us-ascii?Q?w9dm437nVrU3gQJK9snMYIdfdmTZe1H/+dwY7n/EN/1WgZz2L9UTsuOl5ywE?=
 =?us-ascii?Q?zicyxs+bu9khnVD/TyMFkju/sF7mw2NW8pk8mfoVjOZdOyG8T5U4425iT+0L?=
 =?us-ascii?Q?w5fMRpvvgKqaUb3pBXGDpgL1qG3hngW0aPPXFqSvKkRs29jfGK7oc3VMtllx?=
 =?us-ascii?Q?0NJQCQX8GWqaj1d1+0JdABdrOzahWXblL7DktQc6m3p+eIgE0voIq304gp4Y?=
 =?us-ascii?Q?2myN53c8Uw/EV9oHXIV1aQSjOV27ZaubCIXnBT2gwMRoWoWNELnO8kCbwvLq?=
 =?us-ascii?Q?jiRD4OUDGftf8JJ/jOAMTrz6sIHp/tKv/RhXVEgtWXx72lxAE0KdON3ffyVE?=
 =?us-ascii?Q?5Mnh6ke0wEQdld0VQ/Jh9rjaTpVY1AUC9bNhWKXgjVMh/NB3/tot4QAMFgup?=
 =?us-ascii?Q?TujmIyI9B64Rc9QMTNYqy6M1ZJ68d6LU7FmnjIEnKGjSWNzFDkGciHvT/eRF?=
 =?us-ascii?Q?ez9Xvsc81jP4YCaVt5nO4w61TIsrSlR7Qy67m+TX4RNU9tx2TL8y+auv26qa?=
 =?us-ascii?Q?cEmpQ0Z6oqBYlBxG60JtbI6ff1+NzYbg/cQBqJ1L1QYpEfYvIoyHPiEaRtKp?=
 =?us-ascii?Q?Uk0NaNANfsa4KAH9nj5HTx/vd0tJzOCFPGT1yad+qzImphL47lsUOdOI17hG?=
 =?us-ascii?Q?NKaVxQOKKEQrTKQiinwUAdRbIhiV2wS9ilxqRjs6r9Uk9ad1BIpMB73iQfWI?=
 =?us-ascii?Q?LoE3BJ7w3N7TVfEYfDxIdiXloPKN2u4EpNqY6B+hYtALEfCdDx7dlx91Cxbj?=
 =?us-ascii?Q?jjR6OSjabUEaLMjQE5ph2K2NATEaOioC2G52vVJzDTwNMdDZTXCMFZl9v1n7?=
 =?us-ascii?Q?LVoR+UsCqXvX9QKQn5a0xuNC9VWUYUsg0VSzlu5xVFXwQLIoLcwVjcbc8wus?=
 =?us-ascii?Q?EdNjgx8FFCcFOS4c4xOs2/BmyPOZieGoo0zY6Jiz0gOzU9xT1m01n9dAZMva?=
 =?us-ascii?Q?6d/kPfGt5ciCCL7dk589S0wM4TgNDP7yg8hD27DdoDBB4dBlfIpDEIiNm67b?=
 =?us-ascii?Q?+birqyxaP6wlcJlBmHBG/TUMyZvP7UXnwvJ7gf4+y/MRPiWON4M/ZtnTWHFa?=
 =?us-ascii?Q?n2eaFTUuHhn3yJvmEGNzKpSwfRgkDLOqHoLozMFqlgobT9+CYn19moyU6379?=
 =?us-ascii?Q?l2FgFiIMkKcK8wPcSGGYvWc/SlKRNfvquirdcfTpYo5Bn3NXTW/wdNkul8uW?=
 =?us-ascii?Q?Ztx15LK/yf2b5PDy7RZBiS4l923o+2hPuXPnyCQMcsOwMUlptt//39DrAXZN?=
 =?us-ascii?Q?9wxD3KePUv6SqQ3GWQyUN7mBnCWmjT/u?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH2PR10MB4119.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5IWmjNK2wh4KsdPX+7Fq2fBfZcTd5FKrFYXp/5fB3liVnlVeiuOForRghxjO?=
 =?us-ascii?Q?y3srSOZ2odLtQuZZubkpF+fslupjrba9RJxIMEEuQNExuGAsFY7zD20xwIQz?=
 =?us-ascii?Q?CSqaGzZ/iJQOA0qZLNy2hTso61EQHn+lf2Azm6JoywAP8hrXwUBjrJ55gbmy?=
 =?us-ascii?Q?2AiRPzNYFPpOU/y/o53MAXe6nyM25sU/ydpebBRAjOiMQFNhJW98k0KrlFQ0?=
 =?us-ascii?Q?t/hAU6mjZlkRu53qCNYsGLfR4JvT5HB26aZr+jvL6GlUhcmjXkRlvrBwYTI+?=
 =?us-ascii?Q?m8d4aoSOePsdDVoZ22c5DM/Q/yeQS4lbMktB8paHRUiu7Lt1Qop4z24FF43V?=
 =?us-ascii?Q?guLcwUZ9QmLNuPe71MEeYCDV5C7oXl/fz6Z2dFA5C62e5LhhgO2HBfFJG1F5?=
 =?us-ascii?Q?XhcSYejxMb+FTT7+vf34WvT1u6CZhVMHcWil27AZWmDhc+acf7ia7IxgjdRB?=
 =?us-ascii?Q?xqyMRihaylmF982N/b611gYW873MDldhaDhHxWNCChTkOWxR6hkRDOiYUVDa?=
 =?us-ascii?Q?h80ePGjgpW/aEdgc6GU/sxMorCoYLtwcNXgd3Lm1E1Vo8Mycw1tuSzg2HjDM?=
 =?us-ascii?Q?xAEJf/dk/+5kYSwYf0UQrEbT4bpTlr/hClXUKaSC1+wzBbAEofxCLxlveO2u?=
 =?us-ascii?Q?lmeLPX9Tt9Fuu1rEmtFvffTqPXLb/IkPhcFG4dyu2dEc3pUIwa9diTWJVpj0?=
 =?us-ascii?Q?yVTO7Mn39g6KC/qoudUpC2acT99QP3iX1rv8pi88eEeZWuEyu7e2aS66IJa4?=
 =?us-ascii?Q?FVAmVDBSkvyWr0c+9tfptsjFgTKRg9nWr/fo37x1ns0kwsjEY2YYtui9VXTW?=
 =?us-ascii?Q?FEvGs64iAX1GAR04FhxygYY+VU0GVUsmNW9dl6vUhQF/AK59aRUruijzQ/a3?=
 =?us-ascii?Q?1GnQkdL9RMauR0FjHJU2796VC+ODBl/IlwLs1YGq5U1ksOzkBGYImTQfUjAn?=
 =?us-ascii?Q?/LRdu4CG8eNUoYDbFAmishQQCT2XaULSZOW3M82eZlX/skIUuWLQ/MsYcbVK?=
 =?us-ascii?Q?0UyPg6eCZWhPIao57kWWweHXE2eakuld94rKzAhMc06aqobVJk72Zr7/TneY?=
 =?us-ascii?Q?u8HfGRW4/oGn47nfsGWLUJCx5xj/qKRaVBpKOJplvopSonun9AdajFg9Fczr?=
 =?us-ascii?Q?iDlLJqCZl6CUmE2t1r6s2PhOvaNsebg9G+0HYHuw/ac0Fu/F05LMB0ZIVmL7?=
 =?us-ascii?Q?43eTh32/lB+kwt1X+fDIb4JP5uBb0hcvIJ1mDxCnR9DrjfKYw6vWFOn4QAy+?=
 =?us-ascii?Q?A5LQVuAZU7WGVf/3oCuAgdK6iMcVibMM6dzJeWm2tNsCIXzf8eanK95mQFdj?=
 =?us-ascii?Q?BJwebk8yOsqwzcksysS2+7GFjdcQNpkLugZWr4OeynyFimuQzw5eDpYgTsG5?=
 =?us-ascii?Q?c3Lh61V0U+fDiqsD+CvuAxck72VBZNGIg6DdLfWFSfhRs4F+v01iOvG85jGF?=
 =?us-ascii?Q?+PdCv3GEsmYcuZW1t7Iydk4MjCrX5nigeaJtkVoMAUFmcNW84LAFvOhH5SP0?=
 =?us-ascii?Q?P+vhd8uLCL7qYbVAvkWKtuXg37x1DTssYlJtEv3Se2LwWJAsjwBvHt0xKsdh?=
 =?us-ascii?Q?FSmeDzeWEKA0AgS5te/9tIgpxBKAC5JI/fsBNdfZ?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: GwqncvPNd96kmUBvzQhNZxwjlTJ29nY4akrwd4rJls0no7Vt5iU/py7rUyEr++ZLWR8qFOOaMyNcTvMxfzQpR/9FtQ/kYsbBdd5kTf24FwIWJ8hEiinNNZt/9jllyLcBpAb3nfny0CXoMDaTx6Dzt8La+7qOzdgxNBjUhaNig1myYgLToAktDNglpTpg9d/54tzjnkcAulAPTz0zQjczXhHzEmPyx2NNeo+DZ6vq0fCqEabAFohC4bCaG4SZt3NSTBp1q+wayURPfek7Uphwo3wLec/8CY12bzXg/PV5KYbOlgghsgUtQLrdCu4ngN9ath55zhwWFhWyAGqDQpMMi+pPFhneZdqilCbfIGN0AodGQ1OvHgh1a0eM/ZIshx4wyshkSCDLAJ6H1R0Qz8MDmwIWt+sSwKPKg0eOWp/W6urIWs3Y5rRzUtOH0+NBmG589KgYzQFg37GrxxvmM79ozRP7YLQVuSeV7Ca+d5p3M540g/aHNLwWiUTY36NER4oDrT/hRiYW6opQx4aD9uVm3AhaMnmXjXlWaV5a+g2uFF90OyUmU/+BnupUoJ3+oUxivdgUPYhUFMGBI2AEGVJjpR/SKA3Sj3Q8cP0m7UsDRIs=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 864f6d82-d63a-4aeb-ad4c-08de11618066
X-MS-Exchange-CrossTenant-AuthSource: CH2PR10MB4119.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Oct 2025 11:52:40.2562 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: guhrBIpPuHuovFdwi0jUsAYARCV7ZXFrWqph7gQhx2pKhm16Zm2sGnEmmTYmRrOzfySY+T7fg31XSwLLhDtu6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4553
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-22_04,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 malwarescore=0
 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0 mlxscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510020000 definitions=main-2510220096
X-Proofpoint-GUID: sYZcfESOetPI_7tkKG3WQuAYzdk5QNdw
X-Authority-Analysis: v=2.4 cv=bLgb4f+Z c=1 sm=1 tr=0 ts=68f8c58b b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117
 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=x6icFKpwvdMA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=yPCof4ZbAAAA:8 a=KY5qeg0VCa-Ck1rgm7gA:9 a=CjuIK1q_8ugA:10 cc=ntf
 awl=host:12091
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDIyMDA3MSBTYWx0ZWRfXyLlxx6zXumWk
 dzIczryhj4hli9wDElMrEMfqPwmazr96/KMDl14hiREJ1spzp/YnDvKVt/TYXSO7DWW8nnl74lK
 k4sy0S3FzwRy+MpI2LzpJhrwKNm9BWkOpPF0aBb+PGTnh0Qm2mDFsmVReKX811vFNZNDTRZDZBA
 cxmxIlDu5rpKIJJhxcpelV9vmFt7DQVpRij3x7c/9CihwrUdQhv0oaazkyv65mZe4IS/PgHc49l
 UtEs4ek5mt/RwG1jpYYSq95zv9IqYy7ybmXacbqd3lp2ELd+8yLIuHBod1S6o9f3wWwAV0aCOCc
 SQbNgCjZZrnLr6lLBkqEwPSnRmiSf9FNCdBOPLxIlwAKjYtaSmXZ21l3HoRElAyTNtWNggBchpY
 4NwyPeuSf3OGRfvTexrCB3acWKJx/9T3xJA7EvDeJnPyOwdRolw=
X-Proofpoint-ORIG-GUID: sYZcfESOetPI_7tkKG3WQuAYzdk5QNdw
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 ross.philipson@oracle.com, alec.r.brown@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBPY3QgMjEsIDIwMjUgYXQgMDk6MjA6MDJQTSArMDAwMCwgTGlkb25nIENoZW4gd3Jv
dGU6Cj4gRml4ZWQgVUFGIGFuZCBkb3VibGUgZnJlZSBpc3N1ZXMgZm91bmQgYnkgZnV6emluZy4K
Pgo+IExpZG9uZyBDaGVuICgyKToKPiAgIG5ldC9ib290cDogUHJldmVudCBhIFVBRiBpbiBuZXR3
b3JrIGludGVyZmFjZSB1bnJlZ2lzdGVyLgo+ICAgbmV0L2RuczogUHJldmVudCBVQUYgYW5kIGRv
dWJsZSBmcmVlCgpGb3IgYWxsIHBhdGNoZXMgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFu
aWVsLmtpcGVyQG9yYWNsZS5jb20+Li4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
