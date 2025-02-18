Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AC193C021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:04:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxU-00005b-Ne; Tue, 18 Feb 2025 13:04:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxS-0008L0-ET
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:34 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRxQ-0005To-4T
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:33 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMXGH010309
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=8baAZRTZ2tmT9QVqwq
 6w+C3ayO/VBRPeI5ZF9/vXHQY=; b=HumvUTlScJ5dI0adbTbXgZKu/N/427m9cm
 416vWBl9UvGSdW/H1TiatwqJvNMM50iSgw4wtjxhQQByzC52gI1RIup09M4cD7jb
 hd+oF5RNz25ILwd59gELPS/l95sKF+obE2Q2Rk1WJWUhgbXQjshb8iKySY22wtsI
 1RUe4XFax28OfieLCbB3sm2mDMKfItm3FgJ/4xWUcXn6aMLYB9cIJ7S8iu0Y0uuD
 ATfrX5h7e6w/Slo+VLd4PeYenqRVPzdICh22CgOXF5arwUU7hmsi2DTzYt8+Sx10
 2MJysUwCbTCqrGClX8LthtxB3g2AdjN4WGv2HyZjIf6KtxABn6kQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjhsf7k2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:31 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IH8Jff038805
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:30 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2173.outbound.protection.outlook.com [104.47.55.173])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thcanku7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:04:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kj8ze3EGqpE8NaJjCvmSK+jJH+fnU+fQLu/MOFEx3zriObwCzdC6BvrBZnGD75fSUDl3ECL1gzFs7sNQEipKZRC9UidsQdAAp8Y1Sk9L7/u/t9UJx9ohFY4/h5XP7nLHSkP4/9VUKojksx47i6YXeSFRh9pl1ksXs5FBIb5jhJfBo0OmQvT6u0xyea6RI1yD/rD+dhEjtNJ027EK9Jiysku/B+Wu5qVxWneGk3bwWcL1OlX1kuFSSnaYroIwnEbDPgW7f5iMJYEyVJdwPAxVvcasZnSPs86TignWJ0GEXiWhX0mqLj9B/Qd1cDFSdVGDLDqTAAtSGNfwMfxsT5Vm4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8baAZRTZ2tmT9QVqwq6w+C3ayO/VBRPeI5ZF9/vXHQY=;
 b=NE0VBE0S45aF/uqQFLzP/+ttFr8kN3VBBBHFJkFpfhfdmoIpDAsnbp0vB+SC3GYKBgk6EXuQZemXs2oOER09FBTCZFPrRMMLpJppsFkcyv1sCfCHi+TiV1mPIJ2PRF0giTluHcHJd5VEVAhn7vl5FrRj1jxHpEcCNXuXskKj9+fGbg07phQT+GRRFm0+4SKuxErpQcvX2fkXOp4uSdQFoyzC6eFm45pQrZ22cnkWGJEmMJGtOslzienZet86i2D+UT3eJN6iukclnMM/q6d/tldwpXMfwjhxQtwJjOPv9ZB3nwGzkya2L7LXPVJlG8edg5kQgEjH1SRn8eGNtJu/aA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8baAZRTZ2tmT9QVqwq6w+C3ayO/VBRPeI5ZF9/vXHQY=;
 b=VVgsYaTJEmoal5P6tm/o4+7Ht0j2AibnvwtsTerRNmKb3FPsg81iuPcVnyN4wwtURTnUNgzd8adP9Kuw2VqqRILi1hyTLD3nDicCQqhAAY4B1Q1JUMs8xnfJUZH+Rho4GB6tzdTNH1kK4gFsym8FRwGIluzR8dSoDQmd04SDwTY=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by PH0PR10MB5845.namprd10.prod.outlook.com (2603:10b6:510:14b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:04:28 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:04:28 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 56/73] fs: Prevent overflows when assigning returned
 values from read_number()
