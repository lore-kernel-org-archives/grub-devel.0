Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 145FDC021AD
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:04:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRwL-00042e-SQ; Tue, 18 Feb 2025 13:03:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRw6-0002yf-De
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:10 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRw4-00054d-M8
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:03:10 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMXu5010320
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=KVP00VxEM6cXZ2OwIh
 0tLg1f4MQC3iIWF2XvS31TkYw=; b=ZBsPavCWEPb6I4iFVP2Tj+3MURwX4Z6sh6
 7KYZ0ylWocBxgyBJJP0H4EFiQk2kapttmkCAiNoWmg8wlW4scHL39aQotOnZLcqq
 7fRDvDgVreYtsPtaar1J+4ViKPuGAoW1Lbf3hQ96eDL/Oz6suXpe4SPHvHZB1VwB
 t/wJxBMk8MNwXiES+9jpPVRp8ekV51A9YDq0RIeu3t4To0TJYPqS/CMeaAJ14/Xq
 4wif3hBKJ9FYhcm6JXvK5wR9evleEBcmOMw7Mf3aZ+SciH8k3nv3xdKX93yBExL9
 xLmxpmKb5NsifTwrcb7+kXVm8CJmF3cLt3e2dAF39wZQXEZTigVQ==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tjhsf7h4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:07 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IHxGHH028125
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:07 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2043.outbound.protection.outlook.com [104.47.70.43])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc95wgb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iH3hEFWZGiMwCRSHKNsLfLsg7CL6ZVhfPpmqyW0C/5+SAda7JY5REs4F7+fkwbdFXqZd3yD3//VKNce41fnWdAoKaUeDcQ7sYrPyZfbEOA1HdQSi7IBcXOHDTxPB77/lu8nsrf8+2yLX14w8UOuGfN/R5X2FSghtKxTIVOc/eDXMvdvmvDCsWhj0//GUfk4G1BbZuassLJD62NpiqiT5gzqkQRrsH0HNHZTRR3tNewqgnvXyHPfjo2MbcHae6OKIe9CBCkzDc3/UR5usCi01TFuswR/PIPU4o7WO428ZtzaD9PqXNNgi5AnMt9lZMXbgw1oZMOcGUkpDRXMrwFH3jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KVP00VxEM6cXZ2OwIh0tLg1f4MQC3iIWF2XvS31TkYw=;
 b=qVQyxttJjU304I5ZAGDdoJrRY4dD+H9fKhrBdGMyKavGrBSs2JmU9e5DU2djoIeY509uYfz2NlZp8m8EMfLuhHvhZeCbmCl4tdGZwkrikEUPH6MLo7XDXq+oVkaQ4PiEdZs0St1Jr8/M6Y/I1xmGBPh7QjauxSCFXKwXj4FHpFpq/YoU1Dx5/CigQgFIfRnmuVU7TRTgDsLifvxIu5yTp/F3M+ssgZuk5rfD3UDDWZnv183X8iLR2zIBdmDS000ZaMvDveQg7drbnNzXWejvKXU+zrCEOzvoxYORA84aVI3HyorCgDbMbV16lNx+5Nl+x0AQjE5W6WvukEhxbeGYBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KVP00VxEM6cXZ2OwIh0tLg1f4MQC3iIWF2XvS31TkYw=;
 b=kEhtc5d04EH5sSdMhPUXpcF1aOdaqXOEyGMoe6qNj3a6Ugs7oUJgeGUqI3hu1FoUjYW+WgH3DNIzgvlnBjvdWh1yJKRG2jAthfkuc9F7txhVBJxx0AUdTnCatev0ldw+fdUSIDV9IsymEZcegsgJHZKndJ/X1tURbkrvhB8htvk=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:05 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:04 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 31/73] net/tftp: Fix stack buffer overflow in
 tftp_open()
