Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ED8C7C021A4
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 14:35:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmZYI-00050Z-H1; Mon, 24 Feb 2025 09:35:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tmZYG-000509-D7
 for grub-devel@gnu.org; Mon, 24 Feb 2025 09:35:20 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tmZYE-00068u-7F
 for grub-devel@gnu.org; Mon, 24 Feb 2025 09:35:20 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51OBMct6026457;
 Mon, 24 Feb 2025 14:35:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=HWj95bl5kMtZD8fUY0
 Ro5ljr8AbLZxdUA05WX1jU5hg=; b=hMXFp8QRrJMsNMN68VLiRe3SE16Jos6WFB
 vQcomZqeq6XH3XVh14zKzd1CcODJC9KIUNt+w3vxJ3l7eBjbjL7c0G+INbezcHs0
 V/kS4KoKfRflVtcRzyKDtjxm8c6OxBN6KqrumHGaZGT/vQnm2//t4gdfSMvjx0vK
 vdkrKDeh18vKcLjs7rWuyNyXngGgt8mt/3/4JQu7IeST5AKon+sbAJSYgpiV+RZD
 p1yba4sA5FuvU904QdoyTtDUmE9wGR949pOxVJ4xlhvt52xn/adqcGYY/QGbHicQ
 itEOkLUXQJDD6MrbwFDCmocBawoWwXXwvwalCPDacyYVcfn6mbIQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44y6f9ana9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 24 Feb 2025 14:35:07 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51OE7x6Q025471; Mon, 24 Feb 2025 14:35:05 GMT
