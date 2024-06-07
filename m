Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EA5C3C27C5F
	for <grub-devel@archiver.kernel.org>; Fri,  7 Jun 2024 14:16:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sFaNM-0003Vt-1O; Fri, 07 Jun 2024 10:15:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sFaNF-0003UM-FQ
 for grub-devel@gnu.org; Fri, 07 Jun 2024 10:15:26 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sFaNC-0006tD-2U
 for grub-devel@gnu.org; Fri, 07 Jun 2024 10:15:21 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 457Cuvu4016465; Fri, 7 Jun 2024 14:15:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=cc : content-type :
 date : from : in-reply-to : message-id : mime-version : references :
 subject : to; s=corp-2023-11-20;
 bh=+Az2L26Lzu9NQ1dDH8qFuc/Y2i2KhEK5fs4ccKzDL5U=;
 b=Tq0o4GttjjJOZTGUKWhflLYdoAMQWRulEXua7BFptFUZSz7O9CwG+Oo0zUw50tDtSeT3
 +Rlw00uquqn00altRWWvbRTotk0QK88KGzpAa/t7hzxK7ZoM7WQ1o7m7TmA6jOQPmFRD
 GbRfp0rfUCOOE+WNfvunyxxOJhCyeULq/wrROvv8XjnTRVuXFv4t0syU39Aj87/9FhAH
 fdZd6v6je5OuVpH5pnWotZP/4V9Fn/p44oyy+sP4YJbd4q7MNhU6paugHSrxaxkSJLNP
 D9N/k5iP8LRazHf6Hja/4PC9ocHc59uQwjlvnzbBrIRyCnA1mbl2WdOO1DxQYxnWevwE xQ== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3yjbqn5ry6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 07 Jun 2024 14:15:08 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 457D8OuM005492; Fri, 7 Jun 2024 14:15:07 GMT
Received: from nam04-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam04lp2176.outbound.protection.outlook.com [104.47.73.176])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3ygrmhxca5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 07 Jun 2024 14:15:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=RL0Qv1MeWqJka5TQ/icP2M86uSceiuESbKFsveKpNy6MhrF7u6J18MU8qT+G3nbxjlE5p2mdPNH8giXIkwjm8Ivh2wDutdAouaXvyxBkBj7HR0fAEi/YS5VoXrq0eO5lGdy0v5KoDZTnPpUl4+7HtmugVuRuzajTNLOq/rii+cePRzKbxV0Mdj3spKiKU0HiXC0/XhmphysqLLAeScsY8pyl3EDMCNmDSV2s8+VFsurDuCnh0givBadcG6TY0XkQCvtnAZNkMxaF4DlxtC0mdke5uo92kll7yV/+1t9kekn8gvUZHbnKJTAdpXwwj6YCFy/R9udUpkyUZsZkePEEEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+Az2L26Lzu9NQ1dDH8qFuc/Y2i2KhEK5fs4ccKzDL5U=;
 b=BC0GD7lrx0LvqYLOzfoHoqeYUkijqdfnnX/4x4HEJLWpigrchXWzrTAEUvT88q1J+2dOOyXchky8ncT7azdmC6o7HMUWvaEKWLAxzcRiL8Jzchx0LaIPJK6mYTgFreuUeZOnIL75Si1dCkddOceUAt17yxpzN3o3OuNihQjcfFxcmz+pXTCYt2AKj8AVPyFl1abDCD3GlGkVIORH5hFQu73wk4syrs6O/gWiLRhKhMnQi/JWm/stodDa7ZcEP1qB3qkN+LI4KfHKUzVvdwAW3rYYwN+cxmBnMryFcXUrvcM8tGd6F9FPaGObJG8ezQjsoGbDy6NHVvpnpuhHPq5MQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+Az2L26Lzu9NQ1dDH8qFuc/Y2i2KhEK5fs4ccKzDL5U=;
 b=z/Xjd19n4ZoRXOyFQgiAXXD9qNVnZQsdVZqEZX6WmbArqP52/QM3bnpJqX/OxqxVEV/pS4A0QddrfB30L5DpSMB2cpw16cK3+MVayua9JMJqrfRlj08Vk10uA/iYXXQomrZfnTzYYYnLPF6ROm6S0ouENHa7KEshmBoZgN/3nns=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by PH7PR10MB6674.namprd10.prod.outlook.com (2603:10b6:510:20c::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7633.34; Fri, 7 Jun
 2024 14:15:00 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7633.033; Fri, 7 Jun 2024
 14:15:00 +0000
Date: Fri, 7 Jun 2024 16:14:54 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v16 03/20] libtasn1: disable code not needed in grub
Message-ID: <ZmMV3iX3UsG9AD3o@tomti.i.net-space.pl>
References: <20240515050712.21495-1-glin@suse.com>
 <20240515050712.21495-4-glin@suse.com>
 <ZmCByGqqnTX5rocX@tomti.i.net-space.pl>
 <20240607030731.6uhmo37emosamrro@GaryLaptop>