Date: Tue, 18 Feb 2025 19:00:37 +0100
Message-Id: <20250218180119.16617-31-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA2P291CA0017.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::17) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: 81439957-ff93-4b64-ac59-08dd50467dfd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?CipECKdhIIuYyOXiQ5WegrKSG4UuwLOuCUcLWfFvD4LpFR2O4Hpg5ZP/FppY?=
 =?us-ascii?Q?muzQGlxwT9PmMDSepYZKPNckKFl0leSRhV9y10A+MZO89vPjHuFm3ezhL+ri?=
 =?us-ascii?Q?4Ceu8Z43m3QB0MLkd49+gAZMeRqoQ6E7k25XwILm9G3teuswXaV5iKVh2Eaf?=
 =?us-ascii?Q?/FJM0MGqquClloEIBVlTznTmdVgODsde35L0jU/kpPbo1tm+YsWadH6Z9vnL?=
 =?us-ascii?Q?rzBkRnY5/5EGV0VDIp7h92uA7OTttNqfYJTcOwvIQ0c1b13POf9T0BDMEhpl?=
 =?us-ascii?Q?53cFSY87USm+dWoJRprCkcJqOu+Wx1TGCKBMhskM1qSy8eyKwt89bKsyMMeq?=
 =?us-ascii?Q?9wz0WLRf7GWI0uUFDAZs5IHlNTlvwyXe8XDPgdfZRydSQf0rr+uiZB6ljN22?=
 =?us-ascii?Q?sm4qLdbXZPGJRZGc4Cgm/GZWHmwg18fHNOst21NQ/BEd2eepBPldthR9hwCI?=
 =?us-ascii?Q?gqE9VYWtD8kBJLt/1dFoaQW2WHMrvn9cTZjWht2uPjG+LA+ls6wgCve6VDLL?=
 =?us-ascii?Q?lWS66QpQzCx1FHPjyrlpbphZcnj8d6pRyKWllhEnMT4wLrX0yltbO7lrZMSV?=
 =?us-ascii?Q?XNDVSdt2bZSbVIYdQLS9K4fsKpuGm/Gf/w1RBQ7SddzgronfCmlouwMm8C2j?=
 =?us-ascii?Q?p935ni3C/FMA++C2pYvU/Gpn2o3S3ivDvOMuwnR4xUgQrgWULn+DvLVbcfsQ?=
 =?us-ascii?Q?zCtd6RAGDGelcfB2ujuW2vlc6GVwHaH9H6BCrmpdmq8I1QQsLC0YFEq6q3qI?=
 =?us-ascii?Q?8K6SxAgRI7vgvns2i4MhLli9h7z/QDsImqeSeSTvUkZuoIaS/Ci8ZwsSdTUX?=
 =?us-ascii?Q?kbBHT5rpWLS2poThJs3yE3CoYHbylmXh3sn9yIH4BLcTou5qb/FppbWUNZsC?=
 =?us-ascii?Q?nl8sqxssuq0VhYTtGFMnMBNo+ofP/PZjGAX1KQhOg8iN8jLG/vp719K6bGWR?=
 =?us-ascii?Q?7e99sY0cj7ZJfqE4GmoUCBD6JjKyzHQrIkcQHiSrRmTL/E53rwpW9xKq8nHr?=
 =?us-ascii?Q?pgoRdcQcqzx1NEmotUejbr0CqwA1aLFFaGJxYsR6pfLmLxsGVavnE+mJ5wP1?=
 =?us-ascii?Q?Ll1W8K/4KQeO9dJBqkvvTTJiGeXuktDn19Il4cwFJTl0ZXlSPpSM4DRXcqKa?=
 =?us-ascii?Q?l/JSp2n1oP/BBBeg4+xrtuwbVxsnIbo2VyufCoadxYSZnjmD5Ps/bG7LkGGs?=
 =?us-ascii?Q?8VsIvX6xoD4LPTwe5W8uMD9DcebFJ7+GO1qx0csvEGE9367eP73k2G/arclz?=
 =?us-ascii?Q?MoM4PNaYxrDereKVAlMpasv1uU8kZGJhUIvmrCupMZE+fAQkoFg7EuJqxU5T?=
 =?us-ascii?Q?1cCLpFpCDByX2vr2cxa/y5Df1b/kun7PimRwChjKKw3bB5t+JKplEMBgq6jB?=
 =?us-ascii?Q?KXrJWRbaUJF4/c96ok+1TL/PrqEJ?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OtYK8k6Pz0QWnoGjiPPXyWvKzpeJbGoQJO3KloEDPV9hLc1pZqb6mVZu78kg?=
 =?us-ascii?Q?ivVHwJXMZBrtZY52NAgIctjm+8mhnqbh0936uZS7Tc8vl+m7WrEUCZIHHQdg?=
 =?us-ascii?Q?jVZ9d90RRrdpGTn9kx7k5RU73bY/JfDjaLMantVbqOFXWpvLLg7iwe8Uhz8i?=
 =?us-ascii?Q?m1rpV7ySc8LixveP3dLP0j/Kgs8HGQTqmZaYcz/gb2lCYxcaTK0Cd+Ny+6tg?=
 =?us-ascii?Q?vp43bERYjSrKhOKm3vHDR+FAUlJe+MqPt2dWI8D4xDCfygXDQWUcwerLjMlv?=
 =?us-ascii?Q?ss8m6mBxLuG+nJKM8tf8XeWrVdzne+4MHn/VqEF3Nn0mzUBMjnshKngir2Dj?=
 =?us-ascii?Q?DmgjpC16L6TheTGeF5y/qG8sGqO0QSjoBbELO9MkNJneMKb6FxCnYNdpF/AI?=
 =?us-ascii?Q?yKl9oYe4GTd0AZ06jXc2OH80tnqdLLr82Oc05tpjzm92BD8tMoihz3NAp+ap?=
 =?us-ascii?Q?0fHt0AVMNc/1IzeDbuT1gxlnQ9ykmODMPJxVSDD3kcsjz9zq68hnVbbJdR8f?=
 =?us-ascii?Q?nGgLxREFjklWSQaQnrT2aGBFDZ0ecbaFjuX2ZAuZ6jt4aMRgFqFBsqSiyIv9?=
 =?us-ascii?Q?oMtLyySRCzZqyZ2CxshClGDNTJGbaZDCRL2BJY0bkUNf/rnNHK/D8oWbdzCB?=
 =?us-ascii?Q?CNXyOLQutnQmyNu2cLaRxNDTiKzMqtfBtjQ/JwigJmBzw6X3hiAAI7BM186e?=
 =?us-ascii?Q?wH3FaDRuuu6LMznHPDYPA86QmHKPIoPEbvqbyK/Qh8S7gOr3AokdqAkiMDLX?=
 =?us-ascii?Q?2csJ2hazv2OCAwqWnbWjna9rcBiV658Wuvfg1uWwxr4fj42iF6WvRocKbg34?=
 =?us-ascii?Q?HBDuZhyhKMOh+ZcH0DsmE1yFNJxRMYZC33G5/jM1Z+XlRFVzndVxWNejFp+Z?=
 =?us-ascii?Q?Fc58x109cOkgYKX0KT9nLcnsB59MJpj/iFUA/xDQvJnsi1chx/M8HW5SGUfV?=
 =?us-ascii?Q?LzZpwFhqdwnl1G+pS7nDPQkCPGJjR+9FSiwUF1IjPg8zU4yqlonEG9/1a53p?=
 =?us-ascii?Q?deq4jW+rLiQknsG2pbBH0bPcg6PSLrIfoEMKrWNmof6xsM7h4PGFETZvkJId?=
 =?us-ascii?Q?PRJYLxKF4gTPAzvrg26C/KWFtceU6PzJrVjAz3mHtsfu/ZmgF6v6DUOIw/5v?=
 =?us-ascii?Q?TNHzz31PP7wOfH8O9s2KLdfSbdl3dzSgjgorYpgpv0oc/SyCZDYEz7m1MEy0?=
 =?us-ascii?Q?7mKDGC0/YvW+Rcii5XIjlA6FJMKonVL0Gb95mBpg7MdPBLxhHAKm6EeQmLeM?=
 =?us-ascii?Q?HfbtugCGIoBM5zwBtXTtGx0Ar1iLIbDz5vzJr2yNc/ECFiwCZTg2UsQM0Hsj?=
 =?us-ascii?Q?deYZPp3jilipTIy12hERBiyq+C4mf4pXiubhla5uU6jc3ygKLdBdOHkwY9Ej?=
 =?us-ascii?Q?8ISj8tAu8FIgEuRAGVT6IgaJ75HkZkZAcOPZd1KDL9DgiuzpOQNZ/1aR2PLJ?=
 =?us-ascii?Q?jgkqZ0Yiow8WM5jEoYLwwXHMC+un21x1otkxw23pF5Fyywn4yff+YM2lIqlp?=
 =?us-ascii?Q?G87lYXLVso6UhIuo6leYpQ67dQr+qKC26ER29pcyTp/tYwb7VZFmL44ZYoVl?=
 =?us-ascii?Q?fxKwtH3G1gmvt39sEtazQ6GBrWb+v92ey5aJ5CrB14CpreekqcABRu0XZViA?=
 =?us-ascii?Q?Mw=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: htzajNBXfHYlcK0M9RNQQgSOQUTX2x0LHheZnIMG/s7IA0jh+FXn6GfxVPbqNXrMpoH3T0K+tRWKg398SpSbK/cwfp3w8Az2bmlLN8FVQCZRIqV5i+aw8iSXTHsv9vUl00CPMXDX5fuehoE4ap4GsBoOcvhHbqIoxHMLTI5u1LPzH118nnDAcEJe3NgdIajwLUhXv4+2e49P3cn2Igw7KlzQsvyHWpsQP6/3N0q6yLPw7Y/r7UUCfQ5rE+KTIobsXf4DgXeQOy9VACTz+hZ5B/Low7SJHCNaY7bTNy0xk4WwIWXKuo7X6HPAZVBy2rOI6IZoG0cqRQr4hxmQlydARRzSfbmvKPmQGYx59zXxUYpxzUv3INq2J0Jn3h+45XmUDhOEQxqcZdeY3vZx1I834vRQWDSdgYd3+MhC8wPbZlPONWS0HzCgivfrbyVFYtu8wK9FWyO5GTYFNiXeUVAkXyvAcPSl83bc5+4Wsv/nZT51l6BvySOT+BaI5M96jJDlRwa9I4DfI4YxjE+e68Y33N81yPpIL886N9Rz0iPrRUKAK0D1UQI7tKFcO242zaWLVN/Eg0UZbLJjpPGwkEH4wv+M5B5IdTXMKrrrugxwSI0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 81439957-ff93-4b64-ac59-08dd50467dfd
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:04.8841 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BCNpOF3n5r/f0p8G8GIpqWVBDf/O4WLQe0N5K4rEhZdL/6hoWTHsCDBePTJsPsKS5l1NHCdX6dhMHm/VRhQsAQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 suspectscore=0 phishscore=0 mlxscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2501170000 definitions=main-2502180127
X-Proofpoint-GUID: 0UnqxWS9KlCua-9XSMqnL_ELWHXVf9Ob
X-Proofpoint-ORIG-GUID: 0UnqxWS9KlCua-9XSMqnL_ELWHXVf9Ob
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

