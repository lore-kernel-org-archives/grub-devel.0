Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DF043C27C79
	for <grub-devel@archiver.kernel.org>; Mon, 17 Jun 2024 15:36:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJEPA-0007Fg-8t; Mon, 17 Jun 2024 11:36:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJEP8-0007BV-UX
 for grub-devel@gnu.org; Mon, 17 Jun 2024 11:36:22 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1sJEP5-0000hT-Pk
 for grub-devel@gnu.org; Mon, 17 Jun 2024 11:36:22 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45HEBZtA010236;
 Mon, 17 Jun 2024 15:36:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 date:from:to:cc:subject:message-id:references:content-type
 :in-reply-to:mime-version; s=corp-2023-11-20; bh=kgK/0r5ggl3wm5C
 jo6bJNg7Y0mODU+jPXQKK3cTZLWM=; b=jtuTsAaqPE2kxZVNxZUiqeVAUU+nU7A
 1XXXEURdAfI9HNY/zdmcGH7nWVEIxuTRVPbSFOb6QKQwYuUpdEq4wDiSNYWHLU0I
 o7vYYRrnaObcn6nK33tiqah+iWTvI5eCKqid8KPMrF7QeSGcIh6HaKpOoe3szwei
 CJtA24Q20gY5xVhMxmV84bYSC6jio7VpjpjmRilc6ptElpvqJf1Di+3qWDQ5w20C
 s9guyLpE3RnV7S7yDGo3n2CTymRIhd9fEKrnwodXbjEtVETgZfv0rNlxmRdh34Bs
 UlLOIfM3E19blHpj7+03il6nSie8DLzT5YNeAZCJWeU6J21ytxlKikg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3ys1cc306h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 15:36:16 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 45HF39V5007438; Mon, 17 Jun 2024 15:36:15 GMT
Received: from nam02-bn1-obe.outbound.protection.outlook.com
 (mail-bn1nam02lp2045.outbound.protection.outlook.com [104.47.51.45])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3ytp8d57hu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Jun 2024 15:36:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=BLrOycwfhOcj2Wq85HdzGafrAzhzGuLxiCxg+fBxBHW6YGdC0joz72OZqeATBqCgJsYQ4ZnRZHzDi8hZZYRi+GEdxhuo9zEUnzElqDS7nhYovK3LLlnRONTwLqDii6RnMdax58LVPx2OwDU4cTiMHR02kgpooVeiD1Z/fsHQo3rCQgtIyj5GHITuK4zarvflJQVzTxiAaV5vJ+C2uAzciShNfRmtuDQZ2YwAYqTI0YU8+OfG38AYXHpVNHo/6XzkLZKijCN9elYTkl8AC/5D2gf1LrKSKM/V2C5UGuGW2MTS+dgG1Ww5bUqbcW81aLtwYxZgXXrwCvEEuuKvdUYs5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kgK/0r5ggl3wm5Cjo6bJNg7Y0mODU+jPXQKK3cTZLWM=;
 b=GiHYc0FC3e7dHveccmQGGvHTVNKR86xFXN/0MFgDVLAMwxlq45JlM59tT9K9F2Zbb11INsslmqSVCS3ue72tasKbuuyZmenF6CodvwkfurReHB9DH9RYfC6rHlJBifu8vVAkdPFvgc4r/IjEMJG+dyHWjfiQnWq6bAo7KwVUBe6FTnQFuGrVJ+AvrQuiydtHQrnw3Q4yUPXwDFRxZ5qFhqe2eKZobqqqYC/Xh5W1vuzA3gE9WO+aUZ4adyasEqKZk+zz1epjaWwbk9VJ/W1l0/yzNi0qrQKZ5ZYIdrbmmd7I+7KGjq5YcwGcr4tc74+KObw2oWo3/XNmsSv5EpAizA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kgK/0r5ggl3wm5Cjo6bJNg7Y0mODU+jPXQKK3cTZLWM=;
 b=Vhp56R4bp8XPj8fd+1D29xxRClIc2VsyMAD3pGiexQ0KFn/DES3/c6kCTm/yz56jPPeioZeymdDnSr44bIAnqcjg3X19sJnD7U5Tn7Zn18o2ZuovEheoCOrk+QKZRdkRBfUYDpxXInf8quvr3AREcSAju8WuEIMmOaddJnFFvMo=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by CH3PR10MB7680.namprd10.prod.outlook.com (2603:10b6:610:179::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7633.36; Mon, 17 Jun
 2024 15:36:12 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::c7d2:7ee3:c9c8:296e%4]) with mapi id 15.20.7677.030; Mon, 17 Jun 2024
 15:36:11 +0000
