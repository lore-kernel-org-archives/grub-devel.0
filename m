Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E1C4ACCF9EB
	for <grub-devel@archiver.kernel.org>; Mon, 27 Oct 2025 17:17:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDQqY-0006uz-Fc; Mon, 27 Oct 2025 13:17:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vDQqP-0006ii-2B
 for grub-devel@gnu.org; Mon, 27 Oct 2025 13:17:26 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vDQq1-0004Ie-4V
 for grub-devel@gnu.org; Mon, 27 Oct 2025 13:17:20 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59RDYAdt019696;
 Mon, 27 Oct 2025 17:16:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=4SJx8fZOtAcFJ4thin
 z78YzWOShSnBGcVr4Hh3XDk+Y=; b=bnFR9TZF2V7x2Fp0PFDhq1996AV3HW585H
 lZzzxIpqWYIbH9Vs3JCl6BzK6CidO8ASRkxseAaZfa4RqY2GinfUKuIP4Hwz3F8S
 eZ6aA6oMQE9+tZgBGI2NTrISY83TuYjh+Mbv4TQl33VvSMgBNYVsulCbOUOOg9RJ
 jvIg6c4ioXk6IxAL+EMzlAk258gjcy9gxsfWmYLM+adqtKJO/kwD1pUf/CZjxyl+
 XAk8qlUCKrV18B0mlPkTKmoxj0UN3f0lTipkd4vY3cvpPI4pNPD9NVTof3FeipOY
 6HC8/F6+OQ498jYkQoJiFsgPKht2lPi7pHWvfAizsVBgYfF21K5g==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4a23gvhesx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Oct 2025 17:16:43 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 59RGlixL009063; Mon, 27 Oct 2025 17:16:42 GMT
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11013004.outbound.protection.outlook.com
 [40.107.201.4])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4a0n0eajtr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Oct 2025 17:16:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ItBs44n8AWTxBKr12BYzGZgccwDo4VPqqppC2v8gYDdXF6kIZuM5KukzVk2gHkA4Ym250vPM/q4y0FEObm7DNeMGMDy+O7bqucs0mze8bGR5zYjRsmH2+rrt5spa7xz6E2AXaGdDvPoQyzbBmVL+cjs1qTA6p42lbK5V9yIQfF5OXjX51xNagbzC20UIHLA/ZpGvYVa1ck9OEJsRJvtVDDUaKfWPRK2ZXJRI9dIB2fRL/RNGuXaIHx3rOhD1D8KBKC/5cV25YR5iDkpn1sBLyfdndN515Il4MV+5j0GOCx6VnOEKV1UDp/azQvEj/0ukJ7K7pK/2KIR3AYSuPmh5Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4SJx8fZOtAcFJ4thinz78YzWOShSnBGcVr4Hh3XDk+Y=;
 b=xDmMZbXgZ55GHyWpwymdgbhaSG0h9Bhbbb52DrEUZnkpt/r3MXwIoExq3E07X5kFCXn4JWkDFlsliSzGM06H3yvMErhoUnxbW/jz42YRw2UfoQYP6PClpH1F4V4WbL6EtCwgCbWsxkxbK9WLY1uYC5OcE9zHrEDwqNe2sMgt3+3DyE9kMjNzYH7D4rV+1mt4wIJGaURC5qGM7bmMmRJCe6H64xjZV6tuSITgA+WDxe962z6guKBpv3UajQezjT964eOBJYw98i0Do1U9DyeFzy7Yi0zlL0/Sq9HYXx8ikkkKmz/044Kx1CUwWQSv7UWNMR6wlAQ13ko9yDFVNB3DGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4SJx8fZOtAcFJ4thinz78YzWOShSnBGcVr4Hh3XDk+Y=;
 b=hHpTf7SBK5Q1zn2GCJHbHRIYxdgjBrvdrmlxX+eNK8jNyV5IeUt0stVdcPH5kARrAuwV7KrJ22URPTcAKzpCbonkop3oVH9qgk6vB2TEAXmg79NcSHqRMA8fPr3bPFkcRrHMX+A3NWbCbAFuMDIFXdF229k7CrGgKiPq3AM2qaE=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA1PR10MB997558.namprd10.prod.outlook.com (2603:10b6:806:4ba::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9253.19; Mon, 27 Oct
 2025 17:16:36 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9253.018; Mon, 27 Oct 2025
 17:16:35 +0000
Date: Mon, 27 Oct 2025 18:16:31 +0100
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH 0/4] Dist Archive and Clang Build Fixes
Message-ID: <aP+o7yb9q5BOdcu6@tomti.i.net-space.pl>
References: <20251025155340.578883-1-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20251025155340.578883-1-adhamilt@gmail.com>
X-ClientProxiedBy: BE1P281CA0497.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:7e::20) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA1PR10MB997558:EE_
X-MS-Office365-Filtering-Correlation-Id: b100dc88-27ff-4543-0118-08de157c9549
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?CRdl5PwxoArCD8YXHHE1zlceZF3bgUwK1CCvSvOEV2rtmHmMUVca4/qSrEH5?=
 =?us-ascii?Q?xXg85o7VnzzNOG4LO9ymm1XOM1oEmEc1rAZ/l0CLKKL+qxpbfwEMJ8t84cFd?=
 =?us-ascii?Q?81E/xRWZhx+xQ08+TdNn9Ms/1+rx24b8X0rdk6zgW6RJ5t8otWuVtFYX7rkj?=
 =?us-ascii?Q?3Az+uZmhiC9u5W+depGIUgZdpTBVDwS0etl5wJY60S2P6bzxfsM8qz2+Hbge?=
 =?us-ascii?Q?8kVIT98z9UyleudNXK5fHLNBLpzhNrezbUUWZoHA/8LPyPHqnlLJl0cHfFEt?=
 =?us-ascii?Q?qyOW3i5MWxN7Dnoy5UFax5gT7P/T8EHlxKY6WVJIP+74r8UlJLvV1w5ttdG/?=
 =?us-ascii?Q?L5tcVTtTksY5JCPGgUw/HRVzblYvO0Wyyy8m0fJ9uE/9PdxJw+dZV3RPzCXj?=
 =?us-ascii?Q?xrNmyBwdJ9eI/2g4SsxLixFaOG+LVxa4Bos1UT0Nv7aO7ElOu/gnggKoEXa7?=
 =?us-ascii?Q?VNag5ofnjChe/PuWqXicySWA82UCdekcsgdasxt8b8r4uZl6JsdEOujAFhu3?=
 =?us-ascii?Q?QSTFDiOcJtiTw4kquLoeKqD997HXZHOwBAtXwWotJJuhHlln30sI/BlRn80G?=
 =?us-ascii?Q?nCbQNrc1B7BcElKdIygnLqWo50qfvrwW8m3LrEZrlziNUgwuvXLyQRAaD+mm?=
 =?us-ascii?Q?oRvC9whNFPqzTLyZ5Z2awXRapeCaig8RMH1T74jfglqgO2Ln9VN9npgjpGyP?=
 =?us-ascii?Q?o4ixEC9RsuC7sdDkxUNjkE/YT998gk6uy2PCGA7qOEXKvwFAc5QpdvBv9EkQ?=
 =?us-ascii?Q?fhh+/h1TW8HsJ1la7wNMvbnBIitz6EZrAm1DXBeVXuvZHAk/QNr2o+va52Os?=
 =?us-ascii?Q?F3Ac9hdQ673ZI4IoZi3TXvAWys+K8Mv919ocFZGoApAzlsvEUl7NU7i7627j?=
 =?us-ascii?Q?WH3/Lay/NdpLVJD/F+dtZmfkIHSw05/dHkNmEhaLITjpAqIErFtl5Le7uISY?=
 =?us-ascii?Q?fK8gibaqFLgvYER12w0KdaB60e+++jaf1MqpisJSff5qDPocASlwEdslKzbg?=
 =?us-ascii?Q?fYqPRy3c2Q0+zZ2/GgQZ0QQkmMOk6tU3RVrks43eOiBnmdb62EvRb3IcnlE9?=
 =?us-ascii?Q?HLSA5vA8wVryTXqnOXPhh1mGBohy4CJ+rIdroWsICaMH41WzoQUwZVlOh1V7?=
 =?us-ascii?Q?xwFXEkHdYW4kBeZe3Pfaq0P+4D1VpLb7Ud+B+7nrUIZXHOTDfGvDThJVznxF?=
 =?us-ascii?Q?yuQk6F+eznZcgHlxR6GGrWvzGcfOxYt56uAR5yITc9nBckStOraj+UqAq0EK?=
 =?us-ascii?Q?VQdV16j34h/BRwE8m08bvDoSN+EaLf+1xJJONBoOCOD+Ajl2//aKeDXoXd1l?=
 =?us-ascii?Q?92UP2Qa/YW2/0jMGoIH3tYlcCna5Gf4wMYfzC7CGg7Ca1kCphIV0RG4mDfAI?=
 =?us-ascii?Q?/anLDvtFJUqshVt126j9v+AgT5bgZxWyo3ahggHJSyxX2J7Sio2EhmBGAd/R?=
 =?us-ascii?Q?ghRu8DfnAZLnp55PoGjdqrU/DNaCc4HD?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?I19tFThaJFsgNC8IcYWUplyLll4wD+C2q0roJrw7XOdFj+DbrNZZKHiQvwnZ?=
 =?us-ascii?Q?1/v3ffOMx5RfwhTULyxZbUCPMQdCNE3rwVJJ+mvETaHLjoew7wPGRmMMrlL7?=
 =?us-ascii?Q?RpmHK2opDet5iF+miK6hLfEghsw/MepH7gtE9+87lus9vCA0Oahhi4ANeItF?=
 =?us-ascii?Q?DI0V5190HKW42SbOnXw2EjJFoepiYB4M9wEwu+tUj1e8PafdzHc7DDVrDQ3e?=
 =?us-ascii?Q?6OexpN3DgdHxTih+jP2kFFM8uBbG/PKsSoMr2NbZ5QSLmqvVp3eh8eiTJXhh?=
 =?us-ascii?Q?e+IF2Ykj0FzpBvlGel3sIDyi09c/bogQwizNk4/7NUMkx1hzltJvG4e7fDNK?=
 =?us-ascii?Q?a0jZxJKvVNOs8epsYSTzOdYrQNkMHZbHPmTXgvCHi6+XBxN6Oki8amMyNEs1?=
 =?us-ascii?Q?rhkiuSJdewMdt8gHwERcbL3VHNuZEkegnqHkaDpgxitTkmBNlqBiSQ5X+qL+?=
 =?us-ascii?Q?cLIRaMKhbCMl/rxj3oy/tQe0ugeB94+uGaWUzac6Yt4muDvE4sGL+lg73+CK?=
 =?us-ascii?Q?LZzt/JmPk3/CFvMoDJkNQJlCY+tuqBww1jwz5jjhvybTZ0y+//lJ1R+4vDk1?=
 =?us-ascii?Q?SypluednuLl1Ys/A2FxvGAi9SN1fMI36qVf9SJWC2nUHPmij6kg4RVHulIuz?=
 =?us-ascii?Q?hFZLWiUvC7eZDiNH3r2+BEfBKtQjNU46gx88O62+OkfTRh730H26L2jj18aV?=
 =?us-ascii?Q?QOGXdLtuMzAxAyw1Ff4dvniXwe833mGNPdMkzjckaHRN1HA1qF9ifeIle3QR?=
 =?us-ascii?Q?XVkgQuVEIFiGbacjhF6ZqF2oZfDdMjO0EhN/c0jzVlhAdUz/KlFugkEk4KN+?=
 =?us-ascii?Q?J3g5rAaZQq/t81axSSYiBIajGkFN5ev3+8/iA0EHKzhpvlKkGlMQeZocn/Fc?=
 =?us-ascii?Q?VFBjvk1dU9kulYlpZHanXZ9/7bOWtjryYs1efOUXYwMcjYiZ82UpQz8SzNm+?=
 =?us-ascii?Q?QVsNENLN5NBsVrR69xHFDGfoRqiA+Y/YglstpLwi3nHTBfC737FYVU/BTDRR?=
 =?us-ascii?Q?jwC61nj/4CfPor7uWgI0BNG9T5FC124iHZMGtY1abg8M6lFVefvhjXt1pfWE?=
 =?us-ascii?Q?U3CdF7C67N3LIACpBrcGnsCKrdLIbFKFQ1fWPWow1GIlFzbWzdzJDxhTKb2Z?=
 =?us-ascii?Q?OzfoGHnRS7T+HT7JmwcCTEck19d2JPhszZWN6Bh1VVz9xj9+oj95CZUIlBqb?=
 =?us-ascii?Q?ok7jPFE86rN47Yj28RhHJDdhatu04PgZ5ElNyrhOp16JIKUwSiSwrH3EVV1p?=
 =?us-ascii?Q?iev0gEeTK9Tg54gVu1gh1WBYL/Cj1+Aeiaeco8u7wwk1z/LJ15x1Dd/ph4y7?=
 =?us-ascii?Q?ZWWf8l4eMqgrJV/DmNGLM8Rkr1S/ZYv0GaekAVaofKvIvekxIx6GT98pgOdf?=
 =?us-ascii?Q?e+aD/tB9Jmdl4h/r6x+mMzFAwOmSA1DyqW5UYJxxQ7Mn1G8U09yXYIQ+s3FC?=
 =?us-ascii?Q?WYb18lzbxXZdbWyHirv741MQSNOyW0DO9SJXrX8VcDnFIeFEqcySrhpOteD8?=
 =?us-ascii?Q?gMDtPulkg/2BkRt0qdAoe5kQFnPPYDslZfs7lmm3BZvKKGtdtKie4eHP9h7W?=
 =?us-ascii?Q?ILEo+B5zIP+vu3EdVeztaP7Z/nsFlom6XArt1SeY?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Ezq1toiFaMEQDA0nei8tUFXi0ziejkuRIkaiylJqjKckTvtrhL7ang3UVNn2+66Uwh1P/oGg3qR4AcClOYz8606iFwZBin+3SwzbC4+6pChbcKneqwGhgHijDyizpMDV/g+NqbW/8KK+dAho6bubLZO+wvk3Kc5k8VnBPx93EExggT0rBKhlryECYH0EafPMzkUrHX8exnAPed6x52oiIX64m3DfQAfHaGwbTGZc+HwuWH8D1B3l8h5w9+NdP1Ye5KqOuqkthIC7PPhQTGgb3l0W0nhs6dKgxb3UvMpVc48Ps796OqWLYmkBjG0QZbwvgMMZSPjuhJpLqFWZ4l9CLs/TlWB2yKpLw9/uKeiHIHVKP5YlbYHNBbpWm0aQQ8HcD2jzJ2R2hptrr4wmkZBTwWtn7booqRMYxXAi/oEd+tloNOx1ODscQYoEpcDEJPVoCQ7lGE8dz2Z2ztjYbfvlxaDpEiA1A62NK2MziutjKt3q1Fkk5AosJt1fiSx+Y740JUc8cIm9pZH9ljjwxwyLt8VydQrYzll0aEo+FAvSQfUy11JoEQzhVlckSKf1/fq9y921E8y+G2/adWHtcJv9YtKRaFBKZ4LDi7cTHE6A5gA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b100dc88-27ff-4543-0118-08de157c9549
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Oct 2025 17:16:35.9205 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o/UoxmU+Ix2f3OJmN46pf6PQ+EbTFI26LBm2HZp6BVE5tCZKhmN1krPmDMWRn2c0baMtZAZAri+bkNmyr4HycQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB997558
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-27_07,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 adultscore=0 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510020000 definitions=main-2510270160
X-Proofpoint-GUID: gZdMbKg6AEEvOsViyqAvKAs89N_QikA_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI3MDA1OCBTYWx0ZWRfX3/uYfEOqAn9T
 DHF8wSHA3IuigEvULvfbE1Ma5pucFRAynjUQNM24LxAz8QSjvTBEKMUPs1KIgdP/UaO6YVet38b
 LWl1Oxi3s4h2DXW5cFD+fpyjJyZqvC215GM9N+0G6IXGQUtJfR0XitKYaUNhkJSK4sGRkVREJu0
 mRI3hc/b6IsmpDmeyb5gW8Cj22Y9lWK/9qEUVeTGucDv4vKbFObq3LQS7nRChu8orTsJyQi0Vh6
 3065yhvNy8/c+SHrXAgx3OX+mvGu7Quym+elpJ6LT+JBG5Oqdc3k+KKgzB2UI06myJzmKoBw7+Z
 0pOqiclrS5j8UlkXRQcbgU1iyI8NmyHXUc0MEdTZFzfPkbFTUqdcx5N5Qow5ey0QEt98778Udqt
 Q+hR3BE9K3LITm2wcknkRZJFD5lURDnpwZRZzOoQx6IlorNvFOc=