Received: from nam02-dm3-obe.outbound.protection.outlook.com
 (mail-dm3nam02lp2041.outbound.protection.outlook.com [104.47.56.41])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44y51e86qv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 24 Feb 2025 14:35:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gKlQpdjVdn0Hv5NXSIU5onNIQhGoSG/xYX5elsOnkNH56M5puYjB4bulfWmBzMGBpCrQF/KAtsxdf2BPWmxaMhpRw/g5xXqh2Ksyl4emVJtOKcKjNey+401kf72NNDgTUegGcDa7k2UQcwJE1llzOl0Pb8uvSKi6GEWvsshB5zHvD24+UKbE/2j6w+p6kAeMHXcbAj6CMprqgPuFZRd5+DuOxXzisarHvGBEnpybqAnmHQtYymSQHR5qQ3NhkV+FCWEGmbcN28KeJEWCGT1/9NnObbjOxKvhXoffzZYADp5Mdf2Kx/7BKJnc1WS1sGcETsJHGtAyF/ZLlr8YrvNi0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HWj95bl5kMtZD8fUY0Ro5ljr8AbLZxdUA05WX1jU5hg=;
 b=Pon6G7uA83R7xj3QAp1NEbsWYsTn7LVD+nm1CxOZoq4i+8eC311UAsyE6YowUaL+TWmaNNgIPGpJaAP0WPlhK+Z6TTTytlWrJPNOvZDU0YNA5pVWD8o1bbqNaL0mdx3ecCCJibHp2nSoyqOrccdgN2NaI1h4XPLpdj5HIRZj7R6ni7zykdp2zD5JTIA1wnEnPvm+WflI2PTxQzO1F7PW7+Yh8OZMnRXgbzjlrXJqh9iyFi7E5ps4Mo6MEM7lXBuZlKdnjozGNp3Btg2GnP6I/8OCCsMgERVRqjNIx4fpP1dzVLZOF36WySkHG34ElXh7hbQgQkpcjBtqZZexOLq7Yw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HWj95bl5kMtZD8fUY0Ro5ljr8AbLZxdUA05WX1jU5hg=;
 b=VrNqXFE5zX/W9/kAGOpwCnFQ54dwmF9Ns7TbubQ19r5tcTbINcIGTbH+g7GM7TX/57yP6u13zYOVVGv2Bi0Ra6XgDoDZfuVKiCtpOSJxfmfmHPSMr9UeZWABRgtuc5UANRsv6l4RycB2X0bnyrXEZqPT0mXd547jhK479CtfUGE=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by IA1PR10MB8211.namprd10.prod.outlook.com (2603:10b6:208:463::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8466.20; Mon, 24 Feb
 2025 14:35:00 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8466.020; Mon, 24 Feb 2025
 14:34:59 +0000
Date: Mon, 24 Feb 2025 15:34:51 +0100
To: Christian Hesse <list@eworm.de>
Subject: Re: [SECURITY PATCH 00/73] GRUB2 vulnerabilities - 2025/02/18
Message-ID: <Z7yDi8feZKYOQexq@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <20250221110654.29b597c1@leda.eworm.net>
Content-Disposition: inline
In-Reply-To: <20250221110654.29b597c1@leda.eworm.net>
X-ClientProxiedBy: WA2P291CA0028.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::23) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|IA1PR10MB8211:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f6826ea-f956-4607-3cef-08dd54e06a4e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?Q43WvBChWXmmcpRfvjHicO0HKwtSZTabZIk9gDX2deOSHAiLICBr1uVcN+kz?=
 =?us-ascii?Q?f3DmbVQs/OldOarh8us/pprV9/c8u8pZzQaq/eAOOM6s9zopIIbL424a1qZD?=
 =?us-ascii?Q?V/5INQ1CnQPhEtRdCk1oBt3LRVHHJo68+t8TWCGqude5p3eVu+eHqEbOxJz2?=
 =?us-ascii?Q?8qSj9zWj1NVo5IBUTvVXXk0zrJuGeB1ExulZG1e4B9h3SdIqRzY1IwWax5/V?=
 =?us-ascii?Q?qZIxAH9ZuuDgmOHEEyg+LjpDFQHq4pV14Qp5ZjAP4L8vVuVqFen2PIbS9OWJ?=
 =?us-ascii?Q?cPggF5NBcbih7/meXZcBhby3ecjIJMAoVAdwhlB/mOmyGNsViCwd1zKQR0R9?=
 =?us-ascii?Q?shZgKVlhp3I++z13vXPQ2ws7g+XIzvwool8xQV3m9I0NyAVOq46kuncirPfJ?=
 =?us-ascii?Q?iJ9ZClypxnjFoo6NnRWN/4ItAgPPCsEJxWM5/MH5kIgOKiVC0ckJVmLmghAk?=
 =?us-ascii?Q?19qjmAESE+28qBPgv+6w/3IYAQYGNo8yO4LfqJbVpfJ+px25CzuoJVZL93xE?=
 =?us-ascii?Q?jdh/OpFztocS40HVWIdds7GJluK7E2uC9Tdjlt77iBbpsjLYcBPvB8qWwVkV?=
 =?us-ascii?Q?NshC8Blylshnwhr9GK2ieAZHwfCQg6RtDxEr/1sGbrKifB2vrFS8CEg7Wdlb?=
 =?us-ascii?Q?lHsxGf+utkHkRaCu31TjKDRXr4dq1AH7t/xtQhB0ooxO2j1WL3mY9zemr8bS?=
 =?us-ascii?Q?RFvtlcuNZnDJ+cKOxRKG0zBwOR4Ub4iLt4sQXdEvl0fxddy6DKuohfP2PwZC?=
 =?us-ascii?Q?foBRqU3+j5rfkjRAPQDoD243lxubyH3Sbmj0NZhxFvhh9ooA+w8twCefD4Eg?=
 =?us-ascii?Q?BXFLDIRGo9zUnt4fd5LbV452f1I9CCMXjRQR2TPT+s0hcXHySdH/HWV0dTjZ?=
 =?us-ascii?Q?nlfd8ImfhVMTqJTrPH6k3pQ04oegQmahQYuQGZm9pdpc7YQH77ann3Mcqmg+?=
 =?us-ascii?Q?5aAQPLBaHORCYQI5OftqP3/ylpaw3VWai8K5YxS0WHzMRKFtVV1FPzzO+57v?=
 =?us-ascii?Q?suK3iM0DWHf0lURepKQUI3Vn6B3uE5dYL1HRMqmuI5zvl9X4U5y+Zgc2v7rl?=
 =?us-ascii?Q?bSYU90b5Xp/X9h6VXMRycWnb2msWb6oLJV0zgQP9+J1Zpxk+Fagz4dWZNW0G?=
 =?us-ascii?Q?AAEiWccvysByJk9ghJqlrmfu9yadqKiw+s/UsJdea3aQpB+FdWws50P1nPiV?=
 =?us-ascii?Q?7v6hooW3k5vMmgrAT31x1DBoGcAW6WjMrZ65Xl1FddRIA4YxAFUVSe5SLo43?=
 =?us-ascii?Q?GkX77DvHj9OtHnG46NUY6Cs43bVm0FR6qQakJ8ZCh0YR4BGHWXfp8VHjCfmn?=
 =?us-ascii?Q?Ok+B68MrqvNc90pcLiR1j2PbhyZhSn4+VGYBa5PhoRsVd7iNma9MOL+oj5zg?=
 =?us-ascii?Q?fUVtnWsMpNYV3apQlKv+SjTPznok?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mWxj7zd1blelTq78g/YXjVSitwWdyD2C+3lJEYTG3d905P0PkA769Nl8/X91?=
 =?us-ascii?Q?avcHFqmtGwqwCoHm85gcm4DGsoind82TLq7hlO4IsMNWyctBZkRSMkBlZNWf?=
 =?us-ascii?Q?k3ssbuJ2I2WdvmyAd/O57bAuHzr0o2zRSiTmU/njyrBGNMpefiVGn69PDm/o?=
 =?us-ascii?Q?XB7B6MUeqhaNbMvr6zwkjRB7tAVkfKEeS0SGhppn/ej1i8+fzkwxH/PQg+vh?=
 =?us-ascii?Q?pbCFoCGEkGCOYCvg2fkPMYhzmroeuNa3kdQBMie8XNtypQYrSz3RxXGYNks3?=
 =?us-ascii?Q?2f9bAJerX7wnFMKSKQjqbByNSdEXO+TfhLNWmL75VctfyYMjCpKMkaHhmcFy?=
 =?us-ascii?Q?fACYJ4lckk4tCq3hJWh4Bb1kdwePpubLgURhHdn9N3WYawtoCKMbWUDB1ec+?=
 =?us-ascii?Q?iKls0VqWFiMjieUH6JPHAOuKGdyxhyp/azq3psR2Nt7RR1gJpm8sQB9pU0x/?=
 =?us-ascii?Q?kAJduezO87VbqouOByk8QKDzZ6mP/KOM1eke+Lm8jNyG80lr+xms6sQ3v5x1?=
 =?us-ascii?Q?0M9r0TI0BQdzqQfMoRVjH0sJiwr0ilCetfyreBdqY1cMVCxL0lEUKSZWunI1?=
 =?us-ascii?Q?Hm4wGTII6q8uqQNlH1P1SuDcw76XQG+Zbfgo7w3wAoTihFb8yzuhTWH/ii3c?=
 =?us-ascii?Q?hkdZrP0ATl1xD2k6G60EW0/4iy8n7okZiedOET5pg6Ffi0CwtpwHeZUfCl2g?=
 =?us-ascii?Q?yDawdXZy5bcmqYedOs8i4SjXGMBRIL8cFfi1YUKgvbDvao2Gyi3nP6G4zyUg?=
 =?us-ascii?Q?VUqG2OgxxlBRfzCAdJs5lPqomQNgRMTE515zAu5xE1Z6r+JeIWvhh5qX1sMl?=
 =?us-ascii?Q?McTbJBNIfef8u7deHiJsfYN+VjdN2b3H/1JsK4RHihi830Wv9kqLP/Qcudh1?=
 =?us-ascii?Q?HgMBY+ph+pLuIvcNOR6LJQxWCyOq3pRnvV3ymhS2/JE32yTpa/3+MF9H0NwQ?=
 =?us-ascii?Q?BoS736Nu65bwjQHBvXGwmoL5pc+57TwO6MTKig9mCYPxzIPWDOFM5pWsHOz4?=
 =?us-ascii?Q?uGxU8ZDk8GtBIcXt2wHgfyV6QGMtwyhnqN5NRD+6kX3sTbhDMtpAe20g5a/K?=
 =?us-ascii?Q?RySHze1PiCatnTFLHGIJhwfhWCPPYlZxwfCO/EKd705fsjyLuVnVpVGcMG0u?=
 =?us-ascii?Q?SQApNZtZeSodwy/imKOVlWzTvUj5Ldk06S2zC2TrJOG1O/wflOtDmlMreyzn?=
 =?us-ascii?Q?XDOL3vsIsswg7rmur/KCy4bP7WIJRdiK2zf4j9Y/2/yCcyxzVWiRbRaoKAZv?=
 =?us-ascii?Q?6yls1hXtjzJlN1ky8ClvNNm9css+eeizUhRMSGpUYb+nLHSJOuHjP+uwGMYh?=
 =?us-ascii?Q?E2HhS5xFmZk+9jVpO1u4sVBaDFbcSQq19DjTETTI49rFFcd7ZR49zVqxRv1S?=
 =?us-ascii?Q?+LpPTRlSJvsd+JFmLjn9vd27ccS9idWejniRqrf+Wkyj0ig6Lcnld6lwlxDn?=
 =?us-ascii?Q?Qx9xxR8jWXXtBlROca/d7Eyr0FiMUZXIw+b9QQMLH0emWEUDih7RpjIyU0Ud?=
 =?us-ascii?Q?bNcTgjJ/fl052259ZmffzVYLskG7mPaBO+BB/FfoQ35qUDbPeGgwQUGFHsE+?=
 =?us-ascii?Q?iNvvQ3AyygFmE6c6U35ufL3WV3uRTKxYuy8DJHMl?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 0tCsyC0bZMlZFkAdReTtRpaWQzsFU0i2y26BthW2yEo7WyIg/vDQVzTsgKmjHLM7ML28rTzOeRKWempblFGGwZESotKdQS8sLvnFTje1yDsrrpQpDvXEL8HsZGNdvvKxExNJva1X5rkWQuUpoTKpX9BAQlX3T55i+2fNjr1FnTYtdHJKgeVPu0ezH0+QjGYIrsN4AcCJHC+6HD7RcDh2Kzshk41/Yba7h1iwLYEVh2ILYyE7ArOQy0qtkSZGeDRVId16rqTDofPu1KU9EQFrFKoIvy5Boj2mG43tXGv962CZ7vnMukm2aI8Jg21NHTvN1KxFVysgk2NCSj62seARi9vJRxyyIBxvlhFcPc1RvRV7FHSPlM1R/Fukxvn3FsnGRCUdlpd8fLkGTJ6l/COHrKHsULiyrs6rzqJn1UaIMU1gS80gNJYGr2udO558mBJvmUH5weWG3q+B0RVZObkqooQUYO3LUp9jFAiREpZnj1FLz2J5ga2pGHVF7QMuHRJwTjIUvQy1hhJ3WKG8pfv3Cl74nR1e2IJnDXQMAI3gNsMhC80yjvSx/IA4b0jRZY9ih06NE0yMFNeQrx/lMVdeXgcfwIENucQEdRC/SRGZjSk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f6826ea-f956-4607-3cef-08dd54e06a4e
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Feb 2025 14:34:59.9280 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P3Ldg97dp8ns3MIsTQeuT845ubrvIZPbqZOZpHSkav3zNj3TpLQpAkhPf5HZ5Zd2ndXWdWo00fi0fnyK9LPscQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB8211
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-24_06,2025-02-24_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 mlxlogscore=506
 phishscore=0 mlxscore=0 suspectscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502100000
 definitions=main-2502240105
