Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E7CCCC54756
	for <grub-devel@archiver.kernel.org>; Thu, 22 May 2025 08:36:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uI1P3-0006sS-UH; Thu, 22 May 2025 04:35:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uI1P2-0006sC-RT
 for grub-devel@gnu.org; Thu, 22 May 2025 04:35:48 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uI1P0-0006F5-HS
 for grub-devel@gnu.org; Thu, 22 May 2025 04:35:48 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 54M8QxYi025886;
 Thu, 22 May 2025 08:35:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=tWEePB3bFu2Q3RQOgY
 47YGVhgUb4ng27AcHm+HJKYD4=; b=Gra8ZMDXMUlEJQGmeCdB8xweueurxtFyg1
 X70vSg+eZdb73jsnTlPVvUtsk8feSwifitWk0wtAv4CdddR8UkrubvWYvSNVKwPy
 1ckzpxLGxR6OosTAFvmYC+BPxfiKSiEqSCljXuLQu0gR5n5XH5x9JmPprCFQ8Bkf
 4YbKtLXFayggeybhTVEGsEdjPfpi0i12hBOBivewEfgGWaAyDalbgS0jScEFZ6fn
 HjAtV3I+TWVhsVur6NVB5k2kBvjZ3FR+iBhiWGEni0Z3wD5NDEqt0HPmYwKroacG
 NchBpVfK1bng1ArxK18HGbuhtKyEtRlyfsLHzh5o9/gYXCzKx6fA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46t0e180v3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 22 May 2025 08:35:40 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 54M7mq9J011274; Thu, 22 May 2025 08:35:39 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12on2059.outbound.protection.outlook.com [40.107.244.59])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 46rwep56nf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 22 May 2025 08:35:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HxuscTohNmHP18RSTWIoJz1zC0zlSliGaIPUdeuGhhq4JEAH8jbGIhVZWDnxV45hK6rccV4ITm1rPWCdVSk3PBQ/9jpFoA+fCM83bSnvJ83zQhoB5rErzaGx0UY0LfEGmHV5X9N4Zilq76EG4viZ8CM229CrPg8dUUGzOTx6TEXEN9jviVahvyalQ4iteO76LRb489kALA2Yw+EddcjhsTheq0+P4tYg464hQwUmXHA+s+OI/l0QWcohA0OIHtlNFx8ceatQTCutyhIS/p5ujqVnGGqMh8uns8fWW/LFIz9P/6xOVdGFekYR+VGUfFT9KdrfMWsimgxupPOZiORSsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tWEePB3bFu2Q3RQOgY47YGVhgUb4ng27AcHm+HJKYD4=;
 b=FLm/OeoYJTbKrNasaoTe8lp7PT1NmMeKgOFax5sZJU3TnYMl+BmWpWMqs8XNP/Yde0vCKjXRA+uhnLGFa/macSmpfaF7RdztuYB4UWBcL/Eyw7V0LJLdg98ccHfYzycxEAU19AwoyIkU8fNvDfzqTcvSbNiSPHlJTfQYUryMWFZzNNfhspteuY61BmiMNfAFPdKPBsOr1aUBnAWwcKihgEazR8iZfEbRb1XH9AfwMW/GYtscB7noat53l1f5nICI6Tg/DKC199vthnnc4YbMvVrnN8O/4Fg6UBGGYgpSe9+rOot2xS6yqcXvoXm6aeGDTCvsC0OSdY98ogSrKiA51w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tWEePB3bFu2Q3RQOgY47YGVhgUb4ng27AcHm+HJKYD4=;
 b=cHGqOk7SANqA7elPR006rsXKy254/ZpyYY3voP+drtSsdo7CcQh+79kryH8Yclvar+zmCjFr2BJTgziSbyQ4KvW/J7DZgFNR0qZyhW6aEQ44aOKoHLpzw0ocBLbEaen3TacriG1xcdHbBInKL5HyT6ioi6/MjMzkjgC0mlpO3pE=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by CH0PR10MB5052.namprd10.prod.outlook.com (2603:10b6:610:de::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8746.35; Thu, 22 May
 2025 08:35:35 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.8746.030; Thu, 22 May 2025
 08:35:35 +0000
Date: Thu, 22 May 2025 10:35:29 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v3 0/5] fs: Test failure fixes and fuzzer fixes
Message-ID: <aC7h0Zn9AWreHSRv@tomti.i.net-space.pl>
References: <20250522032041.32043-1-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250522032041.32043-1-adhamilt@gmail.com>
X-ClientProxiedBy: FR4P281CA0150.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::16) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|CH0PR10MB5052:EE_
X-MS-Office365-Filtering-Correlation-Id: 864da8bd-b531-4411-0a55-08dd990b9f39
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?x5MMuFlzBjROQll4SGQv4jPzHd1hqgScjS9L48bcyTyVZuA1zS3BUW5CHKvK?=
 =?us-ascii?Q?1k2EGiIU8qZcgaOx7itNU57DoKGwf4EzhgtDUCDL4giT45IE71UQytFxnsDJ?=
 =?us-ascii?Q?OJol3zv2ENDMlmuHqYTwUUw0Pn7IlZkNsRykjOKpI1BcjXyc8f3d8tCu/lwc?=
 =?us-ascii?Q?4AfAsqolHvVh55G+agFZ/KZ3SmgHMT4ovjE9nMogbtqJdEurMJ9h3PAouzal?=
 =?us-ascii?Q?+TFsoAtGOiPyPS7I14JZE8YdU6B86YpxX6uP3dRQVI2wcarLFTeacba6Sbhj?=
 =?us-ascii?Q?EiQMbwQETxTLfAfB6KSkz8HA+EeHotvYJaH2TI5rjehangqrOEKf7wlR3MIz?=
 =?us-ascii?Q?pGIosBNyiC34LKgtwtlrBJLvYRnxiRXkBPP8AzbRKlwQ9juxkew+l6nSGYwW?=
 =?us-ascii?Q?e1NSjjOMpyOIufHcZ5RqzA6ojHPT17pHZxcqTMwLuIbLWMHAE+vxLVWOUjXx?=
 =?us-ascii?Q?r1A1DkvzryOg4iqTkHQkyQpjB2p+4JdjqP8bhhXMUYraqxh5SXUXuYGUmBbY?=
 =?us-ascii?Q?zykW2PxS13CymJNN1DX/Nq+yRQloIwEJBj4s8M6UOTak2pqr83G6HB8muL65?=
 =?us-ascii?Q?YmNTYCvq5zXHG8dBgtUWAljLJrCiRGISjCpnxzqOG7IAeD6xrfjKVyu36dKL?=
 =?us-ascii?Q?GcwYgVhL5zHOfFR2Xu4HUQiNhpa26jaA1AFdxk1S56GE73g+wRVdTFwHs2vt?=
 =?us-ascii?Q?8BlCnJRCyXFc4y0M9FaJcGBLfndPotR+4FHiC2cskuKD6zw9TJyZbMtPvm1D?=
 =?us-ascii?Q?znTNpNRAWdBtDPjWWGbnwez/WVL9ixiJa1Ivdu5E1t4H4nG6Qlf7rM7+M5yV?=
 =?us-ascii?Q?IixbaHtVcGxmJ6eMjLpY6/RCLDkA7jk6PMfbFgOvPdLe8EtlxEC9XNm7K/2V?=
 =?us-ascii?Q?Gk309BnVZ5UntCwMKJwdU6N6uI1e3m/p2cqNkGzAj0qmE/zlIFtb9/E4psoQ?=
 =?us-ascii?Q?vYQZ12ktpibdGIq2Ve5Mfe2KR9zXVh0QHfXEdBh/P/5wTl1oOrmt8d+NJA/A?=
 =?us-ascii?Q?weVxrTX2YHkqTHGCFtys4v5wiiG3ik+9IAKNA8wvU3GcEKrav0DDkgUhJpOa?=
 =?us-ascii?Q?U1Lrcgeb4aGa9Ja7vlmIqRtSAqS8gVZAWzhjKqPROVdAWRSJxry9Uq9ra59u?=
 =?us-ascii?Q?FI/Oe6EbXrJ/4VpKmNdWWnji6XMsWPgx65WY6mPiuylFLOAW38zXM3hZVcjU?=
 =?us-ascii?Q?vj3yoViComBvkSo+ZthMfXAPVUva42/jAlM3YJE/sHZB9RP+Q4OPyQuzY4P4?=
 =?us-ascii?Q?uOf32/qnqziSpsBVGQ6MhOKD0iVx5yH/O+TITmf3Z5ItZC+ujaCoSEqYR0zZ?=
 =?us-ascii?Q?Bh5MmQNa4b77YgeqSeOgkzfGuNLz5wbj4owVpX2e+ANjY39jBpl3T58Bgqpb?=
 =?us-ascii?Q?8F2dnUoVHrtAIWV3Ufe5RH6LGFnUm+jEm9Ych9yMH0oewNZU6Etwwuy1SNSC?=
 =?us-ascii?Q?7RGzMmSvcb0=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JvxYdpDMQf1tl50RQWghAQtL/3wZcfezlf973RZIm44aoPNlW6ToRyFNwmwC?=
 =?us-ascii?Q?0FzGDZFOGNF2cSZP/I++G38Qoz8kAbQ36BjPN43ehq4JAGLQbdw+QgQ/+c+Q?=
 =?us-ascii?Q?anZz5eiQ75LUdGGqfoMCTEavNJ79acTwAckS2ikzu7dCzRvevzHwJr/NNRYE?=
 =?us-ascii?Q?N41EqAdCaDmh/veCQPrsi8xtIP17u6xDF835S8yTZWIlE/zNeVHOTtFRjCtj?=
 =?us-ascii?Q?qRjeprj8d5G+YEgFddjtiY0dAONIKbwxsx23FS1RD+Rof4phfYWELkMNfcO2?=
 =?us-ascii?Q?FV2VuH3ggLQaFv2fPklWWKT3qq6dIxtu3dIUWIJkatvv5b7okyyxK19BAEJ0?=
 =?us-ascii?Q?OunsMvON9TNdXZI/Fslp7OT0i54GMO0tXXcjws5ohC8jwE19+ZOCGqA2h3p8?=
 =?us-ascii?Q?OOxQh/biJpqJorZ2rOJkPYPgxHKF8Qato+j2rHG09YnAjLHzZgrc+3jRY61O?=
 =?us-ascii?Q?sNNS+5PLITL9E6HyJpa+BSPMTWUGxgiVoEwuaws56BkrNaQfhxKTnXrt6wsc?=
 =?us-ascii?Q?FDreJePFKTPCTN4vuRJaqqBc3mY0hgtJbQ6xR/O5pYXziJ3OVQJVKL/3ZfiB?=
 =?us-ascii?Q?WLU3gBk+PnruUtgPKkvpalSVOGM4is0hOrVRwmIcFxLpjIqKkmElVPwdzxQN?=
 =?us-ascii?Q?6Rk4YFFiC/KNATRsRgs0SOuEJR7TiT+a67LHlZT+B1zuyWrMzBIewEc/w1DU?=
 =?us-ascii?Q?2RcmClZpY0AplA01wF06SI/bbqUoTJ9tIYzBsgRX2fh0TQGFAjnhS6ekxJ3E?=
 =?us-ascii?Q?pvQKDcCZpYvEfx/5DMRMkgy0oDIbEL9JAk4Zfn8eFEzpGJ8DZylbsbPYQkp0?=
 =?us-ascii?Q?d49gp9wwtYeydVkMojkr4LrbJ7S11APY1UkSfhnAAtZoHlHwk144us4Bu3+Z?=
 =?us-ascii?Q?qtV356POEhEV63HUf4xCwHPNG/ZBFK34UxAhbJINBVSDg2WfXOhtYAm8z9/U?=
 =?us-ascii?Q?UXNIZn9zpCCBVngkfD27Hi6SN47kgqmCQrNseRelrIU76uPin59WPIlHnGnB?=
 =?us-ascii?Q?FZ/YX+sePHZr/ifBrI8ZbEmFXIn4Q6p5Cvr04s/iKMhLagOyIuSxsm2MJBz6?=
 =?us-ascii?Q?F5yf8IX2rpKEduaz69E2yFuqB8GTpnoI5yd+X3B2Dnsug2P2h1UFD5e8g2Pg?=
 =?us-ascii?Q?pokX1XRIlPvEzw/lnNSUEsbCD+/UtHleipig9oMPO5LWASUE/0R3Hv8wM7u5?=
 =?us-ascii?Q?Q3Q0KRyqlB+x297DCVUdoLp1hZ5g2Q/Mi0LVinUloEUkNWoi7P6+yb+wwmaZ?=
 =?us-ascii?Q?pA+xA1dNKHy4LSdtD+DaAthh5RPNIc8NNejT8mxPqt+erQpWpOUhyvfPdjZy?=
 =?us-ascii?Q?F2GflDG0udZ39fN7K8ez9PjWqTBtTKrq16sewMyLuxD91tuJl14qbQBfhwg9?=
 =?us-ascii?Q?SZa/sNdGgtiibsYX3Lf7YgV6Rx8ztd2LZkNeK3VPprCiswovtgQyAOJjtBXj?=
 =?us-ascii?Q?faxyyuICJxBFKIYk3SCdvyFCqLp05dKTKBicVeDIBB6REYybDUyhhMIC8LBS?=
 =?us-ascii?Q?lrZjp5227a4DcD8nG6PysztQg/0jK4E2fpUfXPuxVSB32KkIFZle4XIcftJv?=
 =?us-ascii?Q?BOv1K6ze3lhgZViQIIphTWrmEOBEzJZTCgq9zR20?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: wuiUV+0T70Nc2csQyv17wrLI7uPeYRXPGpCIs00txsUpsGYO2pGahXrSWp9OymDoL5IkIWTYKLxFsIAiMLox4JoRLuWJ3yDRdS/HY9+KaFiPmgM0McWkxD+ysF1SyCJwiX+ojsmTGOEUiBfjealFMDaVIpYguZOj0bUd6LoP04hDJ1o1Zx5vDTfVSKDl6XFAeV9k6sbdVkxkh394lLtbg2H73tI104ZNtrYncANcZ/sKgx3v2Igc3KVx1oh2uvtPV3wRtrjf0F+xoOGSMsXTlwYNQGbmFPmz5bXA9uT8f/GQAbWa8ZM4Wn5XiAE8G/rln3Ie73IDEChmHNBU0YqCBU2A2iQx9QwkHDDjnLhx0ATw47apaPBH+5uZq4urDkdP4jDcCe4HT9Q141soVBFqRhaL/HVl8UHmpUO8psn6nOpVgr9lozSFM3TnQLlOc2vYQ1QrQAnSCs48FkJDmJjANzhJLVD8peVZzQX/V8y1SnVpXKj/hGuZbz96dPQAzimhWJqvJY80kORfSLBsmBCkS9yDAHlD5ONVz0EhQGyjLI/lFtpuoWm8I1oyiJPSvJcLMFzoDW4p3t2e50l/jkYKiK3xMYmxN/te/eFf0ebl+oc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 864da8bd-b531-4411-0a55-08dd990b9f39
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 May 2025 08:35:35.2699 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1XwsGr/R7oPud2mfxVwxrlvvYRhT8S5hB0xRKORo0MxqviLoYzkgQ6PgyRj+KWDhSxm6fRpJoAFp+kmrWLe11g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5052
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-22_04,2025-05-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 spamscore=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 mlxscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2505220085
X-Authority-Analysis: v=2.4 cv=BsOdwZX5 c=1 sm=1 tr=0 ts=682ee1dc b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19
 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10 a=dt9VzEwgFbYA:10 a=GoEa3M9JfhUA:10
 a=yPCof4ZbAAAA:8 a=ZcaxdtVGEaVjQzE7kSMA:9 a=CjuIK1q_8ugA:10 cc=ntf
 awl=host:14714