Date: Mon, 17 Jun 2024 17:36:04 +0200
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v17 06/20] libtasn1: compile into asn1 module
Message-ID: <ZnBX5MTK2f0Q0FiL@tomti.i.net-space.pl>
References: <20240614064553.21614-1-glin@suse.com>
 <20240614064553.21614-7-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20240614064553.21614-7-glin@suse.com>
X-ClientProxiedBy: WA0P291CA0008.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::24) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|CH3PR10MB7680:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ea14a98-e896-487d-be29-08dc8ee33708
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230037|376011|366013|7416011|1800799021;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?WiORI7cce5ysbulaXFMHJBKTibo1dM2lvhvsaB1rx47wml08nwnEN0m7qhdy?=
 =?us-ascii?Q?t8NXXye3EnPvsoihJ6i8wMiYgIk085ZNhoXXroPT2rxkIUT/1xxB9hsqOlmV?=
 =?us-ascii?Q?NpDTjEMy2TkrVqE07lUaCdr7aKmo8A2NvmsA46RJ225dN0ni0uZN57QRcEpF?=
 =?us-ascii?Q?bDixQEq3leS19TKzSFyH+Bmk2pJMEQM807Fu7DlIvNuxcPkCk53w/3x/Vh9M?=
 =?us-ascii?Q?6ndb/H8OiZykGbmrKR0GfuwPq8gOuoRK3fSUdQB+X476eeGtJY0cgdS1KVrC?=
 =?us-ascii?Q?y9TdshaK2suSLwqbiz1gstW6HDIQQr5vl9g/TZocY/T7d0amH0t12ygrNkyq?=
 =?us-ascii?Q?ukY/vnVUWZAz/NkleCMjm2TALDIw643a8+vcY+X9oJHJE5lrAXjih18hJkAS?=
 =?us-ascii?Q?DdAKn8vO5Vorusd4BkyQoOS8RXvFxqAiSpElEQtVtg/QIHMAc6dh3x5WwrEC?=
 =?us-ascii?Q?EsqQXqPJ/fioFXtX/2ENKqKJoB07HZlhuUUkdii4KQj99H96Fz69lh6VnXow?=
 =?us-ascii?Q?a7uKxb0yKIDSOd0sW3lE0XvHWWa4Hsw4tNkrugrhaDp3IXzMOHdhc1ydpEl6?=
 =?us-ascii?Q?BPV8y2W6OcdWFQais6VcHI1hKmt2sRdIwKFio9nYK41Xk26a0SWbpLT91N39?=
 =?us-ascii?Q?nkCPPwmm49uF2BrYr5TQ0HzBnyJJTwkYpIV0kG+K6LqoMyT59xrY7j0pYA9A?=
 =?us-ascii?Q?9QauIaJ/tM5wVycz51InGLYkU7KzHG0IzQHfIJ+qx7FidVxmqqlbNkr6LK5r?=
 =?us-ascii?Q?fKMxCHLR0I/7LdXOqfDD8Ibn44QpRrGONRlepT1OD8tmIx4z6WPs3hfNvSBT?=
 =?us-ascii?Q?+tLo1EKL+PwA+mVwV+qrUB4CKVuvmnZZRTMITKhfhlsmQTcEw9vpA2oMQC76?=
 =?us-ascii?Q?SEHbTttpjHRTJsGbzGNzmSLzW0vOB+Z4HzqCjlXPVXsHQjw7spV91nZvrXwX?=
 =?us-ascii?Q?hAspC9LRfnNwSusUE8Ne2p0+s8q55BvhMM+tMjdY3krJIqThTJOgIZLc0UBR?=
 =?us-ascii?Q?0goAmgmBfX1EBeCNUS16fA2cuVt2pQgGQIkUVFQqaoZfEv44XKyiRJf7s9Lc?=
 =?us-ascii?Q?4+x5sFzbxIqHNTTO1xn8tM5vrKkuqoJ0KbCPN4Da5EuGD4PZFbvUU+PrAJYv?=
 =?us-ascii?Q?4uaEuzJZxpbuFPH9+O51cl3SICKgikP5o/jDYARsbj+OY0kjmR8frYIRJCvi?=
 =?us-ascii?Q?jezSiQjqL8csMdDSqZY5/1BtWPlYsKl0M8CaxD0kwZbQlWDcMYejblOsO0JO?=
 =?us-ascii?Q?QZZ3cHHSP4jDV0Gk1PTVP+pOxdeBPFvriUkbCgeR50ozVglDPlUFVHYPorrk?=
 =?us-ascii?Q?PdKoUnCLWmBJUBi72x95pvYd?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230037)(376011)(366013)(7416011)(1800799021); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?u6hqM9p/7TVbjwc4Ep8jJQKz7eVFgrywxdgEBJK2d4H67gkDDHdJsNg+4YAo?=
 =?us-ascii?Q?GMGZ4ZbwpsgBvFsFDphkj3ZyiisX+B0UJKTfvcKq0uYu6Lk1n6m/vEhvjKKa?=
 =?us-ascii?Q?R7ZEahyAbAQmP90izj1a9Cc97HwzahiJ+Dp3EwEuX9nxRx40AsHZaCJmE49+?=
 =?us-ascii?Q?onlIOnhdClp/7HvVYT70uW6Vuj8BWAt0M135+Hdcy03gvyu1Op36zPuMj9Fj?=
 =?us-ascii?Q?Rw5p7ocK1rUceUcJ6sx/AB6zcyDFSq2offK+y49s4av8gTdzZV6qsDize8un?=
 =?us-ascii?Q?uZ0grnW9cgfCcViQDORkV7t3Dh0g2dP+IMQphtKHljGRUEl6RkIDr8qAc6oH?=
 =?us-ascii?Q?xOdd4frIsulB6vlgkLmz9jzpRH8To9pVfMpih/bo6LrvF0xsR7VOTxVJ+dij?=
 =?us-ascii?Q?B2mDcl7532awLDjfVoLGPfwvbhogqQgvWtmtDZF0todt5jTKmt8msQV47Hyr?=
 =?us-ascii?Q?aQ/8e0SvHBtw5DgBQfXwmldnBsbnOiTR12Q0p+i//c1p0XqIq1QUViB5tT9G?=
 =?us-ascii?Q?c18bucO1QTvZ6GAuqjtBTrxBViExJTUQLEl/K4H/D7UokIPBqVPO6XJtYjiF?=
 =?us-ascii?Q?qP4Rkwo4dzKYQsCwUCxsXHLzbvZJe3Wc0CT98DORRLWDr3NmJqVyx990r6VP?=
 =?us-ascii?Q?V8lXmHXDij+s7Vd4eH7lZN/t51sqgu5TfctkdTIKKIHfb55N8roFc6WW1PIb?=
 =?us-ascii?Q?OsKuJYTbFaQR7bKLat9VFkrWqkFMjIsrTjHj+C93O8Wn3RdW+UKqc2s6W8Fr?=
 =?us-ascii?Q?eWymlCaIIBf+ieNU/l1/oYXBaGj4FyiNmzr8XuQavfYXQNR2XHRisL5a2vg2?=
 =?us-ascii?Q?0meIujLH2mMSLQNxUfTh9JjfyWbyY1ma1GkiZEN2REmzJk8HUn8/GQJ2KGTn?=
 =?us-ascii?Q?efmrtewXmv7uCE7e6Kva75Ivy7rJh4zOBIAHqv0ICZKStOHF6aDfxcH8Hu5G?=
 =?us-ascii?Q?sLvVWVIb6ijD57m1OAOHDTduX9ax4H2EODLIrimz4u4QVIHM4gUgDfaqJncB?=
 =?us-ascii?Q?cPfOaTFrTlAPUIvnQ5wBO51GNlvUKpsfwhPh/huPZdPAQe8x2J4BRWUWS1/Y?=
 =?us-ascii?Q?6vdA7UiO+on0b0IJsl0lZuuUqbHJ+CYuB41dEHWqx3q3nUz+I1cNCvtJoPBA?=
 =?us-ascii?Q?ER4DH6C0pTNKvq8HUVHp+kMctTLfpE+op3M+fqsVFOI6Z8u9sxR4ooxl3EBy?=
 =?us-ascii?Q?s3D9SbHU8liM/0+QcB1O3qUKbhdCR74FwqjxABZpsC4FrkmmKG4are2od9Nv?=
 =?us-ascii?Q?wi3GWdMGSxjgeobzK3hF7NFRLsrQmoK7g6pjKZ34DsRGHZkEA+egzYWGsqvD?=
 =?us-ascii?Q?Pl1e98Sw8cspkV005fozSkEkLvEH6Oo95xkHcGDRo9u45t3Lht59FqEDphsD?=
 =?us-ascii?Q?9t3f3g9A7wThg0tGMF4E4BOD04C9/jbp/4qdmLo/owC6Z/tEO15E3ZgQffbW?=
 =?us-ascii?Q?Z4LEwTl6E+w/0/rCBIUXwHi5PLb9yjW9eXGNTwXscZ2nJeoFkkgUoPgLjQyi?=
 =?us-ascii?Q?IbDowqUHtbT1acE7MIJ8aeZMzqcUV+ezy1avANx+gMLcdlWKcAmQaPWjGkBA?=
 =?us-ascii?Q?bDhS1J3P+4VnMyktLOh8LOlhWl9dqQd57Rl7p5h6?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: IMtfV4Bm0o2hpPxLkH+Hw4106ceNxoDOlhOcNQvRfYoVtoIzomNbd09N3SiCQ00oC3a3PLg9Tq0D0AoSRgaDsnXeQLnNiZE1z24MaaepZg0K3lNHzMkZYgcb9WU/9wpXvFntn9oxVLdyaemqMIkWOEs4uMGYyG0B2gK6uDKBo+3lruXO5bNFanInKd/dJyYQqUczsv/meG4N1K6+rud9cZKpST0Ru9ur1nHO80lJU/zrq2GftXFHvwcGLJENWlHAr+u4q/Bwo9GLWi+VJ5Llr9rf/1n1WLuWNVNr6vd4vj+ul3UQ9lZSp+nzdJIhqemnV2V5Qxw9eUFrSVeSvVSXkFJUJIswg7ZkaLFSUqZvBfiwP/ZbginIHy56O6672TZgduPydzk4nzOgLO5HESWa/h/K3zosckh/UEa6wvhR2BVXWgql/XoZyQ2ZaBR8K9eWBqWvvFRyEiTJ2ElJiQULF0WgePSj9im9MW/Jba1oKMGV/qH5PVBK9bnTR8Gi9tPmucKYcdNnCbi9+ZPz+InAV1HTmBdYjgnUVdcYKSKqXUGkhrd3XYql7EqrQYpS1FLETO9kdHRV/ocl0MS1bofH3UGU3Xejbb9TZCzHUe5QDCc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ea14a98-e896-487d-be29-08dc8ee33708
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Jun 2024 15:36:11.2989 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BTrRHN64j1wbsj9e5WdRMrPmCGwxTL9nuqikuHXzT+ZrVI+e15ivhbJAf14R89g6zcVmxfj4hG9WpZw/X1hhoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7680
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-17_13,2024-06-17_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0
 malwarescore=0 mlxlogscore=999 phishscore=0 bulkscore=0 adultscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2406170121