RnJvbTogQiBIb3JuIDxiQGhvcm4udWs+CgpBbiBvdmVybHkgbG9uZyBmaWxlbmFtZSBjYW4gYmUg
cGFzc2VkIHRvIHRmdHBfb3BlbigpIHdoaWNoIHdvdWxkIGNhdXNlCmdydWJfbm9ybWFsaXplX2Zp
bGVuYW1lKCkgdG8gd3JpdGUgb3V0IG9mIGJvdW5kcy4KCkZpeGVkIGJ5IGFkZGluZyBhbiBleHRy
YSBhcmd1bWVudCB0byBncnViX25vcm1hbGl6ZV9maWxlbmFtZSgpIGZvciB0aGUKc3BhY2UgYXZh
aWxhYmxlLCBtYWtpbmcgaXQgYWN0IGNsb3NlciB0byBhIHN0cmxjcHkoKS4gQXMgc2V2ZXJhbCBm
aXhlZApzdHJpbmdzIGFyZSBzdHJjcHkoKSdkIGFmdGVyIGludG8gdGhlIHNhbWUgYnVmZmVyLCB0
aGVpciB0b3RhbCBsZW5ndGggaXMKY2hlY2tlZCB0byBzZWUgaWYgdGhleSBleGNlZWQgdGhlIHJl
bWFpbmluZyBzcGFjZSBpbiB0aGUgYnVmZmVyLiBJZiBzbywKcmV0dXJuIGFuIGVycm9yLgoKT24g
dGhlIG9jY2FzaW9uIHNpbXBsaWZ5IGNvZGUgYSBiaXQgYnkgcmVtb3ZpbmcgdW5uZWVkZWQgcnJx
bGVuIHplcm9pbmcuCgpSZXBvcnRlZC1ieTogQiBIb3JuIDxiQGhvcm4udWs+ClNpZ25lZC1vZmYt
Ynk6IEIgSG9ybiA8YkBob3JuLnVrPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvbmV0L3RmdHAuYyB8IDM4ICsrKysrKysr
KysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMjQgaW5zZXJ0
aW9ucygrKSwgMTQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL25ldC90ZnRw
LmMgYi9ncnViLWNvcmUvbmV0L3RmdHAuYwppbmRleCA0MDliMWQwOWIuLjMzNmI3ODY5MSAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL25ldC90ZnRwLmMKKysrIGIvZ3J1Yi1jb3JlL25ldC90ZnRwLmMK
QEAgLTI2NiwxNyArMjY2LDE5IEBAIHRmdHBfcmVjZWl2ZSAoZ3J1Yl9uZXRfdWRwX3NvY2tldF90
IHNvY2sgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICogZm9yd2FyZCBzbGFzaGVzIHRvIGEg
c2luZ2xlIGZvcndhcmQgc2xhc2guCiAgKi8KIHN0YXRpYyB2b2lkCi1ncnViX25vcm1hbGl6ZV9m
aWxlbmFtZSAoY2hhciAqbm9ybWFsaXplZCwgY29uc3QgY2hhciAqZmlsZW5hbWUpCitncnViX25v
cm1hbGl6ZV9maWxlbmFtZSAoY2hhciAqbm9ybWFsaXplZCwgY29uc3QgY2hhciAqZmlsZW5hbWUs
IGludCBjKQogewogICBjaGFyICpkZXN0ID0gbm9ybWFsaXplZDsKICAgY29uc3QgY2hhciAqc3Jj
ID0gZmlsZW5hbWU7CiAKLSAgd2hpbGUgKCpzcmMgIT0gJ1wwJykKKyAgd2hpbGUgKCpzcmMgIT0g
J1wwJyAmJiBjID4gMCkKICAgICB7CiAgICAgICBpZiAoc3JjWzBdID09ICcvJyAmJiBzcmNbMV0g
PT0gJy8nKQogICAgICAgICBzcmMrKzsKLSAgICAgIGVsc2UKKyAgICAgIGVsc2UgeworICAgICAg
ICBjLS07CiAgICAgICAgICpkZXN0KysgPSAqc3JjKys7CisgICAgICB9CiAgICAgfQogICAqZGVz
dCA9ICdcMCc7CiB9CkBAIC0yODcsNyArMjg5LDcgQEAgdGZ0cF9vcGVuIChzdHJ1Y3QgZ3J1Yl9m
aWxlICpmaWxlLCBjb25zdCBjaGFyICpmaWxlbmFtZSkKICAgc3RydWN0IHRmdHBoZHIgKnRmdHBo
OwogICBjaGFyICpycnE7CiAgIGludCBpOwotICBpbnQgcnJxbGVuOworICBpbnQgcnJxbGVuLCBy
cnFzaXplOwogICBpbnQgaGRybGVuOwogICBncnViX3VpbnQ4X3Qgb3Blbl9kYXRhWzE1MDBdOwog
ICBzdHJ1Y3QgZ3J1Yl9uZXRfYnVmZiBuYjsKQEAgLTMxNSwzNyArMzE3LDQ1IEBAIHRmdHBfb3Bl
biAoc3RydWN0IGdydWJfZmlsZSAqZmlsZSwgY29uc3QgY2hhciAqZmlsZW5hbWUpCiAKICAgdGZ0
cGggPSAoc3RydWN0IHRmdHBoZHIgKikgbmIuZGF0YTsKIAotICBycnEgPSAoY2hhciAqKSB0ZnRw
aC0+dS5ycnE7Ci0gIHJycWxlbiA9IDA7Ci0KICAgdGZ0cGgtPm9wY29kZSA9IGdydWJfY3B1X3Rv
X2JlMTZfY29tcGlsZV90aW1lIChURlRQX1JSUSk7CiAKKyAgcnJxID0gKGNoYXIgKikgdGZ0cGgt
PnUucnJxOworICBycnFzaXplID0gc2l6ZW9mICh0ZnRwaC0+dS5ycnEpOworCiAgIC8qCiAgICAq
IENvcHkgYW5kIG5vcm1hbGl6ZSB0aGUgZmlsZW5hbWUgdG8gd29yay1hcm91bmQgaXNzdWVzIG9u
IHNvbWUgVEZUUAogICAgKiBzZXJ2ZXJzIHdoZW4gZmlsZSBuYW1lcyBhcmUgYmVpbmcgbWF0Y2hl
ZCBmb3IgcmVtYXBwaW5nLgogICAgKi8KLSAgZ3J1Yl9ub3JtYWxpemVfZmlsZW5hbWUgKHJycSwg
ZmlsZW5hbWUpOwotICBycnFsZW4gKz0gZ3J1Yl9zdHJsZW4gKHJycSkgKyAxOworICBncnViX25v
cm1hbGl6ZV9maWxlbmFtZSAocnJxLCBmaWxlbmFtZSwgcnJxc2l6ZSk7CisKKyAgcnJxbGVuID0g
Z3J1Yl9zdHJsZW4gKHJycSkgKyAxOwogICBycnEgKz0gZ3J1Yl9zdHJsZW4gKHJycSkgKyAxOwog
Ci0gIGdydWJfc3RyY3B5IChycnEsICJvY3RldCIpOworICAvKiBWZXJpZnkgdGhlcmUgaXMgZW5v
dWdoIHNwYWNlIGZvciB0aGUgcmVtYWluaW5nIGNvbXBvbmVudHMuICovCiAgIHJycWxlbiArPSBn
cnViX3N0cmxlbiAoIm9jdGV0IikgKyAxOworICBycnFsZW4gKz0gZ3J1Yl9zdHJsZW4gKCJibGtz
aXplIikgKyAxOworICBycnFsZW4gKz0gZ3J1Yl9zdHJsZW4gKCIxMDI0IikgKyAxOworICBycnFs
ZW4gKz0gZ3J1Yl9zdHJsZW4gKCJ0c2l6ZSIpICsgMTsKKyAgcnJxbGVuICs9IGdydWJfc3RybGVu
ICgiMCIpICsgMTsKKworICBpZiAocnJxbGVuID49IHJycXNpemUpIHsKKyAgICBncnViX2ZyZWUg
KGRhdGEpOworICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRklMRU5BTUUsIE5f
KCJmaWxlbmFtZSB0b28gbG9uZyIpKTsKKyAgfQorCisgIGdydWJfc3RyY3B5IChycnEsICJvY3Rl
dCIpOwogICBycnEgKz0gZ3J1Yl9zdHJsZW4gKCJvY3RldCIpICsgMTsKIAogICBncnViX3N0cmNw
eSAocnJxLCAiYmxrc2l6ZSIpOwotICBycnFsZW4gKz0gZ3J1Yl9zdHJsZW4gKCJibGtzaXplIikg
KyAxOwogICBycnEgKz0gZ3J1Yl9zdHJsZW4gKCJibGtzaXplIikgKyAxOwogCiAgIGdydWJfc3Ry
Y3B5IChycnEsICIxMDI0Iik7Ci0gIHJycWxlbiArPSBncnViX3N0cmxlbiAoIjEwMjQiKSArIDE7
CiAgIHJycSArPSBncnViX3N0cmxlbiAoIjEwMjQiKSArIDE7CiAKICAgZ3J1Yl9zdHJjcHkgKHJy
cSwgInRzaXplIik7Ci0gIHJycWxlbiArPSBncnViX3N0cmxlbiAoInRzaXplIikgKyAxOwogICBy
cnEgKz0gZ3J1Yl9zdHJsZW4gKCJ0c2l6ZSIpICsgMTsKIAogICBncnViX3N0cmNweSAocnJxLCAi
MCIpOwotICBycnFsZW4gKz0gZ3J1Yl9zdHJsZW4gKCIwIikgKyAxOwogICBycnEgKz0gZ3J1Yl9z
dHJsZW4gKCIwIikgKyAxOwogICBoZHJsZW4gPSBzaXplb2YgKHRmdHBoLT5vcGNvZGUpICsgcnJx
bGVuOwogCi0tIAoyLjExLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