Date: Tue, 18 Feb 2025 19:01:02 +0100
Message-Id: <20250218180119.16617-56-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA1P291CA0011.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::8) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|PH0PR10MB5845:EE_
X-MS-Office365-Filtering-Correlation-Id: 72ce9f31-b539-42dd-2c90-08dd5046afcd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?lbdSw/fv2vdjAW/wbH9CW44pFGtRcF3qwcS7t2kvf8NW7ChvLnhpdxzNjTpf?=
 =?us-ascii?Q?vfiZY1xUhKA2i9X14YUhcmxKKn7QQvULYipzM69BEJDx5CGmNJk4leOjookq?=
 =?us-ascii?Q?5nEbNvsZvgAaPitzJcWLyE4TosyHfNDZAh5cuknuerNe67kYjMRsVLOozOzK?=
 =?us-ascii?Q?7/sHKIbUm+p2RhqgHGQpG4N1oixbNTXwTfTwqz7pxB/kwDztG22gik32U+5D?=
 =?us-ascii?Q?PIr0iwAVJsy9vZqDpg9m0nw2wYzssvXo5y1DFgLumXS6fchLPf1YbhTR1Fbs?=
 =?us-ascii?Q?n3Ap8e1UO3XnyewDU3wc0qgtTHVHfB6ycxiHgLCxFrPjQ8OUUiPcza/fPWVi?=
 =?us-ascii?Q?rL6cns00ss7saPsJOQyrgq2mOStzZwDdl7/5wKaYFTwBQ6iwmaZVc3L3cgmo?=
 =?us-ascii?Q?Ws4TbpzXUqILHyHT5z9+5YuUuDbIL+GPZPgJS33H97BHdC9Z6qED0onYzeeT?=
 =?us-ascii?Q?dnEXcz5v4qVfJUFNbA850OVF6lyyYXJniDglRsRPy9SVOvH3919glYKmFTtY?=
 =?us-ascii?Q?GrtX2tskRaOY07lLnIXt+eBjPVOdNU9AuBq5KG8PDyuafu1fCMq1d6JSdpRQ?=
 =?us-ascii?Q?cJX5ZHLX8k5vH8+9F3dhD7yfoDx6v6jkFSAkC7RCbkQ+In7J3SxENRubvICk?=
 =?us-ascii?Q?jnq5ZDzu8ba5rcga+8xIItOEESRuUt7m3q/nj0wxvf1cK3BN0l0VC5w+3qAn?=
 =?us-ascii?Q?xrNC05RoriFBZ1IcYXzZ1Dtok2EDC+1w+sfpC7y90KI4tUZtV4KcLPZaYW3e?=
 =?us-ascii?Q?YTh0v4X0yLOrMclqjPMPRy4rx4btKej1LFXwVlIgKoPjLUuqmh2U1Z7KKNEg?=
 =?us-ascii?Q?cg4iKKO5UTBJXJVLQ9aNJ6FQFW8J0hWGzEdxy1HGqwhUVxY0rMNJtnhJ3CIW?=
 =?us-ascii?Q?J1c7VZbW45+64f4uWNKX1pQZQMvv1rXWKXbgw4GQXyMLRN0sPiIsdESkkdYn?=
 =?us-ascii?Q?ufwaWjFnpybUm3U+u9ODLk3FzKpQ/qlJ3Ykc9nk6LoxFetbRZQjHmt92+1Zs?=
 =?us-ascii?Q?dSSi2k/ozCRNPUswVyEzZ6T9rv1g5MEdHjwKN/2Gtb9IZq9qtfRXQCVuvhX+?=
 =?us-ascii?Q?JCr0AEu1O80QoM2y5x09x8n8XiX68AbhlxcAsqvlSZ7twT4C1dMeQ9GUumNl?=
 =?us-ascii?Q?HUjo94RbJMXc2CmyVaYPnnDSihqfFOZfvM/mMCyisPus4b8SVEnocr494rPZ?=
 =?us-ascii?Q?TtNtMNz30nfPxxoSJqy6i8DI0y6Eon+3kNLCLG7eYSG1vMzqDzMn7iX8IRt2?=
 =?us-ascii?Q?cnPSWw6BSiwPUeTCSeedrmC3/ij+pGY0YkPvFcZJUnfwgj2v0rgbvrVg85PM?=
 =?us-ascii?Q?trMXEIXGfu7q/f6vItq0ml12Cw55O0hMLF6EqDai8Z70qBVxxcmkiMxPVnAP?=
 =?us-ascii?Q?HGCObdO8WMZY5FGD9GPzoSLiHDbp?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LEay/jWL2jbGEKeRB+jj5LSZC9gwxfucXuFMsIGwCp2FS+0HCq8MOHGbJe5W?=
 =?us-ascii?Q?oRb/RPc1eupMixHO+P4FYCA0fAOB4dOCJyUIMVnN7WdcO7LCYRDX57x28V1T?=
 =?us-ascii?Q?3InpvnW5oHsvIDbGJaPJA3ok0iGPKsZYB+nJ2wM6bkUhhkQ4/EbvDuGGuklK?=
 =?us-ascii?Q?+SIeLdMygIQcfQRjA783YcooDSkkq73xd5HFK111R6/KNMMXlEWNGLLzsJM+?=
 =?us-ascii?Q?Nq7KXIidh3vZYDErR6Uc0T2Pr7wqf0lRnafDNAqQaO6LqszyvTi1U8RT00rT?=
 =?us-ascii?Q?3Km3i7739na9PPv6SViE/gySzHO3bvsS4IxlQYPPnEOIHooyXyoYhWVRo3ue?=
 =?us-ascii?Q?az7ivZXqdJqW8hG7WJ5jSmd5s/1NlZ74a2mMVuRgHR8PtrQ3SfELK8QxV6EW?=
 =?us-ascii?Q?lXX8KiOSYwZd0Qrcxg1cySyNrYRk2L64APOu2cRhRTOY15ma4UOY08jVQNpD?=
 =?us-ascii?Q?zCs7bL3jjhThApNOWT/0KK43jOibQYOJAv3qkdPqrhJw8zjTmSGNAOWACtOF?=
 =?us-ascii?Q?dCZWAR0lT5mMtUTsYIZEYUVrKyk6COLmmvAd7w9bYwpoj6f4c6GbRgG9QYgp?=
 =?us-ascii?Q?9FzOIanCMNVEe69iRMukMNVvnjVzbPAo9VTqymIzC9WvsWiEB2P6/Xz12tF5?=
 =?us-ascii?Q?B6/YwzXVXn8NGFbYTRKLuqLVqFvr+YOH5SCQVlY4lvLKR63XIZMLGKvcUscn?=
 =?us-ascii?Q?/9osVFp0WaQmJSzg7MF0MJAxiJRp8V/AjtCiHbc+ZFI3UIPs1ZTbS2yJSFdW?=
 =?us-ascii?Q?AAcsw0So69qa4Keqn30yacJeEx9GRfDRy05Q/Wn7AhCnRFyYgCNUnocAK642?=
 =?us-ascii?Q?0cS7y1/SfxjVirLKf34XzNqo1vSUWAq2+52BHdCzv1XKoozh+U/GQ6QjjvHM?=
 =?us-ascii?Q?B5NIVWm3X8G5yGj9GQsh+4Q5K1DgI8dxG8D+WbmPkf1MXNQp3Ze47+GKpLCi?=
 =?us-ascii?Q?YDfweEZ7lyAh8rwofVf9B4IC0lu550jq+0o6zU4PmYOG0kD10StIEYWmb+Y0?=
 =?us-ascii?Q?bsyGLT27R6/TucJQn8ebrY3wdzHS+LSJ68TifcBPW9L3s9peKbfBpVOFnFbo?=
 =?us-ascii?Q?V9BjU2V1hWOHHlujOnFAZnGtp7Qw3NS6aZq61HulBgP6Ts0rgaRWdfQrls3J?=
 =?us-ascii?Q?cnI7uhwiDV8zDTFOqjD6FAN7phHvdoxtNiW91OztI6tEzetHvm0QP+RM/A4z?=
 =?us-ascii?Q?5ZAU4TMm93mpkJkmu3uam2kQI+iq+Q+qoqlCmY040P5fc01CFwFLPXkynjB0?=
 =?us-ascii?Q?ZTYCyGCkAwNgJELzyKh5cRVf7xKnfoeB6wDpCDk/poFvhAIarzdZySSkDq3o?=
 =?us-ascii?Q?7wNVU2ymey0+tkiV8/FcZj9nADtgKvcJAovkgO3Z9DjEEjtJrPk+cAOv6MFi?=
 =?us-ascii?Q?sdJNBagxZ7hiyT2WwinV6ukRz0ObbNXbhLctal7JzeSytaS52E6sMhYMu+V6?=
 =?us-ascii?Q?QLaVepz9yNMyrwtf90Or39MWlp6sieJHndDUi9tfiKe8wGBXkoSPDvGoj+i2?=
 =?us-ascii?Q?7Jo/llOWCWDbmR2j7ZKQojDbWnUCfXt8ypevUoRrQW5nASCguZPhCh+93GtB?=
 =?us-ascii?Q?AoOu9rIgYAgJuIQO8IzpajkPig/YnBMo8Jpu0RLc9d0IRBaHSQCVdCkeIkeu?=
 =?us-ascii?Q?mQ=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: YGkTNM0C2ace1HGFbqO25RLyr9jKwS+jBjvhblqpLuNKdtXKWivMXWqPuV9ihSaicYEPnqHpC5/Ohb368Yo0diXMBsYK3DaWu7wBCp+q5UglKTCT/1/xougk0lGfkdFsxxCkFcMq6KI/eCfHOQrFO2UmvjLDdKQgRqdOIpm9bcDKcqPMQ6+VlVNyBGMVD+llI84ZNlflKGS4sq4QiREAxBRfTLWvcbTzyl8pQknu+s6SVFGOtZNm1rYVd6sROknPr02SjNh+b3NRzAaibCq0KV5bEArJ9ljzeEVgWih+pWO54SjxkB6KdT7sH+zZgO96Bioz6K9HbB/DCAUFUuoeLMC4LhPJ6Gkp9d8+PZhcIk5rSSvp9fRWsFLD93g6DYpzxb5YefagInXKth04c0oZ3shkfa9BgD7Ul0KXpGtDexXIv/EXk8xHrhG0+VJwc/C5fAnI31u+6fEcKma38FsLBSgoiDUuR3IlRFZ/vneIV6roiRMSgGWdpojZeYhbB2nS6Qk0+ieh9KJp6vLTJkSiVsf/PaDbAhebONbVD5ZwmJ2iLKR8X4iGHVlA5L6oIeVFaV47LO5iE8C0Ph9v5nX/PCXd4bjDpamnEKEt2Q0Wy4I=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72ce9f31-b539-42dd-2c90-08dd5046afcd
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:04:28.4558 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HC4dgezJzErCxKD1gEcJSsqyL3sWEqpTJeYYvVz1cUZLPfs+V6fBnjc0sCXeP2mktXclz2SRqj8Y/mmeOmKdRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5845
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: k2e8NvwqYg_WAoX91AwjwaQPd8YMzFp9
X-Proofpoint-ORIG-GUID: k2e8NvwqYg_WAoX91AwjwaQPd8YMzFp9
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

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpUaGUgZGlyZWN0IGFz
c2lnbm1lbnQgb2YgdGhlIHVuc2lnbmVkIGxvbmcgbG9uZyB2YWx1ZSByZXR1cm5lZCBieQpyZWFk
X251bWJlcigpIGNhbiBwb3RlbnRpYWxseSBsZWFkIHRvIGFuIG92ZXJmbG93IG9uIGEgMzItYml0
IHN5c3RlbXMuClRoZSBmaXggcmVwbGFjZXMgdGhlIGRpcmVjdCBhc3NpZ25tZW50cyB3aXRoIGNh
bGxzIHRvIGdydWJfY2FzdCgpCndoaWNoIGRldGVjdHMgdGhlIG92ZXJmbG93cyBhbmQgc2FmZWx5
IGFzc2lnbnMgdGhlIHZhbHVlcyBpZiBubwpvdmVyZmxvdyBpcyBkZXRlY3RlZC4KClNpZ25lZC1v
ZmYtYnk6IExpZG9uZyBDaGVuIDxsaWRvbmcuY2hlbkBvcmFjbGUuY29tPgpSZXZpZXdlZC1ieTog
RGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvZnMv
Y3Bpb19jb21tb24uYyB8IDE4ICsrKysrKysrKysrKysrLS0tLQogZ3J1Yi1jb3JlL2ZzL3Rhci5j
ICAgICAgICAgfCAyMyArKysrKysrKysrKysrKysrLS0tLS0tLQogMiBmaWxlcyBjaGFuZ2VkLCAz
MCBpbnNlcnRpb25zKCspLCAxMSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
ZnMvY3Bpb19jb21tb24uYyBiL2dydWItY29yZS9mcy9jcGlvX2NvbW1vbi5jCmluZGV4IDZiYTU4
YjM1NC4uNDVhYzExOWE4IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvY3Bpb19jb21tb24uYwor
KysgYi9ncnViLWNvcmUvZnMvY3Bpb19jb21tb24uYwpAQCAtNjIsMTEgKzYyLDIxIEBAIGdydWJf
Y3Bpb19maW5kX2ZpbGUgKHN0cnVjdCBncnViX2FyY2hlbHBfZGF0YSAqZGF0YSwgY2hhciAqKm5h
bWUsCiAjZW5kaWYKICAgICAgICkKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFE
X0ZTLCAiaW52YWxpZCBjcGlvIGFyY2hpdmUiKTsKLSAgZGF0YS0+c2l6ZSA9IHJlYWRfbnVtYmVy
IChoZC5maWxlc2l6ZSwgQVJSQVlfU0laRSAoaGQuZmlsZXNpemUpKTsKKworICBpZiAoZ3J1Yl9j
YXN0IChyZWFkX251bWJlciAoaGQuZmlsZXNpemUsIEFSUkFZX1NJWkUgKGhkLmZpbGVzaXplKSks
ICZkYXRhLT5zaXplKSkKKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCBO
XygiZGF0YSBzaXplIG92ZXJmbG93IikpOworCiAgIGlmIChtdGltZSkKLSAgICAqbXRpbWUgPSBy
ZWFkX251bWJlciAoaGQubXRpbWUsIEFSUkFZX1NJWkUgKGhkLm10aW1lKSk7Ci0gIG1vZGV2YWwg
PSByZWFkX251bWJlciAoaGQubW9kZSwgQVJSQVlfU0laRSAoaGQubW9kZSkpOwotICBuYW1lc2l6
ZSA9IHJlYWRfbnVtYmVyIChoZC5uYW1lc2l6ZSwgQVJSQVlfU0laRSAoaGQubmFtZXNpemUpKTsK
KyAgICB7CisgICAgICBpZiAoZ3J1Yl9jYXN0IChyZWFkX251bWJlciAoaGQubXRpbWUsIEFSUkFZ
X1NJWkUgKGhkLm10aW1lKSksIG10aW1lKSkKKwlyZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
QkFEX0ZTLCBOXygibXRpbWUgb3ZlcmZsb3ciKSk7CisgICAgfQorCisgIGlmIChncnViX2Nhc3Qg
KHJlYWRfbnVtYmVyIChoZC5tb2RlLCBBUlJBWV9TSVpFIChoZC5tb2RlKSksICZtb2RldmFsKSkK
KyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCBOXygibW9kZSBvdmVyZmxv
dyIpKTsKKworICBpZiAoZ3J1Yl9jYXN0IChyZWFkX251bWJlciAoaGQubmFtZXNpemUsIEFSUkFZ
X1NJWkUgKGhkLm5hbWVzaXplKSksICZuYW1lc2l6ZSkpCisgICAgcmV0dXJuIGdydWJfZXJyb3Ig
KEdSVUJfRVJSX0JBRF9GUywgTl8oIm5hbWVzaXplIG92ZXJmbG93IikpOwogCiAgIC8qIERvbid0
IGFsbG93IG5lZ2F0aXZlIG51bWJlcnMuICAqLwogICBpZiAobmFtZXNpemUgPj0gMHg4MDAwMDAw
MCkKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy90YXIuYyBiL2dydWItY29yZS9mcy90YXIuYwpp
bmRleCBmZDJlYzFmNzQuLjFlYWE1MzQ5ZiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL3Rhci5j
CisrKyBiL2dydWItY29yZS9mcy90YXIuYwpAQCAtOTksOSArOTksMTAgQEAgZ3J1Yl9jcGlvX2Zp
bmRfZmlsZSAoc3RydWN0IGdydWJfYXJjaGVscF9kYXRhICpkYXRhLCBjaGFyICoqbmFtZSwKICAg
ICAgIGlmIChoZC50eXBlZmxhZyA9PSAnTCcpCiAJewogCSAgZ3J1Yl9lcnJfdCBlcnI7Ci0JICBn
cnViX3NpemVfdCBuYW1lc2l6ZSA9IHJlYWRfbnVtYmVyIChoZC5zaXplLCBzaXplb2YgKGhkLnNp
emUpKTsKKwkgIGdydWJfc2l6ZV90IG5hbWVzaXplOwogCi0JICBpZiAoZ3J1Yl9hZGQgKG5hbWVz
aXplLCAxLCAmc3opKQorCSAgaWYgKGdydWJfY2FzdCAocmVhZF9udW1iZXIgKGhkLnNpemUsIHNp
emVvZiAoaGQuc2l6ZSkpLCAmbmFtZXNpemUpIHx8CisJICAgICAgZ3J1Yl9hZGQgKG5hbWVzaXpl
LCAxLCAmc3opKQogCSAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLCBOXygi
bmFtZSBzaXplIG92ZXJmbG93IikpOwogCiAJICAqbmFtZSA9IGdydWJfbWFsbG9jIChzeik7CkBA
IC0xMjMsOSArMTI0LDEwIEBAIGdydWJfY3Bpb19maW5kX2ZpbGUgKHN0cnVjdCBncnViX2FyY2hl
bHBfZGF0YSAqZGF0YSwgY2hhciAqKm5hbWUsCiAgICAgICBpZiAoaGQudHlwZWZsYWcgPT0gJ0sn
KQogCXsKIAkgIGdydWJfZXJyX3QgZXJyOwotCSAgZ3J1Yl9zaXplX3QgbGlua3NpemUgPSByZWFk
X251bWJlciAoaGQuc2l6ZSwgc2l6ZW9mIChoZC5zaXplKSk7CisJICBncnViX3NpemVfdCBsaW5r
c2l6ZTsKIAotCSAgaWYgKGdydWJfYWRkIChsaW5rc2l6ZSwgMSwgJnN6KSkKKwkgIGlmIChncnVi
X2Nhc3QgKHJlYWRfbnVtYmVyIChoZC5zaXplLCBzaXplb2YgKGhkLnNpemUpKSwgJmxpbmtzaXpl
KSB8fAorCSAgICAgIGdydWJfYWRkIChsaW5rc2l6ZSwgMSwgJnN6KSkKIAkgICAgcmV0dXJuIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgTl8oImxpbmsgc2l6ZSBvdmVyZmxvdyIpKTsKIAog
CSAgaWYgKGRhdGEtPmxpbmtuYW1lX2FsbG9jIDwgc3opCkBAIC0xNzQsMTUgKzE3NiwyMiBAQCBn
cnViX2NwaW9fZmluZF9maWxlIChzdHJ1Y3QgZ3J1Yl9hcmNoZWxwX2RhdGEgKmRhdGEsIGNoYXIg
KipuYW1lLAogCSAgKCpuYW1lKVtleHRyYV9zaXplICsgc2l6ZW9mIChoZC5uYW1lKV0gPSAwOwog
CX0KIAotICAgICAgZGF0YS0+c2l6ZSA9IHJlYWRfbnVtYmVyIChoZC5zaXplLCBzaXplb2YgKGhk
LnNpemUpKTsKKyAgICAgIGlmIChncnViX2Nhc3QgKHJlYWRfbnVtYmVyIChoZC5zaXplLCBzaXpl
b2YgKGhkLnNpemUpKSwgJmRhdGEtPnNpemUpKQorCXJldHVybiBncnViX2Vycm9yIChHUlVCX0VS
Ul9CQURfRlMsIE5fKCJkYXRhIHNpemUgb3ZlcmZsb3ciKSk7CisKICAgICAgIGRhdGEtPmRvZnMg
PSBkYXRhLT5ob2ZzICsgR1JVQl9ESVNLX1NFQ1RPUl9TSVpFOwogICAgICAgZGF0YS0+bmV4dF9o
b2ZzID0gZGF0YS0+ZG9mcyArICgoZGF0YS0+c2l6ZSArIEdSVUJfRElTS19TRUNUT1JfU0laRSAt
IDEpICYKIAkJCSAgIH4oR1JVQl9ESVNLX1NFQ1RPUl9TSVpFIC0gMSkpOwogICAgICAgaWYgKG10
aW1lKQotCSptdGltZSA9IHJlYWRfbnVtYmVyIChoZC5tdGltZSwgc2l6ZW9mIChoZC5tdGltZSkp
OworCXsKKwkgIGlmIChncnViX2Nhc3QgKHJlYWRfbnVtYmVyIChoZC5tdGltZSwgc2l6ZW9mICho
ZC5tdGltZSkpLCBtdGltZSkpCisJICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURf
RlMsIE5fKCJtdGltZSBvdmVyZmxvdyIpKTsKKwl9CiAgICAgICBpZiAobW9kZSkKIAl7Ci0JICAq
bW9kZSA9IHJlYWRfbnVtYmVyIChoZC5tb2RlLCBzaXplb2YgKGhkLm1vZGUpKTsKKwkgIGlmIChn
cnViX2Nhc3QgKHJlYWRfbnVtYmVyIChoZC5tb2RlLCBzaXplb2YgKGhkLm1vZGUpKSwgbW9kZSkp
CisJICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsIE5fKCJtb2RlIG92ZXJm
bG93IikpOworCiAJICBzd2l0Y2ggKGhkLnR5cGVmbGFnKQogCSAgICB7CiAJICAgICAgLyogSGFy
ZGxpbmsuICAqLwotLSAKMi4xMS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