X-Proofpoint-ORIG-GUID: pK2kiZHzCT0z-L5vsd9argh8A_5Lq2uT
X-Proofpoint-GUID: pK2kiZHzCT0z-L5vsd9argh8A_5Lq2uT
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBKdW4gMTQsIDIwMjQgYXQgMDI6NDU6MzlQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4KPiBDcmVhdGUgYSB3cmFw
cGVyIGZpbGUgdGhhdCBzcGVjaWZpZXMgdGhlIG1vZHVsZSBsaWNlbnNlLgo+IFNldCB1cCB0aGUg
bWFrZWZpbGUgc28gaXQgaXMgYnVpbHQuCj4KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5z
IDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNv
bT4KPiBSZXZpZXdlZC1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+
CgpEdWUgdG8gYW1vdW50IG9mIGNoYW5nZXMgdG8gdGhlIHBhdGNoIEkgdGhpbmsgdGhpcyBSQiBz
aG91bGQgYmUgZHJvcHBlZCBub3cuCgpUaG91Z2ggUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8
ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Li4uCgpUd28gbml0cyBiZWxvdy4uLgoKPiAtLS0KPiAg
YXV0b2dlbi5zaCAgICAgICAgICAgICAgICAgICAgICAgICB8IDE2ICsrKysrKysrKysrKysrKysK
PiAgZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmICAgICAgICB8IDE1ICsrKysrKysrKysrKysr
Kwo+ICBncnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jIHwgMjYgKysrKysrKysrKysr
KysrKysrKysrKysrKysKPiAgMyBmaWxlcyBjaGFuZ2VkLCA1NyBpbnNlcnRpb25zKCspCj4gIGNy
ZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jCj4KPiBk
aWZmIC0tZ2l0IGEvYXV0b2dlbi5zaCBiL2F1dG9nZW4uc2gKPiBpbmRleCAxOTVkYWE1NDEuLjQz
MjcyNzIyZiAxMDA3NTUKPiAtLS0gYS9hdXRvZ2VuLnNoCj4gKysrIGIvYXV0b2dlbi5zaAo+IEBA
IC01MSw2ICs1MSwyMiBAQCBmb3IgeCBpbiBtcGktYXNtLWRlZnMuaCBtcGloLWFkZDEuYyBtcGlo
LXN1YjEuYyBtcGloLW11bDEuYyBtcGloLW11bDIuYyBtcGloLW11bAo+ICAgICAgY3AgZ3J1Yi1j
b3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9tcGkvZ2VuZXJpYy8iJHgiIGdydWItY29yZS9saWIvbGli
Z2NyeXB0LWdydWIvbXBpLyIkeCIKPiAgZG9uZQo+Cj4gK2VjaG8gIkltcG9ydGluZyBsaWJ0YXNu
MS4uLiIKPiAraWYgWyAtZCBncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIgXTsgdGhlbgo+ICsg
IHJtIC1yZiBncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIKPiArZmkKPiArCj4gK21rZGlyIC1w
IGdydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIKPiArY3AgZ3J1Yi1jb3JlL2xpYi9saWJ0
YXNuMS9saWIvKi5bY2hdIGdydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIKPiArY3AgZ3J1
Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWJ0YXNuMS5oIGdydWItY29yZS9saWIvbGlidGFzbjEtZ3J1
Yi8KPiArCj4gK2ZvciBwYXRjaCBpbiBcCj4gKwkwMDAxLWxpYnRhc24xLWRpc2FibGUtY29kZS1u
b3QtbmVlZGVkLWluLWdydWIucGF0Y2ggXAo+ICsJMDAwMi1saWJ0YXNuMS1jaGFuZ2VzLWZvci1n
cnViLWNvbXBhdGliaWxpdHkucGF0Y2ggXAo+ICsJMDAwMy1saWJ0YXNuMS1maXgtdGhlLXBvdGVu
dGlhbC1idWZmZXItb3ZlcnJ1bi5wYXRjaCA7IGRvCj4gKyAgcGF0Y2ggLXAxIC1pIGdydWItY29y
ZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8kcGF0Y2gKPiArZG9uZQo+ICsKPiAgZWNobyAiR2VuZXJh
dGluZyBBdXRvbWFrZSBpbnB1dC4uLiIKPgo+ICAjIEF1dG9tYWtlIGRvZXNuJ3QgbGlrZSBpbmNs
dWRpbmcgZmlsZXMgZnJvbSBhIHBhdGggb3V0c2lkZSB0aGUgcHJvamVjdC4KPiBkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUu
ZGVmCj4gaW5kZXggN2ZhOTQ0NmJkLi44OTk0NDAwNGIgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmCj4gKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4g
QEAgLTI2MDUsMyArMjYwNSwxOCBAQCBtb2R1bGUgPSB7Cj4gICAgZW5hYmxlID0gZWZpOwo+ICAg
IGRlcGVuZHMgPSBwYXJ0X2dwdDsKPiAgfTsKPiArCj4gK21vZHVsZSA9IHsKPiArICBuYW1lID0g
YXNuMTsKPiArICBjb21tb24gPSBsaWIvbGlidGFzbjEtZ3J1Yi9saWIvZGVjb2RpbmcuYzsKPiAr
ICBjb21tb24gPSBsaWIvbGlidGFzbjEtZ3J1Yi9saWIvY29kaW5nLmM7Cj4gKyAgY29tbW9uID0g
bGliL2xpYnRhc24xLWdydWIvbGliL2VsZW1lbnQuYzsKPiArICBjb21tb24gPSBsaWIvbGlidGFz
bjEtZ3J1Yi9saWIvc3RydWN0dXJlLmM7Cj4gKyAgY29tbW9uID0gbGliL2xpYnRhc24xLWdydWIv
bGliL3BhcnNlcl9hdXguYzsKPiArICBjb21tb24gPSBsaWIvbGlidGFzbjEtZ3J1Yi9saWIvZ3N0
ci5jOwo+ICsgIGNvbW1vbiA9IGxpYi9saWJ0YXNuMS1ncnViL2xpYi9lcnJvcnMuYzsKPiArICBj
b21tb24gPSBsaWIvbGlidGFzbjFfd3JhcC93cmFwLmM7Cj4gKyAgY2ZsYWdzID0gJyQoQ0ZMQUdT
X1BPU0lYKSAkKENGTEFHU19HTlVMSUIpJzsKPiArICAvLyAtV25vLXR5cGUtbGltaXRzIGNvbWVz
IGZyb20gbGlidGFzbjEncyBjb25maWd1cmUuYWMKClBsZWFzZSB1c2UgIi8qIC4uLiAqLyIgZm9y
IGNvbW1lbnRzLgoKPiArICBjcHBmbGFncyA9ICckKENQUEZMQUdTX1BPU0lYKSAkKENQUEZMQUdT
X0dOVUxJQikgLUkkKHNyY2RpcikvbGliL2xpYnRhc24xLWdydWIgLUkkKHNyY2RpcikvbGliL2xp
YnRhc24xLWdydWIvbGliIC1Xbm8tdHlwZS1saW1pdHMnOwo+ICt9Owo+IGRpZmYgLS1naXQgYS9n
cnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNu
MV93cmFwL3dyYXAuYwo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwLi42
MjJiYTk0MmUKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMV93
cmFwL3dyYXAuYwo+IEBAIC0wLDAgKzEsMjYgQEAKPiArLyoKPiArICogIEdSVUIgIC0tICBHUmFu
ZCBVbmlmaWVkIEJvb3Rsb2FkZXIKPiArICogIENvcHlyaWdodCAoQykgMjAyMCBJQk0gQ29ycG9y
YXRpb24KPiArICoKPiArICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3Ry
aWJ1dGUgaXQgYW5kL29yIG1vZGlmeQo+ICsgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKPiArICogIHRoZSBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIGVpdGhlciB2ZXJzaW9uIDMgb2YgdGhlIExpY2Vuc2UsIG9y
Cj4gKyAqICAoYXQgeW91ciBvcHRpb24pIGFueSBsYXRlciB2ZXJzaW9uLgo+ICsgKgo+ICsgKiAg
R1JVQiBpcyBkaXN0cmlidXRlZCBpbiB0aGUgaG9wZSB0aGF0IGl0IHdpbGwgYmUgdXNlZnVsLAo+
ICsgKiAgYnV0IFdJVEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQg
d2FycmFudHkgb2YKPiArICogIE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJ
Q1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUKPiArICogIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNl
IGZvciBtb3JlIGRldGFpbHMuCj4gKyAqCj4gKyAqICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQg
YSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZQo+ICsgKiAgYWxvbmcgd2l0
aCBHUlVCLiAgSWYgbm90LCBzZWUgPGh0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNlcy8+Lgo+ICsg
Ki8KPiArCj4gKyNpbmNsdWRlIDxncnViL2RsLmg+Cj4gKwo+ICsvKgo+ICsgKiBsaWJ0YXNuMSBp
cyBwcm92aWRlZCB1bmRlciBMR1BMMi4xKywgd2hpY2ggaXMgY29tcGF0aWJsZQo+ICsgKiB3aXRo
IEdQTDMrLiBBcyBHcnViIGFzIGEgd2hvbGUgaXMgdW5kZXIgR1BMMyssIHRoaXMgbW9kdWxlCgpz
L0dydWIvR1JVQi8KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