X-Proofpoint-GUID: neDnR7cyevy9HktZdRkE6PwOQiZBmS25
X-Proofpoint-ORIG-GUID: neDnR7cyevy9HktZdRkE6PwOQiZBmS25
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTIyMDA4NSBTYWx0ZWRfX891X3xD9zzB2
 gH34YTUobjRDWqh3uZxp4cakjsfG2mXJrxRUSQv7mfZluG+esUrBnxHEuUxzSDhBjnBeKdKEKr7
 ZSXfsDUd2G6GptJ6gkQc+2E9hY9yWS44O7XPxOnJRRZ7tLhUegA/2RAVIFXgetS84SBrpHYbAmV
 6tTEf7lhD6DvI49qyn0C/OapbUBpEOyvIogsOTqhKL6+WFnpWj+EbiqFmXB77H0J9KYW4o/gGga
 CeeDLUh0lLgAwefO9VJNWltompGZ4kiQr3vBfPjjeHuY1NhxRs0ldRrqmq2rDtCmvZwabBzQ/Cs
 42wtSBf2j3aYJ2epqxOZD/nmqICuVs6jwpMkZIqFw8nePES+cqJnHzeWJwsvg+TEDNbrH5aQ61N
 W4a9SY1MQdvXZhPyfuLhRnGWcv4WHeTelpH6QAZT2ohmQ6u1eAu9nnef+/Z9rZn9NTV1tR4P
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