X-Proofpoint-GUID: XKahKslt5bLpcZJ586z49QKVhiqs_1ys
X-Proofpoint-ORIG-GUID: XKahKslt5bLpcZJ586z49QKVhiqs_1ys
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Daniel Kiper via Grub-devel <grub-devel@gnu.org>, alec.r.brown@oracle.com,
 b@horn.uk, dja@axtens.net, jan.setjeeilers@oracle.com, jonathanbaror@gmail.com,
 lidong.chen@oracle.com, mbenatto@redhat.com, mchang@suse.com, nils@langius.de,
 ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBGZWIgMjEsIDIwMjUgYXQgMTE6MDY6NTRBTSArMDEwMCwgQ2hyaXN0aWFuIEhlc3Nl
IHdyb3RlOgo+IERhbmllbCBLaXBlciB2aWEgR3J1Yi1kZXZlbCA8Z3J1Yi1kZXZlbEBnbnUub3Jn
PiBvbiBUdWUsIDIwMjUvMDIvMTggMTk6MDA6Cj4gPiBJIGFtIHBvc3RpbmcgYWxsIHRoZSBHUlVC
MiB1cHN0cmVhbSBwYXRjaGVzIHdoaWNoIGZpeCBhbGwgc2VjdXJpdHkgYnVncwo+ID4gZm91bmQg
YW5kIHJlcG9ydGVkIHVwIHVudGlsIG5vdy4gTWFqb3IgTGludXggZGlzdHJvcyBjYXJyeSBvciB3
aWxsIGNhcnJ5Cj4gPiBzb29uIG9uZSBmb3JtIG9yIGFub3RoZXIgb2YgdGhlc2UgcGF0Y2hlcy4g
Tm93IGFsbCB0aGUgR1JVQjIgdXBzdHJlYW0KPiA+IHBhdGNoZXMgYXJlIGluIHRoZSBHUlVCMiBn
aXQgcmVwb3NpdG9yeSBbMl0gdG9vLgo+Cj4gTGV0IG1lIGludmVzdGlnYXRlIGhlcmUuLi4KPgo+
IE1vc3QgcGVvcGxlIGRvIGNvbnNpZGVyIEFyY2ggTGludXggYSBtYWpvciBMaW51eCBkaXN0cm8s
IG5vPyBJIGRvLgo+IFNvIGl0IGlzIGV4cGVjdGVkIHRoYXQgd2UgZG8gc2hpcCBhIGdydWIgcGFj
a2FnZSAic29vbiIgdGhhdCB3aWxsIGNhcnJ5ICJvbmUKPiBmb3JtIG9yIGFub3RoZXIgb2YgdGhl
c2UgcGF0Y2hlcyIuCj4KPiBPaywgd2hhdCBhcmUgdGhlc2UgZm9ybXM/Cj4gTGV0J3Mgc2VlIHdo
YXQgd2UgaGF2ZTogQ3VycmVudCBnaXQgbWFzdGVyIGhhcyAyMTIgY29tbWl0cyBzaW5jZSB0aGUg
bGFzdAo+IHJlbGVhc2UsIGEgd2hvcHBpbmcgNzMgb2YgdGhlc2UgYmVpbmcgcmVjZW50IHNlY3Vy
aXR5IGZpeGVzLiBUaGF0IG1ha2VzIDEzOQo+IGVhcmxpZXIgY29tbWl0cyByYW5kb21seSBzcHJl
YWQgb3ZlciB0aGUgY29kZSBiYXNlLgo+Cj4gRmlyc3QgdHJ5OiBJIHN0YXJ0ZWQgcmViYXNpbmcg
dGhlIDczIHNlY3VyaXR5IGNvbW1pdHMgb24gdG9wIG9mIGxhc3QgcmVsZWFzZS4KPiBFdmVuIHRo
ZSB2ZXJ5IGZpc3Qgb25lIGhhZCBjb25mbGljdHMsIHNvIEkgZ2F2ZSB1cCByZWFsbHkgc29vbiB3
aXRoIGEgcmVhbGx5Cj4gaHVnZSBhbW91bnQgb2Ygd29yayBzdGlsbCBhaGVhZC4gSXMgZXZlcnkg
cGFja2FnZSBtYWludGFpbmVyIHN1cHBvc2VkIHRvIGRvCj4gaXRzIG93biBjaGVycnktcGlja2lu
ZyBhbmQgYmFja3BvcnRpbmc/IElNSE8gdGhpcyBpcyBub3QgYSB2aWFibGUgInNvbHV0aW9uIi4K
Pgo+IFNlY29uZCB0cnk6IFRoZXJlJ3Mgbm90aGluZyBlbHNlLCBubz8gU28gd2UgcHVzaGVkIGEg
cGFja2FnZSBidWlsdCBmcm9tIGdpdAo+IG1hc3Rlci4gU29vbiB3ZSByZWFsaXplZCB0aGF0IHdh
cyBzdWZmZXJpbmcgaXNzdWVzIGFuZCBwdWxsZWQgaXQgZnJvbSB0aGUKPiByZXBvc2l0b3J5Lgo+
Cj4gQ3VycmVudGx5IGFsbCBBcmNoIExpbnV4IHVzZXJzIGFyZSBsZWZ0IHdpdGggYSBwYWNrYWdl
IG9mIHRoZSBsYXN0IHJlbGVhc2UgLQo+IHdpdGhvdXQgYW55IGZpeGVzIGZvciB0aGUgY291bnRs
ZXNzIHZ1bG5lcmFiaWxpdGllcy4gV29uZGVyaW5nIGhvdyBvdGhlcgo+IGRpc3RyaWJ1dGlvbnMg
aGFuZGxlIHRoaXMuIEFueSBhbnlib2R5IHNoZWQgc29tZSBsaWdodCBvbiB0aGlzPwo+Cj4gRnJv
bSBteSBwb2ludCBvZiB2aWV3IGFzIHBhY2thZ2UgbWFpbnRhaW5lciBJIHdvdWxkIGxpa2UgdG8g
c2VlIG1haW50ZW5hbmNlCj4gYnJhbmNoZXMsIGF0IGxlYXN0IG9uZSBmb3IgdGhlIG1vc3QgcmVj
ZW50IHJlbGVhc2UuIFRoaXMgc2hvdWxkIGNhcnJ5Cj4gaW1wb3J0YW50IGJ1ZyBhbmQgc2VjdXJp
dHkgZml4ZXMuIEFsbCBkaXN0cmlidXRpb25zIGNvdWxkIGJhc2UgdGhlaXIgcGFja2FnZXMKPiBv
biB0aGF0LCBhbmQgcHJvdmlkZSByZWFsbHkgc3RhYmxlIHBhY2thZ2VzIHRvIHRoZWlyIHVzZXJz
LCByZWR1Y2luZyB0aGUKPiBjaGFuY2Ugb2YgcmFuZG9tIGJyZWFrYWdlLgo+IFRoZSBjdXJyZW50
IHNpdHVhdGlvbiBpcyBqdXN0IGluc2FuZS4KCkkgY2FuIHVuZGVyc3RhbmQgeW91ciBmcnVzdHJh
dGlvbiBidXQgSSBhbSBhZnJhaWQgd2UgYXJlIG5vdCBhYmxlIHRvIGRvCm11Y2ggYWJvdXQgaXQg
YXQgdGhpcyBwb2ludC4gU29ycnkuLi4gV2UgaGF2ZSBwcm9ibGVtcyB3aXRoIGZpbmRpbmcKcGVv
cGxlIGRvaW5nIHNlY3VyaXR5IHBhdGNoZXMsIGZvcndhcmQgcG9ydGluZywgcmV2aWV3cywgdGVz
dHMsIGV0Yy4KU28sIHNpbXBseSB3ZSBkbyBub3QgaGF2ZSByZXNvdXJjZXMgdG8gbWFpbnRhaW4g
cG9pbnQgcmVsZWFzZXMgZWl0aGVyLgpUaG91Z2ggaWYgc29tZWJvZHkgd2FudHMgc3RlcCB1cCBh
bmQgbWFrZSBpdCBJIGFtIGhhcHB5IHdpdGggdGhhdC4uLgoKRGFuaWVsCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