X-Authority-Analysis: v=2.4 cv=HsN72kTS c=1 sm=1 tr=0 ts=68ffa8fb b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117
 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=x6icFKpwvdMA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=yPCof4ZbAAAA:8 a=CuCKfVwvB3QMPOXMETAA:9 a=CjuIK1q_8ugA:10 a=ZXulRonScM0A:10
 cc=ntf awl=host:12091
X-Proofpoint-ORIG-GUID: gZdMbKg6AEEvOsViyqAvKAs89N_QikA_
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gU2F0LCBPY3QgMjUsIDIwMjUgYXQgMTA6NTM6MzZBTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IEFkZCBzZXZlcmFsIGFkZGl0aW9uYWwgZmlsZXMgdG8gdGhlIGRpc3QgYXJjaGl2
ZToKPiBNQUlOVEFJTkVSUwo+IFNFQ1VSSVRZCj4genN0ZCB0ZXN0IHN1cHBvcnQgZmlsZXMKPiB0
cG0ya2V5LmFzbiBmaWxlCj4gVGhlc2Ugbm93IHNob3cgdXAgaW4gdGhlIGRpc3QgYXJjaGl2ZSBz
dWNoIGFzIGNyZWF0ZWQKPiB3aXRoICJtYWtlIGRpc3QtZ3ppcCIuCj4KPiBDb3JyZWN0IGJ1aWxk
IGVycm9yIHdpdGggQ2xhbmcgdGFyZ2V0dGluZyBFRkkuIFRoaXMgd2FzCj4gY2F1c2VkIGJ5IENs
YW5nIGZsYWdnaW5nIGEgbWlzc2luZyBpbml0aWFsaXplciBmb3IKPiAidmVuZG9yX2RlZmluZWRf
ZGF0YSIgd2hpY2ggaXMgYSB6ZXJvIGxlbmd0aCBhcnJheS4gQWRkCj4gYSBjb25kaXRpb25hbCBj
b21waWxlIHByYWdtYSB0byBhbGxvdyBDbGFuZyB0byBidWlsZCB0aGlzLgo+IFRvIHJlcHJvZHVj
ZSB0aGUgaXNzdWU6Cj4gLi9jb25maWd1cmUgQlVJTERfQ0M9Y2xhbmcgSE9TVF9DQz1jbGFuZyBU
QVJHRVRfQ0M9Y2xhbmcgQ0M9Y2xhbmcKPiBtYWtlCj4gPG9ic2VydmUgZXJyb3I+Cj4KPiBBbmRy
ZXcgSGFtaWx0b24gKDQpOgo+ICAgYnVpbGQ6IEluY2x1ZGUgTUFJTlRBSU5FUlMgYW5kIFNFQ1VS
SVRZIGZpbGVzIGluIGRpc3QgYXJjaGl2ZQo+ICAgYnVpbGQ6IEluY2x1ZGUgbmV3IHpzdGQgdGVz
dCBzdXBwb3J0IGZpbGVzIGluIGRpc3QgYXJjaGl2ZQo+ICAgYnVpbGQ6IEFkZCB0cG0yYXNuIGZp
bGUgZm9yIHJlZmVyZW5jZSB0byBkaXN0IGFyY2hpdmUKPiAgIGxvYWRlci9lZmkvbGludXg6IEZp
eCBDb21waWxlIEVycm9yIFdpdGggQ2xhbmcKCkZvciBhbGwgcGF0Y2hlcyBSZXZpZXdlZC1ieTog
RGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KClRoYW5rIHlvdSBmb3Ig
Zml4aW5nIHRoZXNlIGlzc3VlcyEKCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