T24gV2VkLCBNYXkgMjEsIDIwMjUgYXQgMTA6MjA6MzZQTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IENvcnJlY3Qgc29tZSBOVEZTIHRlc3QgZmFpbHVyZXMgaW50cm9kdWNlZCBieSBw
cmV2aW91cyBmaXhlcyBmb3IgQ1ZFcy4KPiBXaXRoIHRoZXNlIGNoYW5nZXMsIHRoZSBOVEZTIHRl
c3RzIHJ1biBzdWNjZXNzZnVsbHkuCj4KPiBBbHNvIGNvcnJlY3Qgc29tZSBmdXp6ZXIgaWRlbnRp
ZmllZCBjcmFzaGVzIGFuZCBoYW5ncyAoaW4gTlRGUyBhbmQgb25lCj4gdGhhdCBtYXkgaW4gdGhl
b3J5IGltcGFjdCBIRlMgdG9vKS4KPgo+IENoYW5nZXMgc2luY2UgdjI6Cj4gIC0gRGFuaWVsIEtp
cGVyIHJldmlldyBjb21tZW50cyBhZGRyZXNzZWQ6Cj4gICAtIHYzIHBhdGNoIDE6IEltcHJvdmUg
Y29tbWVudGFyeSBhbmQgbWFrZSBjb2RlIGNsZWFuZXIuCj4gICAtIHYzIHBhdGNoIDI6IENvcnJl
Y3QgY29kaW5nIHN0eWxlIGFuZCBpbXByb3ZlIGNvbW1lbnRzLgo+ICAgLSB2MyBwYXRjaCAyOiBT
aW1wbGlmeSBvbmUgY29uZGl0aW9uIGJ5IHVzaW5nIGdydWJfbWF4Lgo+ICAgLSB2MyBwYXRjaCAy
LTQ6IE1vdmUgdmFyaWFibGUgZGVjbGFyYXRpb25zIHRvIHRvcCBvZiBmdW5jdGlvbi4KPiAgIC0g
djMgcGF0Y2ggNCw1OiBTd2FwIG9yZGVyIG9mIHRoZXNlIHBhdGNoZXMuCj4gICAtIHYzIHBhdGNo
IDMsNDogU3BsaXQgdGhlc2UgaW50byB0d28gZnJvbSB2MiBwYXRjaCA0Lgo+Cj4gQW5kcmV3IEhh
bWlsdG9uICg1KToKPiAgIGZzL250ZnM6IENvcnJlY3QgcmVncmVzc2lvbiB3aXRoIHJ1biBsaXN0
IGNhbGN1bGF0aW9uCj4gICBmcy9udGZzOiBDb3JyZWN0IGF0dHJpYnV0ZSB2cyBhdHRyaWJ1dGUg
bGlzdCB2YWxpZGF0aW9uCj4gICBmcy9udGZzOiBDb3JyZWN0IHBvc3NpYmxlIGFjY2VzcyB2aW9s
YXRpb25zCj4gICBmcy9udGZzOiBDb3JyZWN0IHBvc3NpYmxlIGluZmluaXRlIGxvb3BzIC8gaGFu
Z3MKPiAgIGZzL2ZzaGVscDogQXZvaWQgcG9zc2libGUgTlVMTCBwb2ludGVyIGRlZmVyZW5jZQoK
Rm9yIGFsbCBwYXRjaGVzIFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBv
cmFjbGUuY29tPi4uLgoKVGhhbmsgeW91IGZvciBmaXhpbmcgYWxsIHRoZXNlIGlzc3VlcyEKCkRh
bmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