Content-Disposition: inline
In-Reply-To: <20240607030731.6uhmo37emosamrro@GaryLaptop>
X-ClientProxiedBy: WA2P291CA0042.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::14) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|PH7PR10MB6674:EE_
X-MS-Office365-Filtering-Correlation-Id: dd57e139-f5f2-4843-63d5-08dc86fc37c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230031|366007|1800799015|376005|7416005;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?ePI/g2GV1wQz8b4V9xov8Ey6zejr7CD46CwQgSR7xBaK3Ikvc+V6WE1Nxrdq?=
 =?us-ascii?Q?sI5u5fM+XhH6IYbvnWYefnediRLEa5TV2wow1jYCyp/sc8AqRAA0L5my462J?=
 =?us-ascii?Q?fj3OgHi5oJJmy2S07vwYGuBRqPFK09El/BLcb1IpNa9Gnag+/+JZlQOQsJAB?=
 =?us-ascii?Q?rX0Tdi+YpNjgrRshfF4byYb6CuxN7FAlhoh+t/UsCSZDZPxIVfZtoSFHwH5Z?=
 =?us-ascii?Q?rBEqch70teKbuorQvATWve6JtMftfABXoA96Kzo1wogN9BUM9XbMhvCxXFMz?=
 =?us-ascii?Q?W97o9wCW3eye6Bpw35MsyKWpT/D12VgZqzFjgwhWf2E4H2oVfs4L6FboL+6Q?=
 =?us-ascii?Q?At1dd+ntsxwUfGPz4YWfK24YsRFRvHH3ILLXT5MF2Nw3y5qFmXOpNbyT92WI?=
 =?us-ascii?Q?8QnZP4gkyKRb6UGwUBEW/Ow8oRv7r+CaySbVUixOhlG3BCp8AvAFvcfDrTWJ?=
 =?us-ascii?Q?rFx07PUvj776ocL9cneNXbUqSn2TJWpSGCyHkwUp2B6wxYV0p62+Boji3ISc?=
 =?us-ascii?Q?9TuCl8fpfJteUvyAtp9rVUNB3CuzDYRCRm5nRRYPv2cU1A2/4a7v8OnG19SW?=
 =?us-ascii?Q?hQdtjfP/dCx5AMZvoJlnlhgS0rIsJZcHlN9ibZUT3gidELH9REazq5CFLg0J?=
 =?us-ascii?Q?IWOJ0CisBmefRSMKBqV+/de3norvzguUbRY2lS5fqq0JqSxeZcs4VTeMRGPy?=
 =?us-ascii?Q?B7uAJWHO53GZQJCcBTyOk4tBhrRK7POm682Ax+f4tn8K6XjfWRidmQahcjok?=
 =?us-ascii?Q?rD4M/mtOCGlIFZDL3v9W+3St8O9Rhjj58dpaKHldDOAM6+pjv6kHU/3H7PmA?=
 =?us-ascii?Q?12XNUqPoH2hzXB78t1bKPr9Qm6WyGFhkcziUFB6fPDo7EoOYNlh2K0sb01S0?=
 =?us-ascii?Q?oyaoBLnyFo2EnCj6ndsl5z1/bgLYsZRGgcsaggebNYRNLiY357aDWG0xWYPs?=
 =?us-ascii?Q?aBU3Tpc5x0MBcmkElWjVbHzcPGIbasWcMWR7mkP6Hf0GUowYOupTmH16P8/X?=
 =?us-ascii?Q?umEUvlakLHPmGbbUpIENevMGTDIErIdO4JBfMoUZgTmgM7zgZeFQInyslRbF?=
 =?us-ascii?Q?YYWJ12qw4HyCpcGHuW/42/93DBONqzpTVsog/KkEQdYcGEcNlA+Q4URKm1SE?=
 =?us-ascii?Q?RjzeBA6YdLvZFWJ4QE6qp/WTEsRX30viw0uwi+7URl4pUjtyRn3a7AQjYdPB?=
 =?us-ascii?Q?LGvhBGIFRoW7+u8m3W1Yq1v+FXxVTONOOyLlsWV52azsWilgdiEpZPrHmPQx?=
 =?us-ascii?Q?KzLrtw+gPLGbZDl5Uzfx0g54vDlD4Jj01d65obqUedy/6p1sL/wiZ3X09miU?=
 =?us-ascii?Q?je6ur9QW/5kkN9XI8vex9y+O?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366007)(1800799015)(376005)(7416005); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EYE/cGVSQGhG3AAZU0KTWXqphaAKV5L6Za2N0/8K4SUA8QYGdojDYYj7osIn?=
 =?us-ascii?Q?AK9acUUhUqnVgXE7LqZG47jM2sF3ROk8FWd2cwxqS/IoiAYm0zaKw4/Mk2hG?=
 =?us-ascii?Q?tRarudxWqn/bL1YgJGLRWp52XdzsAIkBLqLTFOog3rFTewxCBDELYs1ziNBf?=
 =?us-ascii?Q?xfWfO314k2sHpOiGamIDMhZPF44ECmO46YjNTvdl0xi9/lb5QiRIbJKSkNnw?=
 =?us-ascii?Q?1vsvQGvKHyMC0F3oyTkAaylkzwhOaczA1UXK5faIA7qZgnV2T6zZd3UGIw3G?=
 =?us-ascii?Q?V0TRBMpfyJR2vrMzn17+ltXrYkBwNmlAwVAUiK6Vzkgu4OLx1NhAR+2PC1g1?=
 =?us-ascii?Q?v540f5ipIhHp+Mo7rMOw/P84C0Klkje/JCSqaFTArGifXmApTucZwymITtzs?=
 =?us-ascii?Q?Ja1PZ7UU+BhHs6aJdi4tAsQ2PTVEs5FVH55MgFDQ6BL4/R+fyd7EfUNIloQx?=
 =?us-ascii?Q?VFFv5xbmh1ZB1pXDcMVxuEOqWCs8tIkSEsSc5rBz8oKrA8DrZs63IHnepO5M?=
 =?us-ascii?Q?rZ7XKlMLh3aW5P6NIB2o3cAM3EGsn9YyZAi79BbHHPJgHmQYwYoZ4cCdjO0y?=
 =?us-ascii?Q?3048ftbKVBRMSJNl/hR6xOM7jhrTxbAWwX9F3o8CTXXKYkgoniXWkOcmU7Za?=
 =?us-ascii?Q?oyRvVWHc2I9EVRsyV+bMgQ2f+pSj2Z8bst+e73l0B1C+84NU/BQ6TC8Rmnwc?=
 =?us-ascii?Q?Fa75VN4GRztkLa01qfIHlalMgryZfk72DtogP0Ml4Ta50Tv37pW9V3U19NgG?=
 =?us-ascii?Q?PvvDzADUldOa1RMXcuyfPvLvraaLrK11yHx7LekN3buthBdAo1cbzpDMM1Z4?=
 =?us-ascii?Q?urU00sACDhLWr1PtCj1zDz8cPSEscS7vZpy0Q4TukpAmBlMZVy/UvdOJlt/b?=
 =?us-ascii?Q?S+Inzthnbss/CYFBlT+m1hDMXNyQUxkcEFHZMtxCx9jPLBWQkDBZ7+WeK7dd?=
 =?us-ascii?Q?OfgWI7ENAaCTSag/GDLHm0kXmJvwa+RspDrqf+jZ++yv/whaAIcz+HhKuXc0?=
 =?us-ascii?Q?Q1T3IPqcWHPtvJOMIMS+d87WTgYxTlaSlFAKlTC58be1v6q+R6BNB9DdYCib?=
 =?us-ascii?Q?SmPtve7jDHxYK3LYF70xrq3yb3o4MxRvix/P7H4iLASXO0q/d1Th+x5pFfMN?=
 =?us-ascii?Q?qxaB5FRLXLcD7NwX9w+Cnt4GBi1O6zXQRBGB0a3MiH9/2c6EmQtxV8FCZLv7?=
 =?us-ascii?Q?cS0fmw4koxOB3DsZJJPxGMT9H/5BErV4dn+04Ix491eZ5xXiizHYFjfS5XgB?=
 =?us-ascii?Q?xiBhGOxP2X+kN7h38ZF57WoM4lxGaUvsWj0JOfMWLJxU0sh76xSJyacvMrz2?=
 =?us-ascii?Q?qiO9XS74GhSAcXps7l5pWVPnCNU+n0n9v3mltq8SpC+AYFAMLsL63KNW9Ntv?=
 =?us-ascii?Q?SSYXbQRRw8WcGZC+TWgT4kKGnGL96mty/39WDA0LbqWB1D3TUEIZ2ZTdFZND?=
 =?us-ascii?Q?B1IU2mWCItk4j1z7AscGO+zoWZ8ygY/XUfntOaXc3eKGhGLH+GhDsOVMhBjp?=
 =?us-ascii?Q?0oZqIm28VZ3RZKpjCJrk2cE8IVW7bsd6muu95o/v1DkB5qJzoxx+T9z6ilUx?=
 =?us-ascii?Q?YBpRoNZKBH0fSnH2u9zQHFRILY33HH4R5ZOyYF/Q?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: PdNy1gSFufYalsyMzPglN85PRTF7WklsfeK9tiy707vzpGBZfah8+ZpTuCFaAVhq+/lCl7EPjMtZqMyTFJJSrHWWQGgT6Fo5o6MUouL3LaRjWPQyqRPiMSLsfdct37xpAmb82685oUMIAgoGGDb4etsUgOsiKtYfwGz7cEmUFgzxRFEWse6sCYEClK8sJHbB88i9eFzr3nl2jC8kYRyvGxnfxma2P+f2zP+ZUMsC6F9KmBV0X95MXSkE4AOKGMdTUPsG6ybnMvLa5is28YlfQMntyVOUTkvYPtdj9fZFPzzjJ89QxV1pbK+gkatlFvpVg/G1mIH6P31DKEy5zRRcx6umI3r1nHQfYQPrUFv76zzQrxg0fMRBkTEleO76LgXKvQkwNpN4C9T0uqWt2I0xY0LLtxXOGkLOch/98yngDZigjNe5+6bematAlbK/RHa1hChf21TIoLXaCGtkt6HaAe2C74ADojDNb632Iu6+cKl+p7Q6xbosRaqV5N4osntyxKJavRvaEeP9Jd1V/41sgyEywSDkxRzugWHgdPDDBGtkGv4wN6kJqgO9a5wIyYlLzS+NqFPBibf0nrb2fvEt5Gs8oEbX7oA11h+SsF1j+tY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd57e139-f5f2-4843-63d5-08dc86fc37c6
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Jun 2024 14:15:00.7128 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PYqOefQWUMeQ7+h2WHZ08KDVmp4cxAMCbvOKuIhioGxUC1Dulu48p+ouBVErx05WsvTccN7AgEqFtv8+3Ntxww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6674
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-07_08,2024-06-06_02,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 malwarescore=0
 suspectscore=0 spamscore=0 mlxlogscore=749 adultscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2405010000
 definitions=main-2406070104
X-Proofpoint-ORIG-GUID: Bho40GiJ5gunkTAdUVg42Cw5_Hb6WENX
X-Proofpoint-GUID: Bho40GiJ5gunkTAdUVg42Cw5_Hb6WENX
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
 The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBKdW4gMDcsIDIwMjQgYXQgMTE6MDc6MzFBTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gT24gV2VkLCBKdW4gMDUsIDIwMjQgYXQgMDU6MTg6MzJQTSArMDIwMCwgRGFuaWVsIEtpcGVy
IHdyb3RlOgo+ID4gT24gV2VkLCBNYXkgMTUsIDIwMjQgYXQgMDE6MDY6NTVQTSArMDgwMCwgR2Fy
eSBMaW4gd3JvdGU6Cj4gPiA+IEZyb206IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+
ID4gPgo+ID4gPiBXZSBkb24ndCBleHBlY3QgdG8gYmUgYWJsZSB0byB3cml0ZSBBU04uMSwgb25s
eSByZWFkIGl0LAo+ID4gPiBzbyB3ZSBjYW4gZGlzYWJsZSBzb21lIGNvZGUuCj4gPiA+Cj4gPiA+
IERvIHRoYXQgd2l0aCAjaWYgMC8jZW5kaWYsIHJhdGhlciB0aGFuIGRlbGV0aW9uLiBUaGlzIG1l
YW5zCj4gPiA+IHRoYXQgdGhlIGRpZmZlcmVuY2UgYmV0d2VlbiB1cHN0cmVhbSBhbmQgZ3J1YiBp
cyBzbWFsbGVyLAo+ID4gPiB3aGljaCBzaG91bGQgbWFrZSB1cGRhdGluZyBsaWJ0YXNuMSBlYXNp
ZXIgaW4gdGhlIGZ1dHVyZS4KPiA+ID4KPiA+ID4gV2l0aCB0aGVzZSBleGNsdXNpb25zIHdlIGFs
c28gYXZvaWQgdGhlIG5lZWQgZm9yIG1pbm1heC5oLAo+ID4gPiB3aGljaCBpcyBjb252ZW5pZW50
IGJlY2F1c2UgaXQgbWVhbnMgd2UgZG9uJ3QgaGF2ZSB0bwo+ID4gPiBpbXBvcnQgaXQgZnJvbSBn
bnVsaWIuCj4gPgo+ID4gVGhpcyBhbmQgdHdvIGZvbGxvd2luZyBwYXRjaGVzIHNob3VsZCBiZSBw
dXQgaW4gc2VwYXJhdGUgZmlsZXMgaW4gdGhlCj4gPiBncnViLWNvcmUvbGliL2xpYnRhc24xLXBh
dGNoZXMgZGlyZWN0b3J5LiBUaGUgZ251bGliIGlzIGdvb2QgZXhhbXBsZQo+ID4gaG93IGl0IHNo
b3VsZCBiZSBkb25lLgo+ID4KPiBUaG9zZSBwYXRjaGVzIGFyZSBhZGRlZCB0byBsaWJ0YXNuMS1w
YXRjaGVzIGluIGFub3RoZXIgcGF0Y2ggd2l0aCB0aGUKPiB0aXRsZSAibGlidGFzbjE6IEFkZCB0
aGUgZG9jdW1lbnRhdGlvbiIgd2hpY2ggbWVudGlvbnMgaG93IGxpYnRhc24xIGlzCj4gdXBkYXRl
ZC4KCk9LLCB0aGVuIHVzZSB0aGVtIGFzIGdudWxpYiBkb2VzLiBPZiBjb3Vyc2UgYWRkIHRoZSBw
YXRjaGVzIG9uZSBieSBvbmUKdG8gdGhlIEdSVUIgc291cmNlIGNvZGUuCgpEYW5pZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
